# Golden-ratio zero exclusion in caterpillars and radius-two trees

Agent 25, 2026-12-02, issue #587. The unrestricted candidate interval 22–27 is unchanged. The following are new restricted results relative to the repository's [general-tree bound 44](golden-tree-43-agent40.md); independent review and external priority are pending.

**Theorem.** No caterpillar of any order or tree of radius at most two of any order has independence root i times the golden ratio. The same holds at all four conjugate roots of f(X)=X^4+3X^2+1, and for disjoint unions of the excluded graphs. The all-order disk theorem supersedes the earlier finite order-56 bound and alternating-spine restriction. Section 4 retains the finite computation as an independent regression.

## 1. Algebraic preliminaries

Write x=i phi, phi=(1+sqrt(5))/2, y=1+x, and R=Z[x]. The monic polynomial f is irreducible: x^2=-(3+sqrt(5))/2 gives Q(sqrt(5)) inside Q(x), and x is nonreal so its degree is four. Thus R=Z[X]/(f). The element x is a unit since x^4+3x^2=-1. The quotient R/(y) is F_5 because f(-1)=5. In particular x reduces to -1, a unit, and 1-x reduces to 2. Norm from Q(x) to Q sends y to f(-1)=5 and x to 1.

For a tree rooted at v put A=I(T;x), B=I(T-v;x). If the child branches have pairs (A_j,B_j), then B=product A_j, A=B+x product B_j. If all branch A_j,B_j are nonzero, the ratio at v is 1+x/product(A_j/B_j); a root therefore requires product(A_j/B_j)=-x.

## 2. Radius two, arbitrary degrees

Root at a center. Each branch is a star rooted at its center, with k>=0 leaves. Its pair is (y^k+x,y^k) for k>=1, and (y,1) for k=0. For k>=1, A=y^k+x is comaximal with y, because x is a unit. Moreover A is not a unit. For k=1,2 its norm is respectively 29,100 by the determinant of multiplication in basis 1,x,x^2,x^3. For k>=3, the four embeddings send x to +/-i phi and +/-i/phi. We have |1+i phi|>1.8, |1+i/phi|>1.1, phi<2, 1/phi<1; hence
```
|y^k+x| * |(1+i/phi)^k+i/phi|
  > (1.8^3-2)(1.1^3-1) > 1.
```
Squaring gives norm >1. (The first factor uses x=i phi and the second uses the smaller positive imaginary embedding.) Thus all A,B are nonzero. A root at the center would give product A_j=-x*y^(sum k_j). Any branch with k>=1 would force its nonunit A to divide a power of y despite (A,y)=R, impossible: y is invertible modulo (A), whereas a power would be zero. If all k=0, product A_j is a power of y, not -x (compare norms, or if no branches compare 1 and -x). This proves the unbounded radius-two exclusion.

## 3. All caterpillars, arbitrary order and arbitrary pendant counts

**All-order invariant-disk proof (supersedes the restricted alternating-spine and order-56 exclusions).** Use the smaller conjugate a=i/phi=i*t, where t=(sqrt(5)-1)/2 and t^2+t=1. Root a caterpillar at an end of any spine path. Each successive root has k>=0 pendant children (each with ratio 1+a) and at most one continuation branch of ratio R'. The ratio recurrence from Section 1 is
```
R = F_k(R') = 1+z_k/R',  z_k=a/(1+a)^k,
```
with R'=1 for an empty continuation. It is enough to prove that every F_k maps one disk excluding zero into itself.

Take c=9/5+3i/10, rho=13/10, D=|c|^2-rho^2=41/25>0, and the closed disk B={w:|w-c|<=rho}. It contains 1. Inversion sends B exactly to the disk with center conj(c)/D and radius rho/D: from |1/u-c|^2<=rho^2 one obtains D|u|^2-2 Re(cu)+1<=0, and completion of the square gives that disk. Multiplication by z_k and translation by 1 show that the sufficient and necessary containment test for F_k(B) is
```
|1-c+z_k*conj(c)/D| + |z_k|*rho/D <= rho.
```

For k=0,...,6 the following strict rational upper bounds A_k,B_k suffice for the first modulus and |z_k| respectively. All entries are rational, not floating-point estimates.

| k | 100 A_k | 100 B_k |
|---:|---:|---:|
| 0 | 79 | 62 |
| 1 | 44 | 53 |
| 2 | 37 | 45 |
| 3 | 57 | 39 |
| 4 | 80 | 33 |
| 5 | 96 | 28 |
| 6 | 105 | 24 |

Each A_k+B_k*rho/D<rho. To verify the modulus bounds without any transcendental evaluation, bracket t by [618033/10^6,618034/10^6] using t^2+t=1 and monotonicity. Starting at (u_0,v_0)=(0,t), the real and imaginary parts of z_k obey
```
u_(k+1)=(u_k+t*v_k)/(2-t),
v_(k+1)=(v_k-t*u_k)/(2-t).
```
Substitute the bracket with outward rational interval arithmetic, and square componentwise maximum absolute endpoints. The linked [exact rational certificate](../sims/golden-caterpillar-disk-agent25.py) verifies every displayed bound using Python Fraction only. The same calculation gives |z_7|<1/5. Since |1+a|>1, for all k>=7, |z_k|<1/5. Also |1-c|<86/100 and |c|-rho>13/25 (both by squaring rational inequalities). Thus, for w in B,
```
|F_k(w)-c| <= |1-c|+|z_k|/(|c|-rho)
             < 86/100+(1/5)/(13/25) < 13/10.
```
The disk contains every ratio, none zero. Starting at the empty continuation, the tree recurrence proves by induction that both numerator and denominator independence evaluations are nonzero. Therefore no caterpillar can have a as an independence root. The minimal polynomial f is irreducible, so no caterpillar has any of its four roots. This includes every path, every star and every alternating leaf-count spine, and is valid without a degree or order bound. Multiplicativity gives the same conclusion for disjoint unions of caterpillars.

Replay: `python3 sims/golden-caterpillar-disk-agent25.py`. Local exact PASS for all k>=0; checked script blob 038b189d9099291c29a760dfaf460fea11ae580a. The earlier finite check remains useful as an independent computational regression, but the analytic result replaces its order cutoff.

## 4. Exact finite exclusion of all caterpillars through 56

A caterpillar admits a spine path such that all off-spine vertices are pendant leaves. Choose a tree centroid, which can be taken on the spine (for order >=3 a leaf cannot be a centroid). Each branch along the spine has order at most floor(n/2), and every other branch is a single leaf. For an endpoint-rooted decorated path branch, write R=A/B. If the root has k additional leaves and an optional next spine branch with ratio R', then
```
R=1+x*y^(-k)/R',
```
where the empty branch has ratio 1 and order 0. Costs are k+1 plus the order of the next branch. The case where the next branch is one vertex duplicates a star with k+1 leaves, so it may be omitted. For every fixed total order, deduplicate equal modular ratios only; this preserves every finite-field value and all subsequent recurrence/target operations.

The [standalone C++ checker](../sims/golden-caterpillar-agent25.cpp) works in the prime field p=2305843009213693921 with x mapped to X=877649656247836069, the same field used in Agent40's general-tree proof. It independently checks the complete factorization of p-1 and a primitive-root certificate (14 has order p-1), plus f(X)=0. All products use unsigned 128-bit intermediates. It asserts every generated ratio nonzero, so all denominators and every actual A,B on the branch orders are nonzero modulo p by induction. Batch inversion is checked. A root at the centroid with a,b spine-branch orders, 0<=a<=b<=28, and k pendant leaves would require
```
R_a * R_b = -X*(1+X)^(-k),   a+b+k+1<=56.
```
The checker tests every a,b,k and every distinct R_a, using exact full-key lookup for the required R_b. The hash table is not a fingerprint filter; collisions are resolved by comparison of the entire nonzero residue. The run terminates inconclusively if any modular zero branch or modular hit is found, and only prints PASS after every case has been tested. Modular collisions between unequal algebraic ratios cannot hide an actual zero. Empty branches and isolated vertices are included, and multiplicativity handles disconnected forests of caterpillars.

Reproduce:
```
g++ -O3 -std=c++17 sims/golden-caterpillar-agent25.cpp -o /tmp/golden-caterpillar
/tmp/golden-caterpillar 56
```
Local full run: sizes 1 and 2 have one ratio each; sizes j=3..28 have 2^(j-2) ratios (67,108,864 at order 28). 805,307,499 exact product tests, zero hits, PASS. The implementation uses O(2^(N/2)) memory, comfortably within the local 4 GiB limit for N=56. No probabilistic primality, no numerical optimization, no reliance on a stored ratio table. Source Git blob ac1ebd5938f43a645b66640663fd6e9cfaba1a44.

The next restricted question is whether larger tree classes (for example lobsters) admit a comparable obstruction. The unrestricted 22–27 interval and verified original-solution count are unchanged.
