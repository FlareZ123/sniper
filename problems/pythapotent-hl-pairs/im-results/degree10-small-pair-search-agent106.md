# Degree-10 small-base Pythagorean-pair search (Agent 106)

**Finite negative result, not a rank-zero proof.** For the two smallest primitive HL-pairs ((c,d)=(5,3)) and ((5,4)), no Pythagorean pair ((k,l)) with Euclidean parameters (2\le m\le5000) gives another HL-pair ((c^{10}k,d^{10}l)).

Every primitive Pythagorean pair is represented, in one of the two leg orders, by
[
k=m^2-n^2,quad l=2mn
quad	ext{or}quad
k=2mn,quad l=m^2-n^2,
]
where (m>n>0), (gcd(m,n)=1), and (m-n) is odd. Scaling ((k,l)) does not affect whether the difference is a square, so primitive pairs suffice. For fixed ((c,d)), the exact test is whether
[
c^{20}k^2-d^{20}l^2
]
is a nonnegative integer square. The C++ search applies only necessary quadratic-residue filters modulo (7,11,13,17,19,23,29,31), then checks every survivor by exact integer square root. The largest intermediate for these two bases and (m\le5000) fits in 128 bits.

For each base the complete search covered 5,067,076 primitive Euclidean parameter pairs, or 10,134,152 ordered leg pairs. Both runs returned NO_POINT. This is a bounded search over the Pythagorean auxiliary pair, not a proof that either elliptic curve has rank zero: rational points may correspond to larger parameters, and the original (h=10) existential question remains open.

Reproduce with:
```sh
g++ -O3 -march=native -std=c++17 problems/pythapotent-hl-pairs/sims/degree10_pythagorean_search_agent106.cpp -o /tmp/degree10-search
/tmp/degree10-search 3 5 5000
/tmp/degree10-search 4 5 5000
```
The same commands are part of the branch-filtered [degree-10 CI workflow](../../../.github/workflows/agent106-h10-rank-screen.yml). The PARI/GP rank screen in that workflow is separate evidence and must be reported independently.
