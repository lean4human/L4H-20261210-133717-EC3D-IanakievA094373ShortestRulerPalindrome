import Mathlib

/-- A094373, indexed from zero. -/
def IanakievA094373.a : ℕ → ℕ
  | 0 => 1
  | e + 1 => 2 ^ e + 1

/-- The length of the i-th run, for run starts indexed from zero and i ≥ 1. -/
def IanakievA094373.runLength (S : ℕ → ℕ) (i : ℕ) : ℕ :=
  S i - S (i - 1)

/-- The consecutive block of length L starting at i reads the same in both directions. -/
def IanakievA094373.isPalindrome (S : ℕ → ℕ) (i L : ℕ) : Prop :=
  ∀ t : ℕ, t < L →
    IanakievA094373.runLength S (i + t) = IanakievA094373.runLength S (i + L - 1 - t)

/-- The factorial run and palindrome minima exist, and both OEIS clauses hold. -/
def wishpool_target_prop : Prop :=
  let A := IanakievA094373.a
  ∃ F S P : ℕ → ℕ,
    (∀ m : ℕ, IsLeast {h : ℕ | 1 ≤ h ∧ 2 ^ m ∣ h.factorial} (F m)) ∧
    S 0 = 0 ∧
    (∀ r : ℕ, IsLeast {m : ℕ | S r < m ∧ F m ≠ F (S r)} (S (r + 1))) ∧
    P 1 = 1 ∧
    (∀ i : ℕ, 2 ≤ i → IsLeast {L : ℕ | 2 ≤ L ∧ IanakievA094373.isPalindrome S i L} (P i)) ∧
    StrictMono A ∧
    (∀ i : ℕ, 1 ≤ i →
      ((∀ j : ℕ, 1 ≤ j → j < i → P j ≠ P i) ↔ ∃ m : ℕ, i = A m)) ∧
    (∀ m : ℕ, 2 ≤ m → P (A (m - 1)) = A m)
