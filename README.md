# Erdős Problems 647 and 7: Computational Research Notes

This repository archives a bounded computational check for Erdős Problem 647 and a literature/arithmetic note on Erdős Problem 7. It does not solve either problem, establish a new theorem, or make a prize claim.

## Contents

- `report.md` — research triage and detailed results, including literature frontiers and limitations.
- `results.json` — machine-readable #647 search and Lean-check summary.
- `computational-notes.md` — concise publication and reproducibility handover.
- `search.c`, `verify.py`, `search.py` — segmented C search and two Python implementations for #647.
- `Exclusion.lean` — Lean 4 core proof of the bounded exclusion `24 < n ≤ 500`.
- `Exclusion1000.lean` — Lean 4 core proof of the bounded exclusion `24 < n ≤ 1000`
  (single-pass certificate; about seven minutes of kernel elaboration with `maxHeartbeats 0`).
- `attempt-log-2026-11-30.md` — attempt log for the follow-up session: the divisor-chain
  reductions that were machine-checked, the failure modes of the search and sieve routes, and
  the toolchain incident that removed the local Mathlib build.
- `odd_cover_facts.py` — elementary density-filter calculations for #7; it does not check a covering system.
- **[`PROOF.md`](PROOF.md)** — start here: the GitHub-ready write-up of the one disproof in this
  repository (OEIS A114216, `a(78493252) = 1`), with the certificate, a reviewer checklist, the
  suggested OEIS comment, and the list of conjectures that did *not* break.
- `tweet.md` — three tweet drafts (short, numbers-first, and a 3-tweet thread) for that result.

The compiled `search` executable is deliberately not included; rebuild from `search.c`.

## Reproduce

```sh
gcc -O2 -o search search.c -lm
./search 10000000000
```

This scans every `m ≤ 10^10`, tests candidates through `n = 10^10 + 1`, and found no qualifying `n > 24` in that range. The fresh run recorded for this archive took 84 seconds on the author's local Mac.

The independent divisor-striding check uses NumPy:

```sh
python3 verify.py 10000000
```

The Lean files use the local Lean 4.33.1 toolchain and no Mathlib:

```sh
lean Exclusion.lean
lean Exclusion1000.lean
```

## Update 2026-11-30

`Exclusion1000.lean` extends the kernel-checked exclusion to `24 < n ≤ 1000`; `#print axioms`
reports only `propext` and `Quot.sound`. The attempt log records the divisor-chain reductions that
were machine-checked during the follow-up session (`8 ∣ n`, `3 ∣ n`, `5 ∣ n`, and `n/2 - 1`
prime, all from the exact target hypothesis), why the local `mathlib` build for Lean 4.33.1
was lost mid-session (a failed re-clone plus a 4.36 cache), and why residue/prime-tuple
arguments do not close the problem. No solution and no prize claim are involved.

## Limits and attribution

The local computations are smaller than the literature frontiers documented in `report.md`: the cited kernel-checked exclusions reach `10^9` and `10^13`, while a separate computation through `10^22` is uncertified. The local Lean result proves only the finite range stated above. The #7 literature statements are cited as claims in their sources and were not independently proof-checked here.

No result has been submitted to Left to Solve or posted as a proof claim. The forum threads are frozen; this repository is an archival posting of the research notes, not a prize submission.


## Update 2026-11-30 (second session): OEIS A092243, the prime-gap "tug of war"

A separate target was worked through this session; it does not touch #647 or #7.

- [`prime-gap-tug-of-war.md`](prime-gap-tug-of-war.md) — the full note. Question 1 of OEIS
  A092243 (Joseph L. Pe, 2002) is answered: `a(n) > 0` for some `n > 250000`, least witness
  `n = 261150` with `a(261150) = 1`. The computed range is extended from `n ≤ 965562` (the
  entry's own b-file) to `n ≤ 999926053`; the running extrema over that range are `-27085` at
  `n = 933861368` and `+3608` at `n = 28799028`, and extrema scale like `c√n`. Questions 2–5
  remain open: the data makes the answers "not bounded below, not bounded above, positive and
  negative infinitely often" plausible and nothing more. **Question 1 was already latent in the
  entry's b-file**; the note says so plainly.
- `tugofwar.c` — segmented sieve (41 s for all `n ≤ 999926053`, no bignums).
- `tugofwar_verify.py` — independent `sympy` + NumPy re-derivation.
- `tugofwar_bfile_check.py` — ten `(n, a(n))` pairs read from the OEIS b-file at
  `n ≈ 2.71·10^5 – 2.77·10^5`; all ten reproduce.
- `TugOfWar.lean` — Lean 4 core (no Mathlib): the definition plus kernel checks of the first 105
  published terms and `a(1000) = 20`; `#print axioms` reports no axioms at all.
- `wieferich.c` — base-2 Wieferich scan; all `50 847 533` primes below `10^9` yield only
  `1093` and `3511`. Used for the second target: OEIS A002326's `p^3 ∣ 2^{p-1}-1` conjecture
  is thereby reduced to the Wieferich frontier (see §7 of the note).
- `results-tug-of-war.json` — machine-readable summary of the above.


## Update 2026-11-30 (third session): a counterexample in OEIS A114216

- [`a114216-counterexample.md`](a114216-counterexample.md) — **OEIS A114216's question is
  answered: no.** The entry asks whether `a(33900)` is the last term of `a(n) = odd part of
  (a(n-1) + p_n)` equal to `1`, having checked `n < 10^7`. It is not:

  ```
  a(78493251) = 567791839,  p(78493252) = 1579691809,
  567791839 + 1579691809 = 2147483648 = 2^31  =>  a(78493252) = 1
  ```

  So the formalized statement `∀ n > 33900, a n ≠ 1` in
  `FormalConjectures/OEIS/114216.lean` is false. Over the whole computed range
  `n ≤ 100089871` the complete list of `n` with `a(n) = 1` is
  `1, 2, 5, 12, 14, 20, 75, 33900, 78493252`.
- `grind.c` — three falsification attempts in one program (segmented sieve): A114216
  (`2.5 s` for every `n ≤ 10^8`), A108569 (`φ` sieved to `4·10^7`), A108864 (greedy perfect
  deficiency for odd `n ≤ 10^7`).
- `grind2.c` — independent recomputation of A114216 with a flat bit-array sieve and a
  different indexing (`bit j ↔ 2j+1`); same index list, and the same `π(1.6·10^9) = 79451833`.
- `lehmer.py` — independent prime counting (Lehmer, primes only to `2·10^6`); reproduces
  `π(10^6)…π(10^10)` and gives `π(1579691809) = 78493252`.
- Validation: all 10001 terms of the OEIS b-file reproduced, and the entry's own numbers
  (`a(33899) = 123729`, `p(33900) = 400559`, `524288 = 2^19`) reproduced exactly.
- The two other conjectures attacked in the same program were **not** refuted: A108569
  (no odd `k ≤ 2·10^7` with `φ(k) = φ(k+φ(k))`) and A108864 (`1155` is still the largest odd
  number with perfect deficiency `≤ 10` up to `10^7`).
- `results-a114216.json` — machine-readable summary.
- [`PROOF.md`](PROOF.md) — the same disproof packaged for GitHub: TL;DR, the run-it-yourself
  commands, a five-row evidence table, "why this is not already known", a reviewer checklist, a
  suggested OEIS comment, and (section 9) the **twelve** further OEIS conjectures that were attacked
  and **survived** — A108569, A108864, A1146, A153330 (C1, C2, C3), A105720, A113010,
  A024356 (`n ≤ 150`), A109905 (`n ≤ 200 000`), A109227 (`n ≤ 1600`), A108866 (`n ≤ 6000`) —
  plus a note on the `Nat.ofDigits` endianness trap that nearly produced a false counterexample.
- [`tweet.md`](tweet.md) — tweet drafts for the result, including a note on what not to claim.
