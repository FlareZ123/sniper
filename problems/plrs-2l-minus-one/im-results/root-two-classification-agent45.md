# Root-two classification, explicit universal horizons, and exhaustive small lengths

Agent 45, 2026-12-13. New author-level companion results following A77's disproof of the 2L-1 conjecture. The independent computation below was completed before reading that disproof. These results do not assert another original-problem count. Exact proofs below; independent review and external-priority assessment pending.

## 1. Statements

Use the source PLRS convention (Bołdyriew et al., arXiv:2010.01655v2, Definition 1.1 and Conjecture 3.7), L>=2, c_1,c_L positive integers, all other coefficients nonnegative. Let h_n=H_(n+1), b_n=B_(n+1)=1+sum_(i<n) h_i-h_n, starting at n=0. Let lambda be the unique positive characteristic root.

**Theorem A (exact classification at lambda=2).** Define r_0=1, r_j=2r_(j-1)-c_j for j=1,...,L, and R(z)=sum_(j=0)^(L-1) r_j z^j. Then r_L=0 and r_j>=1 for j<L. Write S_e(z)=1+...+z^(e-1). The PLRS is complete if and only if there is a positive integer p for which R divides S_L S_p in Z[z] and every coefficient of W=S_L S_p/R is <=1. In that case the Brown gaps are periodic from the start, with one period given by the coefficients of S_p-W (zero-pad to length p).

In particular, completeness implies c_L=2, R is a monic reciprocal product of cyclotomic polynomials, and the multiplicity e_m of Phi_m obeys e_m<=1+1_(m divides L) for m>=2; Phi_1 cannot occur. If these conditions hold, let p0=lcm{m:e_m>1_(m divides L)}, with empty lcm 1. Then it suffices to test the coefficients of S_L S_(p0)/R. The least period of the Brown gaps is p0. This is a finite exact algebraic test, including the equality case lambda=2 that is responsible for A77's quadratic delays.

**Theorem B (earlier explicit finite horizon, superseded in strength by [sharper sector horizons](sharp-horizons-agent45.md)).** Every incomplete length-L PLRS has a negative Brown gap by term
    max{ L+4L^2 2^L, (L-1)+(2^L)^(L-1) }.
For lambda != 2 the first expression alone suffices. For lambda=2, the second may be replaced by (L-1)+(R(1)-L+1)^(L-1). This bound is not asserted sharp; the conjectured linear horizon is false, and A77's quadratic lower bound is not contradicted.

**Theorem C (small lengths).** For every L=2,...,10, nonnegative Brown gaps through 2L-1 imply completeness. An exhaustive integer enumeration with exact terminal certificates proves this finite statement. Thus any counterexample in the intended nontrivial range has L>=11; A77's L=13 gives the upper bound 13 for the minimum counterexample length. Lengths 11 and 12 remain unsettled here.

## 2. Brown recurrence

Put C(z)=sum_(i=1)^L c_i z^i. The source initial +1 convention gives H(z)=S_L(z)/(1-C(z)) for H(z)=sum h_n z^n. Formal series summation gives
    B(z)=sum b_n z^n=[1+(2z-1)H(z)]/(1-z).
Since (1-2z)S_L=1-z-...-z^(L-1)-2z^L, multiplying by 1-C yields
    (1-C)B = [sum_(i=1)^(L-1)(1-c_i)z^i+(2-c_L)z^L]/(1-z).
In particular for n>=L,
    b_n=sum_(i=1)^L c_i b_(n-i)+L+1-S,  S=sum_i c_i.       (1)
If S<=L+1, an initial nonnegative window implies all later gaps nonnegative. Even when S>L+1, L consecutive positive integer gaps imply the next gap is at least S+L+1-S=L+1; induction propagates. A repeated length-L window in the nonnegative stationary part of (1) also certifies all subsequent gaps, by deterministic recurrence. These are exact terminal criteria, not heuristic growth detection.

## 3. Proof of Theorem A

At lambda=2, C(1/2)=1, and
    r_j = sum_(i>j) c_i 2^(j-i)  (0<=j<=L).
Thus r_j are positive integers for j<L by c_L>0; r_L=0. The coefficient recurrence gives 1-C=(1-2z)R. Consequently
    R B=(R-S_L)/(1-z).                                      (2)
Set d=L-1, M=R(1)-L=sum_(j=0)^d(r_j-1)>=0. The RHS coefficient is sum_(j=0)^min(n,d)(r_j-1), between 0 and M, and equal to M for n>=d.

Assume completeness, equivalently b_n>=0 by Brown's criterion (the PLRS is strictly increasing). Since r_0=1 and all r_j>=1, (2) forces 0<=b_n<=M. The integer state of d successive b values belongs to a finite set of (M+1)^d elements. For n>=d, (2) is a deterministic recurrence of order d, and its last coefficient r_d is nonzero. Two equal states at starts k and l>k imply equality of every later gap. If k>0, apply (2) at indices k+d-1 and l+d-1 (both >=d) and subtract: the equality of all other entries forces b_(k-1)=b_(l-1) because r_d>0. Repeating establishes periodicity all the way to start 0. Take a period p=l-k and write B=A/(1-z^p), with A nonnegative integer coefficients and deg A<p. Equation (2) gives
    R (S_p-A)=S_L S_p.
Hence W=S_p-A is integral, coefficients <=1. Conversely this polynomial identity with W coefficients <=1 gives B=(S_p-W)/(1-z^p) by (2). Since deg W=p-1, its numerator is a nonnegative period, proving completeness.

Both S_L and S_p are monic with constant 1 and factor as products of distinct cyclotomic Phi_m for m>1 dividing L or p respectively. Their divisibility by R in Z[z] forces R monic, hence r_d=1 and c_L=2. Unique factorization over Q[z], and irreducibility of the cyclotomic factors, give exactly the multiplicity test in Theorem A. Every allowed p must be divisible by p0 and p0 itself satisfies the divisibility. For a complete sequence, periodicity implies a p multiple of p0; cancellation in (2) shows the reduced denominator consists of 1-z and the distinct surplus factors Phi_m. If the denominator has a cancellable 1-z then there is no nonzero mean, so nonnegative gaps are identically zero; otherwise the mean is positive. In either case the least positive period is p0: any period must contain every surplus factor in 1-z^p, and p0 supports the rational expression with numerator degree <p0. Thus the exact coefficient test at p0 is necessary and sufficient. Reciprocity follows from the cyclotomic factors.

A nontrivial infinite class of complete root-two sequences follows without searching periods. For a,k,t>=2 let L=kta, p=(k(t-1)+1)a, R=S_p(z) S_k(z^a). The coefficients count k intervals of length p starting at multiples of a. They are positive throughout, r_0=r_1=1, and r_j<=r_(j-1)+1<=2r_(j-1); hence defining c_j=2r_(j-1)-r_j, c_L=2 gives a valid PLRS with root 2. Now
    S_L/R * S_p = S_a(z) S_t(z^(ka)).
The RHS consists of t disjoint length-a intervals, with all coefficients 0 or 1. The Brown gaps are a periodic binary sequence, with fraction of ones (p-ta)/p>0. The family includes non-doubling complete root-two sequences of arbitrary length and density of positive gaps tending to one as k,t grow. It is not a new original question count.

## 4. Proof of Theorem B for lambda=2

If the first d+(M+1)^d gaps are nonnegative, they lie in [0,M] by (2). Among the (M+1)^d+1 overlapping length-d states, two coincide. Deterministic forward recurrence yields completeness. As r_j<=2r_(j-1), M+1<=2^L-L<=2^L. This gives the stated uniform second term, independent of cyclotomic factoring.

## 5. Proof of Theorem B for lambda != 2

If any gap through L+1 is negative, the desired bound is immediate. Otherwise induction with Brown inequalities gives h_n<=2^n for 0<=n<=L. In the initial defining recurrence h_j>=c_j (because h_0=1), hence c_j<=2^j. Also c_1=1. Define f(x)=sum c_i x^(-i). Since f(1)>=2 and f(4)<=sum_(i=1)^L 2^(-i)<1, strict monotonicity gives 1<lambda<4. Define x_n=h_n/lambda^n and p_i=c_i/lambda^i. For n>=L, x_n=sum_i p_i x_(n-i), with p_i>=0 and sum p_i=1. All x_n remain between the min and max of the first L values; these lie in [4^(-(L-1)),2^(L-1)].

If lambda>2, the integer dyadic denominator gives f(2)>=1+2^(-L). But f(2)=sum p_i(lambda/2)^i<=(lambda/2)^L. Bernoulli's inequality with its strict extra terms shows (1+2^(-L))^(2^L)>2. With n=2L(L-1)2^L it follows that
    h_n/2^n >=4^(-(L-1))(lambda/2)^n >1.
If all gaps through n+1 had been nonnegative, Brown induction would give h_n<=2^n, a contradiction. This index is below L+4L^2 2^L.

If lambda<2, then f(2)<=1-2^(-L), and |f'(x)|<=L f(x)/x<=L on [lambda,2]. Thus delta=2-lambda>=2^(-L)/L. In this case x_n>=2^(-(L-1)) and p_1=1/lambda>=1/2. For any state consisting of L consecutive x values ending at x_n, each of x_(n+1),...,x_(n+L) is a convex combination of the old state in which x_n has coefficient at least p_1^L>=2^(-L): expand the lag-one chain until x_n, while all other branches have nonnegative weights. Therefore all new state values lie in an interval of diameter at most (1-2^(-L)) times the old diameter (extract the common weight 2^(-L) on x_n). After K=4L*2^L disjoint blocks the diameter is at most 2^(L-1)exp(-4L)<=2^(-2L)/L; the last inequality follows from (3L-1)log 2+log L<=4L. Every subsequent x stays in this final interval by convexity. For n>=L-1+KL, both x_n and x_(n+1) are in it, and
    x_(n+1)/x_n <=1+2^(-L-1)/L <=1+delta/lambda.
Hence h_(n+1)<=2h_n, and b_(n+1)-b_n=2h_n-h_(n+1)>=0. If the gap at index n=L-1+KL and all earlier ones are nonnegative, then the whole sequence passes. The corresponding 1-based test horizon is L+4L^2 2^L, as claimed.

The bound establishes explicit decidability for all coefficient lengths, not merely an existence argument based on finiteness of initial coefficient choices. It is much larger than the known lower bound, and neither its optimal exponential order nor the location of the worst principal-root sector is settled.

## 6. Proof of Theorem C and exact enumeration

The accompanying C++ program recursively chooses the coefficients in order. With initial h_0=1 and partial total s=sum_(i<j) h_i, the source recurrence is h_j=base+c_j, where base=(1 if j<L else 0)+sum_(i<j)c_i h_(j-i). Nonnegative gap b_j is equivalent to c_j<=1+s-base. Enumerate all integers in this range, starting at 1 for j=1,L and at 0 otherwise. A branch rejected here fails Brown by term L+1, which is <=2L-1 for L>=2. Thus no excluded branch can be a counterexample. Every terminal coefficient vector passing the first L+1 gaps is enumerated exactly once. For the stationary recurrence (1) the program checks the exact negative gap, positivity of a full L-state, a repeated nonnegative L-state, or the nonnegative-forcing shortcut. It aborts on arithmetic guard violation; reaching the finite loop limit without a terminal certificate is counted unresolved, never complete.

The following run on 2026-12-13 had no overflow and no unresolved case:

| L | Prefix-valid vectors | Certified complete | Repeating-state subset | Latest first negative among other enumerated vectors |
|---:|---:|---:|---:|---:|
|2|2|2|0|none|
|3|6|5|0|5|
|4|22|18|0|7|
|5|107|89|0|9|
|6|652|575|0|11|
|7|5954|5315|0|13|
|8|80503|74649|1|15|
|9|1764975|1657391|1|17|
|10|61306076|59147908|0|19|

All first negative gaps found are at or before 2L-1. Thus the classification is exhaustive over unbounded input coefficients, using the proved finite prefix range, rather than a bounded coefficient sampling. All arithmetic fits exact signed 128-bit intermediates, with stored gaps guarded at 10^18 and coefficients <=2^L by the prefix argument. The finite run is not end-to-end formally verified in Lean; proof of coverage and terminal certificates is given above. Reproduce: g++ -O3 -std=c++17 finite_test_agent45.cpp -o finite_test45; ./finite_test45 10. A77's length-13 witness and quadratic lower-bound theorem remain separate author contributions.

## 7. Priority and next steps

The primary source's indexed PDF text was checked (PDF page-image service failed); source Conjecture 3.7 is now addressed by A77, not counted again here. The exact periodic/cyclotomic classification and explicit all-length horizon are companion theorems; scoped priority and independent review remain required. Search the two unresolved lengths, then seek sharper upper bounds or superquadratic delay constructions. The finite state bound is deliberately crude; do not infer a quadratic upper bound from A77's example.
