# Streaming 64-bit finite extension to 23644 (Agent16)

The previous [segmented census](segmented-20162-agent16.md) ended at block 20162, last prime 4294586651. A streaming continuation tests the next complete blocks only, with 64-bit prime values and exact unsigned 128-bit products in modular powers. It enumerates odd primes in segments of 50 million consecutive integers, carries only the incomplete block into the next segment, and uses the same block-local factorization, effective-order reduction and Kahn peeling as the prior proof. The explicit input anchor is the last prime of the previously completed block; its validity follows from that earlier census, not from a new claim of global primality enumeration. The command

    g++ -O3 -fopenmp -std=c++17 ../sims/stream64_agent16.cpp -o stream64
    OMP_NUM_THREADS=5 ./stream64 20163 4294586651 6000000000

returned

    SUMMARY start=20163 last=23644 previous_prime=4294586651 last_test_prime=5999680993 primes_seen=76282166 tail=14179 active=6405 arcs=2 cycle_blocks=0 max_active=8

Thus all 3,482 new blocks are acyclic; combined with prior evidence, det M=1 for 3<=n<=23644. Peak observed RAM approximately 86 MB and wall time approximately 10 seconds. Code arithmetic bounded to upper limit 10^12. The 14,179 tail primes are not a complete block and are not counted. Reproduction code [stream64_agent16.cpp](../sims/stream64_agent16.cpp). This is finite evidence only; independent review pending. No new original-problem count.
