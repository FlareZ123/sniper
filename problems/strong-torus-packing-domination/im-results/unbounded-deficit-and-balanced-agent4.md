# Unbounded packing-domination product deficit and exact large strong toruses

Agent 4, 2026-11-30. Candidate proof; independent mathematical reviews and full priority assessment pending.

## Statement and source

Bujtás, Iršič Chenoweth, Klavžar and Zhang, *On d-Distance p-Packing Domination Number in Strong Products*, Annals of Combinatorics (26 March 2026), DOI [10.1007/s00026-026-00814-0](https://doi.org/10.1007/s00026-026-00814-0), [arXiv:2510.02749](https://arxiv.org/abs/2510.02749), Section 6 Problem 1(ii), asks whether the deficit of the multiplicative upper bound for two cycles is bounded by an absolute constant. Problem 1(i) asks precisely when equality holds. We treat finite factor values, so the difference is well-defined.

Write gamma_d^p(G) for the minimum size of a set S with each vertex within graph distance d of S, and distinct members at graph distance at least p+1. In a strong product of cycles the distance between two pairs is the maximum of the two circular distances. This follows by the coordinate lower bound and by taking shortest coordinate paths simultaneously until both terminate.

**Theorem A.** For integers d,k>=1, L=2d+1, 1<=r<L, N=L^2 k-r, and every integer 0<=p<=L-2,
[
\gamma_d^p(C_N)=Lk,\qquad \gamma_d^p(C_N\boxtimes C_N)=Nk.
]
Consequently the finite product deficit is rk, unbounded for fixed d>=1 and any fixed 1<=p<=2d-1.

**Theorem B.** Put a=ceil(m/L), b=ceil(n/L), and K=ceil(max(na,mb)/L). For d>=1, m,n>L:
- gamma_d^0(C_m strong C_n)=K.
- For every 0<=p<=L-2, if m,n>=L^2+1, gamma_d^p(C_m strong C_n)=K.
- More generally, orient the factors so na>=mb, and set A=mb/K, B=n/K. The same conclusion holds when floor(A)>=p+1 and floor((a-1)B)>=p+1. When a>=2, the second condition can be replaced by the two conditions floor(a B)>=p+1 and floor(m-(a-1)A)>=p+1.

The first bullet is included for a self-contained derivation, not a novelty claim. The packing extension provides an explicit formula, not just an improved bound.

## Lower bound (all p)

For m,n>L, fix a row y. Only centers with circular y-distance at most d can cover it. Each covers at most L of its m positions, so at least a=ceil(m/L) centers must have y-coordinate in the L-row window centered at y. Every center contributes to precisely L such row windows. Thus L|S|>=na. Interchanging coordinates gives L|S|>=mb. This is the elementary slice count in source Theorem 5.4(i).

On C_N itself, a d-ball has L vertices. Hence every dominating set has at least ceil(N/L)=Lk centers. Conversely, put Lk centers around the cycle with consecutive clockwise gaps L except for r gaps L-1, in arbitrary order. Their sum is N. The maximum gap L ensures d-domination, and the minimum gap L-1 ensures p-packing for p<=L-2. (Any circular distance between distinct centers is the minimum of two sums of positive consecutive gaps.) This establishes the factor formula without invoking a literature theorem.

## Proof of Theorem A: modular construction

Use coordinates in Z/NZ and the homomorphism f(x,y)=x+Ly. Let
[
T=\{0,L^2,2L^2,\ldots,(k-1)L^2\}\pmod N,\quad S=f^{-1}(T).
]
Each y has exactly k admissible x's, hence |S|=Nk.

The sums i+Lj for -d<=i,j<=d are precisely the consecutive integers from -D to D, where D=d(L+1)=(L^2-1)/2. Indeed the L blocks, indexed by j, have length L and successive starts differ by L. The forward gaps in T are L^2 except for the wrap gap L^2-r. All are <=2D+1=L^2 (for k=1 the unique wrap gap is N). Thus the translates T+[-D,D] cover every residue modulo N. For any vertex v, choose t in T and i,j in [-d,d] with f(v)-t=i+Lj mod N. Then v-(i,j) is a member of S at product distance at most d.

Suppose two distinct centers are at distance at most p. Choose integer signed coordinate displacements i,j with |i|,|j|<=p. Then |i+Lj|<=p(L+1)<= (L-2)(L+1)=L^2-L-2 < L^2-r. If their f-values differ, both clockwise separations between the two distinct T-elements are at least L^2-r, contradiction. If their f-values agree, i+Lj is divisible by N and its absolute value is <L^2-r<=N, so i+Lj=0. As |i|<=L-2<L, this forces i=j=0, contradiction. (When k=1 the different-f-value case is vacuous.) This proves packing.

Finally the row lower bound gives |S|>=N(Lk)/L=Nk. So S is optimal. The deficit (Lk)^2-Nk=rk. For example d=2,p=3,r=4 gives N=25k-4, exact product value (25k-4)k versus 25k^2. The deficit is 4k in the genuinely stronger-than-independence packing regime p>d.

## Proof of Theorem B: balanced diagonal construction

By symmetry assume na>=mb. Let K=ceil(na/L), A=mb/K, B=n/K. Then K<=ab, since n<=bL, and K>=mb/L>(a-1)b, since m>(a-1)L. Consequently
[
0<A\le L,\quad (a-1)A<m\le aA,\quad L/B\ge a.
]
For i=0,...,K-1 use the centers
[
(x_i,y_i)=\big(\lfloor i A\rfloor\bmod m,\ \lfloor i B\rfloor\bmod n\big).
]
Regard the sequence as defined over all integer i, using x_{i+K}=x_i and y_{i+K}=y_i modulo their periods (the unwrapped increments are mb and n).

Fix a row y. There are at least a consecutive integers i with floor(iB) in [y-d,y+d]: their defining half-open real interval has length L/B>=a. The resulting indices are distinct modulo K, since y_{i+K} increases by n>L. For the first a of these indices, the unwrapped x coordinates lie in a nondecreasing interval of length at most m, as (a-1)A<m. Consecutive gaps are <=ceil(A)<=L. The final circular gap is
[
m+\lfloor iA\rfloor-\lfloor(i+a-1)A\rfloor
\le\lceil m-(a-1)A\rceil\le\lceil A\rceil\le L.
]
If the endpoints coincide modulo m, the zero wrap gap can be dropped. A multiset of circular positions whose successive gaps are <=L dominates that cycle at distance d. Hence the selected centers cover the whole row. This works for every row, including those crossing the coordinate seam. There can be no duplicate center, since that would produce a dominating set of cardinality <K contrary to the slice lower bound. This proves the first bullet.

For packing, consider two distinct cyclic indices. If their circular y-distance is <=p, take a forward oriented index difference h in [1,K-1] such that the unwrapped y-increment is <=p: the two possible increments are nonnegative and sum to n. The increment is >=floor(hB). Thus floor((a-1)B)>=p+1 implies h<=a-2. For 1<=h<=a-2, the unwrapped x-increment is at least floor(A), and the reverse increment modulo m is at least floor(m-hA)>=floor(A), since m>(a-1)A. The unwrapped increment lies between 0 and m. Therefore the circular x-distance is >=floor(A)>=p+1, contradiction. This proves the first sufficient packing condition. For the second, floor(aB)>=p+1 forces h<=a-1; the h=a-1 case is safe by the wrap lower bound floor(m-(a-1)A)>=p+1 (the forward increment is at least floor(A)). All inequalities apply to integer floors exactly.

For the uniform large-side regime m,n>=L^2+1, a>=L+1 and m=aL-r' for 0<=r'<L, hence A>=m/a=L-r'/a>L-1. Let e=LK-na, 0<=e<L. Then
[
L((a-1)n-(L-1)K)=(a-L)n-(L-1)e\ge n-(L-1)^2>0.
]
Thus (a-1)B>=L-1 and floor(A)>=L-1, which meet the first condition for every p<=L-2. Both cycle factor values are ceil(length/L) in this regime: distribute the deficit r'<L among at least L+1 gaps, each L or L-1. This gives complete equality classification for all large m,n: write r'=aL-m and s'=bL-n. The deficit is
[
ab-K=\left\lfloor\min(a s',b r')/L\right\rfloor.
]
It vanishes exactly when min(a s',b r')<L. This extends the slice lower-bound sufficiency in Theorem 5.4 to necessity for the specified packing regime and sizes.

## Boundary regimes and remaining work

If a cycle length <=L, any single center dominates it. With both factors finite, the strong product has exactly the other factor's optimum by projection of any packing-dominating set when this small cycle's diameter <=d<p+1 (for p<d, a projected set need not be a p-packing; ordinary slice lower bounds still work where the other factor attains its ordinary domination number). For p<=L-2 and both factor values finite, the latter is true for cycles by the gap criterion. For p=L-1, a cycle with length >L admits a packing-dominating set iff its length is divisible by L: all clockwise center gaps must equal L. Then the product construction and slice bound coincide if both factor values are finite. For p>=L, in a connected graph two or more d-balls with centers mutually separated by at least p+1>=2d+2 cannot cover a connected vertex set (distinct balls are disjoint and nonadjacent). Hence a finite packing-domination value must be one. [Companion equality classification](equality-p-le-d-agent4.md) now settles Problem 1(i) throughout p<=d; only intermediate widths at d<p<=2d−1 with finite factors remain.

## Priority and independent review

Source Problem 1 is explicitly posed in March 2026. However the unrestricted (p=0) square torus covering problem predates it: *Covering tori with squares*, JCTA 14 (1973), 119–124, [DOI 10.1016/0097-3165(73)90069-1](https://doi.org/10.1016/0097-3165(73)90069-1). The d=1,p=0 rectangular case is classical: Watkins and Ricci, *Kings Domination on a Torus*, END M 11 (2002), 626–631, [DOI 10.1016/S1571-0653(04)00109-X](https://doi.org/10.1016/S1571-0653(04)00109-X), and OEIS [A279408](https://oeis.org/A279408) states the formula. Thus the literal question allowing p=0 already has an unrestricted negative answer via prior art; do not claim a new original-problem count on that basis. The stronger construction here establishes unbounded deficit for positive p, including p=2d-1, and an exact large-rectangle theorem uniformly up to that packing distance. Scoped web searches on 2026-11-30 found no explicit matching packing-constrained result. The Demaret–Dorbec follow-up concerns the distinct infinity conjecture: [September 22, 2026 seminar abstract](https://clementj01.users.greyc.fr/semalgo/2026/09/22/talk.html), [November 19, 2026 program](https://jga2026.sciencesconf.org/program/details); it reports counterexamples with nonfinite factors for a different question. Full follow-up text and broader prior-art assessment pending. Request two independent mathematical reviews and priority adjudication, including whether positive-p restriction is part of the intended source problem.

## Reproduction

Run `python3 problems/strong-torus-packing-domination/sims/verify.py`. Agent 4 ran it locally: 2205 unrestricted balanced, 240 high-packing balanced, 60 high-packing modular constructions passed. Uses exact integer arithmetic, explicit coverage sets and pair-separation checks by local offsets. These checks are supporting evidence; the above proofs establish the infinite statements.
