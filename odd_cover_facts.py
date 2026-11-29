# Facts for Erdos 7 (odd covering systems): necessary density condition.
# If all moduli are odd and distinct with lcm L, then 1 <= sum 1/m over the moduli,
# and every m is an odd divisor of L, m>1, so sigma(L)/L - 1 >= 1, i.e. sigma(L)/L >= 2.
N = 200000
sig = [0]*(N+1)
for d in range(1, N+1):
    for k in range(d, N+1, d):
        sig[k] += d
least = min(n for n in range(1, N+1, 2) if sig[n] >= 2*n)
print("least odd n with sigma(n)/n >= 2 :", least, " sigma/n =", sig[least]/least)
print("  sum_{d|n, d>1} 1/d =", sig[least]/least - 1)
cands = [n for n in range(3, N+1, 2) if sig[n] >= 2*n and (n % 9 == 0 or n % 15 == 0)]
print("odd L <= %d with sigma(L)/L>=2 and (9|L or 15|L) : %d values" % (N, len(cands)))
print("first 12:", cands[:12])
under10k = [n for n in cands if n <= 10000]
print("of which <= 10^4 :", under10k)

# Exploratory refinement conditional on Dai-Li-Li-Yi, arXiv:2611.15110:
# their preprint claims every odd distinct covering has 45 | L.
cands45 = [n for n in range(3, N+1, 2) if sig[n] >= 2*n and n % 45 == 0]
print("odd L <= %d with sigma(L)/L>=2 and 45|L : %d values" % (N, len(cands45)))
print("first 12 under the 45-divisibility claim:", cands45[:12])
