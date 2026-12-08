import Mathlib.Data.Nat.Choose.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- Site `j` in row `m`, with rows ordered from the apex down. -/
abbrev MolinariTriangle.Site (n : ℕ) := Σ m : Fin (n + 1), Fin (2 * m.val + 1)

/-- The diagonal block `T_m` of the Hückel matrix. -/
def MolinariTriangle.rowEntry {R : Type} [CommRing R] (x y : ℕ → R) (m i j : ℕ) : R :=
  if m = 0 then x 0 + y 0
  else if i + 1 = j ∨ j + 1 = i then 1
  else if i = 0 ∧ j = 2 * m then y m
  else if i = 2 * m ∧ j = 0 then x m
  else 0

/-- The block `R_m` from row `m - 1` to row `m`, with the lower site indexed first. -/
def MolinariTriangle.verticalEntry {R : Type} [CommRing R] (i j : ℕ) : R :=
  if i % 2 = 1 ∧ i = j + 1 then 1 else 0

/-- The Hückel matrix `H_n(x,y)` of the triangle with rows `0` through `n`. -/
def MolinariTriangle.huckel {R : Type} [CommRing R] (n : ℕ) (x y : ℕ → R) :
    Matrix (MolinariTriangle.Site n) (MolinariTriangle.Site n) R := fun a b =>
  if a.1 = b.1 then MolinariTriangle.rowEntry x y a.1.val a.2.val b.2.val
  else if a.1.val = b.1.val + 1 then MolinariTriangle.verticalEntry a.2.val b.2.val
  else if b.1.val = a.1.val + 1 then MolinariTriangle.verticalEntry b.2.val a.2.val
  else 0

/-- The matrix displayed in Conjecture 1, with boundary rows in descending order. -/
def MolinariTriangle.reducedPascal {R : Type} [CommRing R] (n : ℕ) (x y : ℕ → R) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) R := fun i j =>
  if i = j then x (n - i.val) + y (n - i.val)
  else if i.val < j.val then
    (-1 : R) ^ (j.val - i.val) * (Nat.choose (n - i.val) (j.val - i.val) : R) * y (n - i.val)
  else (Nat.choose (n - j.val) (i.val - j.val) : R) * x (n - j.val)

/-- Molinari's Conjecture 1 for independently weighted rows. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type) [CommRing R] (n : ℕ) (x y : ℕ → R),
    (MolinariTriangle.huckel n x y).det = (MolinariTriangle.reducedPascal n x y).det
