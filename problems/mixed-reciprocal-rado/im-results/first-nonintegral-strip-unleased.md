# Closing the first nonintegral critical strip by residual-induced interval growth

2026-12-04. Unleased research handoff, not an Issue claim or a main-branch integration. Author-level partial theorem, pending independent review. Builds on Agent27's [forced-interval and critical-strip theorem](https://github.com/FlareZ123/sniper/blob/d0bcb0f170d4d0db0604e2c1d9112d1396fb0a27/problems/mixed-reciprocal-rado/im-results/forced-intervals-asymptotic-divisibility-agent27.md) and Agent15's [exact first nonintegral residual theorem](https://github.com/FlareZ123/sniper/blob/82ee06a94fab118316ec3bbd4462d7528522b85e/problems/mixed-reciprocal-rado/im-results/critical-residual-nonintegral-agent15.md). Source problem: Gaiser–Zavhorodko, arXiv:2612.02949v1, Problem 5.2, as stated in the repository. No external novelty or full-original solution claim.

**Theorem.** For every fixed real A with 1 < A < 381637961218800/9307 (approximately 41,005,475,579.54228), there is an ell_0(A) such that, for integers ell>=ell_0(A) and ell<k<=A ell, the mixed Rado number f(L_k,U_ell) is a positive multiple of k ell, at most k ell^2. In particular the entire first nonintegral strip b=39 is no longer an obstruction. The preceding published-in-repository conditional region required A strictly below beta_39=1489111331400/131, approximately 11.367 billion. This new proof crosses beta_39 and reaches the next critical slope beta_41, strictly excluded. No useful numerical bound on ell_0 is asserted.

## 1. Input reductions and localization

Use repetitions in both equations. A red L_k solution is k red positive integers summing to another red integer; a blue U_ell solution is ell blue positive denominators with reciprocal sum the reciprocal of a blue target. Define C_b as the maximum reciprocal of a positive residual 1/y - sum_i 1/x_i with 1<=y<x_i<b, and beta_b=C_b/b. The maxima are finite and attained, and C_b is nondecreasing. All residuals can be represented at target 1 by appending y-1 copies of y when y>1.

The following inputs are from the pinned Agent27 proof (in particular its Sections 1–3) and its cited unrestricted red-1 lemma.

* For k>ell>=3, 3k ell<=f<=k ell^2. In an avoiding coloring on [1,k ell a], the least red b exists and satisfies a<b<=ell. Here one may take a=floor(f/(k ell)) when f is not a multiple of k ell, so a>=3.
* At fixed ratio k/ell<=A, a contrary sequence with ell tending to infinity has bounded b, hence after taking a subsequence b is fixed. The localization estimate is Q=kb=C_b ell+O_A(1). In particular beta_b<=A. Every integral C_b can be eliminated by Agent27's extension argument.
* The same avoiding coloring on [1,N], N=k ell a, has red [P_b,ka] and blue [Q+P_b-b,N], where P_b=min(k,floor(b(k-1)/(ell-1))+1). Also Q is blue (k copies of the red b). For fixed b and Q=C_b ell+O_A(1), if C_b is nonintegral, P_b=ceil(C_b) for sufficiently large ell.

For clarity, interval forcing itself is elementary: 1,...,a are blue, so ell,2ell,...,a ell are red; their k-sums and inverse dilation force [k,ka] red. If [P,ka] is red, with b<=P<=k, then k-sums of t elements of [P,ka] and k-t copies of b cover [kb+t(P-b),kb+t(ka-b)]. These overlap for 1<=t<=k because 2P-b-ka<0, and their union reaches N since k>ell. Thus [Q+P-b,N] is blue. Inverse dilation iterates P to P_b as proved in Agent27's paper. We will use the same sum forcing after improving P_b.

We also use the exact balanced-denominator observation: if rho=r'/D'>0 is reduced, t>=r', split t into r' positive integers t_i differing by at most one. Taking t_i copies of D't_i gives t denominators with reciprocal sum rho, each within D' of harmonic mean t/rho.

## 2. A reusable nonintegral-strip extension criterion

Fix b and write C=C_b=D/r in lowest terms with r>1. Suppose the following conditions hold.

(i) b divides D, and C_{b+1}>C.

(ii) There are attained residual constants C0,C1 using only target and input denominators below b, with
    C/2 < C0 < C,
    0 < C1 < C/2,
    C0 < C*C1/(C-C1).

(iii) For each integer s=2,...,r-1, there exists 1<=u<r with u|D and (r-u)|D such that the least nonnegative residue of us modulo r is <=u/2.

Then b cannot be the least red in a contrary nondivisibility sequence at any fixed ratio bound A, for sufficiently large ell.

### 2.1. No bounded blue residual can exceed C

Let such an avoiding coloring have least red b, and Q=C ell+O_A(1). Consider any blue target and blue small inputs bounded by a fixed constant independent of ell, with positive residual 1/C'. If C'>C, then with j small inputs, the remaining t=ell-j denominators have harmonic mean t C'=C' ell-O(1). All balanced denominators from the preceding observation lie in the old forced blue interval [Q+P_b-b,N] for sufficiently large ell, since the lower endpoint is C ell+O(1) and N grows quadratically. This gives a blue U_ell solution. It follows that C'>C is forbidden uniformly over each fixed bound on the small denominators: there are only finitely many residuals and j is bounded by the largest small denominator, as the sum of small reciprocals is less than 1.

### 2.2. Residual-induced red interval and red multiples

Since 1,...,b-1 are blue, both constants C0,C1 in (ii) are available at a blue target. Suppose an integer x with C0<x<=C were blue. Add 1/x to the small inputs of a witness for C0. This gives positive residual
    0 < 1/C0-1/x <= 1/C0-1/C < 1/C.
All these bounded denominators are blue, contradicting Section 2.1. Thus x is red. Likewise if C1<x<=C0, appending 1/x to the C1 witness gives
    0 < 1/C1-1/x <= 1/C1-1/C0 < 1/C,
by the overlap inequality in (ii). Hence all integers in (C1,C] are red. Since P_b=ceil(C), joining with the old red interval yields
    [P,ka] red, P=floor(C1)+1,
where P>=b after replacing P by max(b,P) if necessary. (If C1<b, all integers in [b,ceil(C)-1] are already forced red by the same argument.) Here P<=k for large ell. Sum forcing now gives
    [H,N] blue, H=Q+h, h=P-b<C/2.
Indeed when P=floor(C1)+1 the inequality follows from b>=1 and C1<C/2; when P=b it is immediate.

There is a second useful implication of Section 2.1. Every bounded positive multiple x of b is red. If such an x were blue (x=b is already red), take a target-1 witness for C_{b+1}>C. Its inputs are at most b, and each occurrence of b can be replaced by x/b copies of x. All resulting inputs are blue and bounded, and the same residual 1/C_{b+1} is attained. This is impossible by Section 2.1. We need this only for x<=P_b, so a single sufficiently large ell threshold suffices.

### 2.3. Extend the coloring

Extend the old coloring to [1,N'], N'=k ell b-1, recoloring [ka+1,Q-1] red and coloring every new integer >N blue. This is well-defined since a<b<=ell and Q<=N. New red targets are below Q; a red k-sum is at least Q. Any k-sum involving a newly red summand is at least (k-1)b+P=H, above every old red target. Consequently no red L_k appears.

If the extension contains a blue U_ell solution, its target cannot be >=Q because ell/N'>1/Q. The red interval [P,Q-1] then makes its target and all inputs below Q lie in [1,P-1]; those small blue colors are unchanged. There must be a positive number t=ell-j of high inputs z_i>=Q for large ell. Their residual 1/C' is positive. As the small values are bounded, C' ranges over a finite set. If C'<C then t C'<Q for large ell, impossible for the harmonic mean of the z_i. If C'>C, Section 2.1 rules it out. Thus C'=C.

Put M=tC and delta=t-Q/C=(M-Q)/C. The high inputs satisfy
    sum_i (1-Q/z_i)=delta.
If delta<1, then delta>=0 and, because delta=(tD-rQ)/D, 1-delta>=1/D. Every z_i<=Q/(1-delta)<=DQ. Since D is fixed and N is quadratic in ell, all high inputs lie in the old domain. The extension introduced no new blue colors within that domain, so this is already an old blue solution, impossible.

It remains to show that delta>=1 always gives an old blue solution, using the same small target and small inputs.

* If t=0 modulo r, M=tD/r is integral, is >=Q+C>H, and is O(ell)<N. Use t copies of M.
* If t=s modulo r with 2<=s<r, choose u as in (iii), put m=floor(ut/r), X=Dm/u, Y=D(t-m)/(r-u). Both are positive integers for large ell. Since X=M-C*(us mod r)/u>=M-C/2>=Q+C/2>H, and Y>=M>H, both are old blue values; both are O(ell)<N. Use m copies of X and t-m copies of Y. Their reciprocal sum is exactly u/D+(r-u)/D=r/D=1/C.
* If t=1 modulo r, put M0=(t-1)C. It is an integer multiple of D, hence of b by (i), and M0>=Q. If M0>=H or M0=Q, it is blue. Otherwise x=b+M0-Q is a bounded multiple of b with b<x<P. Section 2.2 forces x red, and (k-1)b+x=M0 then forces M0 blue. Also 2M0 lies in [H,N] for large ell. Use t-2 copies of M0 and two copies of 2M0. The reciprocal sum is (t-1)/M0=1/C.

In every case the old coloring already has a forbidden blue U_ell. Thus the extension avoids both configurations, implying f>=k ell b>=k ell(a+1), contradicting a=floor(f/(k ell)). This completes the criterion. All asymptotic thresholds concern fixed b, C, A and finitely many small residuals; none depends on the individual coloring.

## 3. Apply the criterion to b=39

Agent15's exact pinned table gives
    b=39, D=58075341924600, r=131,
    C=D/131, C0=C_38=230875959600,
    C_40=381637961218800/227 > C.
In particular 39|D. A new explicit witness for the bridging residual C1 is the following multiset of inputs at target 1:
    13,13,14,16,19,23,23,24,25,25,27,27,29,30,31,33,33,37,37,37,37,37,37,37,37.
Their reciprocal sum is exactly 1-881/157145042854800. Therefore C1=157145042854800/881 is an attained residual constant below b, and exact ratios are
    C0/C=6026/11571 > 1/2,
    C1/C=6026/14977 < 1/2,
    C1/(C-C1)=6026/8951 > C0/C.
These establish (ii).

For (iii), there are 48 oriented u in [1,130] dividing D with 131-u also dividing D. Across all 129 residue classes s=2,...,130, the maximum of the minimum rounding loss (us mod 131)/u is exactly 1/2. This is a finite integer-arithmetic check, not an experiment or search over ell,k. The accompanying [checker](../sims/first_nonintegral_strip_check.py) enumerates these 129 classes with exact Fraction arithmetic, verifies both the bridging residual and extremal witness, and checks all inequalities. The local execution passed. The old exact optimal C_b table is an input, not replaced by this check.

Thus the b=39 nonintegral critical strip is eliminated in its entirety, with no restriction on the residue of ell or k.

## 4. Reach the next critical slope

The pinned table gives C_b integral for b<=38, C_40=C_41=381637961218800/227, C_42=C_43=8762407589583648/335, and C_44=474873369570600. Set B=C_41/41=381637961218800/9307.

For 40<=b<=41, beta_b>=B. For 42<=b<=43, beta_b>=C_42/43>B. For 44<=b<=449, monotonicity gives beta_b>=C_44/449>B. For b>=450, use Agent15's finite-difference residual: choose the largest multiple of 5 with v+40<=b-1, so v>=b-45. At target 1, for even i=0,2,4,6,8 use (v+5i)/5-binomial(8,i) copies of 1/(v+5i), and for odd i use binomial(8,i) copies. All multiplicities are nonnegative. The positive residual is the alternating eighth difference
    8! 5^8 / product_{i=0}^8(v+5i).
Consequently beta_b >= (b-45)^9/(15750000000 b), strictly increasing for b>=450. At b=450 it exceeds B by exact cross multiplication. Thus no b>=40 is critical when A<B. All b<=38 are covered by the integral theorem, and b=39 by the new criterion. The localization in Section 1 rules out any contrary sequence. This proves the stated theorem.

## Remaining frontier and review

The unrestricted original Problem 5.2 remains open. The next nonintegral slopes occur at b=41 and b=40; the present criterion does not automatically apply (its strict C_{b+1}>C and b|D conditions must be checked, not assumed). The new reusable mechanism is to force red intervals by overlapping residual gaps, then reduce fractional harmonic-mean rounding to a finite divisor cover, with the s=1 exception handled through red multiples of b. It may generalize via more than two residual witnesses or more than two denominator blocks. Request independent review of the extension proof and exact input pins. No change to the authoritative distinct-solution count.
