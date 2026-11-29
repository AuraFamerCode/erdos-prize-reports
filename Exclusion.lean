/-
Erdos Problem 647 (erdosproblems.com/647): is there n > 24 with
  max_{m<n} (m + tau(m)) <= n + 2 ?
This file proves, checked by the Lean 4 kernel, that no such n exists with 24 < n <= 500.
Pure Lean 4 core: no Mathlib, no `sorry`, no axioms (see #print axioms at the end).
-/
namespace Erdos647

/-- `divides d n` is true iff `d` is a positive divisor of `n`. -/
def divides (d n : Nat) : Bool := !(d == 0) && (n % d == 0)

/-- Number of divisors of `n` (with `tau 0 = 0`). -/
def tau (n : Nat) : Nat :=
  if n = 0 then 0
  else (List.range (n + 1)).foldl (fun a d => if divides d n then a + 1 else a) 0

/-- `allBelow N f` is `f 0 && f 1 && ... && f (N-1)`. -/
def allBelow : Nat → (Nat → Bool) → Bool
  | 0, _ => true
  | n + 1, f => f n && allBelow n f

/-- `anyBelow N f` is `f 0 || f 1 || ... || f (N-1)`. -/
def anyBelow : Nat → (Nat → Bool) → Bool
  | 0, _ => false
  | n + 1, f => f n || anyBelow n f

theorem allBelow_spec : ∀ (N : Nat) (f : Nat → Bool), allBelow N f = true → ∀ k, k < N → f k = true
  | 0, _, h, k, hk => absurd hk (Nat.not_lt_zero k)
  | N + 1, f, h, k, hk => by
      have h' : (f N && allBelow N f) = true := by simpa only [allBelow] using h
      obtain ⟨hf, hrest⟩ := (Bool.and_eq_true (f N) (allBelow N f)).mp h'
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hk) with hlt | heq
      · exact allBelow_spec N f hrest k hlt
      · subst heq; exact hf

theorem anyBelow_spec : ∀ (N : Nat) (f : Nat → Bool), anyBelow N f = true → ∃ k, k < N ∧ f k = true
  | 0, _, h => by simp only [anyBelow] at h; cases h
  | N + 1, f, h => by
      have h' : (f N || anyBelow N f) = true := by simpa only [anyBelow] using h
      rcases (Bool.or_eq_true (f N) (anyBelow N f)).mp h' with hf | hrest
      · exact ⟨N, Nat.lt_succ_self N, hf⟩
      · obtain ⟨k, hk, hfk⟩ := anyBelow_spec N f hrest
        exact ⟨k, Nat.lt_succ_of_lt hk, hfk⟩

/-- A witness `m < n` with `n + 2 < m + tau m` refutes the maximality condition. -/
theorem not_valid_of_witness {n : Nat}
    (hw : anyBelow n (fun m => decide (n + 2 < m + tau m)) = true)
    (hv : ∀ m, m < n → m + tau m ≤ n + 2) : False := by
  obtain ⟨m, hm, hfm⟩ := anyBelow_spec n (fun m => decide (n + 2 < m + tau m)) hw
  have hlt : n + 2 < m + tau m := of_decide_eq_true hfm
  exact (Nat.not_lt.mpr (hv m hm)) hlt

/-- The whole finite check, as one Boolean computation. -/
def cert (N : Nat) : Bool :=
  allBelow (N + 1)
    (fun n => if 24 < n then anyBelow n (fun m => decide (n + 2 < m + tau m)) else true)

set_option maxRecDepth 4000000 in
set_option maxHeartbeats 200000000 in
/-- The kernel evaluates the certificate for `N = 500`. -/
theorem cert_500 : cert 500 = true := by decide

/-- Main result: for every `n` with `24 < n <= 500` there is `m < n` with
`n + 2 < m + tau m`; hence no such `n` satisfies the Erdos 647 condition. -/
theorem no_valid (n : Nat) (h1 : 24 < n) (h2 : n ≤ 500) :
    ¬ (∀ m, m < n → m + tau m ≤ n + 2) := by
  intro hv
  have hstep : (if 24 < n then anyBelow n (fun m => decide (n + 2 < m + tau m)) else true) = true :=
    allBelow_spec (500 + 1) _ cert_500 n (Nat.lt_succ_of_le h2)
  rw [if_pos h1] at hstep
  exact not_valid_of_witness hstep hv

/-- Sanity check reproducing the known case n = 24 (Kernel-checked). -/
theorem valid_24 : (List.range 24).all (fun m => decide (m + tau m ≤ 26)) = true := by decide

/-- The same, as a statement about all `m < 24`. -/
theorem valid_24' (m : Nat) (hm : m < 24) : m + tau m ≤ 26 :=
  of_decide_eq_true ((List.all_eq_true.mp valid_24) m (List.mem_range.mpr hm))

end Erdos647

#print axioms Erdos647.no_valid
