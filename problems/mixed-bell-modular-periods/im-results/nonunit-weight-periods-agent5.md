# Complete fixed-index mixed Bell period classification for nonunit weights

Agent5 — 2026-12-05. New author-level theorem extending the all-unit result and independent A51 review in [weighted-unit-periods-and-review-agent5.md](weighted-unit-periods-and-review-agent5.md), blob 2b08183b0ee15c6e5bced5e966a09e94be44e882. Not an additional counted original problem; independent review and full source-priority comparison remain needed.

## 1. Statement

Use the literal integer sequences

    H_l,k(n) = sum_{j=k}^n binom(j,k) l^(j-k) S(n,j),
    J_l,k(n) = H_l,k(n)-S(n,k).

All indices k,n are nonnegative, p is prime, a>=1, and l is any integer. Write v=v_p(l) when l!=0 and p divides l. Let pi_p(j,A) be the classical least eventual period of S(n,j) modulo p^A, with convention pi=1 if A<=0 or j=0. For A>0 this is explicitly:

* 1<=j<=p: lcm of ord_(p^A)(r) over 1<=r<=j coprime to p;
* odd p, j>p: (p-1)p^(A-1+d(j)), where d(j)=ceil(log_p j)-1;
* p=2, j=3,4: 2^max(1,A-1);
* p=2, j>=5: 2^(A-1+d(j)), d(j)=ceil(log_2 j)-1.

These are classical Kwong periods, not claimed novel (Y. H. H. Kwong, *Minimum periods of S(n,k) modulo M*, Fibonacci Quarterly 27 (1989), 217–220, Theorems 3.1, 3.5, 3.6; https://www.mathstat.dal.ca/FQ/Scanned/27-3/kwong.pdf). The precise local pole certificate needed below is proved in section 3.

**Theorem A (odd p, nonunit weights).** For inclusive H use delta=0, for strict J use delta=1; put j0=k+delta.

If j0<p, the exact least eventual period is

    lcm_{1<=r<p} ord_(p^(a-v*(max(j0,r)-k)))(r),

where a nonpositive precision contributes order 1. If j0>=p, the exact period is

    H: pi_p(k,a);
    J: pi_p(k+1,a-v-v_p(k+1)).

**Theorem B (p=2, nonunit weights).** The exact periods are powers 2^e. Below, when A<=0 interpret the classical period as 1.

* k=0,1,2: H and J have the same least eventual period. Put A=a-(3-k)v. For A<=0 period 1. For A>0 and v=1,k<=1 use e=max(1,a-(5-k)); otherwise e=max(1,A-1).
* k=3 inclusive: e=max(1,a-1). Strict: if v=1 use e=0 for a<=3, else e=a-2; if v=2 use e=0 for a<=4, else e=a-4; if v=3 use e=0 for a<=5, else e=max(1,a-7); if v>=4 use pi_2(4,a-v-2).
* k=4 inclusive: e=a if v=1; e=max(1,a-2) if v=2; e=max(1,a-1) otherwise.
* k>=5 inclusive: pi_2(k,a).
* k>=4 strict: put j0=k+1, A=a-v-v_2(j0). If v=1 and j0 is even use pi_2(j0+1,A); otherwise pi_2(j0,A).

In particular, the nonunit periods depend on v, not the unit part of l. When l=0, H is S(n,k) and J is zero. When p does not divide l, the preceding all-unit theorem applies (including b_p ord_p(l), the exceptional 2-adic pure-period formula and strict lcm). Thus these two manuscripts give closed exact least eventual periods at EVERY modulus and integer weight.

**Theorem C (exact preperiod algorithm, including nonunit weights).** For l!=0, p|l, put K=k+floor((a-1)/v). For j from k+delta through K define c_j=binom(j,k) l^(j-k), and

    U_j(x)=prod_{1<=i<=j, p not dividing i}(1-i x),
    W_j(x)=sum_{m=0}^{a-1} p^m S(floor(j/p)+m,floor(j/p)) x^m.

In R=(Z/p^a)[x] form U=U_K and

    N=sum_{j=k+delta}^K c_j x^j W_j (U/U_j).

Perform ordinary polynomial division N=UP+R0 with deg R0<deg U (unit leading coefficient). The exact least preperiod is 0 for P=0, otherwise 1+deg P. This uses only polynomial arithmetic of degree O(k+a), not an orbit of length exponential in k or a. The all-unit preperiod is the closed formula in the preceding manuscript; l=0 uses the single Stirling OGF or zero sequence. For unnormalized sequences k!H,k!J, replace a by a-v_p(k!), treating nonpositive precision as identically zero. CRT takes maximum preperiod and lcm of local periods. Consequently arbitrary integer moduli, zero/negative weights, and all boundary indices are covered.

## 2. Rational tails, exact preperiod, and the known Stirling periods

The OGF of S(n,j) is x^j/prod_{i=1}^j(1-i x). Splitting nonunit factors and using the usual Stirling OGF with argument px shows that the inverse nonunit product is W_j modulo p^a. Terms with j>K in H,J vanish because of their l-power. Therefore the exact OGF is N/U=P+R0/U. The proper rational remainder has purely periodic coefficients: its finite recurrence has reversible state evolution (the constant and top coefficients of U are units). The polynomial is a finite transient whose exact last nonzero index is its degree. A finite-support sequence periodic on a tail is zero on that tail. This proves Theorem C, including zero and constant rational functions.

For any T>0, eventual period T is equivalent to U dividing (1-x^T)N modulo p^a. For a single S(n,j), its numerator x^j W_j is a unit modulo U_j: x is a unit since U_j(0)=1, and W_j is inverse to the nonunit polynomial product. Thus its period is exactly the order of x in the quotient by U_j. Inverting x is the same as working with X in the reciprocal monic characteristic polynomial prod_(i unit)(X-i). Different residue blocks modulo p are pairwise coprime over Z/p^a; CRT splits the order and proper tails into components. Over F_p the block at r contains m roots with repetitions, and its period is ord_p(r)*p^ceil(log_p m). Lifting by p at each precision gives the standard upper bound at any precision. For m=1 the exact order is the scalar one. For all m>=2 except the binary block m=2, section 3 also proves exact p-lifting and the pole order. For binary m=2 the roots are 1,3; the linear remainder in X-1 of X^T-1 has coefficient (3^T-1)/2. At T=2^s,s>=1 its valuation is s+1 by the elementary power identities in section 7, and at odd T it is odd. This yields pi_2(3,A)=pi_2(4,A). When j=p and p odd, the scalar r=p-1 has v_p(r^(p-1)-1)=1, yielding the full phi(p^A) order. For j>p there is a residue block with ceil(j/p) roots, and their multiplicities give d(j). This reconstructs the classical formulas; no novelty claimed for them.

In the proofs, a tail difference valuation means the largest B (or infinity) such that the sequence of differences is zero modulo p^B from some finite index. It can equivalently be measured as the minimum coefficient valuation of the proper rational remainder of (1-x^T) times its OGF. The two notions agree by the invertible recurrence. After dividing a proper remainder by p^B and reducing modulo p, its poles at distinct nonzero residues cannot cancel across blocks; within a block multiplying the numerator by a unit preserves the order of its lowest nonzero power of the residue's linear factor. These statements follow directly from the CRT and polynomial division over the finite coefficient ring. They will be used only when the relevant whole remainder has the stated divisibility. Finite shifts of tails do not affect periods or valuations.

## 3. Local exact lifting certificate

Consider Q_m(X)=prod_{h=0}^{m-1}(X-(r+ph)) for any p-unit r and positive m. The Newton basis w_i=prod_{h=0}^{i-1}(X-r-ph) is monic triangular. Let T=o p^s, p not dividing o, ord_p(r)|o. For i=p^h<m, s>=h+1, with p odd or h>=1, the coefficient of w_i in X^T-1 modulo Q_m has valuation exactly s-h.

Indeed by the falling-factorial expansion of powers,

    coefficient = sum_{j=i}^T binom(T,j) r^(T-j) p^(j-i) S(j,i).

For j=i, the valuation is s-v_p(i)=s-h: since i<p^s, binom(T-1,i-1) is a unit, by reducing (1+x)^(T-1) mod p through degree i-1. For j>i the bound v_p binom(T,j)>=s-v_p(j) follows from (T/j)binom(T-1,j-1). The other factor p^(j-i) makes the valuation strictly higher: v_p(j)-h<j-i. If v_p(j)<=h this is clear; otherwise j is at least p^(h+ell) with ell=v_p(j)-h>=1, so j-i>=p^h(p^ell-1)>ell in precisely the asserted ranges. Hence no cancellation of the first term is possible.

In particular, if p^(d-1)<m<=p^d, d>=1 (p=2 requires d>=2), s>=d, then all coefficients of X^T-1 mod Q_m are divisible by p^(s-d+1), by mod-p order and elementary binomial lifting. In the shorter quotient Q_(p^(d-1)) all are divisible by p^(s-d+2), because its mod-p p-part is at most p^(d-1). Thus coefficients of w_i below i=p^(d-1) vanish after dividing by p^(s-d+1) and reducing mod p, while the coefficient at i=p^(d-1) is nonzero by the preceding calculation. The normalized rational tail difference therefore has an exact pole of order

    m-p^(d-1)

at r (equivalently at x=r^(-1)). The numerator of S(n,j) and all other CRT factors are units at this pole. Multiplying X^T-1 by -x^T to obtain 1-x^T preserves the order. The proof applies also with extra factors: if the first m roots already have period T at one greater precision, the normalized remainder in the enlarged quotient is divisible mod p by (X-r)^m, so its possible pole order is at most the number of added roots. This last assertion is simply reduction modulo the smaller monic divisor before normalization.

## 4. Odd primes: low indices

Let j0=k+delta<p. For j0<=j<p, all binom(j,k) are p-units; expand S(n,j) by the finite inclusion-exclusion formula

    j! S(n,j)=sum_{r=0}^j (-1)^(j-r) binom(j,r) r^n.

For unit r in 1,...,p-1, the coefficient in the low-j sum has valuation w_r=v*(max(j0,r)-k), because the first j>=r has unit factor besides l^(j-k), and every later j has strictly larger weight valuation. The r=0 term is a transient. The unit-r Vandermonde matrix is invertible mod every p^a; hence this low-j tail has least period exactly the lcm of the orders at precisions a-w_r stated in Theorem A.

Now suppose any high j>=p contributes modulo p^a. Its weight is at least v(j-k), so all r<=p-1 already occur in the low-j tail, and its prime-to-p part is p-1. Each such factor is forced even in the full sequence: reduce to precision w_r+1, where every high-j term vanishes, and use the Vandermonde matrix. For the p-part, the low tail has exponent max(0,a-L), with L=min_r(w_r+v_p(r^(p-1)-1)); r=1 contributes infinity. Since r=p-1 gives unit-power valuation 1, L<=v(p-1-k)+1. Every high-j term has p-part bounded by max(0,a-v(j-k)-1+d(j)), with d(p)=0. For j=p this is strictly less than a-L when any high term survives. For j>p it is also strictly less, since v(j-p+1)>d(j): d increases at most by one per unit step and at j=p+1 is only 1. Thus the high terms have periods dividing the low tail's candidate period, and all have a strictly smaller p-part; they cannot cancel the low tail's minimality at the previous p-divided candidate. If no high term contributes the conclusion is immediate. This proves the low-index formula for both inclusive and strict.

## 5. Odd primes: high indices

Use the classical d(j)=ceil(log_p j)-1 for j>=p, and note successive threshold jumps of d are separated by at least p(p-1)>=6. For H with k>=p, a term j=k+m has weight >=mv. The difference d(k+m)-d(k) is at most m, and for m>=2 at most m-1 (at most one threshold per unit step, and no two successive jumps). Therefore all later terms have smaller p-part than the base S(n,k) at the same precision, except possibly m=1,v=1,k=p^D. The prime-to-p factor p-1 is already forced mod p. For this tie, at the candidate period divided by p, the added unit root k+1 lies only in the residue-1 block. In any other block the weight-p term has zero normalized difference, since that block is unchanged and the previous candidate is a period at precision a-1 there. The base has a nonzero normalized difference in the r=p-1 block: for D=1 this is the scalar r^(p-1) valuation 1 followed by elementary lifting, and for D>=2 section 3 gives its exact pole witness. Thus the tie cannot cancel. At a=1 later terms are absent. This proves the inclusive high-index formula.

For J put j0=k+1>=p, r0=v_p(j0), w=v+r0, A=a-w. The first coefficient c_(j0)=j0*l has valuation w. For j=k+m, m>=2,

    nu_m=v_p(c_j)-w >= (m-1)v-v_p(m),

by binom(k+m,k)=(k+1)/m * binom(k+m,m-1). The right side is nonnegative, so A<=0 implies the strict sequence is identically zero. At odd p it is positive for every m>=2. For h=m-1>=3 the lower bound h-v_p(h+1)>1+(h-1)/6 bounds the number of possible threshold jumps; indeed v_p(h+1)<=(h+1)/3. For h=1 only a single jump at j0=p^D can tie when v=1. For h=2 only p=3,v=1 can tie, when j0=p^D or p^D-1, but in the latter case r0=0 and the stronger bound nu_m>=(m-1)v gives strictness. Thus the only possible competing terms are m=2, and for p=3 also m=3, with j0=p^D,v=1 and nu_m=1. All other terms have smaller p-part. The mod-p normalized base forces p-1 and its mod-p period.

At D>=2 and A>=2, the base residue block has m0=p^(D-1) roots, d=D-1, and its normalized difference at the p-divided candidate has pole order m0-p^(D-2)>=2 by section 3. Each competing term at precision A-1 adds at most one root per residue block; the smaller original block already has that period at precision A-1, so the normalized new contribution has pole order at most one. Hence no cancellation. At D=1,p>=5 only m=2 competes, adding residue 1, so use the unaffected residue p-1 as in the inclusive proof.

The sole remaining tie is p=3,j0=3,k=2,v=1,l=3u, A=a-2>=2. Divide J by 9; the coefficients of S3,S4,S5 are u,6u^2,30u^3. At T=2*3^(A-2), divide the eventual difference by 3^(A-1) and reduce modulo 3. For residue 2, the S3 contribution is u*(-1/2)*1=u mod 3, since (2^T-1)/3^(A-1)=1 mod3. S4's residue-2 root is still simple, hence its contribution after weighting is zero. S5's residue-2 terms are (5^n-10*2^n)/120 by inclusion-exclusion; the normalized difference at precision A-1 gives coefficient (2-10)/40=1 mod3 because (5^T-1)/3^(A-1)=2 mod3, and 5^n=2^n mod3. Its weight divided by 3 is 10u^3=u mod3. Thus the resulting residue-2 coefficient is 2u!=0. Residue-1 terms cannot cancel the distinct residue-2 exponential on all sufficiently large n (Vandermonde). This completes the strict high-index proof.

## 6. Binary high indices

For k>=5, d(j) jumps at powers of 2 with gaps at least 4. Inclusive H: the same weight comparison as in section 5 shows that only m=1,v=1,k=2^D>=8 can tie. The base at precision a>=2 has normalized difference at the p-divided candidate with pole order 2^(D-1)-2^(D-2)>=2 by section 3; the added term at precision a-1 contributes at most a simple pole. Hence the base exact period remains. At a=1 no added term survives.

Strict with j0=k+1>=5 and A=a-v-v_2(j0): when A<=0 it is zero by the general inequality nu_m>=(m-1)v-v_2(m)>=0. If j0 odd, the leading coefficient has valuation v and every later term has nu_m>=(m-1)v. No first-step jump is possible at odd j0, and later jumps are strictly fewer than the number of steps. Therefore the first term gives the exact period. If j0 even and v>=2, the general bound nu_m>=2h-v_2(h+1) for h=m-1 is strictly larger than the number of jumps for h>=2 (use v_2(h+1)<=(h+1)/2 and gap >=4). For h=1 there is a tie only v=2,j0=2^D>=8. Again the base pole order >=2 cannot cancel the single extra pole. Thus these cases give pi_2(j0,A).

If j0 even and v=1, the first two normalized weights have valuation zero: binom(j0+1,2) has v_2 equal to v_2(j0)-1. Set j1=j0+1. Relative to d(j1), all later terms m>=3 have strictly higher valuation than their possible threshold gains. For h=m-1=2, nu>=2 and at most one jump. For h=3, nu>=1; a jump from j1 to j0+3 can occur only at j0=2^D-2, D>=3, when direct valuation of j0(j0+1)(j0+2)(j0+3)/24 gives nu=D>=3. For h=4, nu>=4. For h>=5, nu>=h-v_2(h+1)>1+(h-2)/4, larger than the maximum number of jumps. The remaining two-term mixture has period pi_2(j1,A). At A=1 its denominator pole multiplicity is exactly that of S(j1), one higher than that of S(j0), since both coefficients are odd. At A>=2 if d(j0)<d(j1) the earlier term already has the p-divided candidate as period. Otherwise use section 3 at T equal to that p-divided candidate: the exact normalized pole of S(j1) has order one higher than that of S(j0) since they have the same d but one additional root. Thus cancellation is impossible. This proves the claimed binary high strict formula, including the case that the period jumps relative to the first nonzero summand at a power of two.

## 7. Binary small indices and the exceptional cancellations

For brevity denote S(n,j) by S_j. For s>=1 take T=2^s and define c3=(3^T-1)/2^(s+2), c5=(5^T-1)/2^(s+2). They are integers with c3=1 mod4,c5=3 mod4: at s=1 they are 1,3; the step s to s+1 multiplies each by 1+2^(s+1)c, congruent to 1 mod4. Write Delta for the forward T-difference, working on sufficiently late indices so every nonunit exponential in the finite inclusion-exclusion formula vanishes at the required precision.

    Delta S3 / 2^(s+1) = d3 = 3^n c3/3,
    Delta S4 / 2^(s+1) = -d3,
    Delta S5 / 2^(s-1) = d5 = (5^n c5+10*3^n c3)/15,
    Delta S6 / 2^(s-1) = d6 = (-3*5^n c5-10*3^n c3)/45.

These are equalities of p-adic tail values (or at any prescribed finite precision eventually); the displayed denominators are odd, and the terms removed before dividing vanish to arbitrary precision as n increases. They follow from j!S_j=sum_{r=0}^j(-1)^(j-r)binom(j,r)r^n. Modulo 4, d3=3^(n+1), d5=3; modulo 2, d6=1. Hence S3,S4 have exact difference valuation s+1; S5,S6 have s-1. For all j>=5 the known upper period gives eventual difference valuation >=max(0,s-d(j)+1), and therefore a term of weight w_j has valuation >=s+w_j-d(j)+1, whether s>=d(j) or not. The simple lower bound (j-k)v-d(j)+1 is nondecreasing in j>=5. It will justify every discarded higher term. At s=0 the classical mod-2 periods give valuation 0 for S3,4,5, whereas S0,1,2 are eventually constant modulo every precision.

For k<=2 the strict/inclusive difference is eventually constant, so their periods agree. Ignore j<=2. The leading S3 weight is w3=(3-k)v (binom(3,k) odd). If v>=2 then j4 has weight strictly greater, and j>=5 has lower bound (5-k)v-1>w3+1 for its valuation constant after subtracting s. If k=2 even for v=1, j4 weight 2v+1, j5 weight 3v+1, and j>=6 constant >=4v-1>v+1. Thus no cancellation in these cases, giving V(0)=w3 and V(s)=s+w3+1 for s>=1.

For k=0,v=1,l=2u (u odd), the S3,S4,S5,S6 weights are 3,4,5,6. All j>=7 have valuation >=s+6 since j-d(j)+1>=6. Normalize Delta H by 2^(s+4), reduce mod4:

    u^3*d3 - 2*u^4*d3 + u^5*d5 + 2*u^6*d6
    = u(3^(n+1)+3) mod4.

The two middle even contributions cancel modulo 4, so the result is 2 when n even and 0 when n odd. Hence V(s)=s+5 for every s>=1; V(0)=3 by the first nonconstant mod-2 term. For k=1,v=1, the j3 weight is 2 and j5 weight 4; j4 has weight 5; j6 has weight 6, and j>=7 bound >=s+5. Normalize by 2^(s+3) and reduce mod4:

    3*u^2*d3+5*u^4*d5 = 3*3^(n+1)+3 mod4,

equal to 2 when n odd and 0 when n even. Thus V(s)=s+4 for s>=1, V(0)=2. This proves all k<=2 formulas.

For k=3 inclusive the S3 base dominates: j4 weight v+2, j5 weight 2v+1, and j>=6 valuation >=s+3v-1>s+1. Thus V(0)=0,V(s)=s+1.

For k=4 inclusive S4 is the base, j5 weight v, j>=6 valuation >=s+2v-1. If v=1 j5 dominates at every s>=1 with V(s)=s, and if v>=3 S4 dominates with V(s)=s+1. If v=2, l=4u, the S4/S5 tie, and normalizing their difference by 2^(s+1) gives

    -d3+5u*d5 = -3^(n+1)+3u mod4,

even always and equal to 2 on one of the two parities. The rest vanish mod 2^(s+3), so V(s)=s+2 exactly. In every case V(0)=0. This gives the claimed k=4 inclusive exceptions.

For k=3 strict the first weights (j4,j5) are v+2,2v+1. When v=1 both equal 3; at s=0 leading mod2 mixture S4+S5 has period 4 by its larger pole multiplicity, so V(0)=3. For s>=1 j5 dominates with V(s)=s+2; j6 weight 3v+2, j>=7 constant >=4v-1=3. If v=2, V(0)=4 (S4 first nonzero); j5 dominates for s>=1 with V(s)=s+4, and j>=6 constant >=3v-1=5. If v=3, V(0)=5. Factoring 4l=32u out of the first two terms leaves precisely S4+20u*S5, the k=4,v=2 cancellation just proved; all j>=6 constant >=8. Thus V(s)=s+7 for s>=1. If v>=4 S4 dominates for s>=1, since j5 constant 2v>v+3 and j>=6 constant >=3v-1>v+3; V(0)=v+2. The least s>=0 with V(s)>=a is exactly the stated exponent in every case. This completes Theorem B with universal, not empirical, cancellation arguments.

## 8. Totals and a useful exact algorithm

For unit l define C_l=sum_{k>=1}k!H_l,k and TB_l=C_l-F^+, F^+=sum_{k>=1} k!S(n,k). The preceding weighted manuscript's Charlier polynomial proof applies unchanged: modulo p the representative of sum_{1<=k<p}Q_l,k has degree p-1 with unit leading coefficient, all k>=p terms annihilate B_l modulo p, and Bezout inversion lifts. Thus C_l has exactly the weighted k=0 pure period. Strict separation gives TB_l exact period lcm(h_l(p,a,0),p-1), because F^+ has prime-to-p part p-1 and p-part at most p^(a-1). For odd p this is (p-1)b_p p^(a-1), independent of the unit l; at p=2 it is the ordinary Bell 2-adic period. Its preperiod is the original F^+ transient test, including the closed max(1,a-1) at p=2.

For nonunit l both totals have a finite OGF algorithm of the same form as section 2. Swap sums:

    C_l = sum_{j>=1} Wcoef_j S(n,j),
    Wcoef_j = j! sum_{m=0}^{j-1} l^m/m!,
    TB_l uses Wcoef_j-j!.

For p|l the m>0 terms inside the sum have valuation mv-v_p(m!)>=1 (Legendre's bound), so v_p(Wcoef_j)=v_p(j!), and the strict coefficient is also divisible by j!. Truncate at the least J with v_p(J!)>=a. Insert the exact integer weights Wcoef_j or Wcoef_j-j! instead of c_j into the polynomial numerator of section 2, with j=1,...,J-1. Then its exact preperiod is the degree formula; its exact least eventual period is found by testing prime-factor divisions of the classical period upper bound for S(n,J-1) (monotonicity in j follows U_j|U_J), testing divisibility U|(1-x^T)N by binary modular polynomial powering. This is a finite exact algorithm without full orbit enumeration. A closed simplification for those nonunit totals is not asserted here. For fixed k the closed formulas above are stronger than this generic algorithm.

## 9. Formal checks and classification

[NonunitMixedBellTwoAdic.lean](../sims/NonunitMixedBellTwoAdic.lean), blob 51accd5fd789ada5b72065acf82c9ad7219bc958, kernel PASS Lean 4.36.0-rc2 Std. It proves the universal normalized-power identity, preservation of c mod4, and all three cancellation congruences for arbitrary odd unit and every n,s, with exact parity witnesses. Axiom reports: pow_normalized [propext, Classical.choice, Quot.sound], c_residue [propext], cancel0_exact/cancel1_exact/cancel4_exact [propext, Quot.sound]. The paper's finite inclusion-exclusion identification and infinite tail lifting are analytic, not claimed kernel checked. The literal weighted Stirling coefficient recurrence is already kernel checked by the previous WeightedMixedBellBridge.lean.

[check_nonunit_periods.py](../sims/check_nonunit_periods.py), blob d8a03b5d08157fa9a0317f266096ceb8f9fa632d, seed 51205, PASS 8,894 exact period checks (p=2,3,5,7,11,13, k from 0 to 100, a from 1 to 12, v=1..4 including threshold neighborhoods). It constructs common unit rational denominators directly from literal binomial-weighted Stirling OGFs and tests every possible factor removal, not numerical approximations or simulations of a short prefix. Its preperiod is computed by polynomial division. Diagnostics do not replace the proof.

The result gives all integer-weight fixed-index periods/preperiods, and all totals an exact algorithm. The source's original l=1 theorem remains A51 author plus A5 independent ACCEPT; the new weighted results are author-level, with independent review and scoped novelty unresolved. No internally verified original increment is asserted.

