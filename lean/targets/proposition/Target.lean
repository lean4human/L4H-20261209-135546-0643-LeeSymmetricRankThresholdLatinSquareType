import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators

private def SymmetricMatrix (K : Type) (m : ℕ) :=
  {A : Matrix (Fin m) (Fin m) K // ∀ i j, A i j = A j i}

private instance {K : Type} [Finite K] (m : ℕ) : Finite (SymmetricMatrix K m) :=
  inferInstanceAs (Finite {A : Matrix (Fin m) (Fin m) K // ∀ i j, A i j = A j i})

private theorem rank_neg {K : Type} [Field K] {m : ℕ} (A : Matrix (Fin m) (Fin m) K) :
    (-A).rank = A.rank := by
  rw [← neg_one_smul K A]
  exact A.rank_smul_of_mem_nonZeroDivisors (mem_nonZeroDivisors_of_ne_zero (by simp))

private def rankGraph (K : Type) [Field K] (m d : ℕ) :
    SimpleGraph (SymmetricMatrix K m) where
  Adj A B := A ≠ B ∧ d ≤ (A.val - B.val).rank
  symm := ⟨by
    intro A B h
    refine ⟨h.1.symm, ?_⟩
    rw [← neg_sub A.val B.val, rank_neg]
    exact h.2⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

private noncomputable def positiveLatinSquareType {V : Type} [Finite V]
    (G : SimpleGraph V) : Prop :=
  letI : Fintype V := Fintype.ofFinite V
  letI (A : V) : Fintype (G.neighborSet A) := Fintype.ofFinite _
  ∃ n t : ℕ, 0 < n ∧ 0 < t ∧ Fintype.card V = n ^ 2 ∧
    (∀ A, G.degree A = t * (n - 1)) ∧
    ∀ eigenvalue : ℝ, (eigenvalue = (n : ℝ) - (t : ℝ) ∨ eigenvalue = -(t : ℝ)) ↔
      ∃ f : V → ℝ, f ≠ 0 ∧ (∑ A, f A) = 0 ∧
        ∀ A, (∑ B ∈ G.neighborFinset A, f B) = eigenvalue * f A

/-- Lee's question for both dimension classes and every finite field. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Field K] [Finite K] (m d : ℕ), 0 < m →
    ((m % 4 = 3 ∧ d = (m + 3) / 2) ∨ (m % 4 = 0 ∧ d = (m + 2) / 2)) →
    positiveLatinSquareType (rankGraph K m d)
