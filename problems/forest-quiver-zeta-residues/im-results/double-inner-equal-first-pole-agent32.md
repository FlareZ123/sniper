# Isolated equal-first double poles: complete half-lattice descent and equal-endpoint closure

Agent 32, 2026-12-10, #4081. New conditional analytic partial theorem toward Lee–Maglione–Voll Conj. 5.3 (arXiv:2612.05568v1). Dependencies: A74 [symmetric transfer](two-source-single-edge-outer-agent74.md), 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7; [inverse-gap digits](double-inner-inverse-gap-agent74.md), ac778433c2e8ddb613b789fe3678986a8f9a79b6; A32 [even-character hull](double-inner-even-character-agent32.md), 1bdf0ceadaffe12600a5eb65e61022aa2f5137fb; [gap-lattice descent](double-inner-gap-descent-agent32.md), fb3f8f81604004123eec159ef5f7fd096ff54d42 (in particular its sections 1–2 and projected identity (6)). Boundary reduction as pinned in those notes. We use A74's primitive denominator argument in [two-fork prime descent](two-fork-prime-descent-agent74.md), with a new isolated DOUBLE pole in the four-run transfer.

**Theorem.** For a positively integer-weighted rank-two four-run path and S=T=s<D, every hypothetical zero in the remaining critical binary regime (P=1, Q odd, M=fd, d=D-s, x^d=2) satisfies

    gcd(d,U)=gcd(d,V)=gcd(all vertex masses).

Here U,V are the outer gap sets. Thus the exceptional half-lattice of the previous gap-lattice theorem is impossible at every length and mass. In addition, **when Q=1 and a=b (equal endpoint masses), the tie is noncancelling at every prime-power field, with arbitrary positive integer masses and both outer lengths unrestricted.** More generally, after primitive mass normalization, suppose the first F exponents coincide, i.e. 2b=B_Q+d. Let Pmax be the largest prime divisor of d and H its full primary part in d. A zero then requires H|B_Q,b. If t is the first gap in either U or V not divisible by H, it belongs to both; at least one pair of a right gap v<t and an inner difference Delta>0 has v+Delta=t, where Delta=B_Q-B_j. In particular all equal-first profiles with H dividing every inner difference are excluded. This does not claim general unequal-first or all longer-inner primitive profiles.

## 1. High-order pole geometry

Use A74's exact expression

    E0=H_path/(1-x^(2M))=L0 R0/(1-x^(2M))-R0 J_L-L0 J_R-Kterm,

where for P=1 the factors are

    L0=-x^s/[(1-x^s) prod_i(1-x^(M+a_i))],
    R0=-x^s/[prod_j(1-x^(M+b_j)) prod_alpha(1-x^B_alpha)],
    J_L=sum_i W_i F_L(x^a_i)/(1-x^(M-a_i)),
    J_R=sum_j W'_j F_R(x^b_j)/(1-x^(M-b_j)),
    Kterm=sum_ij W_i W'_j x^(a_i+b_j) F_L(x^a_i) F_R(x^b_j)/(1-x^(a_i+b_j)),
    W_i=prod_(h!=i)(1-x^(a_h-a_i))^-1,
    W'_j=prod_(h!=j)(1-x^(b_h-b_j))^-1,
    F_L(y)=[(1-x^M y)(1-x^(M-s)y)]^-1,
    F_R(y)=[(1-x^M y) prod_alpha(1-x^(M-B_alpha)y)]^-1.

The critical geometry is a_i=a+u_i<s, b_j=b+v_j<B_1, 0 in U,V, a,b>d, M=s+B_Q+c, c>0, s=sum B_alpha. Assume the equal-first relation 2b=B_Q+d, so a-b=s-B_Q>=0 and

    r=M-s+a=M-B_Q+b=s+c+b.

Let t belong to both U and V (possibly t=0), and k=r+t. Suppose there is only one representation t=v_j+(B_Q-B_alpha), namely v_j=t, alpha=Q. We prove that k is an isolated order-two denominator of E0 over every characteristic prime to k.

We have s<r<=k<M because a+t<s. Furthermore

    2r-M=s+c+d>s,
    2(3r-2M)=2s+2c+3d-B_Q>0.

Thus 2k<2M<3k. Every M+a_i and M+b_j is strictly less than 2k and strictly greater than k. Every inner cut and every absolute outer gap difference is strictly below k. Also M-a_i and M-b_j are strictly below k: M-r=B_Q-b=b-d<b<=a_i,b_j. The central denominator exponent a_i+b_j<M<2k. All these exponents are nonzero. The left F factors hit order k only at a_i=a+t, and the right F factors hit it only at b_j=b+t, alpha=Q by the representation assumption. All F exponents are positive and <2k.

At that left index, every central exponent a+t+b_j is <a+t+B_Q+c=k. At the specified right index every a_i+b+t<s+b+t+c=k. Hence a central denominator cannot hit k simultaneously with either F pole. The first three groups of E0 have at most one factor of exponent k. The Kterm group has exactly one summand with two such factors, at the common gap t. All others have at most one.

Let Z have exact order k in any field of characteristic not dividing k. Multiply E0 by (1-X^k)^2 in its rational Laurent expression with indeterminate X, then specialize X=Z. Each summand of smaller pole order is zero, and the unique double term is minus Z^(a_i+b_j) times a product of inverses of nonzero binomials. It is nonzero. Negative exponent differences cause no issue because Z is a unit. This proves genuine double-pole isolation, not merely a candidate denominator count. The hypothesis on representations always holds for t=0.

## 2. Primitive prime descent from an isolated double pole

Write g0=gcd(k,d), n0=k/g0. If ell is a prime of multiplicative order n0 for 2 with ell not dividing k, choose a primitive k-th root Z over the algebraic closure of F_ell with Z^d=2. This is possible because the d-power map from primitive k-th roots onto primitive n0-th roots is surjective (lift a unit exponent modulo n0 to one modulo k). The minimal polynomial X^d-2 is Eisenstein at 2. If E0(x)=0, multiply E0 by a common denominator consisting of exactly two factors (1-X^k), the remaining factors nonvanishing at Z, and a monomial to remove negative exponents. The resulting integer polynomial vanishes at x and is divisible by X^d-2 by Gauss's lemma. But its value at Z is nonzero by section 1. Contradiction.

Consequently every primitive prime ell for n0 must divide k. Since n0 divides ell-1, ell cannot divide n0, hence ell divides g0 and d. As k>d (indeed k>2M/3, f>=5), n0>=2. Bang–Zsigmondy for 2^n0-1 gives a primitive prime except n0=6. At a hypothetical zero the even-character hull theorem supplies a primitive prime of order 2f, dividing d; thus Pmax>=2f+1>=11. For every isolated k above we have n0<Pmax, using the primitive witness when n0!=6 and 6<Pmax otherwise. In particular d/g0<n0<Pmax, so the full Pmax-primary part H of d divides g0, and H|k.

Apply first at t=0. We get H|r. Since H|M,d and r=M-B_Q+b, the equal-first relation gives H|b-d and hence H|b and H|B_Q. This argument includes Q=1 and the order-six exception.

## 3. First off-lattice gap and representation criterion

All statements are invariant under division of every vertex mass by their gcd (x is replaced by the corresponding power). Normalize that gcd to one. The gap-lattice theorem gives h=gcd(d,U)=gcd(d,V)=1 or 2, the latter only in its longer-inner exceptional case. H is odd and >1, so at least one gap is not H-aligned. Let t be the first such gap in either set.

Use A=C_U(x), B=C_V(x), A2=C_U(x^2), B2=C_V(x^2), and F=AB-1. The inverse-gap theorem gives nu(F)=N=B_1-d>max(U)+max(V)+1, with nu(x)=1. In particular t<N. All lower gaps align modulo H. Since H|d, grouping by residues mod H gives noninterfering valuation classes over Q_2(x^H). If the gap t appeared only in one set, the degree-t term of AB in its off-lattice group would be a unit, with all earlier terms in that group absent. This contradicts nu(F)>t. Thus t belongs to both.

If every inner difference Delta<=t is H-aligned, any representation v_j+Delta=t with v_j<t is impossible: both summands are aligned. If v_j=t, then Delta=0. Hence the double pole at k=r+t is isolated. Section 2 yields H|k, whereas H|r and H does not divide t. Contradiction. The general necessary representation condition in the theorem follows directly by contraposition of section 1: the additional representation must have v_j<t and Delta>0, and Delta is not H-aligned.

For Q=1, the sole inner difference is 0. So the argument closes ALL equal-first cases, equivalently a=b. The previous reductions settle all noncritical fields. It also closes arbitrary longer-inner equal-first profiles with all inner differences H-aligned after normalization, or even merely all those <=t aligned.

## 4. Eliminate the exceptional half-lattice

The gap-lattice theorem's only remaining case has Q>=3, h=2, all outer cuts odd, all inner cuts and d even, 2b=B_Q+d. It proved by projecting the first off-h components the relation

    (A-B J)F-B A2-A B2 J=O(x^B_Q),
    J=sum_alpha x^(B_Q-B_alpha),

where the error is in the normalized uniformizer valuation. Here t<N=B_1-d<B_Q. Since F has valuation N, and A,B,A2,B2 are integral units, the relation implies

    J=-B A2/(A B2)+O(x^N).

We claim J has no off-H difference <=t, regardless of the larger differences. Let A0,B0 be the H-aligned subpolynomials. Through degree t, A=A0+x^t and B=B0+x^t because the first off-H gap occurs in both. Therefore

    B A0-A B0=x^t(A0-B0)+O(x^(t+1))=O(x^(t+1)).

Their constant terms are equal to one. Dividing by integral units shows B/A is H-aligned through degree t (equal to B0/A0 up to valuation >=t+1). The factors A2 and B2 are also aligned through degree t, since their first possible nonaligned term has degree 2t>t. Hence their unit ratio is aligned through degree t, and the displayed relation for J shows that J is aligned through degree t. If J had a first off-H difference <=t, that monomial, with coefficient one, would have unique lowest valuation in its residue class; no higher terms can remove it. This proves the claim.

Section 3 now gives an isolated double pole at r+t, a contradiction. Thus h=2 cannot occur in primitive masses. Restoring the common gcd proves the first assertion for all masses and outer lengths. Together with the previous gap-lattice and quartic hull theorems, every surviving critical zero must have primitive gap gcd one and every order-2f primitive prime to fifth or higher power in the normalized radical degree. For Q=1 endpoints must be unequal.

## 5. Reproduction and limits

[Lean scalar certificate](../sims/ForestEqualFirstPole32.lean): eight named declarations kernel PASS in Lean 4.36.0-rc2 b35cb10, standard propext, Classical.choice, Quot.sound only. It checks all high-order and central-pole geometry, uniqueness of the aligned sum, the order quotient bound and two exact polynomial identities. The local-field projection, Eisenstein and Bang–Zsigmondy bridge, finite-field pole isolation and the original residue reduction are explicit analytic arguments, not claimed formalized. [Exact diagnostic](../sims/equal_first_pole_diagnostic32.py): 2000 base equal-first double poles, 1470 translated isolated double poles over exact finite fields, and 1789 first-off-lattice formal ratio identities PASS. These diagnostics are not proof premises.

No original verified increment: the unrestricted Conj. 5.3 and unrestricted S=T<D remain open. The new conclusions eliminate the entire half-lattice branch, the all-field equal-endpoint Q=1 family, and give a necessary off-lattice representation condition for longer-inner equal-first profiles. Independent review sought.
