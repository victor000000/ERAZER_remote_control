# S001 A1 duplicate-job freeze

Applies to rolling S001 retest batches on SQX 145. Reviewed December 15, 2026.
Use [monitoring](sqx-monitoring.md) for general status checks and
[S001 operations](s001-operations.md) for preservation and launch rules.

## Symptom

A1 (`A1: Dow Jones retest`) stops one result short, for example 31 of 32, and
never finishes. The engine stays responsive. Its log contains:

```text
IllegalArgumentException: Job: <strategy name><number> ... already in queue
```

The same inputs freeze again on a plain rerun, so waiting or repeating the batch
does not help.

## Cause

The observed job ID is the strategy name followed directly by a position number.
Two different inputs can therefore produce the same text:

| Strategy | Position | Job ID |
| --- | --- | --- |
| `Strategy 0.6` | 14 | `Strategy 0.614` |
| `Strategy 0.61` | 4 | `Strategy 0.614` |

SQX rejects the second job but still waits for its result.

The position matches the iteration order of a `java.util.HashMap` keyed by
strategy name, counted from zero. This rule is inferred from input names and
logs, not from SQX source. Checked against 200 past batches, it selected exactly
the six that froze and no others. Recheck it after any SQX upgrade.

## Prevention

The private rolling pipeline predicts the clash before launch. A batch with no
predicted clash uses the unchanged worker. For a predicted clash, the worker:

1. Holds back one input so that the remaining inputs have no clash.
2. Retests the remaining inputs in the study project, running A1 only.
3. Retests the held-back input alone in a companion project, in the same engine.
4. Merges both parts into the study banks and exports the complete A1 roster.
5. Waits until the controller has checked and archived every result, then
   continues from the next stage.

No strategy is dropped or renamed, and no second engine is started. A failed
check stops the batch before the next stage.

**Verification limit:** the split passed offline tests using archived native
results and a simulated SQX command interface. As of December 15, 2026 it had
not run against a live clash. Treat its first live use as unproven and review it.

The pipeline code and its evidence are in ignored `out/`. They are not part of
this repository or of a clean checkout.

## Recovery

If a batch is already frozen:

1. Confirm the log message and that the result count is no longer changing. A
   timeout or lost connection alone is not evidence of this freeze.
2. Export and hash the completed A1 results before changing anything.
3. Get explicit approval for that batch before stopping its engine. Use the
   native exit only. Do not force-kill it.
4. In a new session, retest the missing input alone, then merge it with the
   saved results.
5. Verify every verdict, trade list and equity record against its source before
   continuing from the stage after A1.

Approval for one batch does not cover another. Do not delete or rename a
strategy to avoid the clash, and do not create a completion marker by hand.
