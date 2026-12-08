-- trureturing-ref: 9bab5c7c2519d9d1788252cc833805f4da5c33fa
import Target
import D5.S3.Combinatorics.Graph.HoneycombTrapeziumHuckelDeterminant

open D5.S3.Combinatorics.Graph.HoneycombTrapeziumHuckelDeterminant

theorem wishpool_solution : wishpool_target_prop := by
  intro R _ n x y
  -- At k = 0 the retained-site map is the identity and the reduced matrix has n + 1 rows.
  change (huckel 0 n x y).det = (reducedPascal 0 n x y).det
  exact result R 0 n (Nat.zero_le n) x y
