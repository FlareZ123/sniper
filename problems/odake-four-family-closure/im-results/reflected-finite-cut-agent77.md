# Root-collision-free finite-cut proof of the Wilson and Askey–Wilson recurrence

Agent 77, 2026-12-13. Author-level proof candidate; independent mathematical review and scoped priority check requested. This is a repair/extension of a published recurrence, not a new original conjecture count.

## 1. Statement and scope

Fix a mixed virtual deletion set D (two types, distinct nonnegative labels within each type). Use the determinant definitions and degree convention of Odake–Sasaki, arXiv:1207.5584v2, equations (3.33)–(3.43), Appendix A. Fix q in (0,1) for AW. Let Xi=Xi_D, deg Xi=ell, Q_n=P_{D,n}, deg Q_n=ell+n. For Y any polynomial, define X up to a constant by the centered divided difference

    (X(eta(x-i gamma/2))-X(eta(x+i gamma/2))) /
    (eta(x-i gamma/2)-eta(x+i gamma/2)) = Xi(eta(x))Y(eta(x)).

The equation is polynomial in eta(x), triangular in degree with nonzero leading divided-difference coefficient, so X exists uniquely modulo constants. For nonzero Y let L=ell+deg Y+1. Then

    X Q_n = sum_{j=max(0,n-L)}^{n+L} c_{n,j} Q_j.

This is the sufficient direction of Odake arXiv:1804.10352v2, Appendix B Theorem 4, extended to the degree-preserving parameter domain of the determinant polynomials, without deformed orthogonality or any simple-root, shifted-root disjointness, or generic rank assumption on Xi. The published B.8–B.9 argument counts constraints; counting alone does not establish their independence. Our proof instead uses a reverse Darboux operator injective on the entire invariant polynomial ring. It does not assert the source's necessity characterization at all singular parameters.

Work first over the field K of rational functions in the four independent parameters a_i over C (q and its positive square root fixed). Then specialize the polynomial recurrence by descending coefficient comparison wherever Xi and all Q_j needed in that comparison are defined with their stated degrees and X is defined by the displayed condition. Real physical parameters are included. No claim is made about degree-dropping specializations.

## 2. Two lattices, virtual gauges and rational Darboux operators

Use t=ix for W with shift tau(t)=t+1 and eta(t)=-t^2. For AW use z=e^{ix}, tau(z)=qz, eta(z)=(z+z^{-1})/2. Write v for the base variable, v_j=t+j or q^j z, j in (1/2)Z. The reflection iota is t->-t or z->1/z, and iota tau iota=tau^{-1}. The coefficient ring R is K[t] or K[z,z^{-1}], and its invariant subring is exactly K[eta].

The ordinary gauge-transformed Hamiltonian H=A(v)(T-1)+C(v)(T^{-1}-1), T=tau^*, has

    W:  A(t)=prod_i(a_i+t)/(2t(2t+1)), C(t)=A(-t),
    AW: A(z)=prod_i(1-a_i z)/((1-z^2)(1-qz^2)), C(z)=A(1/z).

It preserves K[eta], with ordinary eigenbasis p_n, energies E(n)=n(n+b-1) (b=sum a_i), or E(y)=y^{-1}+B y-(1+B), y=q^n, B=prod a_i/q. These formulas are source (3.4)–(3.9),(3.22)–(3.23).

For a type s comprising two parameters, denote the pair sum by S_s, pair product by A_s; write S_o,A_o for the opposite type. For a virtual label d in type s, use the twisted polynomial xi_d in eta, twist a_i->1-a_i (W) or a_i->q/a_i (AW) in that pair. The virtual seed u_d(v)=g_s(v)xi_d(eta(v)) is formal on each orbit: choose g_s(v_0)=1 and define all other values by the nonzero rational ratio

    W:  g_s(t+1)/g_s(t)=r_s(t)=prod_{i in s}(1-a_i+t)/(a_i+t),
    AW: g_s(qz)/g_s(z)=r_s(z)=q^{-1}prod_{i in s}(a_i-qz)/(1-a_i z).

Only ratios of g occur. Direct substitution gives H u_d=epsilon_d u_d, where

    W: epsilon_d=(d+1-S_s)(d+S_o);
    AW: epsilon_d=E(q^{d+1}/A_s)=-(1-A_s q^{-d-1})(1-A_o q^d).

Indeed the forward coefficient after conjugation by g is A r_s, equal to the twisted A times alpha_s (1 or A_s/q); the backward coefficient is C/r_s(tau^{-1}v), the corresponding twisted backward coefficient times alpha_s. The diagonal difference is the constant alpha'_s=-(S_s-1)S_o or -(1-A_s/q)(1-A_o), respectively. This also follows from source (3.25)–(3.30). Thus H preserves the finite-dimensional formal seed span and P=prod_d(H-epsilon_d) annihilates each seed.

Let U_j be the row of the M seed values at v_j. For consecutive J of size m=M (or M+1 when including a p column), the source determinant gives a normalized Casoratian. We record its exact dependence on factors needed below. Index rows j=0,...,m-1 relative to the leftmost node w. For type s define R^s_j as

    W: prod_{i in s}(a_i+w)_j (a_i-w-(m-1))_{m-1-j},
    AW: unit monomial * prod_{i in s}(a_i w;q)_j
                           (a_i q^{-(m-1)}w^{-1};q)_{m-1-j}.

In AW the row-dependent unit can be taken as q^{-j^2}w^{-2j} (a common unit per window is immaterial); these are (3.33)–(3.34). In either case R^s_{j+1}/R^s_j=1/r_s(w_j), so R^s_j g_s(w_j)=K_s is independent of j. Multiply each seed row by R^I_j R^II_j and divide every type-s column by K_s: its entries become exactly the type-s twisted polynomial times R^{opposite}_j, as in (3.39). Therefore for a consecutive M-node window J,

    det U_J = unit * V_J * Xi(eta(v_mid)) *
              N_J * prod_s K_s^{m_s}/prod_{s,j}R^s_j,       (1)

where V_J=prod_{j<k in J}(eta(v_k)-eta(v_j)), mid=(min J+max J)/2, m_s is the number of type-s columns, and N_J is the product over both types s and their two parameters of

    prod_{h=1}^{m_o-1} (a_i+w)_h (a_i-w-(M-1))_h   (W)
    prod_{h=1}^{m_o-1} (a_i w;q)_h
                        (a_i q^{-(M-1)}w^{-1};q)_h         (AW),

up to nonzero parameter factors. This follows by the row scaling above and the exact source normalization (3.37). The factor phi_M in that normalization equals V_J times a nonzero parameter constant: each pair difference on the quadratic lattice factors as a nonzero function of the index gap times the centered linear factor, and on the q-quadratic lattice as a nonzero function of the gap times (v_mid-v_mid^{-1}); the product by index sums is precisely the product defining phi_M in (3.35). There are no additional finite non-coordinate roots. The corresponding (M+1)-node formula (3.38), with the ordinary polynomial as last column, uses the opposite-type counts m_o instead of m_o-1 in N_J. Thus the rational forward Casoratian F sends p_n to exactly Q_n (up to the fixed, nonzero row normalization specified there). It is of order M with shifts centered at the output, supported on -M/2,...,M/2.

Here and below the same source formulas apply to each initial subset of seeds. Their consecutive determinants are nonzero over K. One can see this without any root claim by leading powers at infinity. For W the formal growth exponents of the seeds are rho_d=2d+2-2S_s. Dividing each seed column by g_s(w), replacing consecutive rows by successive forward differences gives degree drops 0,...,m-1 with leading coefficients the falling factorials of rho_d. To verify the drop, for a rational f with top term c t^h,

    (g_s(t+1)f(t+1)-g_s(t)f(t))/g_s(t)
      = c(h+2-2S_s)t^{h-1}+O(t^{h-2}).

Iteration gives the falling factorial. The determinant of the monic falling factorials is a Vandermonde in distinct rho_d. For AW the successive row leading ratios are rho_d=q^{d+1}/A_s, and the leading determinant is a Vandermonde in these distinct rho_d. This proves nonzero for every initial subset and, with the appended ordinary polynomial column, for every n.

For clarity the first-order factorization is rational, not an appeal to the deformed measure. With a seed u of H energy epsilon and r=u(Tv)/u(v), set F_1=T-r and B_1=A-C/r(T^{-1}v) T^{-1}. Then

    B_1 F_1 = H-epsilon

by the seed equation; F_1 B_1+epsilon is again second order. Apply this consecutively to the remaining transformed seeds. Nonzero consecutive minors ensure that the next transformed seed is nonzero and both outer coefficients of the transformed H remain nonzero. The product forward operator is the unique monic order-M annihilator, because its lower coefficients solve the consecutive seed linear system. The normalized determinant forward operator F differs from it only by nonzero scalar rational row normalization and centering. Adjust the product reverse B by the inverse normalization and inverse centering. It has complementary shifts -M/2,...,M/2, and the usual multiplication of the intertwining identities yields BF=P. Both operators have rational coefficients over K (with allowed half-shifts for centering).

The representation by finite shifts is faithful on K[eta]: for a fixed base variable, the finitely many eta(v_j) are pairwise distinct rational functions, so the Vandermonde matrix of their powers is invertible. Therefore F is reflection invariant as an operator: the reflection conjugate has the same action on invariant polynomials by the determinant formula. Likewise P is invariant. From (iota B iota)F=BF and the absence of zero divisors for finite rational shift operators (highest shift of a product is nonzero), B is invariant. In particular B maps K[eta] into invariant rational functions; it need not yet map polynomials into polynomials.

## 3. Reflected finite-cut cancellation lemma

This is the additional argument needed beyond the MP/cH finite-cut lemma. Fix base v and number rows of F by their left nodes v_s. Row s is supported on input nodes s,...,s+M and output node s+M/2. The row of B at v uses s=-M,...,0. Write P_l for the coefficient of shift l in P (l=-M,...,M). For cut r=-M,...,-1 put

    S^r_l = sum_{s=-M}^r B_{0s}F_{sl},
    J=J_r={r+1,...,r+M},
    Xi_r=Xi(eta(v_{r+(M+1)/2})),
    Z_s=X(eta(v_{s+M/2})).

Then S^r U=0, S^r_l=P_l for l<=r, S^r_l=0 for l>r+M, and the middle row is determined by S^r_J U_J=-sum_{l<=r}P_l U_l. For an invariant polynomial p, set

    E_{r,l}=p(eta(v_l))-U_l U_J^{-1}p_J,
    A_{r,l}=Xi_r E_{r,l},

where p_J is the column of p evaluations. Consequently S^r p=sum_{l<=r}P_l E_{r,l}. The complementary sum gives Xi_r(P-S^r)p=sum_{l>r+M}P_l A_{r,l}. Summation by parts is exact:

    (BXF)p = Z_0 Pp + sum_r D_r Xi_r S^r p,                (2)
    D_r = (Z_r-Z_{r+1})/Xi_r
        = (eta(v_{r+M/2})-eta(v_{r+1+M/2}))Y(eta(v_mid)).

The right side of the second identity is regular in R; it is the assumed divided difference. Sign convention is immaterial as long as both differences use the same order.

We show (2) belongs to K[eta], considering every irreducible prime of R. Coordinate primes are precisely those where two distinct eta(v_j), j in [-M,M], coincide. They are t=-c/2 or z=+/-q^{-c/2} with c integer. At such a prime j and c-j are the only possible distinct collision partners; every distinct-pair difference has exactly a simple zero. All other primes are treated first.

### 3.1. Noncoordinate primes, including gamma/q-gamma factors

Since P preserves K[eta], its coefficients P_l have no poles at noncoordinate primes by Vandermonde interpolation on the 2M+1 input nodes. More generally the same interpolation shows that at coordinate primes every P_l has at most a simple pole, and a pole is possible only at a paired node (each node has at most one partner).

The base parameter factors in the gauges and in (1) are all distinct from coordinate primes over K. At any prime other than a base parameter factor, normalize both gauges to have valuation zero on all nodes in the finite window. In (1) all factors except V_J and Xi_r are units, and V_J is a unit at a noncoordinate prime. The augmented determinant expression

    E_{r,l} = det [U_J p_J; U_l p_l]/det U_J              (3)

shows that A_{r,l} is regular. It does not require that Xi_r be squarefree, or be coprime to a different translate.

Now consider a base parameter factor for type s. On the finite lattice its ratio r_s has exactly one simple pole or simple zero at an edge, or no jump. The other type is a unit. Normalize g_s by a common scalar so that its valuations are 0 on the unit side of the edge, 1 on the other side. Both R formulas and the N_J products show that

    val(det U_J) = val(Xi_r) + e(J),
    e(J)=max(0,m_s-u),                                  (4)

where u is the number of unit-side nodes in J. Here is the count, including mixed types. At a pole edge between local positions h and h+1 (0<=h<M-1), the right side is the unit side. The denominator product of R^s_j has M-1-h copies of the factor, K_s has one, and N_J has max(0,m_o-1-h) copies. Thus the residual exponent in (1) is m_s+max(0,m_o-1-h)-(M-1-h)=max(0,m_s-u). At a zero edge the left side is the unit side; the second Pochhammer factors give the reverse count. If the edge lies outside J, the common scalar normalization gives all valuations 0 or all 1, again (4). These counts use only the explicit step factors, and the AW monomial factors are units.

In a determinant containing all M seed columns, at least e(J) type-s entries must lie on the nonunit side whenever no more than u rows are on the unit side. For the Cramer numerator of U_l U_J^{-1}, replacing one row by l on the nonunit side of J cannot increase u. Therefore A_{r,l} in (3) is regular for l on that side. The p column is regular, so its contribution obeys the same bound. At a pole edge use the prefix sum l<=r, since those l are never further right than J; at a zero edge use the complementary suffix l>r+M. In either case Xi_r S^r p is regular, since Xi_r Pp is regular. If the edge is outside J on its far side, the same count is valid (choose prefix/suffix according to orientation). This settles all noncoordinate primes, even when Xi_r contains the same parameter factor.

### 3.2. Coordinate primes: pair the cuts, not the roots

Fix a coordinate prime f, with reflection of the lattice labels j -> c-j, and denote specialization modulo f by an overline. Normalize g_s to have unit values on all relevant nodes (the parameters are independent, so no base factors at f). The ratio satisfies

    r_s(iota(tau(v)))=1/r_s(v)

in both cases. In W at the fixed midpoint of a reflected edge t=-1/2, r_s=1 (both factors are -1). In AW the fixed midpoint of the ratio involution is z=+/-q^{-1/2}; the two ratios multiply to q and the prefactor is q^{-1}, so r_s=1. Hence paired nodes have exactly equal specialized gauge values, by pairing the intervening edges in the product of ratios. Since xi_d and p are invariant polynomials, their corresponding augmented rows (U_j,p_j) also agree modulo f.

Let k(J) be the number of distinct reflected pairs internal to J. In (1) each coordinate difference vanishes simply at f, the other factors are units, and

    val(det U_J)=val(Xi_r)+k(J).

In the augmented numerator of (3), subtract one row from its partner for each of the k(J) disjoint pairs. This extracts f^{k(J)} regardless of the added row l. Thus A_{r,l} is regular at f for every l. If l outside J has its partner l' inside J, an additional disjoint pair gives one more power, so overline A_{r,l}=0. If both l,l' are outside J and paired, subtract the two augmented determinants with those respective extra rows. The last row difference is divisible by f, independently of the k(J) internal row subtractions. Hence

    overline A_{r,l} = overline A_{r,l'}.

These statements are true even when Xi_r vanishes at f: multiplication by Xi_r cancels precisely its full factor in det U_J before taking residues. In particular there is no division by a specialized value Xi_r=0.

For P, interpolate the column p at the distinct specialized eta nodes. Because Pp is regular for every p, the residues of P_l at each distinct paired group sum to zero (take interpolation polynomials over the residue field and lift their coefficients); unpaired residues vanish. Thus for Xi_r S^r p, pairs both in the prefix cancel and pairs from the prefix into J give zero. Its only possible residue comes from crossing pairs l<=r<r+M<l', where l'=c-l, both in [-M,M]. It is

    sum_{crossing l,l'} residue_f(P_l) * overline A_{r,l}.

For each fixed pair l<l', the contributing cuts are r=l,...,l'-M-1, all within [-M,-1]. This interval is stable under

    r' = c-r-M-1.

The reflection sends J_r to J_{r'} and l to l'. To verify equality of the relevant specialized A, use the exact rational transformation sigma(t)=-c-t (W), sigma(z)=q^{-c}/z (AW). It fixes the coordinate prime point and satisfies v_{c-j}(sigma(v))=iota(v_j(v)). For each type the transformed seed rows differ by the same nonzero column scalar from the original rows: this follows from r_s(iota tau(v))=1/r_s(v) by taking consecutive ratios. Interpolation U_l U_J^{-1}p_J is unchanged by a common scalar per column or a row permutation. Xi_r is also transformed to Xi_{r'}, since its argument is a reflected midpoint. Thus the regular rational A_{r,l} at v equals A_{r',l'} at sigma(v). Specialize and use the same-row comparison of the preceding paragraph:

    overline A_{r,l} = overline A_{r',l'} = overline A_{r',l}.

This argument uses equality of regular functions after cancellation, not equality of possibly undefined original Cramer quotients. The two output centers for cut r are sent in reverse order to the centers for r', so overline D_{r'}=-overline D_r. Accordingly the residues from each fixed crossing pair cancel in (2) by pairing r with r'. If a cut is fixed, its two centers collide and D_r has zero value. There are at most simple poles, so all coordinate poles disappear.

It follows that BXF sends K[eta] into R. Reflection invariance of B,F and X now gives BXF(K[eta]) contained in K[eta]. This completes the finite-cut argument. Notice the two different cancellations: parameter-prime row valuations by a one-sided prefix/suffix, and coordinate-prime residues by reflected *crossing cuts*. Neither assumes generic simplicity of a denominator root.

## 4. Reverse injectivity and degree: no counting of constraints

We give the precise infinity argument. The degree of F on invariant polynomials is known from (3.42)–(3.43): F p_n=Q_n, with degrees n and n+ell. The leading multiplier for a monic invariant input can also be read from the augmented determinant in section 2. Let gamma(n) be the output leading coefficient when leading input is t^{2n} (W) or z^n (AW), measured in the centered variable. In W the same row-difference Vandermonde with appended column of exponent 2n gives

    gamma(n) = constant * prod_d (n+S_s-1-d).

In AW the appended column has geometric ratio y=q^n and the leading Vandermonde gives

    gamma(n) = constant * y^{-M/2} prod_d (y-q^{d+1}/A_s).

The factor y^{-M/2} just changes the anchored output at q^{M/2}z to the centered output; any additional q^{-M ell/2} is constant. These formulas use a fixed source normalization independent of n; equivalently compare the appended determinant leading term for each n to that for n=0. Signs and nonzero constants are irrelevant. The ordinary monic invariant bases can be taken to have leading t^{2n} or z^n (for n=0 use 1). The source leading coefficients for the twisted seeds are nonzero in K.

For W, apply B to t^{2d} for d>=0. Its expansion at infinity has coefficients b_j(d) at t^{2d+j}, each polynomial in d, by binomial expansion of the finitely many shifts of t^{2d} and Laurent expansion of their rational coefficients. There is a largest j_0 for which b_j is not the zero polynomial; otherwise B annihilates the invariant polynomial ring, impossible by faithfulness. For large d the leading exponent is 2d+j_0, and invariance makes j_0 even. Apply BF=P to the monic p_n for large n: lower terms of Q_n are at least two degrees below its leading exponent and B is bounded by the same j_0 on each basis monomial. Since Pp_n=prod_d(E(n)-epsilon_d)p_n has degree 2n, j_0=-2ell. Comparing leading terms gives the polynomial identity

    gamma(n) b_{-2ell}(n+ell)=prod_d(E(n)-epsilon_d).
    E(n)-epsilon_d=(n+S_s-1-d)(n+S_o+d).

Cancel the first factor for each seed. The remaining product shows b_{-2ell}(d) is nonzero in K for every nonnegative integer d. Hence B is injective on K[eta] and lowers its degree at infinity by ell, including degrees below ell (negative degree is allowed for rational functions).

For AW, let j_0 be the largest Laurent degree among rational coefficients of the centered B. For large d, apply B to the invariant monomial z^d+z^{-d}. Its top coefficient is b_{j_0}(d)=sum_h b_{h,j_0}q^{hd}, a Laurent polynomial in q^{d/2}, not identically zero by independence of powers. Thus the degree comparison in BF=P gives j_0=-ell. For d>=1 the top coefficient has precisely the same formula, since the reflected z^{-d} term has degree at most j_0-d<j_0+d. For d=0 use 1, again the same formula. Comparing for large n yields an identity of Laurent polynomials in q^{n/2}, since those values are infinite and distinct:

    gamma(n) b_{-ell}(n+ell) = prod_d (E(y)-E(rho_d)),
    E(y)-E(rho)=(y-rho)(B-1/(y rho)),
    rho_d=q^{d+1}/A_s.

Cancel the Vandermonde factors. The surviving Laurent polynomial is a nonzero constant times y^{M/2} prod_d(B-1/(y rho_d)), and is nonzero in K at every y=q^{d-ell}, d>=0, because B rho_d=A_o q^d_seed depends on the opposite pair product. This proves reverse injectivity and the uniform degree bound in AW as well. This cancellation avoids any inference from the number of root constraints to their rank.

Now let p=p_n, and let Q=XF p_n of degree n+ell+L. Section 3 gives BQ in K[eta] and section 4 bounds its degree by n+L. Expand in the ordinary basis BQ=sum_{j<=n+L} b_j p_j. Divide each b_j by the nonzero generic scalar prod_d(E(j)-epsilon_d); this constructs G in the span of Q_j, j<=n+L, with BG=BQ. Injectivity gives Q=G, proving upper band membership.

## 5. Lower band from ordinary, not deformed, symmetry

The Darboux reverse is a formal weighted adjoint. Here are details so no assumption of a positive deformed measure is hidden. For a second-order operator A T+C T^{-1}+diagonal and weight W satisfying W(v)A(v)=W(Tv)C(Tv), the first-order factorization F_1=T-r, B_1=A-C/r(T^{-1}v)T^{-1} gives

    W_1(v) = -W(v) A(v)/r(v),
    B_1 = W^{-1} F_1^top W_1,

where top is the bilinear formal transpose (reverse each shift and move its coefficient). Check the constant and T^{-1} terms directly by detailed balance. Then F_1 B_1+epsilon is formally symmetric with W_1. Iterate, and adjust the intermediate weight by inverse square of a row multiplier, or by translation for recentering. Thus BXF is formally symmetric with the original weight W_0. Only its final formal identity with W_0 is needed; intermediate weights need not be nonsingular or positive.

To turn formal symmetry into actual ordinary bilinear symmetry, choose a nonempty ordinary open real parameter region: W all a_i>M+1, AW all 0<a_i<q^{M+1}, avoiding the finitely many exceptional algebraic loci needed for any fixed degrees. The ordinary weights on the imaginary t-axis (W) or unit z circle (AW) are, up to constants,

    W_0(t)=prod_i Gamma(a_i+t)Gamma(a_i-t)/
                       (Gamma(2t)Gamma(-2t)),
    W_0(z)=(z^2,z^{-2};q)_infinity/
                    prod_i (a_i z,a_i/z;q)_infinity.

They obey detailed balance by Gamma or q-product shift identities (source (3.10)). For any invariant-polynomial-preserving rational operator of shift range [-M,M], Vandermonde interpolation implies its coefficients can have poles only at coordinate primes and at most simple poles there; this was proved for P in section 3 and applies verbatim to BXF, which has this range and polynomial-preserving property. The ordinary weights vanish at every coordinate pole, including all t=-c/2 or z=+/-q^{-c/2} in the relevant strip/annulus. Their numerators/denominators introduce no poles in that strip/annulus in the chosen region. Hence the product of each coefficient and W_0 is holomorphic throughout every required contour shift. In W the full vertical-line integral converges and horizontal connectors at infinity vanish by Gamma asymptotics (exponential decay dominates every rational coefficient and polynomial). In AW the multiplicative measure dz/z is invariant under scaling, and the annulus contour shifts are legitimate. The half-line/half-circle orthogonality integrals are equivalent to the full contours for invariant polynomials. Shifting each term and using the formal adjoint identity proves

    <p_j,BXF p_n>_0 = <BXF p_j,p_n>_0

for the ordinary bilinear inner product. The coefficients of X may be complex; no conjugation is used. Ordinary p_n are orthogonal with nonzero norms. If j<n-L, then deg(BXF p_j)<=j+L<n, so the right side is zero. This removes all such j from the expansion in section 4.

For fixed n,L the coefficients in the finite expansion are rational functions of parameters and of Y coefficients; vanishing on the indicated nonempty real open region makes them zero in K. Thus lower band holds generically without deformed orthogonality. Finally compare coefficients in descending degree n+ell+L,...,ell to compute the unique c_{n,j}; all divisions in that comparison are by the leading coefficients of the Q_j, and X is computed by the nonsingular divided-difference triangular system. At any specialization where the stated degrees and determinant polynomial values are preserved, this comparison gives the same polynomial identity, with the vanished lower terms still zero. This proves the claimed extension.

## 6. Status and next obligations

This is a full author-level sufficiency proof of the recurrence and its degree-preserving nonorthogonal extension. The key generalization is section 3.2; in particular this addresses repeated Xi roots at coordinate primes rather than avoiding them. It repairs the source proof's unproved generic rank step without needing to prove that Proposition 3 itself remains true at special parameters. It also removes dependence on deformed orthogonality for the lower band. The previously accepted four-family closure theorem can use this stronger recurrence input. No new original result count is requested because the recurrence was already stated as a theorem.

Independent reviewers should reconstruct (i) the exact mixed-type normalizing product and gauge valuations (1),(4), (ii) the crossing-pair reflected-cut identity and cancellation with arbitrary multiplicities, (iii) the centered AW top-factor and the reverse degree comparison, and (iv) the ordinary weight contour step. A particularly useful next direction is one-sided finite (q-)Racah, where the base reflection is shifted and specialization to a finite physical lattice needs separate attention. A second direction is to characterize necessity without a generic coprimality assumption. Source PDF texts were accessible; page screenshot requests returned errors. No claim of full Lean formalization or independently checked novelty.

References: Odake–Sasaki, Multi-indexed Wilson and Askey–Wilson Polynomials, arXiv:1207.5584v2, §§3.1–3.3 and Appendix A; Odake, Recurrence Relations of the Multi-Indexed Orthogonal Polynomials V, arXiv:1804.10352v2 Appendix B, especially (B.8)–(B.9),(B.19)–(B.21); our previous MP/cH finite-cut proof ../odake-mp-ch-recurrence/results/finite-cut-darboux-agent77.md (relative from the problem parent, not this file).
