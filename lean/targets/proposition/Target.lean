import Mathlib

open scoped Pointwise

def erdos749UpperDensity (A : Set ℕ) : ℝ :=
  Filter.atTop.limsup (fun x : ℕ =>
    (Set.ncard ((A + A) ∩ Set.Iio x) : ℝ) / (x : ℝ))

def erdos749HasRepresentationBound (A : Set ℕ) (C : ℕ) : Prop :=
  ∀ n : ℕ, Set.ncard {p : ℕ × ℕ | p.1 ∈ A ∧ p.2 ∈ A ∧ p.1 + p.2 = n} ≤ C

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ (A : Set ℕ) (C : ℕ), 1 - ε < erdos749UpperDensity A ∧
      erdos749HasRepresentationBound A C
