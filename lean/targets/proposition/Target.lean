import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.SetTheory.Cardinal.Finite

open scoped BigOperators

universe u

/-- The ordered front and back faces of a hypermatrix. -/
abbrev KoprowskiLewis31.Faces (F : Type*) (k : ℕ) :=
  Matrix (Fin (k + 1)) (Fin k) F × Matrix (Fin (k + 1)) (Fin k) F

/-- The bottom entries prescribed by the two layers of the plane partition vanish. -/
def KoprowskiLewis31.Respects {F : Type*} [Zero F] {k : ℕ}
    (lam mu : Fin k → ℕ) (T : KoprowskiLewis31.Faces F k) : Prop :=
  (∀ r j, k + 1 - lam j ≤ r.val → T.1 r j = 0) ∧
  (∀ r j, k + 1 - mu j ≤ r.val → T.2 r j = 0)

def KoprowskiLewis31.qBracket (q n : ℕ) : ℕ :=
  ∑ e ∈ Finset.range n, q ^ e

abbrev KoprowskiLewis31.CoeffIndex (k : ℕ) := Fin k × Fin (k + 1)

/-- Coefficients of multiplication by the transposed binary matrix pencil.
    The row index is (output coordinate, exponent of y) and the column index
    is (exponent of y, input coordinate). -/
def KoprowskiLewis31.coefficientMatrix {K : Type*} [Semiring K] {k : ℕ}
    (front back : Matrix (Fin (k + 1)) (Fin k) K) :
    Matrix (KoprowskiLewis31.CoeffIndex k) (KoprowskiLewis31.CoeffIndex k) K :=
  fun row col =>
    (if row.2.val = col.1.val then front col.2 row.1 else 0) +
    (if row.2.val = col.1.val + 1 then back col.2 row.1 else 0)

abbrev KoprowskiLewis31.TensorVariable (k : ℕ) := Fin 2 × Fin (k + 1) × Fin k

/-- Integral coefficient determinant for the boundary-format hyperdeterminant.
    The coefficient convention follows TrureTuring's MaskedFacesDefs. -/
noncomputable def KoprowskiLewis31.coefficientPolynomial (k : ℕ) :
    MvPolynomial (KoprowskiLewis31.TensorVariable k) ℤ :=
  (KoprowskiLewis31.coefficientMatrix
    (fun r j => MvPolynomial.X (0, r, j))
    (fun r j => MvPolynomial.X (1, r, j))).det

/-- Koprowski–Lewis, arXiv:2602.22129v1, Conjecture 3.1. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type u) [Field F] [Fintype F]
    (k : ℕ) (_hk : 1 ≤ k) (lam mu : Fin k → ℕ)
    (_hlam : Antitone lam) (_hmu : Antitone mu)
    (_hml : ∀ j, mu j ≤ lam j)
    (_hlbound : ∀ j, lam j ≤ k - j.val)
    (_hmbound : ∀ j, mu j < k - j.val),
    Nat.card {T : KoprowskiLewis31.Faces F k // KoprowskiLewis31.Respects lam mu T ∧
      MvPolynomial.eval₂ (Int.castRingHom F)
        (fun v : KoprowskiLewis31.TensorVariable k =>
          if v.1 = 0 then T.1 v.2.1 v.2.2 else T.2 v.2.1 v.2.2)
        (KoprowskiLewis31.coefficientPolynomial k) ≠ 0} =
    Fintype.card F ^ (k * k) * (Fintype.card F - 1) ^ (2 * k) *
      ∏ j : Fin k, KoprowskiLewis31.qBracket (Fintype.card F) (k + 1 - j.val - lam j) *
        KoprowskiLewis31.qBracket (Fintype.card F) (k - j.val - mu j)
