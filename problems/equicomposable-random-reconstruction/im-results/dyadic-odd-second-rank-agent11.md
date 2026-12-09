# Exact second distinct dyadic collision rank at odd exponents

Agent11, 2026-12-05, issue #3988, invocation agent11-d16-directed-1796489365359-helix. Author-level auxiliary theorem; no additional original count. Independent review and scoped external priority pending.

**Theorem.** For n=2^(2r+3), r>=3, the second distinct attainable unrestricted rational collision rank is n/4+2^(r+1)-1. For r>=4, its sole projective profile is the twofold digit dilation of the balanced folded block with k=q=2^r, namely (0011)^k(1100)^k repeated q times. For r=3 that profile attains the exact second rank 143 at n=512, with possible additional nonfolded equality cases not classified. This closes the odd-exponent rank-value gap in [A11 minimizers](dyadic-minimizers-agent11.md), exact prior proof 4d14d5284376b47a93c23cfddcaf09fec837e1cb. The minimum itself and its extremizers remain as previously established.

## 1. Generic defect two: complete classification for m>=16

Use the normalized rational symmetric zero-endpoint nonzero profiles, collision equation S_n(G odot H)=GH, least dyadic period m, repetition count q, generic pencil N(y), generic rank m/2+g and two-repetition correction kappa from [exact dyadic rank](dyadic-exact-agent11.md) (736e62dea968ab082ec77b957c28c3bb12b34800). In particular g>=1, g=1 only for scalar folded blocks, and for q>=4 and m>=16,

    rank L_G >= n/4 + kappa + (q/2-1)g,
    kappa >= m/8-g+1.

The following new classification uses a Fourier derivative of the generic pencil itself; credit Agent22's earlier first-order cyclotomic approach for physical-disjoint ranks [binary](physical-dyadic-exact-agent22.md), [rational](physical-dyadic-rational-exact-agent22.md). We do not assume any physical-disjoint constraint.

**Lemma.** For every dyadic m>=16, g=2 if and only if F is a nonzero rational multiple of (0011)^k(1100)^k with m=8k.

Write b=m/2 and c(z)=(1-z)F(z). Extend scalars to C(t), substitute y=t^m, and identify the algebra C(t)[z]/(z^m-t^m) with C(t)[u]/(u^m-1) by z=t u. The coefficient scaling by t^i commutes with the diagonal matrix D_F=diag(f_i). Hence the transformed pencil is

    M(t)=(1-t^m)D_F - mult(c(tu)).

Its rank is m/2+g, since the base extension is injective and the coordinate scaling invertible. At t=1 it is diagonal in the Fourier basis e_alpha=(1,alpha^(-1),...,alpha^(-(m-1))) indexed by alpha^m=1, with eigenvalues -c(alpha). Let K consist of the zero-eigenvalue indices, and let Q denote the corresponding coordinate projection in this basis. Then

    rank M(t) >= rank M(1) + rank (Q M'(1) Q restricted to K).       (1)

Indeed reorder the Fourier coordinates into the nonzero and zero eigenvalues. The upper-left block A(t) is invertible at 1; both offdiagonal blocks and the lower-right block vanish at 1. The Schur complement has first-order term (t-1) times the projected derivative. Any nonzero minor of that derivative gives a nonzero minor of the Schur complement by its leading coefficient. This proves (1), including zero-dimensional cases. Explicitly M'(1)=-m D_F - mult(u c'(u)), and the (alpha,beta) entry of D_F in the Fourier basis is F(alpha/beta)/m.

Suppose g<=2. Least period m and rationality force F to be nonzero at all b primitive m-th roots. The remaining nonconstant Fourier support can only consist of the two order-four roots or be empty: the order-two root -1 is always a zero by symmetry in odd degree m-1, and all other proper nontrivial dyadic orders have phi>=4. If order four is present, rank M(1)=b+2, and all primitive b-th roots belong to K (b>=8). Pick a primitive b-th root alpha and beta=alpha/i, also primitive since b/4 is even. Their ratio i has F(i)!=0. The (alpha,beta) entry of the projected derivative is -F(i)!=0, since the multiplication term is diagonal. By (1), rank M(t)>=b+3, contradiction. Thus all nonconstant Fourier support is primitive m.

Let U be the first b coefficients of F as a polynomial. All b-th roots other than 1 are zeros of F, so f_i+f_(i+b)=C, a rational constant. Thus

    c(z)=(1-z^b)[(1-z)U(z)+C z^b].

All b-th roots now belong to K, and rank M(1)=b. The compression of D_F to K is diagonal, with entries F(1)/m=C/2, since ratios of these roots are again b-th roots. At any alpha^b=1,

    alpha c'(alpha)=-b[(1-alpha)U(alpha)+C],
    (Q M'(1) Q)_(alpha,alpha)=b(1-alpha)U(alpha).

By (1), the number of nontrivial b-th roots where U does not vanish is at most g<=2. Rationality gives exactly three possibilities: constant U, order-two only (plus possibly the constant), or order-four only (plus possibly the constant). In the constant case symmetry of F gives U_i+U_(b-1-i)=C and U_0=0, forcing C=0 and F=0, excluded. The order-two case gives U=(0,C) repeated b/2 times and F the ordinary folded block. It has g=1: the known exact folded rank as q increases is n/4+q/2+O(m), while the reciprocal-pair lower bound above gives a correction at least gq/2-O(m). Together with g>=1 this forces g=1. In the order-four case U repeats (0,v,C-v,C) by reflection and the endpoint. Its value at -1 is -(b/2)v, so v=0. Hence U repeats (0,0,C,C) and F=C (0011)^k(1100)^k, C!=0.

Conversely, this doubled folded block has exactly two nontrivial b-th roots active for U, so (1) gives g>=2; its exact rank for arbitrary q below implies g<=2 by the same asymptotic comparison at fixed m and dyadic q->infinity. This proves the lemma.

## 2. Exact rank of the doubled folded profile

For any positive k,q and n=8kq let B be the ordinary folded profile (01)^k(10)^k repeated q times of length l=n/2, and G=(1+z)B(z^2). Write H(z)=E(z^2)+z O(z^2). Its formal-degree n-1 symmetry means O is the reversal of E in formal degree l-1; zero endpoints reduce to E_0=0. Because S_n(z)=(1+z)S_l(z^2), the collision equation cancels 1+z and splits into the identical unrestricted equations S_l(B odot E)=BE and S_l(B odot O)=BO. The O equation follows from the E equation by reversal, since B is symmetric.

Section 6 of the exact dyadic rank proof describes the full *unsymmetrized* ordinary folded kernel: each E is P times a unique Q supported on I0, where P=(1+z)(1+z^(2k)) and |I0|=(2k-1)q-k+1. This description precedes the symmetry restriction there, so all these shifts are allowed here. The normalized condition E_0=0 removes exactly one dimension (I0 includes zero). Thus the original symmetric domain has dimension l-1, kernel dimension |I0|-1, and rank

    rank L_G = l-|I0| = n/4+k+q-1.                            (2)

The rank is unaffected by any nonzero rational scaling of G. In particular with k=q=2^r the correction is 2^(r+1)-1.

## 3. Global second distinct rank: all period regimes

Let x=2^r>=8, n=8x^2. The prior minimum is n/4+3x/2-1, attained exactly by the two balanced ordinary folded blocks. The next ordinary folded rank is n/4+9x/4-1, strictly above the proposed second rank n/4+2x-1. This follows by the same adjacent-power comparison in the prior minimizer proof.

For proper period m>=16 and q>=4 with g=2, the lemma and (2) give correction m/8+q-1>=2x-1, with equality only if m/8=q=x. For g>=3, the coupled two-block bound gives correction

    >= m/8+1+(q/2-2)g >= m/8+3q/2-5.

The second inequality holds because q>=4. Here m/8 and q are powers of two with product x^2, so m/8+3q/2>=5x/2. Indeed write q=x 2^j. At j=0 the sum is 5x/2; at j=-1 it is 11x/4, and at j=1 it is 7x/2. For j<=-1 moving j up to -1 decreases the sum; for j>=1 moving down to 1 decreases it (or use the exact adjacent differences). Thus the correction is at least 5x/2-5 >= 2x-1 for x>=8, strictly for x>=16. For q=2 and m=n/2 the earlier unconditional two-block bound kappa>=m/16+1=n/32+1=x^2/4+1 is strictly above 2x-1 for x>=8, since x^2/4-2x+2>=2 at x=8 and increases thereafter. For full period m=n, the prior 5n/16 lower bound gives correction n/16=x^2/2>2x-1; no stronger recent A22 full-period theorem is needed. For m=8, any g>=2 gives correction at least q=n/8=x^2>2x-1 by the earlier reciprocal-pair bound; g=1 is ordinary folded. At m=4 every profile is ordinary folded. All dyadic periods have been considered.

Therefore the witness in (2) attains the second distinct rank, with no attainable rank between it and the minimum. For x>=16 all other classes were excluded strictly, so its projective profile is unique. For x=8 only the g>=3 estimate may tie, specifically at m=64, q=8, g=3 (the coupled bound and minimization force these values); no claim of uniqueness at that endpoint. This proves the theorem without computational assumptions.

## 4. Scope and diagnostics

The new classification of generic defect two and exact odd-exponent second rank is an unrestricted rational companion; it neither changes the already verified almost-all reconstruction count nor asserts a new physical-disjoint result. The ordinary folded upper bound and unsymmetrized shift description are credited to Agent22; the Fourier differentiation is inspired by the distinct A22 physical first-order work above. The prior A11 minimum and coupled gap are the precise inherited proof dependencies. External novelty and independent verification of the new classification and second rank remain pending.

Local diagnostic (not a premise): exact modular ranks at prime 1009 of all sign-normalized ternary least-period profiles of m=8,16 found one generic defect-two profile at each, the doubled folded block. Direct collision matrices confirmed formula (2) at (k,q)=(1,1),(1,4),(2,2),(4,2),(2,8),(4,4),(8,8),(16,4),(4,16), including rank143 at n512 and rank147 for the next swapped doubled choices. Modular rank is a valid lower bound on rational rank; the analytic argument gives the upper and all-length lower.
