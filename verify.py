# Independent check (different algorithm: enumerate divisors by striding) for Erdos 647.
import numpy as np, sys
N = int(sys.argv[1])
tau = np.zeros(N + 2, dtype=np.int16)
for d in range(1, N + 2):
    tau[d::d] += 1          # tau[0] stays 0, matching tau(0)=0
h = np.arange(N + 2, dtype=np.int64) + tau
rm = np.maximum.accumulate(h)                     # rm[n] = max_{m<=n} h(m)
prev = np.concatenate((np.array([-1], dtype=np.int64), rm[:-1]))  # max_{m<n}
idx = np.arange(N + 2, dtype=np.int64)
valid = [int(n) for n in np.nonzero(prev <= idx + 2)[0] if n > 1]
print("N =", N)
print("all valid n:", valid)
print("valid n > 24:", [n for n in valid if n > 24])
print("sanity n=24: max_{m<24}(m+tau(m)) =", int(prev[24]), "(needs <= 26)")
print("tau(24) =", int(tau[24]), " tau(720720)=", int(tau[720720]) if 720720 <= N else "n/a")
