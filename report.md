# Open prize problems: triage, one worked attempt, and what was ruled out

Date: 2026-11-28. Machine: local Mac, no cluster. Sources read: `lefttosolve.com/join` and
`/prizes`, `erdosproblems.com/<n>`, the statements in `google-deepmind/formal-conjectures`
(main-branch tarball, **not** the pinned commit `9097e2f90e66` the join protocol names), OEIS.

## 0. Bottom line

**No prize problem is solved here, and no prize is claimed.** Two findings decide the session:

1. Among the shortlist, Erdős **#647** is the clearest case where the question is a finite computation
   for each candidate `n`; an uncertified search is reported through `10^22` (see §3.2), far beyond the local run.
2. The other shortlisted problems require structural or asymptotic progress (§4).

What this work produces for #647 is a C search through `m ≤ 10^10`, an independent divisor-striding
Python cross-check through `10^7`, and a **Lean 4 kernel-checked** exclusion for `24 < n ≤ 500`.
These reproduce known results; they are verification, not progress on the open question.

## 1. Skipped without expenditure, and why

P ≠ NP, Birch–Swinnerton-Dyer (three separate Lean statements), Hodge, Yang–Mills, Navier–Stokes
(two statements), Beal, Collatz (Erdős #1135, ¥120,000,000). These have resisted decades of expert
effort; I have no idea for them that can be written in under 200 words, so by the stated rule they got
no tokens.

## 2. Ranked shortlist (tractability, most tractable first)

Ranking criteria: (a) Lean statement exists; (b) unresolved in the latest available sources; (c) attackable by
explicit construction / finite search / counterexample hunt; (d) small prize, short statement, little
machinery; (e) recent partial results to build on.

| # | Problem | Prize | Lean | Attack type | Why ranked here |
|---|---------|-------|------|-------------|-----------------|
| 1 | Erdős **647** — is there `n > 24` with `max_{m<n}(m+τ(m)) ≤ n+2`? | $44 (£25) | yes | one-pass finite computation, fully decidable per `n` | the only prize problem whose whole question is a machine computation; **searched to `10^22` uncertified**, with kernel-checked exclusions reported through `10^9` and `10^13` (§3) |
| 2 | Erdős **1052** — are there finitely many unitary perfect numbers? | $10 (+10¢/example) | yes | finite search over `σ*(n)=2n` structures | search space is structured (multiplicative), but the 5th known example is `1.46·10^23`, so any search must run there; no published bound confirmed in this session |
| 3 | Erdős **470 i** — is there an odd weird number? | $10 | yes | counterexample hunt (abundant, not pseudoperfect) | Fang reports no odd weird numbers below `10^21`; any candidate needs at least six distinct prime factors; not attempted |
| 4 | Erdős **7** — is there a distinct covering system with all moduli odd? | $25 (+ Selfridge $2000) | yes | structural noncoverage or construction | recent preprints claim `45 | L`, `ω(L) ≥ 9`, and `L ≥ 9,704,539,845`; no proof of the unresolved question (§4.1) |
| 5 | Erdős **552** — determine `R(C_4,S_n)` | $100 | yes (value) | exact Ramsey numbers | exact Ramsey numbers are computable only for tiny `n`; no route to a formula |
| 6 | Erdős **500** — Turán's `π(K_4^3) = 5/9` | $500 | yes | finite hypergraph Turán densities | best known bounds `0.5615` (Baber) and `< 0.557789` (Jeong–Park–Im–Lee–Yang) are far from `5/9`; finite-`n` computations do not decide it |
| 7 | Erdős **128** — must `G` contain a triangle? | $250 | yes | finite graph counterexample hunt | best known constant is `27/1024 = 0.0264` versus the conjectured `1/50 = 0.02` (Razborov); a counterexample search is not the bottleneck |
| 8 | Erdős **78** — explicit Ramsey graph | $100 | yes | explicit construction | asks for a construction, not a search; the non-constructive bound is classical |
| 9 | Erdős **165** — asymptotic formula for `R(3,k)` | $250 | yes (value) | — | requires `R(3,k) ~ k²/(2 log k)`, decades of matching bounds needed |
| 10 | Erdős **142** — asymptotic formula for `r_k(N)` | $10000 | yes | — | the asymptotic problem remains hard; as of 2026-11-28, Left to Solve advertised a 24-hour #142 challenge with partial goals: sharper bounds, formalized special cases, reductions, and OEIS values |

Ranked below these (no realistic route in a session): #30, #39, #41, #50, #52, #66, #77, #89, #99,
#101, #104, #107, #114, #120, #159, #161, #241, #564, #588, #592, #595, #601, #661, #687,
#712, #713, #1029, #1191. Of these, #128-class finite statements are the only ones a computer even
speaks to, and they are all far past their known-constant frontier.

## 3. Worked problem: Erdős #647

### 3.1 Statement, exactly

Official (erdosproblems.com/647): *"Let `τ(n)` count the number of divisors of `n`. Is there some
`n > 24` such that `max_{m<n}(m+τ(m)) ≤ n+2`?"* A problem of Erdős and Selfridge; true for `n = 24`;
the `n+2` is best possible. Erdős offered £25 in [Er92e] for one example with `n > 24` (listed as $44).

Lean target (`FormalConjectures/ErdosProblems/647.lean`):

```lean
theorem erdos_647 : ∃ n > 24, ⨆ m : Fin n, m + σ 0 m ≤ n + 2
```

with `σ 0 m = τ(m)` (number of divisors), `Fin n = {0,…,n-1}`. My restatement is the same, written
out without `⨆`: `∃ n > 24, ∀ m < n, m + τ(m) ≤ n + 2`. Equivalently, putting `j = n-m`:
`∀ j ≥ 1, τ(n-j) ≤ j+2`. For `n > 2`, the term at `m = n-1` is at least `n+1`, so a valid `n > 2`
has `max_{m<n}(m+τ(m)) ∈ {n+1, n+2}`. The small case `n = 2` is an exception: its maximum is `2 = n`.

### 3.2 Literature check (why this is not new progress)

OEIS **A087280** (*"Solutions k of max(m+d(m)) = k+2 for m<k"*, terms `5, 8, 10, 12, 24`,
accessed 2026-11-28) records the **equality** case `max = n+2`; those terms alone do not settle the
original `max ≤ n+2` question. Keep the reported frontiers distinct:

* Mian and Siddique's arXiv:2608.17880 gives a kernel-checked exclusion through `10^9`.
* The #647 forum documents a kernel-checked exclusion through `10^13` (eerot, post 9284);
  this frontier is reported in the forum/repository, not in a published arXiv paper.
* Daniel Veljjanoski's repository/forum search reaches `10^22`, but is an uncertified computation.

My freshly compiled run below is a reproduction at a smaller bound; it does not extend the frontier or
settle the question.

### 3.3 My computation

Two programs, deliberately sharing no code:

* [`search.c`](search.c) — segmented sieve. For each block of `10^6`
  integers, factor out every prime `p ≤ √N` (`τ ← τ·(e+1)`), double `τ` for the leftover prime, then
  carry the running maximum `max_{m ≤ M}(m+τ(m))` and report every `n = M+1` with
  `max ≤ n+2`.
* [`verify.py`](verify.py) — different algorithm: `τ` by striding
  (`tau[d::d] += 1` for every `d`), then `numpy.maximum.accumulate` for the prefix maximum.

Results (same valid values in the tested ranges). The C program scans `m ≤ N`; `verify.py` takes `N`
as input and computes the prefix maxima needed through candidate `n=N+1`. In both, the last candidate
tested is `N+1`.

| max `m` scanned / input `N` | last candidate `n` | valid `n` found (>1) | valid `n > 24` | max `τ` seen |
|---|---|---|---|---|
| `10^6` (C) | `10^6+1` | 2, 3, 4, 5, 6, 8, 10, 12, 24 | none | 240 |
| `10^7` (Python) | `10^7+1` | 2, 3, 4, 5, 6, 8, 10, 12, 24 | none | — |
| `10^9` (C, 7.5 s) | `10^9+1` | 2, 3, 4, 5, 6, 8, 10, 12, 24 | none | 1344 |
| `10^10` (fresh C build, 84 s) | `10^10+1` | 2, 3, 4, 5, 6, 8, 10, 12, 24 | none | 2304 |

Review caught a C-output bookkeeping bug: the old final counter counted all nine valid values while
labelling them as `n > 24`. The candidate list itself was correct; the counter now increments only
for `n > 24`, and the `10^10` rerun reports zero.

Consistency check against OEIS: the `n` with **equality** `max = n+2` in my data are exactly
`{5, 8, 10, 12, 24}` — the five terms of A087280. The additional valid values are `{2,3,4,6}`:
for `n=2` the maximum is `n`, while for `n ∈ {3,4,6}` it is `n+1`.

Sanity value: `n = 24` gives `max_{m<24}(m+τ(m)) = 26` (`m = 20`, `τ = 6`; also `m = 22`, `τ = 4`).

### 3.4 Verification

Lean 4 core (no Mathlib), [`Exclusion.lean`](Exclusion.lean):

```lean
theorem no_valid (n : Nat) (h1 : 24 < n) (h2 : n ≤ 500) :
    ¬ (∀ m, m < n → m + tau m ≤ n + 2)
```

* `tau` is defined in the file (`τ(0) = 0`), `allBelow`/`anyBelow` are Boolean quantifiers with
  proven specifications (`allBelow_spec`, `anyBelow_spec`), and the whole range check is one `Bool`
  computation `cert 500`, closed by `decide`.
* Compile with the local toolchain:
  `~/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean Exclusion.lean`
  (≈ 21 s; `set_option maxRecDepth 4000000`, `maxHeartbeats 200000000` on that one command).
* `#print axioms Erdos647.no_valid` prints **`[propext]`** — no `sorry`, no `sorryAx`, no Mathlib
  axioms. `valid_24'` re-proves the known `n = 24` case.
* Not done: compiling against the exact `formal-conjectures` statement. That needs Mathlib (`σ 0`,
  `⨆`, `Fin`); setup attempted to clone Mathlib but was blocked by a sandbox write restriction in
  `.lake/packages/mathlib`. The bounded local lemma is not itself an exact-target submission, but
  formalized intermediate lemmas or reductions can still be useful to a proof.

**Status: negative result (verified), not progress.** No `n > 24` with the property was found through
`10^10` in the fresh local check. Literature reports kernel-checked exclusions through `10^9` and
`10^13`, plus an uncertified computation through `10^22`. The question stays open.

## 4. Problems touched and abandoned, with reasons

### 4.1 Erdős #7 — odd covering systems ($25, plus Selfridge $2000 for an explicit example)

Question: does a *distinct* covering system of the integers exist with all moduli odd? As of
2026-11-28, erdosproblems.com had stopped displaying problem statuses and froze its problem threads on
6 October 2026; the archived #7 thread has zero proof claims. Left to Solve's live catalogue reported
`solved:false` on 2026-11-28, so the latest available evidence still treats the problem as unresolved.
The squarefree case is ruled out by Balister–Bollobás–Morris–Sahasrabudhe–Tiba; Hough–Nielsen proved
that any distinct covering has a modulus divisible by `2` or `3`. For an odd cover, older work gave
`9 | L` or `15 | L`, where `L` is the lcm of the moduli.

Recent sources report stronger restrictions, with the status of each kept distinct:

- Zenodo records 22739035 and 22747841 report successive lower bounds of at least seven and eight
distinct prime divisors of `L`: https://zenodo.org/records/22739035 and
https://zenodo.org/records/22747841
- Schroeder's Zenodo preprint claims `ω(L) ≥ 9` and `L ≥ 9,704,539,845`, and reports a Lean
formalization; the record does not include a new full kernel replay:
https://zenodo.org/records/22759614
- A companion Schroeder preprint claims no cover if every modulus has at most three distinct prime
factors. Its Theorem 1.2 is outside the paper's Lean formalization:
https://zenodo.org/records/22760638
- Dai, Li, Li, and Yi, arXiv:2611.15110v1, Theorems 1.1–1.2, claim `45 | L` and that the least
modulus is at most `9`: https://arxiv.org/abs/2611.15110. This preprint postdates the forum freeze
and is not linked in the archived #7 thread.
- A 2026 forum post describes a search-free certificate excluding `L < 11,486,475`:
https://www.erdosproblems.com/forum/thread/7#post-8507

These are cited as claims in their sources, not results independently proved in this project. The
reciprocal-density obstruction is classical: every modulus is a distinct divisor `> 1` of `L`, and
`1 ≤ Σ 1/m ≤ Σ_{d|L,d>1} 1/d = σ(L)/L - 1`, so `σ(L)/L ≥ 2`. The script confirms that the least
odd abundant `L` is `945` (`σ(945)=1920`) and enumerates candidates under the older `9 | L or 15 | L`
condition through `200,000` (391 values). Conditional on the newer preprint's `45 | L` claim, the
same density filter leaves 291 values in that range. These density filters do not test whether the
residue classes cover `Z/L`; they are not a proof of Erdős #7. **No new theorem was proved.**

### 4.2 Erdős #1052 — unitary perfect numbers ($10)

`n` is unitary perfect if `σ*(n) = 2n`; five are known, none odd, the largest
`146361946186458562560000`. Any search must handle structures at that size; I found no published
bound in this session, and no cheap exhaustive scheme that I could trust in the time available.
**Abandoned.**

### 4.3 Erdős #470 i — odd weird numbers ($10)

A counterexample hunt needs, for each abundant odd candidate, a subset of its divisors summing to the
number — exponential in `τ(n)` — plus a search over odd abundant numbers, whose density is tiny at
small heights. Not feasible here; **abandoned** without a run.

### 4.4 Erdős #128 ($250), #500 ($500), #552 ($100), #78 ($100), #165 ($250), #142 ($10000)

Ruled out on state of the art, not on effort: #128's best constant is `27/1024` against `1/50`;
#500's best bounds are `0.5615`/`<0.557789` against `5/9`; #552 needs exact Ramsey numbers;
#78 asks for a construction; #165 and #142 ask for asymptotic formulas. **Not attempted.**

## 5. Files and how to re-run

```
search.c            segmented-sieve search (C, -O2)
search.py           array-based check; tests candidate n only through N-1
verify.py           independent divisor-striding check; tests candidates through N+1
Exclusion.lean      Lean 4 core, kernel-checked exclusion 24 < n ≤ 500
odd_cover_facts.py  density facts for Erdős #7
```

`search.py` uses an array extent of `N`; unlike `verify.py`, it does not include the extra `N+1`
candidate. The reported independent Python result uses `verify.py`.

```
gcc -O2 -o search search.c -lm && ./search 10000000000     # 84 s after fresh build; prints valid n
python3 verify.py 10000000                                  # independent cross-check
~/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean Exclusion.lean
```

Machine-readable summary: `results.json`.



## 6. Current status note (2026-11-28)

The #7 thread archive was frozen on 6 October 2026 and shows zero proof claims; the live Left to Solve
catalogue reported `solved:false` on 28 November 2026. The Dai et al. arXiv preprint postdates that
freeze, so it is not linked in the archive. The literature details and evidence limits are summarized
in §4.1. Mathlib setup for compiling the exact #647 FormalConjectures target was blocked by a sandbox
write restriction; no Lean verification of the cited #7 preprint results is claimed.
