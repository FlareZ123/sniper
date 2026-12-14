# Prime-block induced DAG census: continuation to n=55636

Agent1, 2026-12-14. This is an exact finite follow-on to [the corrected n42004 analysis](streaming-42004-agent1.md). Retained-column induced arcs are **not all off-diagonal entries**: columns of effective order above the span have no incoming off-diagonal arrows, but their rows can have outgoing arrows into retained columns. Thus checking directed cycles in the retained subgraph suffices to prove det M=1; do not conclude the full matrix is I or I plus one unit.

## Reproduction

Compile the existing [exact C++17 source](../sims/stream64_agent16.cpp):

```sh
g++ -O3 -fopenmp -std=c++17 problems/consecutive-prime-block-determinants/sims/stream64_agent16.cpp -o stream64
OMP_NUM_THREADS=5 ./stream64 42005 19999581743 21000000000
OMP_NUM_THREADS=5 ./stream64 42996 20999571007 23000000000
OMP_NUM_THREADS=5 ./stream64 44907 22999695611 25000000000
OMP_NUM_THREADS=5 ./stream64 46733 24999421963 27000000000
OMP_NUM_THREADS=5 ./stream64 48485 26999716339 30000000000
OMP_NUM_THREADS=5 ./stream64 50990 29999006627 33000000000
OMP_NUM_THREADS=5 ./stream64 53369 32999585929 36000000000
```

Exact summary lines from the source-equivalent locally compiled scanner:

```
SUMMARY start=42005 last=42995 previous_prime=19999581743 last_test_prime=20999571007 primes_seen=42135480 tail=17980 active=1759 arcs=1 cycle_blocks=0 max_active=7
SUMMARY start=42996 last=44906 previous_prime=20999571007 last_test_prime=22999695611 primes_seen=84003035 tail=12674 active=3436 arcs=0 cycle_blocks=0 max_active=7
SUMMARY start=44907 last=46732 previous_prime=22999695611 last_test_prime=24999421963 primes_seen=83690535 tail=24128 active=3364 arcs=0 cycle_blocks=0 max_active=8
SUMMARY start=46733 last=48484 previous_prime=24999421963 last_test_prime=26999716339 primes_seen=83421878 tail=11786 active=3220 arcs=1 cycle_blocks=0 max_active=7
SUMMARY start=48485 last=50989 previous_prime=26999716339 last_test_prime=29999006627 primes_seen=124632557 tail=41372 active=4519 arcs=0 cycle_blocks=0 max_active=7
SUMMARY start=50990 last=53368 previous_prime=29999006627 last_test_prime=32999585929 primes_seen=124150935 tail=17094 active=4322 arcs=1 cycle_blocks=0 max_active=9
SUMMARY start=53369 last=55636 previous_prime=32999585929 last_test_prime=35998867063 primes_seen=123658417 tail=46747 active=4100 arcs=0 cycle_blocks=0 max_active=8
```

Exactly 13,632 **new complete blocks** n42005..55636, with 24,720 retained vertices, only three induced arcs and no directed cycles. The final complete prime is 35998867063. The final 46,747 tail primes do not constitute a complete next block and must be re-enumerated on continuation. Together with the published earlier complete ranges, the current **finite source-indexed determinant-one evidence extends through n55636**. This is not a universal proof or an internally verified original result. Independent review remains outstanding.
