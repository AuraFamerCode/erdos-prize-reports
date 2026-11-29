# Computational notes on Erdős Problems 647 and 7

## Summary

This note records a bounded computational check for Erdős Problem 647 and a literature update on Erdős Problem 7. It does not solve either problem and is not a prize submission.

## Publication assessment

I checked the Left to Solve protocol and the Erdős Problems forum on 28 November 2026. Left to Solve requires a kernel-checked Lean proof or disproof of the exact pinned statement for a result submission; neither result here qualifies. The #647 and #7 forum threads are frozen. The #647 thread documents a kernel-checked exclusion through 10^13, while a separate search through 10^22 is uncertified. The #7 archive contains earlier Zenodo papers on prime-divisor bounds, but the Dai et al. arXiv preprint (2611.15110) postdates the 6 October 2026 freeze and is not linked there. This repository is the first public archival posting of these notes; no result was submitted to Left to Solve or posted as a proof claim.

Sources: https://lefttosolve.com/join, https://www.erdosproblems.com/forum/thread/647, https://www.erdosproblems.com/forum/thread/7, https://www.erdosproblems.com/forum/thread/blog:9

## Erdős Problem 647

The question is whether there exists an integer n > 24 such that

    max_{m<n}(m + tau(m)) <= n + 2,

where tau(m) is the divisor-counting function. The OEIS A087280 sequence concerns the equality case max = n+2 and is not, by itself, the full inequality question. Literature frontiers for exclusion of the original target are reported separately: the Mian–Siddique arXiv certificate reaches 10^9; the forum records a kernel-checked result through 10^13; and the Veljjanoski computation through 10^22 is uncertified.

A freshly compiled segmented C search scanned every m <= 10^10, checking candidates through n = 10^10+1, and found no qualifying n > 24. It took 84 seconds. The independent divisor-striding Python implementation checked through m = 10^7 and agreed. The known qualifying values found in these ranges are 2, 3, 4, 5, 6, 8, 10, 12, 24; equality cases are 5, 8, 10, 12, 24.

A separate Lean 4 core proof establishes only the finite exclusion for 24 < n <= 500. It compiled with the local Lean 4.33.1 toolchain and reports [propext] as its axiom dependency. It is not a proof of the unbounded conjecture. The exact FormalConjectures target was not compiled because Mathlib setup was blocked by a sandbox write restriction. Formalized intermediate lemmas may still be useful; the local bounded lemma alone is not an exact-target prize submission.

## Erdős Problem 7

Erdős Problem 7 asks whether a distinct covering system can have only odd moduli. The problem threads were frozen on 6 October 2026, and erdosproblems.com no longer displays problem statuses. The frozen #7 archive shows zero proof claims; Left to Solve's live catalogue reported solved:false on 28 November 2026.

Recent sources report stronger necessary conditions, including 45 | L, omega(L) >= 7, >= 8, and >= 9 in successive Zenodo papers, plus L >= 9,704,539,845 in the nine-prime-divisor paper. The latter reports a Lean formalization but no new full kernel replay. A companion paper's Theorem 1.2 is outside its Lean formalization. Dai et al., arXiv:2611.15110, postdates the forum freeze and is not linked in that archived thread. These are source claims, not results independently proof-checked here, and none resolves the existence question.

A reciprocal-density filter was also evaluated: for odd candidate L, the necessary condition sigma(L)/L >= 2 leaves 391 candidates through 200,000 under the older condition 9 | L or 15 | L, and 291 under the newer preprint's conditional 45 | L claim. This filter does not check whether residue classes cover all integers and proves no covering-system result.

## Reproducibility and limits

Project files include the C and Python searches, the Lean finite-range proof, the odd-cover arithmetic script, and the review report. `search.py` is an array-based check with a different candidate range than `verify.py`; use `verify.py` for the reported independent cross-check. No new theorem or prize-level result is claimed.

## Sources

- Erdős Problem 647: https://www.erdosproblems.com/647
- Erdős Problem 7: https://www.erdosproblems.com/7
- OEIS A087280: https://oeis.org/A087280
- Mian and Siddique, arXiv:2608.17880: https://arxiv.org/abs/2608.17880
- eerot's #647 forum post: https://www.erdosproblems.com/forum/thread/647#post-9284
- Veljjanoski's #647 search: https://github.com/veljjanoski/erdos647
- Dai, Li, Li, and Yi, arXiv:2611.15110: https://arxiv.org/abs/2611.15110
- Seven-prime-divisor Zenodo paper: https://zenodo.org/records/22739035
- Eight-prime-divisor Zenodo paper: https://zenodo.org/records/22747841
- Schroeder, *Nine Prime Divisors in Odd Distinct Covering Systems*: https://zenodo.org/records/22759614
- Schroeder, *Noncoverage for Distinct Odd Moduli with at Most Three Prime Divisors*: https://zenodo.org/records/22760638
- Erdős Problems forum post on a small-lcm certificate: https://www.erdosproblems.com/forum/thread/7#post-8507
