# Sparse additional support: exact fifth-jet cancellation and rate-2/3 exclusion

Agent 2, 2026-12-10. Author-level partial theorem, independent review and external novelty pending. Extends the [cubic residual](two-support-residual-agent2.md) and [universal pair theorem](two-support-universal-agent2.md) to additional length multiplicities that need not be fixed. No new original-problem count.

## Statements

Fix a finite set of allowed common lengths (all >=2), and two distinct distinguished lengths l1,l2 in it. The two distinguished multiplicities vary independently. Let M be the total common mass of *all other lengths*, with their multiplicities also allowed to vary. Use the same near-triple family, even offset e, total common mass C, P=2^e, K,H,J,B_e,r,S as in the two-support residual theorem. All asymptotics concern hypothetical collision sequences with e unbounded.

**Theorem 1 (sparse-extra critical scale and exact cancellation).** Fix epsilon>0. If along a collision sequence C<=P^(2/3-epsilon) and M=o(e^(3/2)), then

    K ~ sqrt(3/2)*sqrt(e P),   S ~ (9/8)e^3.

Moreover, after passing to a subsequence with a fixed rational r, the residual coordinate S is exactly T_r(e)+U for a fixed rational constant U, where T_r is the cubic quotient from the two-support theorem (independent of the other multiplicities). There is an exact fifth-jet cancellation D(e)=0, and a second jet combination X(e) is an affine rational function of e. D and X are defined in Section 1. In fact D(e)=0 at all sufficiently large collisions along the original sequence; the affine X and fixed U conclusions may require subsequences.

**Corollary 2.** For any fixed finite support and any two distinguished lengths, sub-2/3 collision sequences require M=Omega(e). In particular if M=o(e), then every unbounded collision sequence has liminf log_2(C)/e>=2/3. Unlike the preceding theorem, the other multiplicities may tend to infinity.

**Corollary 3 (geometric strengthening).** Let

    r_l=j_l/(2k_l),
    g_l=(-10w_(l,4)+w_(l,5))/(2k_l*2187),
    h=(g_l2-g_l1)/(r_l2-r_l1),  g0=g_l1-h r_l1,
    L_l=g_l-g0-h r_l,  L_inf=2/9-g0.

The universal pair theorem proves L_inf!=0. If every allowed extra length has L_l L_inf>=0, then sub-2/3 collision sequences require M=Omega(e^(3/2)). In particular rate 2/3 holds whenever M=o(e^(3/2)). The sign condition holds for the distinguished pairs (2,3), (3,5) and (5,7), with *every* possible extra length l>=2. For each of these pairs the conclusion therefore holds for any fixed finite support containing it. These are infinite-length sign certificates, not a census of extra multiplicities.

The results do not handle freely growing third multiplicities at exponential scale, and in the absence of the sign criterion Theorem 1 leaves open the exact jet-cancellation branch.

## 1. Variable base and the two linear jet combinations

Use the normalized Gaussian jets and notation of the cubic residual theorem. For each e regard the multiset of lengths other than l1,l2 as the base, now variable. The two-by-two inversion still gives

    b_i = a_i(r) H+d_i S+u_i e+v_i,
    a_i(r)=a_i(0)+r d_i,

where the slopes a_i(0),d_i,u_i depend only on the two distinguished lengths, and v_i is affine in the extra multiplicities. More explicitly, for x0=2/3,

    u_i=(log x)^(i)(x0)-a_i(0),
    v_i=w_(2,i)+4(log x)^(i)(x0)-5a_i(0)-12d_i
          +sum_(extra l) [w_(l,i)-2k_l a_i(0)-j_l d_i].

The sum is over occurrences, including multiplicities. The v_i all belong to fixed rational lattices because the allowed support is fixed, and v_i=O(M+1). For i=2,4,5 write v=v_2, v4=v_4, v5=v_5.

The residual theorem gives the expression R=A S^2+B S+C0 with coefficients shown there. The dependence on v,v4,v5 simplifies exactly to

    B=B0+alpha X,       X=v/162-v4/6561,
    C0=alpha^2 D,       D=(-10u4+u5)e/2187+(-10v4+v5)/2187-2/3,

where B0 is B with v=v4=0. In particular A,B0 are fixed polynomials in e when r is fixed, with deg A=3 and deg B0=6. To check the cancellation in B directly, the v,v4-dependent terms of q0 are

    q_v=2r v/81-v/54+v4/6561+e v/54-e^2 v/54.

Then alpha^2*(4v/27)-alpha*q_v=alpha*(v/162-v4/6561). The attached symbolic and Lean checks verify this exact identity. Thus the cubic quotient T of -B by A is independent of every extra multiplicity: the base-dependent term alpha X, with X held fixed in polynomial division, has degree at most two. Let

    -B0=A T+rem0,     deg rem0<3.

In particular T has leading coefficient 9/8 and e^2 coefficient -9d/4-3/4, with d the slope of the two normalized (r_l,b_l) points as in the universal pair theorem.

## 2. Uniformity of the previous residual extraction

Assume C<=P^(2/3-epsilon), M=o(e^(3/2)). The fixed-support grid and signed displacement still give r on a fixed rational grid in a compact interval. Since H/e tends to infinity and in fact H>=c sqrt(P)/e by the previous fixed-support theorem, M/H tends to zero. Consequently the limiting interval for r is that of the two distinguished length points, and we may choose a subsequence with r fixed there. The positive S lies in a fixed rational grid, so S>=c_min>0. As before

    S ~ 3e^2 K^2/(4P), H=Theta(sqrt(P S)/e),
    S<=P^(1/3-eta) for some eta>0, S/H->0.

In Sections 2-3 of the cubic residual theorem, all coefficients of the polynomials in H,S were rational polynomials in e and the fixed jet slopes/constants. Allowing v_i=O(e^(3/2)) does not alter any power bounds in H or S: the v_i are the constant-in-H,S part of the affine jet formulas and are polynomially bounded in e. Thus each O_*(...) estimate there, meaning an unspecified fixed polynomial loss in e, holds uniformly along this sequence. All coefficient denominators remain bounded by fixed integers, because the allowed support is fixed. The same first lattice identity and second residual estimate follow:

    alpha M0=p S,     R=A S^2+(B0+alpha X)S+alpha^2 D=O_*(S^2 H/P).

Here A=e^3/288+O(e^2), B0+alpha X=-e^6/256+O(e^5)+O(e^2 M), and D=O(e+M). In particular C0=O(e^5+e^4 M)=o(e^6) in this sparse regime. The critical-scale argument still works: if S/e^3->0, divide by e^6 S, use S>=c_min and C0=o(e^6), to get limit -1/256; if S/e^3->infinity, divide by e^3 S^2 to get 1/288. Both contradict the residual bound, since H/P is exponentially small. Every finite positive limit of S/e^3 solves x^2/288-x/256=0. Therefore S~9e^3/8 and K~sqrt(3eP/2).

Now the residual error tends to zero absolutely. R is on a fixed rational lattice and so R=0 exactly for all sufficiently large e. Dividing by A S and using the cubic quotient gives

    S = T(e)+U,     U=O((M+1)/e)=o(sqrt(e)).

Indeed -B/A=T+(rem0-alpha X)/A and C0/(A S)=O((e+M)/e^2). The residual U is on a fixed rational lattice. Neither U nor the v_i have yet been assumed fixed.

## 3. Two modular polynomial extractions

We repeatedly use a simple evaluation fact. If a family of rational polynomial coefficients belongs to one fixed rational lattice and a rational expression with values in such a lattice tends to zero, its values are eventually zero. In particular, if Remainder(e)=e P(v)+Q(v), with P,Q rational polynomials in a variable v on a fixed rational grid, and Q(v)=o(e), then Remainder(e)=0 forces P(v)=Q(v)=0 eventually: otherwise |e P(v)|>=c e. This is valid for varying v, not just fixed coefficients.

### First extraction: bounded shift U

Let E be the polynomial indeterminate, to distinguish it from the actual offset e. Write S_U(E)=T(E)+U and

    N_U(E)=A(E) S_U(E)^2+B0(E) S_U(E).

The exact residual at the actual e gives

    N_U(e)/alpha(e)=-X S-alpha D,

a value on a fixed rational lattice. Polynomial division of N_U(E) by the fixed quadratic alpha(E) gives a quotient with rational coefficients polynomial in U, and a remainder E P1(U)+P0(U), both P_i of degree at most two in U. Evaluated at e, the quotient is on a fixed rational lattice. The remainder divided by alpha(e) is O((1+U^2)/e)=o(1), so it must be zero exactly. Then P0(U)=O(1+U^2)=o(e); the preceding evaluation fact forces P1(U)=P0(U)=0.

These two polynomials cannot both vanish identically in U: the coefficient of U^2 in N_U modulo alpha is A mod alpha = beta0/108 mod alpha. The latter is nonzero for every admissible r, by the irreducible-exception interpolation exclusion in the universal theorem (if alpha divides beta0, its remainder forces r=-1 and b0+d r=-4/3, which is prohibited). Therefore U is restricted to finitely many roots, all fixed rational numbers that occur on the grid. Pass to a subsequence with U fixed. The vanishing remainders now give the actual polynomial divisibility alpha | N_U over Q.

### Second extraction: freeze the remaining base dependence

Write S(E)=T(E)+U with this fixed U, W=N_U/alpha. Since B0+A S=-rem0+A U has degree at most three, deg W<=4. Divide W by S:

    W=Q1 S+rem1,    deg Q1<=1, deg rem1<=2.

The exact residual becomes

    (X+Q1(e)) S(e)+rem1(e)+alpha(e) D(e)=0.

Define V=X+Q1(e). From this equation and D=O(e+M), V=O((e+M)/e)=o(sqrt(e)). Again V belongs to a fixed rational lattice. Divide the polynomial V S(E)+rem1(E) by alpha(E), treating V as a frozen scalar. The quotient has coefficients affine in V and the remainder is E Q_1(V)+Q_0(V), both Q_i affine. The actual residual shows the evaluated polynomial divided by alpha(e) is -D(e) on a fixed rational lattice. The quotient is on a fixed rational lattice, while the evaluated remainder divided by alpha(e) is O((1+|V|)/e)=o(1). Thus the remainder is exactly zero at e, and the evaluation fact with Q_0(V)=o(e) gives both coefficients zero. This proves alpha divides V S+rem1 as polynomials with the actual V frozen.

Define affine polynomials

    X_V(E)=V-Q1(E),
    D_V(E)=-(V S(E)+rem1(E))/alpha(E).

The latter is polynomial of degree at most one by the divisibility just proved, and they take the actual values X,D at e. For each sufficiently large e we now have the exact *polynomial identity*

    A S^2+(B0+alpha X_V)S+alpha^2 D_V=0.              (1)

Crucially (1) is an identity in E, not merely a vanishing at the chosen e. Its proof uses the fixed lattice and two successive degree-reducing divisions, not an assumption that all extra multiplicities are polynomial in e.

## 4. Apply the universal pair obstruction to the frozen identities

If D_V is any nonzero affine polynomial, the algebraic proof in the universal pair theorem applies unchanged to (1). Here are all dependencies:
- alpha is square-free by the fixed grid, and alpha does not divide beta0 for the admissible r.
- S is a rational cubic with leading coefficient 9/8 and E^2 coefficient -9d/4-3/4, because U is a constant shift.
- C0=alpha^2 D_V is nonzero of degree at most five, so S divides it.
- A and B0+alpha X_V have the same values at alpha roots as A and B of the fixed-base proof, since the base-dependent term is a multiple of alpha.
- In the split case the E^4 coefficient of B0+alpha X_V+A S is still the expression -F(t)/768 in the universal proof: alpha X_V has degree at most three. The two other-root alternatives Q(t)=0 or E(t)=0 use only the factorization of S with a double root, its two leading coefficients, and beta0. They are unchanged.
- The multiplicity argument also covers nonzero constant D_V: the upper bound on the number of roots outside alpha is at most one, so all degree and multiplicity arguments remain valid.

The universal theorem's interval and exact finite certificates therefore rule out every nonzero D_V. Hence D_V is the zero polynomial. In particular D(e)=0 exactly, and V S+rem1 is identically zero. Since deg S=3 and deg rem1<=2, V=0 and rem1=0. It follows X=-Q1(e) exactly, an affine function. This proves the claimed subsequential algebraic constraints. To obtain eventual D(e)=0 on the original sequence, if there were infinitely many exceptions, repeat the fixed-r and fixed-U subsequence argument on those exceptions, obtaining a contradiction.

## 5. Consequences and the geometric sign condition

Write g0,h,L_l,L_inf as in the statements. From the affine jet inverse,

    (-10 a4(0)+a5(0))/2187=g0,
    (-10 d4+d5)/2187=h,
    (-10u4+u5)/2187=2/9-g0=L_inf.

The last constant is nonzero by the universal pair proof of distinct D_l. The contribution of each extra length to D is

    [ -10 w_(l,4)+w_(l,5) - 2k_l(-10a4(0)+a5(0))
                             - j_l(-10d4+d5) ]/2187
        = 2k_l L_l.

Thus exactly

    D(e)= L_inf e + D_const + sum_(extra l) 2k_l L_l,          (2)

with D_const fixed. If M=o(e), the sum is o(e) because the allowed support is fixed. Then D(e)/e tends to L_inf!=0, contradicting Theorem 1. Equivalently a sub-2/3 sequence must have M=Omega(e) (if not, take a subsequence M/e->0). This proves Corollary 2.

If L_l L_inf>=0 for all allowed extra lengths, the sum in (2) has the same weak sign as L_inf e, so D(e) cannot vanish for large e regardless of M. Within M=o(e^(3/2)), Theorem 1 contradicts this, yielding the Omega(e^(3/2)) obstruction by the same subsequence argument.

For the three distinguished pairs (2,3),(3,5),(5,7) the exact slopes h and nonzero L_inf are respectively

    pair       h                         L_inf
    (2,3)       6                         -12
    (3,5)       -14034/605                28068/605
    (5,7)       -43177582255/9677621624    20159645940/1209702703

The exact checker verifies L_l L_inf>0 for all 29 other lengths 2<=l<=32 for each pair. For every l>=32, the universal length bounds give

    |L_l-L_inf| <= (3/2)*32^4/2^32 + |h|*3*32^2/2^32
                 < |L_inf|.

The strict inequality is verified by exact rational arithmetic (also Lean scalar checks). This proves the sign criterion for every possible extra length. No assumption of equal or bounded extra multiplicities is used.

## 6. Reproduction and limits

[Exact symbolic and geometric checker](../sims/check_sparse_support_agent2.py) passes the base-dependence identity, the quadratic-in-U coefficient, 87 exact finite signs, and the three infinite-tail sign margins. [Lean scalar checks](../sims/DesaiSparseSupportAgent2.lean): nine declarations accepted by Lean 4.36.0-rc2 with standard axioms only. The analytic estimates and modular rational-lattice argument are written proofs, not fully formalized.

This advances arbitrary fixed-support collision exclusion in the regime of sparse extra lengths. The general sub-2/3 three-or-more support case and the exact D=0 branch with other jet signs remain unresolved. No additional original problem count.
