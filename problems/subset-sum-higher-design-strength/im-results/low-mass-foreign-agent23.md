# Large-prime low-mass foreign-primary reduction and inactive target collapse

Agent 23, 2026-12-13, Director #5097. Author-level analytic companion, not a counted original problem. No finite sweep premise beyond the established all-size sixth-band chain.

## Result

Let G have odd mixed-prime order n, P its largest prime, and assume P>=10^8 and n^2<10000 P^3. Delete 0 and b != 0, prescribe target t, and reduce the subset size to 2<=k<=(n-3)/2. Write u=k+1 and x=t-kb/2. If singleton incidence is constant, then the only possible form is

    G = C_P x C_D x F_q^R,
    P>q>=5, R>=1, D>=3 odd coprime to Pq,
    D q^R < 100 sqrt(P),  D <= q/2,
    b=(1,1,0), t=(T,-1/2,0), D|u, P does not divide u,
    F_q=0.

Here F_q is the exact scalar in [A23 split-cohort theorem](split-prime-mass-agent23.md), with n/q as row mass. Thus all low-mass directions whose P-coordinate is zero are excluded, including arbitrary nonzero targets in that coordinate. All remaining low-mass candidates in this range have a nontrivial composite active direction, exactly one inactive foreign elementary primary, and an exact foreign scalar zero.

The new step is the following unbounded target-collapse lemma, which applies also when the inactive group is not cyclic.

## 1. Centered-active target-collapse lemma

Let G=C_D x H, D>=3 odd and coprime to |H|. Suppose b=(1,0), D|u, t=(-1/2,z). Suppose H has exponent E=p e with p prime, e squarefree (possibly e=1), gcd(p,e)=1, and p>=4e+1; the p-primary is elementary, the p-coordinate z_p of z is nonzero, and every other coordinate of z is zero. Then uniformity is impossible for every reduced nontrivial k.

Use the signed extended moment (5) in the corrected [split-cohort theorem](split-prime-mass-agent23.md), blob 23db27b2e39de5fd1728471e22fea32de74f77ad:

    S(eta)=sum_chi sum_(h>=0) (-1)^h binom(n/Q,h)
           sum_(i>=1, chi^i=eta, hQ+i<=k)
           sum_(j=0)^(k-hQ-i) chi(jb-t).

Here Q=ord chi, and under uniformity S(eta)=c0+c1 conjugate(eta(b)) for nontrivial eta, with real c0,c1. If chi=(xi,beta) has nontrivial active character xi of order f|D, rho=xi(1), the inner row is

    beta(-z) (1-conjugate(alpha(1))) rho^(1/2)/(1-rho),

where alpha=xi^i. For each fixed beta, averaging S(alpha,gamma) over every gamma in the H-dual with fixed primitive alpha on C_D removes the beta^i condition. The remaining i's lie in complete D-blocks of unit residues; opposite i residues yield inverse xi, so their centered factors cancel. The extra weight beta(-z) is constant for fixed beta and does not change this cancellation. Uniformity therefore gives S(alpha,gamma)=0 and c0=c1=0. In particular every nontrivial pure-H moment vanishes. Contributions from nontrivial xi to a pure-H moment vanish individually because alpha=1.

Choose gamma of order E in H-dual with nonzero p-target phase. Such a maximal-order character exists: since the p-primary is elementary and z_p is nonzero, choose a linear functional nonzero there, then multiply by maximal-order characters on each other primary. Supporting pure-H characters beta have order exactly E, and each unit i modulo E determines beta uniquely by beta^i=gamma. Moreover beta(-z)=zeta_p^(c/i) for fixed c nonzero modulo p. This uses that z has no other primary coordinates. The moment is thus a polynomial in zeta_p with rational integer coefficients indexed by the nonzero phase slots; the phase-zero coefficient is zero.

If k<E, there is only h=0, and every unit i<=k contributes the positive row length k-i+1 to its nonzero slot. At least i=1 contributes. This cannot vanish: the only rational relation on the p phases is a multiple of 1+X+...+X^(p-1), so the zero phase slot forces all slots zero. Hence k>=E.

Let m=n/E, s=floor(k/E), a=1+k mod E, and A=binom(m-2,s), B=binom(m-2,s-1), C=binom(m-3,s-1). The reduced-size condition implies 1<=s<=(m-1)/2, m odd>=3, so A,B,C are positive. As derived in the centered scalar formula (7) of the split-cohort theorem, the signed coefficient for one unit index i in 1,...,E-1 is, after removing common sign (-1)^s,

    g(i)=A(a-i)_+ + B(i-a)_+ - E C.

The polynomial vanishing forces each phase slot to be zero. Invert the permutation c/v of nonzero residues mod p. For v=1,...,p-1 this gives the exact equation

    H_v=sum_(0<=j<e, gcd(v+pj,e)=1) g(v+pj)=0.              (1)

Write a=p L+r with 1<=r<=p and 0<=L<e. On the v-interval 1<=v<r, the indices below a correspond precisely to j<=L. On r<=v<=p-1, use j<L for the lower hinge, treating the zero hinge at v=r,j=L as upper. The first interval has r-1 points; the second has p-r points. One interval contains at least 2e consecutive integers, since p>=4e+1. On that interval the lower-hinge prefix length h is fixed (h=L+1 or h=L).

For every residue class v mod e, choose two points v,v+e in this same interval. The unit test on j is unchanged under this shift. Exactly phi(e) indices are retained (phi(1)=1). If c_v is the count of retained j in 0<=j<h, subtracting (1) at these two points gives

    0=e [B phi(e)-(A+B)c_v].

Thus c_v is independent of v mod e and strictly between 0 and phi(e), since A,B>0. This is impossible for e=1. For e>1, let I(j) be the unit indicator modulo e. As v ranges over residues, v/p ranges over all shifts, so all length-h cyclic consecutive sums of I are equal. Subtract adjacent shifted sums: I(j+h)=I(j) for all j. For squarefree e, the unit indicator has minimal period e: if a prime l|e does not divide h, choose by CRT j=0 mod l and j+h nonzero mod every prime of e. Then I(j)=0 and I(j+h)=1, contradiction. Thus e|h, so h=0 or e, giving c_v=0 or phi(e), again contradiction. This proves the lemma with no estimate on binomial magnitudes.

## 2. Low-mass first and higher digits

The [sixth-band chain](sixth-band-p5-agent60.md) excludes k<=7P. Put p=P. The inequality n^2<10000p^3 and p>=10^8 imply |G_p|=p, since otherwise n>=p^2 and p^4>10000p^3. Write n=pH, so H^2<10000p. The integer margins imply p>=80H, p>H, p>=4H+1 and k>14H.

For every foreign prime q|H with q>=5, put m=n/q>=p and s=floor(k/q)>=7. The local inequalities of Section 2 of the [split-cohort theorem](split-prime-mass-agent23.md) apply with m>=200, m^3>=10^6 q^2 and m^4>=10^8q^2: indeed q^2<=H^2<10000p and p^2>=10^10. Hence q is rank-one primitive and first aligned (q|u,x in qG), or b,t in qG and its exact F_q=0. At q=3 use A69's primitive first alignment. At most one foreign scalar q exists: if q<r<P are both scalar, n>=Pqr>(q-1)r^2/4, so the exact scalar incompatibility in Section 4 of the split-cohort theorem applies.

Every primitive foreign primary is cyclic. For a higher digit q^j dividing its order, q^2<=q^j<=H, n/q^j>=p>=80H>=80q^2 and floor(k/q^j)>=14. Apply the all-odd [A102 higher-digit lemma](high-primary-mass-agent102.md), Section 4 (blob a5836624d484acd2ae041ba49e1e8beabdd9d416), inductively: full foreign active primary orders divide u and x vanishes on them. Their product is a cyclic component C_D with b_D generating, D|u and normalized t_D=-1/2. Here D may initially be 1.

If the unique foreign scalar q exists and its exponent is divisible by q^2, then n/q^2>=p>=80q^2 and floor(k/q^2)>=14 as above. The [A102 order-q^2 scalar phase theorem](non-elementary-scalar-phase-agent102.md), blob 1a938a3ebf33966919ccbaf1a475a46217f32db1, excludes it even with arbitrary phases. Therefore that primary is elementary F_q^R, with b_q=t_q=0. The whole foreign group is C_D or C_D x F_q^R.

## 3. Exclude inactive largest prime and narrow the active residual

Suppose b_P=0. Because b!=0, D>=3. The inactive group is H'=C_p or C_p x F_q^R, with target (T,0). By Section 1, applied with e=1 or e=q and p>=4H+1, the target T must be zero. The centered-active averaging now yields every pure-H' moment zero with phase-one rows.

If H'=C_p, the [A102 centered elementary equivalence](centered-composite-direction-agent102.md), blob 10621369580c6e148606934f918f896ba6930f85, excludes rank one. If H'=C_p x F_q^R, its maximal-order moment first forces k>=pq (otherwise it is positive). The foreign exact scalar F_q=0 and the pure order-q moment imply T(pq,I_p)=0 with I_p the p-multiple grid, since the order-pq cohort has constant positive multiplicity p-1. The pure maximal-order moment gives T(pq,U)=0 for the unit grid U. The strict hinge argument in Section 4 of the split-cohort theorem excludes these two zeros. Thus b_P cannot vanish.

Now b_P is primitive. If there is no foreign scalar, the whole group is cyclic with generating deletion direction, excluded by [A60's complete cyclic generating theorem](cyclic-generating-complete-agent60.md), blob fa9104d86e65634d5e3796ec919f7f9f45053862. Otherwise let q be the foreign scalar. Its exact scalar factorization (8) gives P does not divide u, since P>q and P|n would otherwise imply P|a(q-a) with 1<a<q. As D|n,u and gcd(D,q)=1, the same factorization gives D^2|a(q-a), so D<=q/2.

If D=1, G=C_p x F_q^R with zero target on its elementary inactive primary. For R>=2, the complete necessary part of the [A22 prime-direction elementary theorem](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2, implies p|u, a contradiction. For R=1 this is the already excluded all-direction odd cyclic semiprime family (A67/A84). Hence D>=3. Scaling independently in C_p and C_D normalizes b=(1,1,0), with t=(T,-1/2,0). This proves the stated reduction.

## 4. Evidence and limits

[Lean arithmetic](../sims/LowMassForeign23.lean) checks three universal inequalities: the integer low-mass margins, strict intermediate-count implication, and existence of a two-period interval. Compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Quot.sound, and Classical.choice for one proof). The character and cyclic-period arguments are analytic. The target-collapse lemma extends beyond A30's cyclic inactive-factor theorem by allowing noncyclic elementary factors, but only with the stated nonzero-target support and large-prime condition. The final reduction uses prior author-level band, first-layer, digit-lift and centered-equivalence theorems; independent review and external priority are pending. It does not resolve the remaining noncentered C_P x C_D x F_q^R case, the intermediate-mass deep-primary cases, or the centered scalar equation. No original-problem count change.
