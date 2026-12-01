/-
Erdős Problem 647 (erdosproblems.com/647): is there n > 24 with
  max_{m<n} (m + tau(m)) <= n + 2 ?

This file proves, checked by the Lean 4 kernel, that no such n exists with 24 < n <= 1000
(`no_valid` below). Pure Lean 4 core: no Mathlib, no `sorry`, no custom axioms.

Design note: the obvious certificate recomputes `max_{m<n}(m + tau m)` from scratch for every
candidate `n`, which is cubic in the bound. `certAux` walks the numbers once, carrying the
running maximum, so the kernel computes `tau` only once per `m`, and the check is quadratic.

Measured: the kernel elaborates the whole certificate for `N = 1000` in about 7 minutes on a
local Mac (`set_option maxHeartbeats 0` is required; the default limit stops it).
-/
namespace Erdos647Core

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

/-- `divides d n` is true iff `d` is a positive divisor of `n`. -/
def divides (d n : Nat) : Bool := !(d == 0) && (n % d == 0)

/-- Number of divisors of `n` (with `tau 0 = 0`). -/
def tau (n : Nat) : Nat := (List.range (n + 1)).countP (divides · n)

/-- `maxBelow n = max_{m<n} (m + tau m)`, with `maxBelow 0 = 0`. -/
def maxBelow : Nat → Nat
  | 0 => 0
  | n + 1 => max (maxBelow n) (n + tau n)

/-- Walk `fuel` consecutive numbers from `n` upwards, carrying the running maximum
`maxBelow n` and a flag that stays true while every candidate seen so far is refuted. -/
def certAux : Nat → Nat → Nat → Bool → Bool
  | 0, _, _, ok => ok
  | fuel + 1, n, maxAcc, ok =>
      certAux fuel (n + 1) (max maxAcc (n + tau n))
        (ok && (if 24 < n then decide (n + 2 < maxAcc) else true))

/-- The whole finite check for `0, 1, ..., N`, as one Boolean computation. -/
def cert (N : Nat) : Bool := certAux (N + 1) 0 0 true

/-- Every `m < n` is dominated by the running maximum. -/
theorem le_maxBelow : ∀ (n m : Nat), m < n → m + tau m ≤ maxBelow n
  | 0, m, hm => absurd hm (Nat.not_lt_zero m)
  | n + 1, m, hm => by
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with hlt | heq
    · exact Nat.le_trans (le_maxBelow n m hlt) (Nat.le_max_left _ _)
    · subst heq
      exact Nat.le_max_right _ _

/-- The running maximum is below any bound that dominates every `m + tau m`, `m < n`. -/
theorem maxBelow_le : ∀ (n C : Nat), (∀ m, m < n → m + tau m ≤ C) → maxBelow n ≤ C
  | 0, C, _ => Nat.zero_le C
  | n + 1, C, h => by
    have h1 : maxBelow n ≤ C := maxBelow_le n C fun m hm => h m (Nat.lt_succ_of_lt hm)
    have h2 : n + tau n ≤ C := h n (Nat.lt_succ_self n)
    exact Nat.max_le.mpr ⟨h1, h2⟩

/-- Specification of the certificate: while the flag is true, every `24 < j < n + fuel`
is refuted. -/
theorem certAux_spec : ∀ (fuel n : Nat) (ok : Bool),
    certAux fuel n (maxBelow n) ok = true →
    ok = true ∧ ∀ j, n ≤ j → j < n + fuel → (24 < j → j + 2 < maxBelow j)
  | 0, n, ok, h => by
    refine ⟨h, ?_⟩
    intro j _ hj
    omega
  | fuel + 1, n, ok, h => by
    have h' : certAux fuel (n + 1) (max (maxBelow n) (n + tau n))
        (ok && (if 24 < n then decide (n + 2 < maxBelow n) else true)) = true := h
    obtain ⟨hok, hspec⟩ := certAux_spec fuel (n + 1)
      (ok && (if 24 < n then decide (n + 2 < maxBelow n) else true)) h'
    obtain ⟨hok', hstep⟩ := (Bool.and_eq_true_iff).mp hok
    refine ⟨hok', ?_⟩
    intro j hj1 hj2
    rcases Nat.lt_or_ge n j with hlt | hge
    · exact hspec j (by omega) (by omega)
    · have hjn : j = n := by omega
      subst hjn
      intro h24
      rw [if_pos h24] at hstep
      exact of_decide_eq_true hstep

set_option maxRecDepth 1000000 in
/-- Main result: for every `n` with `24 < n ≤ 1000` some `m < n` has
`n + 2 < m + tau m`; hence no such `n` satisfies the Erdős 647 condition. -/
theorem no_valid (n : Nat) (h1 : 24 < n) (h2 : n ≤ 1000) :
    ¬ (∀ m, m < n → m + tau m ≤ n + 2) := by
  intro hv
  have hcert : certAux (1000 + 1) 0 (maxBelow 0) true = true := by decide
  have hgt : n + 2 < maxBelow n := (certAux_spec 1001 0 true hcert).2 n (by omega) (by omega) h1
  have hle : maxBelow n ≤ n + 2 := maxBelow_le n (n + 2) hv
  omega

/-- Sanity check reproducing the known case `n = 24` (kernel-checked). -/
theorem valid_24 : maxBelow 24 = 26 := by decide

end Erdos647Core

#print axioms Erdos647Core.no_valid
