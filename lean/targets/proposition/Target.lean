import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- A path with ordered vertex and edge colorings. -/
structure GobelMisraTarget.ColoredPath (V E : Type) (m : ℕ) where
  vertexColor : Fin m → V
  edgeColor : Fin (m - 1) → E

/-- The generic tridiagonal concentration matrix in one common polynomial ring. -/
noncomputable def GobelMisraTarget.concentration {V E : Type} {m : ℕ} (P : GobelMisraTarget.ColoredPath V E m) :
    Matrix (Fin m) (Fin m) (MvPolynomial (V ⊕ E) ℤ) := by
  classical
  exact fun i j =>
    if i = j then
      MvPolynomial.X (Sum.inl (P.vertexColor i))
    else if hRight : i.val + 1 = j.val then
      MvPolynomial.X (Sum.inr (P.edgeColor ⟨i.val, by omega⟩))
    else if hLeft : j.val + 1 = i.val then
      MvPolynomial.X (Sum.inr (P.edgeColor ⟨j.val, by omega⟩))
    else
      0

/-- Reverse both color sequences. -/
def GobelMisraTarget.reflect {V E : Type} {m : ℕ} (P : GobelMisraTarget.ColoredPath V E m) : GobelMisraTarget.ColoredPath V E m where
  vertexColor i := P.vertexColor ⟨m - 1 - i.val, by omega⟩
  edgeColor i := P.edgeColor ⟨m - 2 - i.val, by omega⟩

/-- Theorem 3.6, with one-based odd positions represented by even indices. -/
def GobelMisraTarget.Config36 {V E : Type} {m : ℕ} (P Q : GobelMisraTarget.ColoredPath V E m) : Prop :=
  (∀ i, P.edgeColor i = Q.edgeColor i) ∧
  (∀ i j, i.val % 2 = 0 → j.val % 2 = 0 →
    P.vertexColor i = P.vertexColor j ∧ Q.vertexColor i = Q.vertexColor j) ∧
  (∀ i j, i.val % 2 = 1 → j.val % 2 = 1 →
    P.vertexColor i = P.vertexColor j ∧ Q.vertexColor i = Q.vertexColor j) ∧
  (∀ i j, i.val % 2 = 0 → j.val % 2 = 1 →
    P.vertexColor i = Q.vertexColor j ∧ P.vertexColor j = Q.vertexColor i)

/-- Theorem 3.8, with edges indexed by their smaller vertex position. -/
def GobelMisraTarget.Config38 {V E : Type} {m : ℕ} (P Q : GobelMisraTarget.ColoredPath V E m) : Prop :=
  (∀ i j, i.val % 2 = 0 → j.val % 2 = 0 →
    P.vertexColor i = P.vertexColor j ∧
    P.vertexColor i = Q.vertexColor j ∧
    Q.vertexColor i = Q.vertexColor j) ∧
  (∀ i, i.val % 2 = 1 → P.vertexColor i = Q.vertexColor i) ∧
  (∀ i j : Fin (m - 1), i.val % 2 = 0 → j.val % 2 = 1 →
    P.edgeColor i = Q.edgeColor j) ∧
  (∀ i j : Fin (m - 1), i.val % 2 = 0 → j.val % 2 = 1 →
    P.edgeColor j = Q.edgeColor i)

/-- Conjecture 5.3 of arXiv:2506.23936v1, allowing independent path reflections. -/
def wishpool_target_prop : Prop :=
  ∀ (V E : Type) (m : ℕ) (P Q : GobelMisraTarget.ColoredPath V E m),
    (GobelMisraTarget.concentration P).det = (GobelMisraTarget.concentration Q).det →
      Q = P ∨ Q = GobelMisraTarget.reflect P ∨
      (Even m ∧ (GobelMisraTarget.Config36 P Q ∨ GobelMisraTarget.Config36 (GobelMisraTarget.reflect P) Q ∨
        GobelMisraTarget.Config36 P (GobelMisraTarget.reflect Q) ∨ GobelMisraTarget.Config36 (GobelMisraTarget.reflect P) (GobelMisraTarget.reflect Q))) ∨
      (Odd m ∧ (GobelMisraTarget.Config38 P Q ∨ GobelMisraTarget.Config38 (GobelMisraTarget.reflect P) Q ∨
        GobelMisraTarget.Config38 P (GobelMisraTarget.reflect Q) ∨ GobelMisraTarget.Config38 (GobelMisraTarget.reflect P) (GobelMisraTarget.reflect Q)))
