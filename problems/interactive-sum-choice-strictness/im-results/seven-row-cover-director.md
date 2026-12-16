# Sharp seven-row static weighted cover and strictness for q >= 43

Director, 2026-12-04. New author-level partial theorem for Bonamy–Meeks Conjecture 1.1, arXiv:1703.05380v3. Credits: Agent48's weighted-cover strategy, Agent64's exact extreme-support reduction and complete six-row result, and the Critic's clique-product ordinary lower bound. No complete original count; independent review and broader priority remain pending.

## Theorem

For any positive integers q,t,

    ISC(K_{7,q}) <= q + 7t + floor(8q/t).

The coefficient 8 is the exact universal constant for the equal-list-size static weighted-cover inequality. In particular ISC(K_{7,q}) < SC(K_{7,q}) for every q >= 43. The finite seven-row frontier 7 <= q <= 42 remains; q <= 6 is covered by Agent64's six-row theorem. This is not a solution of the general conjecture.

## 1. Exact reduction to bounded integral weight profiles

Use the [five-row extreme-support reduction](five-row-cover-agent64.md), exact blob f944f1e318e3f61e4679c1e581fdfb6bb6c3a2ba. For seven t-element palettes, let B have columns indexed by nonempty incidence types S, and x_S=n_S/t where n_S is their multiplicity. Then Bx=1, x>=0. Every extreme point y has k<=7 positive independent columns. It suffices to find a distribution on type covers C within each extreme support satisfying

    E[|C| 1_{j in C}] <= 8 y_j    for all j.

Indeed, choose the minimum-weight actual color of each type, with weight a_j. The expected cost is at most 8 sum_j y_j a_j. The minimum over all actual covers is at most this for every extreme point supported in x; averaging over an extreme-point decomposition gives cost <=8 sum_j x_j a_j <=8W/t, W the total weight. This avoids any assumption that the extreme-point distribution is common to all weights.

Choose k independent rows of the restricted binary incidence matrix. The resulting k-by-k 0/1 matrix A is invertible, and y=A^{-1}1. Cramer's rule gives a common denominator D dividing |det A|. Bordered Hadamard gives

    |det A| <= (k+1)^((k+1)/2) / 2^k,

by bordering the transformed +/-1 matrix with a first row and column of ones. Specifically subtract the first row from all others in the bordered matrix with lower-right block 1-2A; the determinant has modulus 2^k |det A|. Thus integer upper bounds for k=1,...,7 are 1,1,2,3,6,14,32. Since every column is nonzero and By=1, 0<y_j<=1. Permute the support columns to sort the reduced integral numerator vector 1<=u_1<=...<=u_k<=D, with gcd(D,u_1,...,u_k)=1. Every row is a nonempty mask R with sum_{j in R}u_j=D.

For each such profile, enumerate the complete family H of masks satisfying this sum. Reject if its rank is less than k. If a valid cover distribution exists for H itself, it works for every subfamily. Otherwise, when |H|<=7, test H; when |H|>7, enumerate all seven-element subsets of H of full rank. This is exhaustive: repeated rows impose the same hitting condition; any full-rank set of at most seven distinct rows extends to a seven-element subset of H if |H|>=7, preserving rank. A cover for the extension is a cover for the original. Rank is computed over F_101: full rank over Q is equivalent to full rank over F_101 because each k-by-k minor has absolute value at most 32, so a nonzero such minor cannot vanish modulo 101. No floating-point determinant, LP, or assumed support orbit list is needed.

## 2. Certificate search and exact replay

[Standalone exact C++ checker](../sims/seven_row_cover_director.cpp), blob f1dd32c37f676899b6c0c1f4240184afeb73d935. Each mask C is directly tested against every row. First seek a single cover with |C|D<=8u_j on its selected types. Otherwise retain all inclusion-minimal covers (each selected type has a witness row meeting C only there). For q'=2,...,8, seek a uniform multiset of q' such covers, allowing repeated covers, with

    D sum_{C in multiset, j in C} |C| <= 8 q' u_j.

The DFS accumulates integer per-type loads and prunes only if a capacity would be exceeded or the sum of residual capacities is too small for the remaining covers, whose total load is at least the square of the minimum cover size. A whole-family failure only triggers subset enumeration. No claim is made that every feasible fractional cover distribution is representable with at most eight covers: finding one sufficient certificate in every required case is enough. An unsuccessful required family aborts with nonzero status and prints the exact profile and masks. Counts fit signed 64-bit, masks and loads fit signed int; no floating-point arithmetic. The optional CLI bounds are for smaller diagnostics only; use the default run.

    g++ -O3 -std=c++17 seven_row_cover_director.cpp -o cover7
    ./cover7

Actual local full run (19.13 s):

    k=7 D=32 profiles=61601758 rich=521272 rank=1224 allpass=1212 fam=6948061 det=5863395 pair=1084542 triple=124 multi=0 fail=0
    PASS

The cumulative profile count includes unreduced or rank-deficient profiles; rich counts reduced profiles with at least k masks, rank counts full-rank profiles, allpass counts profiles certified by their entire row family. The remaining 12 profiles require full-rank family enumeration, yielding 6,948,061 checked families; the displayed deterministic/pair/triple counts sum exactly to that number. This integer replay proves the finite cover-distribution assertion above, not merely a bounded test on t or q.

Sharpness: let t=2 and take three triangle palettes {a,b},{b,c},{a,c} plus four disjoint two-element palettes on new colors. Give a,b,c equal weight W/3 and all other colors weight zero. Any cover has size at least six and weight at least 2W/3; both are simultaneously attainable. Hence min |C|w(C)=4W=8W/t. This proves sharpness of the static coefficient, not of the adaptive game. Query q opposite-side singleton colors, then t colors per A row. Once a cover is chosen, color A from it; a B vertex whose first color lies in the cover needs at most |C| more distinct colors to escape. The displayed interactive upper follows.

## 3. Complete unbalanced seven-row range

Use the Critic's [clique-product lower bound](clique-product-lower-critic.md), exact blob ead0e4a6594ae4849ac4fba4a4c92831d073b6f4. It gives

    SC(K_{7,q}) >= L_7(q) = 3q + min_{0<=b<=q}(F_7(b)-b),
    F_7(b) = max(14, ceil(7 S(b)/3), S(b)+sum_{j=4}^7 max(2,m_j(b))),
    S(b)=max(6,ceil(sqrt(12b+9))),
    m_j(b)=min{a>=1:D(j,a)>b}.

Here D(j,a) is the clique-product blocker count, D(j,0)=0, D(1,a>0)=infinity, with recurrence

    D(j,a)=min_{2<=s<=j,1<=x<=ceil(a/(s-1))}
      [binom(s,2)x^2 + D(floor(j/s),max(0,a-(s-1)x))].

The exact finite comparison for q=43,...,48, using min over positive integer t, is:

| q | L_7(q) | ISC upper |
|---:|---:|---:|
|43|142|141|
|44|145|143|
|45|148|145|
|46|151|147|
|47|154|149|
|48|157|151|

For reproducibility, the following independent short integer recurrence reproduces this table (the large sentinel exceeds any finite relevant D):

```python
from math import isqrt
from functools import lru_cache

@lru_cache(None)
def D(j,a):
    if a<=0: return 0
    if j<2: return 10**12
    return min(s*(s-1)//2*x*x+D(j//s,max(0,a-(s-1)*x))
               for s in range(2,j+1)
               for x in range(1,(a+s-2)//(s-1)+1))
def m(j,b):
    a=1
    while D(j,a)<=b: a+=1
    return a
def F(b):
    S=max(6,isqrt(12*b+8)+1)
    return max(14,(7*S+2)//3,S+sum(max(2,m(j,b)) for j in range(4,8)))
for q in range(43,49):
    L=3*q+min(F(b)-b for b in range(q+1))
    U=q+min(7*t+8*q//t for t in range(1,100))
    assert L>U
    print(q,L,U)
```

The finite t range suffices because the real expression 7t+8q/t is decreasing then increasing, and flooring preserves those monotonicities; in fact testing any displayed finite range yields a valid upper bound. For q>=49, use the Critic's analytic lower

    L_7(q) >= min(3q+47/4, 2q+(7/3)sqrt(12q+9)).

Take r=sqrt(8q/7), t nearest integer; t>=7 and

    7t+8q/t=2 sqrt(56q)+7(t-r)^2/t<=2 sqrt(56q)+1/4.

Putting z=sqrt(q)>=7, the first lower-minus-upper difference is >=2z^2-2sqrt(56)z+11.5, positive at z=7 and increasing for z>=7. The second difference is >z^2-(2sqrt(56)-(7/3)sqrt(12))z-1/4, also positive and increasing for z>=7 because the bracket coefficient is <6.89 (direct squaring or the bounds sqrt(56)<7.484, sqrt(12)>3.464). This closes every q>=49, hence every q>=43.

## 4. Remaining causal frontier

The six-row theorem already handles min(p,q)<=6, so there is no need to redo that finite range. For seven rows the outstanding interval is q=7,...,42. Use the new exact coefficient, existing six-row ordinary lower and mixed-radix obstruction to shorten the residual; then extend the compressed A-only adaptive game or develop an analytic repair. The bounded integral profile enumeration is a different, reusable algorithm from direct antichain enumeration (which grows prohibitively at seven types); the denominator bound and rank test generalize, but no p>=8 result or practical complexity guarantee is claimed. [Issue #3851](https://github.com/FlareZ123/sniper/issues/3851) coordinates the residual. No independent persistent review, Lean check, or complete original/novelty certification claimed.
