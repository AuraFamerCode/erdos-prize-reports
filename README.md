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

**The OEIS work has moved.** The disproof of the OEIS A114216 question, the A092243 note, the
A002326 reduction and the eleven failed refutations now live in their own repository,
[`AuraFamerCode/oeis-open-problems`](https://github.com/AuraFamerCode/oeis-open-problems) — start
with its [PROOF.md](https://github.com/AuraFamerCode/oeis-open-problems/blob/main/PROOF.md).
Nothing of that work is left here.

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

## Related

- [`AuraFamerCode/oeis-open-problems`](https://github.com/AuraFamerCode/oeis-open-problems) — the
  OEIS work: the A114216 counterexample (`a(78493252) = 1`), the A092243 answer, the A002326
  reduction, and eleven conjectures that were attacked and did not break.
