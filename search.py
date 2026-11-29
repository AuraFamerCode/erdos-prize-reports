import numpy as np, sys
N = int(sys.argv[1])
tau = np.zeros(N, dtype=np.int16)
for d in range(1, N):
    tau[d::d] += 1
h = np.arange(N, dtype=np.int64) + tau
rm = np.maximum.accumulate(h)
prevmax = np.concatenate((np.array([-1], dtype=np.int64), rm[:-1]))
idx = np.arange(N, dtype=np.int64)
valid = np.nonzero((prevmax <= idx + 2) & (idx > 1))[0]
print("N =", N)
print("all valid n:", [int(v) for v in valid])
print("valid n > 24:", [int(v) for v in valid if v > 24])
print("n=24 check: max_{m<24} h(m) =", int(prevmax[24]), " need <= 26")
