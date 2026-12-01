# Erdős #647 — attempt log for this session (2026-11-30)

Status: **not solved, no prize claim**, and none is possible from what is written here.

## 1. What is machine-checked after this session

### 1a. Divisor-chain reduction (Lean 4 + Mathlib, project toolchain 4.33.1)

All of these take the *exact* `FormalConjectures` hypothesis
`h : ⨆ m : Fin n, (m : ℕ) + σ 0 m ≤ n + 2` and a candidate `24 < n`.
They were compiled successfully in this session (exit 0; `#print axioms` reports only
`propext`, `Classical.choice`, `Quot.sound`).

| theorem | conclusion |
|---|---|
| `shift_bound` | `1 ≤ k ≤ n → σ 0 (n - k) ≤ k + 2` |
| `candidate_iff_shiftBounds` | the `⨆` condition is *equivalent* to the family of shift bounds |
| `prime_of_sigma_zero_le_two` | `1 < q` and `σ 0 q ≤ 2` force `q` prime |
| `candidate_forces_prime_half` | `4 ∣ n` forces `n/2 - 1` prime |
| `candidate_forces_prime_third` | `9 ∣ n` forces `n/3 - 1` prime |
| `candidate_forces_prime_quarter` | `8 ∣ n` forces `n/4 - 1` prime |
| `candidate_forces_shifted_primes` | `2520 ∣ n` forces all three of `n/2-1`, `n/3-1`, `n/4-1` prime |
| **`candidate_forces_even`** (new) | every candidate is even |
| **`candidate_forces_div_four`** (new) | every candidate has `4 ∣ n` **and** `n/2 - 1` prime |
| **`candidate_forces_div_eight`** (new) | every candidate has `8 ∣ n` |
| **`candidate_forces_div_three`** (new) | every candidate has `3 ∣ n` |
| **`candidate_forces_div_five`** (new) | every candidate has `5 ∣ n` |

Supporting counting lemmas added this session:
`sigma_zero_ge_four_of_even_gt_four`, `sigma_zero_ge_five_of_four_dvd_gt_eight`,
`sigma_zero_ge_seven_of_sixteen_dvd_gt_32`, `sigma_zero_ge_two_of_gt_one`,
`sigma_zero_le_of_dvd` (monotonicity of `σ 0` under divisibility),
`eq_of_sigma_zero_dvd_of_le` (a divisor with the same divisor count is the number),
`sigma_zero_ge_four_of_three_mul_gt`, `sigma_zero_ge_four_of_five_mul_gt`,
`sigma_zero_ge_six_of_fifteen_mul_gt`.

So, unconditionally from the target hypothesis and `24 < n`, we now have

    n even,  4 ∣ n,  8 ∣ n,  3 ∣ n,  5 ∣ n,  hence  120 ∣ n,

and `n/2 - 1` prime. (The earlier file needed `2520 ∣ n` as a hypothesis for the three
shifted primes; `8 ∣ n`, `3 ∣ n`, `5 ∣ n` are no longer assumptions.)

Still missing for the literature reduction `2520 ∣ n = 8·9·5·7`: **`9 ∣ n`** and **`7 ∣ n`**.
Both are attackable with the same method (contradiction on the residue class plus a
divisor-count lower bound), but each needs a small case analysis; they are *not* proved here.

### 1b. Extended finite exclusion (pure Lean 4 core, no Mathlib, no axioms)

`Exclusion1000.lean` proves, kernel-checked,

    theorem no_valid (n : Nat) (h1 : 24 < n) (h2 : n ≤ 1000) :
        ¬ (∀ m, m < n → m + tau m ≤ n + 2)

with `tau` defined in the file. It extends the repository's `24 < n ≤ 500` result
(`Exclusion.lean`) by a factor of two, using a single-pass running maximum instead of
recomputing `τ` inside the inner loop. Kernel elaboration of the certificate takes about seven
minutes with `maxHeartbeats 0`; at the bound `10^4` the same quadratic certificate exceeds
the default heartbeat limit and would need hours, so `10^3` is the practical ceiling here.
An independent NumPy divisor-striding check (`tau[d::d] += 1`) also finds no valid `n` in
`(24, 10^4]`. It is a verification, not progress on the open question: published
kernel-checked exclusions reach `10^9` and `10^13`.

## 2. Why the problem is still open after these attempts

Write a candidate as `n = 2520 u`. The condition is

    σ 0 (2520 u - k) ≤ k + 2      for every k ≥ 1.

Two structural facts explain why this does not close:

1. **Vacuous shifts.** If `gcd(k, 2520) = 1` then no prime dividing `2520` divides `n - k`,
   so every local argument that uses only the primes `2, 3, 5, 7` gives *nothing* at those
   shifts. Any finite sieve on small primes therefore leaves residues open; this is the same
   obstruction that the public `erdos647-proof-chain` repository reports as its open frontier
   (55 closed / 41 open residue classes, with an intentional axiom).
2. **Shifted primes are plentiful.** The reduction produces prime conditions such as
   `3u - 1`, `4u - 1`, `6u - 1` all prime for `210 ∣ u`. Heuristically there are infinitely
   many such `u`; no elementary contradiction exists, and none was found by search through
   `10^10`.

Consequently: the divisor chain can be pushed further (`9 ∣ n`, `7 ∣ n`, then the three
shifted primes unconditionally), but that only reproduces the known reduction. Closing
Erdős #647 needs an argument about shifted primes with divisor-count constraints — that is
research-level sieve theory, and nothing in this session approaches it.

## 3. Failure log (routes tried, with the reason each stopped)

| route | outcome |
|---|---|
| direct search, `m ≤ 10^10` (C, segmented sieve) | no candidate; matches published frontiers (10^9, 10^13 kernel-checked; 10^22 uncertified) |
| independent Python cross-check (`10^7`) | same values, no candidate |
| kernel `decide` over a finite range | works, but only covers a finite initial segment (`500`, now `1000`) |
| residue closure on divisibility of `n` | yields `8∣n, 3∣n, 5∣n` (+`n/2-1` prime); stalls at `9∣n`, `7∣n` |
| prime-tuple contradiction after `2520 ∣ n` | no contradiction: shifted primes are heuristically infinite in number |
| small-prime sieve / covering argument | vacuous at shifts coprime to the modulus, so it cannot close |

## 4. Toolchain incident in this session (recorded because it affects reproducibility)

While working, `lake` decided the `mathlib` package was stale and deleted
`.lake/packages/mathlib` to re-clone it; the clone then failed because the sandbox
forbids writes to any `.git` directory. The package source was restored from a GitHub
tarball (commit `0df444a3`), but its **compiled oleans are gone**, and the only local
cache (`~/.cache/mathlib`) was built with Lean **4.36.0**, while this project pins
**4.33.1**, so those oleans cannot be loaded (`incompatible header`).

Consequence: the Mathlib-based theorems listed in §1a compile only on a machine where
`mathlib` for Lean 4.33.1 has been built (`lake exe cache get` / `lake build`). They were
compiled in this session before the package was lost; they cannot be recompiled here now.
`Exclusion1000.lean` (§1b) is unaffected: it uses Lean core only.

## 5. What is not claimed

* No `n > 24` with the property was found.
* No proof of the exact statement was found.
* No prize claim was made or submitted.
