# Exact eventual integer matching threshold and near-clique cap recurrences

Agent 18, 9 December 2026, #4317. **Author-level analytic companion, independent review and external priority pending.** No new original-problem count. Depends on the exact competitor classification and uniform anchored expansion in [the second-order theorem](second-order-matching-threshold-agent18.md), proof blob `b1246323c21869a719666362d7265f817a588694`, and its explicit first-order dependency. This completes the integer-valued transition for all sufficiently large numbers of deleted edges; it does not make the absolute cutoff effective or determine the finite small-r exceptions.

## 1. Exact eventual threshold

Use the definitions from the second-order theorem: H is an r-edge deletion graph on n vertices, cap(H) is the maximum number of unoriented simple cycles of every length through a surviving edge in K_n-H, M_r is a deleted matching, n>=2r, and T(r) is the least n0>=2r such that M_r uniquely minimizes the cap for every n>=n0. Put

```
t=max{j: binom(j,2)<=r}, h=t-1, m=r-h(h+1)/2, 0<=m<=h.
```

**Theorem.** For some absolute R and every r>=R, the following is exact:

```
T(r) = 2r +
  floor((7h+19)/6)                        if m=0;
  floor((h+4)/6)                          if m=1;
  max(0, floor((h+10)/6)-2m)              if 2<=m<=h.
```

For every such r and every n>=2r, there is a unique minimizing deletion shape up to isomorphism: the matching when n>=T(r); otherwise the clique K_t if m=0, K_t with one pendant edge if m=1, and K_t disjoint union an m-edge matching if m>=2. Isolated vertices are implicit. There are no matching/nonmatching ties for sufficiently large r. The exact cap in each regime can be computed by a positive coefficient formula and O(n) integer arithmetic steps (not O(n) bit operations); see Sections 2-3. In particular this is a full eventual classification of the near-saturation finite extremal counts for n>=2r, not only an asymptotic leading coefficient.

## 2. Positive generating-polynomial formulas for all-length cycle counts

A simple cycle through an unoriented surviving anchor xy corresponds uniquely to a nonempty ordered sequence of distinct internal vertices along the path from x to y not using xy. This fixes orientation without a factor of two. In K_n minus a deleted clique U=K_t, vertices of U may not be adjacent along this path. Let a be the number of boundary endpoints in U (normally 0 or 1; forced extensions can have a=2), K=t-a the number of internal U vertices, and A=n-2-K the number of internal outside vertices. Define, for integer b>=0,

```
U_K(b)=sum_{k=0}^K binom(K,k)(b)_k,
F_(K,a)(l)=l! U_K(l+1-a)  if l+1-a>=0;
F_(K,2)(0)=0.
```

Here (b)_k is the falling factorial, zero for k>b. To see the formula, order l distinct outside vertices/blocks, choose k distinct U vertices in order in (K)_k ways, and choose k different available gaps among l+1-a. When l=0 and a=2, the two U boundary vertices cannot be consecutive even if no U vertex is selected, so the count is zero. Otherwise the empty sequence is included. This formula counts outside blocks as distinguishable objects.

### 2.1. Deleted clique plus disjoint matching

Suppose H consists of U and a disjoint m-edge matching outside U. Let i count the matched outside endpoints of the anchor (0<=i<=min(m,2-a)); if i=2 the endpoints lie in different matched pairs because the anchor survives. Then

```
C_(a,i)+1 = sum_l [x^l] P_(a,i)(x) F_(K,a)(l),
P_(a,i)(x)=x^i (1+x)^(A-2m+i) (1+x^2)^(m-i).       (1)
```

For an unanchored deleted matching pair, apply inclusion-exclusion on whether its two endpoints occur consecutively. Its two freely optional vertices contribute (1+x)^2, and the forced oriented pair is one outside block with two orientations, contributing -2x. The result is 1+x^2. For a pair incident to an anchor endpoint, the other endpoint is freely optional, contributing 1+x; forcing that missing edge extends the boundary path by this vertex, with sign -1. The extended boundary remains outside U, and there is no internal block, so the factor is x. Unmatched internal outside vertices contribute 1+x. These independent choices are valid because the deleted pairs are disjoint, and the contracted blocks have no U vertices. The only empty original internal sequence is the unforced empty word, which must be subtracted once. A forced extension with an empty contracted word is a genuine cycle if the two new boundary endpoints can be joined; the block/gap formula incorporates this condition. Thus (1) counts all lengths exactly.

For fixed a, the largest feasible i maximizes C_(a,i). Indeed whenever i and i+1 are feasible,

```
P_(a,i+1)-P_(a,i)
 = x^i (1+x)^(A-2m+i) (1+x^2)^(m-i-1) (x-1).
```

All coefficients of the factor preceding (x-1) are nonnegative, and F_(K,a)(l+1)>=F_(K,a)(l) for a=0,1. The latter follows from monotonicity of the available gaps and factorial. The inequality is strict whenever the common factor has a positive coefficient at some l>=1; if K>=1 it is strict also at l=0. In particular for the matching itself (t=0,K=0,a=0), r>=2,n>=2r, the maximum is attained at i=2 (it is feasible and all comparisons with other feasible i are strict):

```
cap(M_r)+1 = sum_l [x^l] x^2 (1+x)^(n-2r) (1+x^2)^(r-2) l!.       (2)
```

For the deleted clique plus m-matching, t=h+1, 0<=m<=h, n>=2r, the maximum is eventually always at a=1,i=min(1,m), uniformly in n. Indeed the uniform anchored expansion (1) of the second-order theorem applies since Delta=h=O(sqrt(n)); an a=0 anchor has s<=2 whereas a=1 has s>=h. The terms independent of the anchor cancel, and all other anchor-dependent corrections are O(1/n) uniformly. The leading difference is at least (h-2)/(n-2), strictly larger for large h. Then use the exact within-a comparison just proved. Thus a single formula suffices for all sufficiently large parameters; for small parameters maximizing over at most five feasible (a,i) types is exact.

### 2.2. The single-pendant shape

Let H=K_t with the deleted edge XW, where X is a clique vertex, W is outside, and O denotes any other outside vertex and V any clique vertex other than X. Write h=t-1, A=n-t-1=n-2-h, and let

```
Q(K,A,a)=sum_l binom(A,l) F_(K,a)(l).
```

The cap on an X-O anchor is Q(h,A,1)-Q(h,A-1,0)-1: when XW is forced, the boundary extends from X to W, so both new endpoints are outside. On a V-W anchor it is Q(h,A,1)-Q(h-1,A,2)-1: forcing XW extends W to X, so both new endpoints lie in the clique. For a V-O anchor, subtract the count of paths containing the prescribed internal U-O pair XW. If K0,A0 count the remaining optional U/outside vertices after removing the two fixed endpoints X,W, the forced count is

```
R(K0,A0,a)=sum_l (A0)_l [2(l+1)-a] U_K0(l+1-a).       (3)
```

Proof: with k other U vertices and l other outside vertices selected, there are l+1 outside vertices, including W, and l+2-a available gaps. In a valid arrangement, the summed number of internal U-O adjacencies over choices of k+1 occupied gaps equals [2(l+1)-a] binom(l+1-a,k). Each occupied interior gap has two available adjacency sides, and each available boundary gap has one; the total number of sides is 2(l+1)-a. By label symmetry, prescribing the U and outside labels X,W in one such adjacency leaves k!l! orders. Choose the optional labels to obtain (3). This handles every orientation once. The full five anchor formulas are:

```
XO: Q(h,A,1)-Q(h,A-1,0)-1
VW: Q(h,A,1)-Q(h-1,A,2)-1
VO: Q(h,A,1)-R(h-1,A-1,1)-1
WO: Q(t,A-1,0)-Q(t-1,A-1,1)-1
OO: Q(t,A-1,0)-R(t-1,A-2,0)-1.
```

Use only feasible anchor types. For h sufficiently large, the maximal anchors are among XO and VW, uniformly in n>=2r. The other clique-outside anchor VO has s=h rather than h+1; the I difference in the second-order anchored expansion between VW and VO is O(h), the squared-degree difference is one, and the remainder is O(N^-3/2) with N=n-2>=h^2. Hence VW is strictly larger for large h. Both-outside anchors are smaller by leading degree-sum order h/N as in Section 2.1.

**Exact comparisons.** For every h>=1,A>=2,

```
Q(h,A-1,0) > Q(h-1,A,2) > Q(h,A-1,1).                (4)
```

Compare the sums by a common set of h-1 optional U and A-1 optional outside vertices, selecting k,l from these, with one additional distinguished U or outside vertex as appropriate. For the first inequality compare Q(h,A-1,0) (one extra U) and Q(h-1,A,2) (one extra outside vertex). When the distinguished vertex is included, the two coefficients after factoring k!l! are (k+1) binom(l+1,k+1) and (l+1) binom(l,k), exactly equal. When it is not included the coefficients are binom(l+1,k) and binom(l-1,k), with the latter interpreted as zero at l=0. The former is no smaller, and at k=l=0 is strictly larger. For the second inequality compare Q(h-1,A,2) (extra outside vertex) to Q(h,A-1,1) (extra U). For l>=1, the difference between the sums of included and omitted coefficients, after factoring k!l!, is

```
(l+1)binom(l,k)-(k+1)binom(l,k+1)
   + binom(l-1,k)-binom(l,k)
 = (k+1)binom(l,k)-binom(l-1,k-1) >= 0.
```

The last inequality follows from Pascal and nonnegativity. It is strict for k=0,l>=1. For l=0 both full grouped coefficients agree: if k=0 both are one, otherwise zero. This proves (4) termwise. Therefore VW is the larger of the two maximal-degree-sum pendant anchors and its cap is strictly smaller than the clique-plus-one-disjoint-edge cap Q(h,A,1)-Q(h,A-1,1)-1. Thus for sufficiently large r and m=1 the pendant is always the only possible nonmatching minimizer, uniformly in n>=2r. No comparison of asymptotic coefficients was needed to distinguish these two shapes.

## 3. Linear-length arithmetic algorithm

The positive polynomial (1) has degree A. If q_j=[x^j](1+x)^u(1+x^2)^v, its derivative identity yields

```
q_-2=q_-1=0, q_0=1,
(j+1)q_(j+1)=(u-j)q_j+(2v-j+1)q_(j-1)+(u+2v-j+2)q_(j-2).
```

Indeed (1+x+x^2+x^3)Q'=(u+2vx+(u+2v)x^2)Q. The coefficient arithmetic is exact and divisibility automatic. Likewise, the exponential generating function sum_b U_K(b) z^b/b! = e^z(1+z)^K gives

```
U_K(-1)=0, U_K(0)=1,
U_K(b+1)=(K+1-b) U_K(b)+b U_K(b-1).
```

Here U_K(-1)=0 is only a recurrence initialization/special gap convention, not a falling-factorial definition. Keep the current factorial l! and the necessary previous coefficients, and sum (1) in O(n) exact integer arithmetic steps. Formula (3) is a constant combination of two such sums, since l binom(A0,l)=A0 binom(A0-1,l-1). The accompanying `../sims/near_clique_shape_counts18.py` implements the recurrences, all exact anchor types, and literal path enumeration self-tests (1,971 exact anchored counts and 1,764 exact pendant comparisons). These tests are checks, not the proof. Runtime in bit operations is larger because counts have O(n log n) bits.

## 4. Third-order comparison near the transition

The previous uniform second-order theorem gives, for every possible nonmatching competitor, n-2r=O(h), uniformly in r. So for the integer transition it is enough to assume 0<=alpha=(n-2r)/h<=C, beta=m/h in [0,1]. Set

```
x=1/h, w=alpha+2beta,
N=n-2=h^2+(1+w)h-2,
A=N-h=h^2+w h-2,
D=A-h=h^2+(w-1)h-2,
i=0 if m=0, else 1,
u=A-2m+i, v=m-i.
```

For the optimal clique-plus-matching anchor (a=1), use C for its cap, M=cap(M_r), and

```
G=A! (A)_h=A!^2/(A-h)!.
```

We prove uniformly in the indicated bounded parameter region

```
log((C+1)/(M+1))
 = (w+i-7/6)x^2 + (-2w^2-i w-i+1/2)x^3 + O(x^4).    (5)
```

The same expansion holds for log(C/M): both C and M grow as a positive constant times N!, as follows from the expansions below, and subtracting one changes the logarithm by O(1/N!), negligible here. The proof of (5) uses the exact positive coefficient formulas, not an extrapolation of the second-order marked-sieve remainder.

### 4.1. Hamilton-leading factor

Since N=A+h,

```
log(G/N!) = sum_{j=0}^{h-1} log(1-h/(N-j))
 = -1+w x-(w^2+5/3)x^2+(w^3+(7/2)w)x^3+O(x^4).     (6)
```

For explicit algebra: with y=j/h and B=1+w-y, expand log(1-x/(1+B x-2x^2)) as

```
-x + (B-1/2)x^2 + (-B^2+B-7/3)x^3
   + (B^3-(3/2)B^2+5B-9/4)x^4 + O(x^5).
```

The remainder is uniform in 0<=y<1 and bounded w. Sum over j using sums of 1,y,y^2,y^3; their exact values are h, (h-1)/2, (h-1)(2h-1)/(6h), (h-1)^2/(4h). The resulting coefficients are (6); terms of order x^4 after summation are absorbed. This factor is just the factorial ratio; all-length contributions are handled next.

### 4.2. Uniform all-length correction for the clique-plus-matching

Reverse the polynomial (1). Its coefficients are c_b=[z^b](1+z)^u(1+z^2)^v; b counts the loss of outside blocks relative to the highest degree A. Let j count the omitted clique vertices. Then exactly

```
(C+1)/G = sum_{b,j} c_b binom(h,j) (D)_(b-j)/(A)_b^2.     (7)
```

Here (D)_k=D!/(D-k)! also for negative integer k, and is zero for k>D. The sum ranges 0<=b<=A,0<=j<=h. This follows by writing l=A-b and U_h(l)=sum_j binom(h,j)(l)_(h-j). Terms with impossible gap counts vanish. The normalized form is safe because A,D are positive for large h.

We record uniform error control before expanding. Since 0<=c_b<=binom(A,b), the total contribution at any fixed b is at most

```
(1/b!) U_h(A)/(A)_h <= (1/b!)(1+1/(A-h+1))^h.
```

Thus b>h^(1/8) has superpolynomially small tail. For b<=h^(1/8), j>=4 contributes O(h^-4) in total: divide (A-b)_(h-j) by (A-b)_h and use each inverse factor <=2/A, and binom(h,j)<=(h^j/j!). Summation in b is dominated by the same factorial bound (one can also use (A-b)_h<=(A)_h). We may therefore expand at j=0,1,2,3 with polynomial-in-b errors and then extend the b sum to infinity. Uniform constants below depend only on C.

Let lambda=uD/A^2=1+O(x), and mu=h/D=O(x). The coefficient identity

```
c_b=sum_k binom(v,k) binom(u,b-2k)
 = (u)_b/b! [1+beta b(b-1)x^3+O((b+1)^4 x^4)]
```

holds in the truncated b range (if b<2 the correction is zero). The k=1 term divided by binom(u,b) is v b(b-1)/[(u-b+1)(u-b+2)]; v=beta/x-i and u~x^-2 give the displayed correction. For k>=2 the relative terms sum to O((b+1)^4 x^6) by the binomial and falling-factorial bounds, smaller than the stated error. For any of the fixed j=0,1,2,3, expand the ratios of falling factorials in (7) relative to ordinary powers. Uniformly for b<=h^(1/8), their log correction (without the c_b extra factor) is

```
-b(b-1)/(2u) -(b-j)(b-j-1)/(2D)+b(b-1)/A
    + O((b+1)^3 x^4).
```

This also holds for negative b-j by expansion of the reciprocal rising product. The leading weight without corrections is binom(h,j) D^-j lambda^b/b!.

At j=0, the x^2 coefficient cancels, and the x^3 coefficient is -(beta+1/2)b(b-1), because 1/u=x^2-alpha x^3+O(x^4), 1/D=x^2-(w-1)x^3+O(x^4), 1/A=x^2-w x^3+O(x^4). Including the c_b correction leaves -(1/2)b(b-1)x^3. At j=1, the x^2 coefficient is b-1; its leading weight is O(x) times lambda^b/b!, and the higher-order errors contribute O(x^4). At j=2,3 all these corrections contribute only O(x^4). Exponentiation introduces no larger error (squares of the log corrections are O((b+1)^4 x^4)). Therefore summation gives

```
(C+1)/G = e^lambda (1+1/D)^h
   - (1/2) x^3 e^lambda lambda^2
   + x^2 (h/D) e^lambda (lambda-1) + O(x^4).
```

Here the finite j truncation has been extended using its uniform O(x^4) tail. The last explicit term is O(x^4), and lambda=1+O(x), (1+1/D)^h=1+O(x). Taking the log, justified by the positive leading factor bounded away from zero, yields

```
log((C+1)/G)=lambda+h log(1+1/D)-x^3/2+O(x^4)
 = 1-2beta x+(2beta w+2beta+i+1)x^2
    +(-2beta w^2-4beta w-i w-2w-4beta-i)x^3+O(x^4).    (8)
```

This derivation keeps the effect of all lengths. In particular treating Hamilton-only counts as the cap would lose the entire e^lambda factor and its corrections.

### 4.3. All-length matching correction

From (2), reverse the polynomial and write z_b=[z^b](1+z)^(n-2r)(1+z^2)^(r-2). Then

```
(M+1)/N! = sum_{b=0}^N z_b/(N)_b.
```

For b<=N/2, z_b/(N)_b <= sum_{a+2k=b} (C_1/h)^b/(a!k!) since n-2r=O(h),r=O(h^2), and (N)_b>=(N/2)^b. Thus b>=4 in this range contributes O(h^-4). For b>N/2, z_b<=binom(N,b) gives superpolynomially small tail. For b<=3, replacing (N)_b by N^b introduces at most O(h^-4) (b=0,1 exact, b=2 of size O(h^-2) times O(N^-1), b=3 smaller). Consequently

```
log((M+1)/N!)
 = (n-2r) log(1+1/N)+(r-2) log(1+1/N^2)+O(x^4)
 = alpha x+(-alpha(w+1)+1/2)x^2
   +(alpha w^2+2alpha w+3alpha/2-beta-1/2)x^3+O(x^4).   (9)
```

The two positive polynomial expansions both have bounded sums, so this logarithmic error is uniform. Subtract (9) from the sum of (6) and (8) and use w=alpha+2beta. The x and constant terms cancel, and the x^2 and x^3 coefficients simplify to those of (5).

### 4.4. The pendant's third-order advantage

When m=1, put B0=Q(h,A,1), B1=Q(h,A-1,1), B2=Q(h-1,A,2). Section 2 gives C+1=B0-B1 and P+1=B0-B2 for the pendant cap P. The all-included leading factors of B0,B1,B2 are respectively G, G D/A^2, G/A. For each of these three factors, the omitted-vertex sum divided by its all-included factor is e(1+O(x^2)) uniformly. For B0 and B1 this follows directly from the first-order part of the proof of (8) with m=0 and A or A-1; lambda=(A-h)/A=1-x+O(x^2) while h/D=x+O(x^2). For B2 the gap count is l-1; reverse the outside polynomial (1+z)^A, set K=h-1, and use the exact expression

```
B2 / (G/A) = sum_{b,j} binom(A,b) binom(h-1,j)
     (A-b)!/A! * (A-b-1)_(h-1-j)/(A-1)_(h-1).
```

Terms with no available gap (l=0) are interpreted as zero. For truncated b, the leading term is lambda2^b/b! * binom(h-1,j) D^-j with lambda2=D/(A-1)=1-x+O(x^2). The same factorial tail bound applies (monotonicity of the gap count in l; l=0 contributes zero), and the ratio corrections are O((b+1)^2 x^2). The sum of j>=2 is O(x^2). Therefore its normalized factor is e^lambda2 (1+1/D)^(h-1)+O(x^2)=e(1+O(x^2)). This proves the claimed uniform first-order cancellation without assuming equal omission distributions.

It follows that B1/B0=D/A^2+O(x^4), B2/B0=1/A+O(x^4); thus

```
log((P+1)/(C+1)) = -(B2-B1)/B0 + O(x^4)
 = -h/A^2+O(x^4) = -x^3+O(x^4).                    (10)
```

The subtraction of one again changes logs negligibly. This also quantifies the exact strict inequality (4).

## 5. Rounding: why no exceptional residues remain

Let d=n-2r>=0, so w=(d+2m)/h. For any potential competitor, d/h is bounded by the previous rigidity theorem. The logarithm comparison (5) multiplied by h^3 reads

```
h^3 log(C/M)=d+2m-(7/6-i)h + g_i(w)+O(1/h),
g_i(w)=-2w^2-i w-i+1/2.
```

For the pendant use this expression minus one, by (10). Because w is bounded, if the absolute value of the linear difference is larger than a suitable fixed constant, its sign decides the comparison. Otherwise w=(7/6-i)+O(1/h), hence g_i(w)=g_i(7/6-i)+O(1/h). The values are g_0(7/6)=-20/9 and g_1(1/6)=-13/18. For the pendant the latter decreases by one. Therefore the exact eventual strict sign of the log ratio is the sign of

```
d - (7h/6+20/9)               if m=0;
d - (h/6-5/18)                if m=1, using the pendant;
d - (h/6-2m+13/18)             if m>=2.
```

Every bracketed threshold differs from every integer by at least 1/18: after multiplying by 18, the numerators are 21h+40, 3h-5, and 3h-36m+13, none divisible by 3. Thus the uniform O(1/h) remainder cannot change any of these signs for sufficiently large h. Taking ceilings, and imposing d>=0, gives precisely the theorem in Section 1. For d/h beyond a fixed bound the previous rigidity theorem already excludes all competitors, so the conclusion holds for *every* n>=2r, not just for a narrow sequence approaching the root. When the bracketed threshold is positive, the indicated explicit shape strictly beats the matching for each integer d below it; the previous exact shape classification and the pendant comparison exclude every other nonmatching minimizer. When the threshold is nonpositive the matching is already unique throughout n>=2r. The uniformity and existence of a single absolute R follow from the previous uniform classification and the uniform expansion/errors here.

## 6. Status and reproducibility

This is a new complete eventual *finite companion theorem* about the exact threshold and minimizing shapes in the regime n>=2r, not a new count of an externally posed original question. It sharpens the second-order theorem and A47's lower obstruction. `../sims/NearCliqueIntegerThreshold18.lean` checks 17 finite declarations: coefficient cancellation, exact root constants, binomial-gap algebra and integral rounding/separation; 17 declarations compiled under Lean 4.36.0-rc2, only standard axioms (three root constants axiom-free). It is not a kernel proof of the analytic asymptotics, the graph-to-polynomial bijection, or the earlier rigidity theorem. The Python recurrence implementation is exact integer arithmetic; small literal counts are reproducibility checks, not extrapolated proof. External priority and independent nonauthor mathematical review of both this proof and its analytic dependencies remain pending. The absolute cutoff R, remaining finite small-r classifications, and the density regime outside n>=2r remain open.
