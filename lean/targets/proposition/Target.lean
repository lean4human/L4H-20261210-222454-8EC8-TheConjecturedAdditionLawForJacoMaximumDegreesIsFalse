import Mathlib

-- note.tex, Section 1, eq. (recurrence) (Definitions 1.1-1.3 of the source):
-- labels are positive, a_i = card {j : 1 ≤ j < i, R_j ≥ i} and R_i = 2 i - a_i.
-- jacoRList i is the list [R_0, R_1, ..., R_i] built by this recursion
-- (index 0 is an unused placeholder; only positive labels are ever read).
-- Since a_i ≤ i - 1, the natural-number subtraction never truncates.
def jacoRList : ℕ → List ℕ
  | 0 => [0]
  | i + 1 =>
    let l := jacoRList i
    l ++ [2 * (i + 1) - ((List.range' 1 i).filter (fun j => decide (i + 1 ≤ l.getD j 0))).length]

-- The last outgoing label R_i of vertex v_i.
def jacoR (i : ℕ) : ℕ := (jacoRList i).getD i 0

-- Underlying simple graph: for i < j the arc v_i → v_j exists exactly when j ≤ R_i;
-- adjacency ignores direction.
abbrev jacoAdj (i j : ℕ) : Prop := (i < j ∧ j ≤ jacoR i) ∨ (j < i ∧ i ≤ jacoR j)

-- Degree (incoming plus outgoing) of v_i in J_n(1), the graph on labels 1, ..., n.
def jacoDeg (n i : ℕ) : ℕ := ((Finset.Icc 1 n).filter (fun j => jacoAdj i j)).card

-- Δ_n, the maximum degree of J_n(1).
def jacoMaxDeg (n : ℕ) : ℕ := (Finset.Icc 1 n).sup (jacoDeg n)

-- 𝒥_n, the set of labels of maximum-degree vertices of J_n(1).
def jacoMaxSet (n : ℕ) : Finset ℕ :=
  (Finset.Icc 1 n).filter (fun i => jacoDeg n i = jacoMaxDeg n)

-- Refutation of the conjectured addition law (Theorem 2.10 of arXiv:1404.0484v1, eq. (posed)
-- of note.tex): both branches fail. First branch: distinct orders n, m ≥ 3 with BOTH maximum
-- sets singletons yet Δ_{n+m} ≠ Δ_n + Δ_m (witness 3, 11). Second branch: distinct orders
-- n, m ≥ 3 with neither maximum set a singleton yet Δ_{n+m} ≠ Δ_n + Δ_m + 1 (witness 4, 10).
-- In particular the full two-branch law is false.
def wishpool_target_prop : Prop :=
  (∃ n m : ℕ, 3 ≤ n ∧ 3 ≤ m ∧ n ≠ m ∧
      (jacoMaxSet n).card = 1 ∧ (jacoMaxSet m).card = 1 ∧
      jacoMaxDeg (n + m) ≠ jacoMaxDeg n + jacoMaxDeg m) ∧
  (∃ n m : ℕ, 3 ≤ n ∧ 3 ≤ m ∧ n ≠ m ∧
      (jacoMaxSet n).card ≠ 1 ∧ (jacoMaxSet m).card ≠ 1 ∧
      jacoMaxDeg (n + m) ≠ jacoMaxDeg n + jacoMaxDeg m + 1) ∧
  ¬ (∀ n m : ℕ, 3 ≤ n → 3 ≤ m → n ≠ m →
      jacoMaxDeg (n + m) =
        if (jacoMaxSet n).card = 1 ∨ (jacoMaxSet m).card = 1
        then jacoMaxDeg n + jacoMaxDeg m
        else jacoMaxDeg n + jacoMaxDeg m + 1)
