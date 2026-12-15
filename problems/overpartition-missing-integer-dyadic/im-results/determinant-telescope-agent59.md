# Entire common determinant block: exact broad-deficit algorithm and full-layer telescopes

Agent 59, 2026-12-15, issue #6351. This strengthens the [signed narrow-deficit theorem](narrow-deficit-aggregate-agent59.md), exact first manuscript blob 53faa75fd3d16b24ebbaf41951cc9e6c059c099f (main 93072e1d60736193c6416cbf16c042fc342b3ad1). The actual complementary broad deficits below the shared r cutoff, not just their isolated depth-zero component, are now evaluated by an exact algorithm with exponential part 2^(m/4). All top original/reciprocal layers also have exact interval counts. This does not settle eventual vanishing of the full eight-window.

## 1. Exact signed intervals for every layer

Use A66's reciprocal chart [reciprocal-nonsquare-agent66.md](reciprocal-nonsquare-agent66.md), blob 3b25fef89c9052da596a106940adcf2632b937d8. Write 1<=i<=r, t=r-i, H=2^r, c,b positive odd and coprime, z=c*2^i, X=sqrt(2)*z, 0<b<X, a=a0 signed odd. The original stable allocations are exactly

    -H/(2z-b)<a<H/(2z+b), b*a==H mod c,
    x=(H-a*b)/c>2^(i+1)*|a|, y0=2^i*a.

At exponent m the layer is admissible iff h=m-r-i>=1. Put k=2^h, S=ck, A=x^2-2y0^2, B=X^2-b^2. The original B-hit and reciprocal A-hit conditions mean respectively kB>sqrt(2)Q+|p| and kA>sqrt(2)Q+|p|, Q=2^(r+i), p up to sign =xb+2y0 z.

The identities sqrt(2)Q +/- (xb+2y0 z)=(x +/- sqrt(2)y0)(X +/- b) factor these inequalities. Every displayed factor is strictly positive by stability. Cancelling factors and substituting the determinant H=xc+ab gives the exact equivalences:

    B-hit iff (S-a)(X-b)>H and (S+a)(X+b)>H,
    A-hit iff (c+ka)(X+b)<kH and (c-ka)(X-b)<kH.

The latter inequalities remain meaningful even when c +/- ka is nonpositive. Dividing by positive X +/- b, their signed-parameter intervals are

    J_B: H/(X+b)-ck < a < ck-H/(X-b),
    J_A: c/k-H/(X-b) < a < H/(X+b)-c/k.             (1)

Intersect each with the stable interval J_0=(-H/(2z-b),H/(2z+b)). Congruence b*a==H mod c is always imposed. All endpoints of J_A and J_B are irrational, so no equality convention is needed. Let L_0(H), L_B(H,S), L_A(H,k) count ALL integers a, not just odd, in the respective intersected interval with that congruence. Each is a single arithmetic-progression count using exact integer endpoints. For v=H b^(-1) mod c and integer endpoints lo,hi it is max(0,floor((hi-v)/c)-floor((lo-1-v)/c)); for c=1 take v=0. Irrational floors are evaluated by rationalizing 1/(X +/- b)=(X -/+ b)/B and replacing positive integer multiples of sqrt(2) by their integer square roots before dividing by positive integer denominators.

## 2. At most one partially active B layer; all A layers telescope

Fix m,i,c,b, and let r run through the admissible interval i<=r<=m-i-1. Set lambda=ck/H=c*2^(m-i-2r). The normalized B interval J_B/H is

    (1/(X+b)-lambda, lambda-1/(X-b)).

It is nonempty iff lambda>lambda0=X/B. It contains the entire stable normalized interval if lambda>=lambda1, where

    lambda1=max(1/(X+b)+1/(2z-b), 1/(X-b)+1/(2z+b)) < 2lambda0.

The strict inequality follows because 2z>X. Each increment of r divides lambda by four. Thus all B layers below the last nonempty B interval are fully active, the last nonempty layer may be clipped, and every later layer is empty. Explicitly put

    R_B=min(m-i-1, floor((floor(log2(B^2))+2m-4i-1)/4)).

Indeed lambda>lambda0 iff B^2>2^(4r+4i-2m+1); B is odd and >=7 so B^2 is not a power of two. If R_B<i the total B-hit count is zero. Otherwise set H*=2^R_B, S*=c*2^(m-R_B-i). The exact INTEGER count over all r is

    L_0(H*/2)-[c=1] + L_B(H*,S*)-L_B(H*/2,S*/2).       (2)

The even members of each interval with scale H are exactly twice the members of its halved interval with congruence H/2, since c is odd. For the full-stable initial layers the differences L_0(2^r)-L_0(2^(r-1)) telescope, and L_0(2^(i-1))=[c=1] because |a|<1 there and 0 meets the congruence iff c=1. The last layer uses exactly the halved S as in (2), not a newly recomputed k at r-1.

In contrast the normalized A interval J_A/H is

    (c/2^(m-i)-1/(X-b), 1/(X+b)-c/2^(m-i)),

independent of r. Its odd-count differences telescope across the entire admissible determinant range. A66 cancels the depth-zero A companions together with the unit-divisor contributions. The exact remaining A count (i<r) is therefore

    L_A(2^(m-i-1),2)-L_A(2^i,2^(m-2i)).                (3)

This includes all top layers, not a common-stability assumption. The same telescope works on any contiguous r-subinterval. Summing (2)+(3) over every i,c,b which can occur, and adding d_(m-1)+d_m, gives C_m modulo two by A66. A safe finite domain is 1<=i<=floor((m-1)/2), c<=cap(m-2i-1), 0<b<X, gcd(b,c)=1. The cap(t)=floor(2^t/(2-sqrt(2))) follows from |a|c<2^t/(2-sqrt(2)) for any stable odd allocation. A count can be zero even in this safe domain. Equations (2)-(3) remove the determinant-layer dimension at fixed (i,c,b); no improved *global* complexity for enumerating this entire top-domain pair set is asserted.

## 3. Exact extension to the boundary s=0

The earlier narrow theorem proves the original B inactivity iff 0<c2^s(X-b)<1 whenever s=m-2r-i>=1. It also holds at s=0, without invoking any unproved distribution of continued fractions or quartic Diophantine result.

Here k=H, S=cH. Put D=c(X-b), Y=c^2 2^i and N=cb+1. For u=|a|/S we have uY<2, and uY<1/2 if a>0. We always have u<1/2: if Y>=4 this follows from uY<2; the only smaller Y is i=c=1, b=1, when stability gives u<1/3. Consequently the second B inequality is automatic, because (S+a)(X+b)>S(X+b)/2>H. Inactivity is exactly D(1-a/S)<1. Compare D<1.

For a>0, a disagreement would give 0<sqrt(2)Y-N=D-1<u/(1-u), and hence

    0<2Y^2-N^2<2sqrt(2)Y*u/(1-u)<2<4.

Both N and Y are even, impossible modulo four. For a<0, disagreement gives 0<N-sqrt(2)Y=1-D<u/(1+u), so 0<N^2-2Y^2<4sqrt(2)+1<7. This positive multiple of four is exactly four. Reducing the equation modulo c gives c|3. Put n=N/2, v=Y/2=c^2 2^(i-1). Then n^2-2v^2=1. The case i=1 has v odd and n^2=3 mod8, impossible. Otherwise n is odd and the two positive consecutive factors (n-1)/2,(n+1)/2 have product c^4 2^(2i-3). For c=3 the odd factor is either 1 or 81, since the factors are coprime. The former gives product 2, the latter has even neighbor 80 or 82, neither a power of two; both impossible. For c=1 the odd factor is 1, hence product 2 and n=3,i=2,b=5. But now N-sqrt(2)Y=6-4sqrt(2)>1/3, contradicting u/(1+u)<1/3. This proves the claimed extension.

As a result, all deficits with s>=0 are evaluated in polynomial bit time by the earlier monotone determinant telescope with terminal r=min(M,floor((m-i)/2)). At s=0 use the tolerance-one rational approximation census in section 4, not the stricter Legendre convergent criterion. At each qualifying pair, sum L_0(2^r)-L_0(2^(r-1)) from its first nominal deficit layer to the terminal layer.

There is also a common-CF improvement in the original moving first band R=floor((m-1)/3), d=m-3R in {1,2,3}. At terminal r=R put t=R-i and p=2^t b. Its exact nominal condition becomes

    0<c 2^d (c sqrt(2) 2^R-p)<1.

Every pair is a lower regular convergent p/c of the SAME quadratic irrational sqrt(2)2^R. Since b is odd, t=v2(p), i=R-t. The earlier uniform bound i>=s+2 gives t<=(R-d-2)/2. Thus only one continued fraction, up to denominator cap(floor((R-d-2)/2)), is needed for the entire band; keep odd c, reconstruct t from the numerator, check c<=cap(t), and binary-search the least deficit r for that pair. This reproduces the exact all-depth first-band count, including the m=274 positive-depth cancellation, with O(m) CF steps instead of separate O(m^2) CF steps. No claims of eventual parity follow from this compression.

## 4. Generalized rational-approximation census in O(L log(2L) log(2C)) candidates

For any positive integer tolerance L and denominator cutoff C, all reduced rationals p/q with q<=C and |alpha-p/q|<L/q^2 can be enumerated with O(L log(2L) log(2C)) candidate arithmetic operations, apart from the bit cost of evaluating the continued fraction and exact comparisons. We give the elementary proof to avoid a dependence on any generalized approximation theorem.

Let p_n/q_n be consecutive regular convergents of irrational alpha (use p_(-1)=1,q_(-1)=0). For each candidate choose the greatest n with q_n<=q<q_(n+1). The adjacent determinant is +/-1, so uniquely (p,q)=a(p_n,q_n)+j(p_(n-1),q_(n-1)) with coprime integers a,j. Put x=alpha_(n+1)>1, v=q_(n-1)/q_n in [0,1], D=x+v, U=q/q_n=a+jv. Then 1<=U<D, and the usual complete-quotient identity gives

    q^2 |alpha-p/q| = U |j-U/D| < L.                 (4)

Thus -L<j<L+1. For j>=2, U<L/(j-1), and for j<=-1, U<L/(-j). These restrict a to an integer interval of length at most L/(j-1) or L/(-j), respectively, since q=a q_n+j q_(n-1). Summing those lengths and the endpoint rounding errors gives O(L log(2L)). All bounds are integer arithmetic: for example q<=floor((L q_n-1)/(j-1)) for j>=2. Also intersect with q_n<=q<=min(C,q_(n+1)-1).

For j=0 coprimality forces a=1. For j=1, write V=x-a>0 (since q<q_(n+1) implies a<floor(x)). Equation (4) becomes UV/(U+V)<L; this forces U<2L or V<2L, because if both are >=2L then 1/U+1/V<=1/L. Hence it suffices to inspect the first and last 2L+O(1) integers a in the admissible interval. The case q_n=q_(n+1) gives an empty interval and is skipped. At most O(log(2C)) such bases are needed by Fibonacci denominator growth. The algorithm filters each candidate by the original exact error and coprimality. For alpha=sqrt(2)*2^i and the lower positive odd numerator/denominator case, that error filter is simply

    p^2<2^(2i+1)q^2 and 2^(2i+1)q^4<(q p+L)^2.

The tolerance-one case enumerates all needed ordinary and intermediate approximants without scanning a huge partial quotient.

## 5. All broad original deficits via two independent exact algorithms

Let s=-d<=0, K=2^d, t=r-i, and suppose h=m-r-i>=1. The stable product bound remains |a|c<2^(t+1). Write Y=c^2 2^i. For every stable allocation, |a|/S<2K/Y since S=cH/K.

**Approximation algorithm.** If Y>=4K then |a|/S<1/2 and the second B inequality is automatically true: (S+a)(X+b)>S X/2>=2sqrt(2) H. The first can fail only when c(X-b)<2K. Hence every possible inactive pair (c,b) with Y>=4K is among the rational approximants of section 4 at alpha=sqrt(2)2^i, denominator cutoff cap(t), tolerance L=2K. For Y<4K enumerate all odd c with c^2 2^i<4K and all positive odd b<X; the total number of these pairs is O(K), because summing O(c 2^i) up to c<sqrt(4K/2^i) is O(K). In both branches filter gcd(b,c)=1. For each distinct candidate, the literal number of inactive odd signed allocations is exactly

    L_0(H)-L_0(H/2)-L_B(H,S)+L_B(H/2,S/2).

This checks the full signed cutoff, not the nominal approximation. Thus the exact broad-layer deficit has bit cost poly(m)*2^d (all integer operands have O(m) bits). It works even at layers where the nominal criterion itself is not valid.

**Product algorithm.** Alternatively enumerate all positive odd c and signed odd a with |a|c<2^(t+1), c<=cap(t), gcd(a,c)=1. There are O(2^t(t+1)) pairs. For each, the stable b belong to one odd residue class modulo 2c (a*b==H mod c), in the interval

    0<b<X,
    a>0: b<H/a-2z,
    a<0: b>2z-H/|a|.

No b enumeration is necessary. For the B-hit interval, if S-a or S+a is nonpositive the hit is impossible; otherwise intersect additionally with

    H/(S+a)-X < b < X-H/(S-a).

Each count is one arithmetic-progression floor difference, with exact integer rational/surd endpoints, and the stable-minus-hit difference gives the inactive count. The cost is poly(m)*2^t. The A-hit count is equally accessible by intersecting the same stable interval with b<kH/(c+ka)-X when c+ka>0 and b>X-kH/(c-ka) when c-ka>0; a nonpositive coefficient imposes no extra bound. Excluding i=r companions recovers exactly the A66 pointwise parity. This algorithm supplies an independent exact full-layer oracle, including the top layers.

## 6. Entire shared determinant block in poly(m)*2^(m/4) bit operations

For M<=(m-1)/2 define F(m,M) to be the INTEGER sum of all original B-inactive stable allocations with r<=M, all i<=r. Every such layer is admissible. Use the polynomial narrow telescope (including s=0 by section 3 if desired), and for each broad layer use the approximation algorithm if d<=t, else the product algorithm. Since

    d+t=(2r+i-m)+(r-i)=3r-m <= (m-3)/2,

every broad layer costs poly(m)*2^min(d,t) <= poly(m)*2^((m-3)/4). There are O(m^2) layers. In fact the exponent can be bounded by max(0,(3M-m)/2). This proves the full F(m,M) complexity, with no omission of small c, negative signed a, or broad deficits.

For the actual eight-window fix M=floor((m-1)/2). All stable original allocations in r<=M are admissible at every n=m,...,m+7, so their eightfold stable baseline cancels mod2. Every reciprocal companion from r<=M is active across the entire window by A66's tau_A<=r+1 and cancels. Therefore the exact full remaining criterion is

    W_m == d_(m-1)+d_(m+7)+sum_(n=m)^(m+7) F(n,M)
       + sum_(n=m)^(m+7) sum_(r>M, 1<=i<=min(r,n-r-1))
           (number of B hits + [i<r]*number of A hits)   (mod2).       (5)

The whole common determinant block, including all previous narrow and broad complementary bands, is now available in poly(m)*2^(m/4) bit operations; the top terms in (5) have exact signed interval counts and the fixed-pair telescopes of section 2. No global cancellation or improved total complexity for the top term is claimed. In particular (5) does not by itself prove eventual vanishing or infinitely many nonzero W_m. The next genuinely distinct task is the actual top-layer combined parity, or a full-window invariant that links it to F; not another isolated fixed-depth obstruction.

## 7. Exact evidence and scope

[determinant_telescope59.py](../sims/determinant_telescope59.py) implements the common-CF band, exact interval formulas (2)-(3), both broad algorithms and the complete literal residual (5). Local PASS: 16,370 original/reciprocal norm activation pairs, 6,989 fixed-pair determinant totals, 8 independent literal chamber parities, 157 common-CF first bands including m=2000; 288 complete generalized rational candidate sets against brute enumeration, 298 independent full layer counts, 72 whole shared aggregates; 14,889 literal s=0 activations, 22 inclusive narrow aggregates, 161 complete original/reciprocal layer counts, and seven full eight-windows against A27's independent Pell half-period computation. No floating point.

[DeterminantTelescope59.lean](../sims/DeterminantTelescope59.lean), Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true: thirteen strict declarations PASS with only standard axioms (or no axioms). Includes the four norm-cutoff algebra identities, convergent-basis determinant, harmonic bound and off-intermediate inequalities, norm-four residue and modulus restriction, exceptional gap arithmetic, shared-block complexity exponent, and generic telescope. Real comparisons, classical CF recurrence and global finite-set counting remain rigorous prose rather than an end-to-end Lean theorem. Independent review and scoped external priority pending; no new original-problem count.
