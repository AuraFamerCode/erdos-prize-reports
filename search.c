/* Segmented tau-sieve search for Erdos 647: valid n iff max_{m<n}(m+tau(m)) <= n+2. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
int main(int argc, char **argv) {
  unsigned long long N = (argc > 1) ? strtoull(argv[1], NULL, 10) : 1000000000ULL;
  const unsigned long long B = 1000000ULL;
  static uint16_t tau[1000000];
  static unsigned long long rem[1000000];
  unsigned long long lim = (unsigned long long)(sqrtl((long double)N)) + 2;
  char *comp = calloc(lim + 2, 1);
  for (unsigned long long i = 2; i * i <= lim; i++)
    if (!comp[i]) for (unsigned long long j = i * i; j <= lim; j += i) comp[j] = 1;
  unsigned long long prevmax = 0, maxtau = 0, count_beyond_24 = 0;
  for (unsigned long long lo = 1; lo <= N; lo += B) {
    unsigned long long hi = lo + B - 1; if (hi > N) hi = N;
    unsigned long long len = hi - lo + 1;
    for (unsigned long long i = 0; i < len; i++) { tau[i] = 1; rem[i] = lo + i; }
    for (unsigned long long p = 2; p <= lim; p++) {
      if (comp[p]) continue;
      unsigned long long start = ((lo + p - 1) / p) * p;
      for (unsigned long long m = start; m <= hi; m += p) {
        unsigned long long i = m - lo; unsigned e = 0;
        while (rem[i] % p == 0) { rem[i] /= p; e++; }
        tau[i] = (uint16_t)(tau[i] * (e + 1));
      }
    }
    for (unsigned long long i = 0; i < len; i++) {
      if (rem[i] > 1) tau[i] = (uint16_t)(tau[i] * 2);
      if (tau[i] > maxtau) maxtau = tau[i];
      unsigned long long m = lo + i;
      unsigned long long h = m + (unsigned long long)tau[i];
      if (h > prevmax) prevmax = h;
      unsigned long long n = m + 1;
      if (prevmax <= n + 2) {
        printf("VALID n=%llu max=%llu\n", n, prevmax);
        fflush(stdout);
        if (n > 24) count_beyond_24++;
      }
    }
  }
  printf("done: scanned m<=%llu (tested n<=%llu) | valid n>24 found: %llu | maxtau=%llu\n", N, N + 1, count_beyond_24, maxtau);
  return 0;
}
