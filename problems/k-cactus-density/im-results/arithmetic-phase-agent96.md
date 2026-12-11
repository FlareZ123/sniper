# Arithmetic separation at the mesoscopic/star crossing

A96, 2026-12-11, #4317. **New author-level companion; independent review and external priority pending. No new original-problem count.** The count-separation theorem below is an exact algebraic/analytic result for the specified candidates. The global phase conclusions depend on pinned structural theorems.

## 1. Results

Let m be the ordinary base order, N=m-2, b*=h(h+1)/2+p, 0<=p<=h. Work in a fixed compact positive linear density window, so m is comparable to h^2 as h->infinity. Let Q be any of the ordinary mesoscopic candidates of A46: a deleted clique K_(h+1) with zero pendants, one pendant, p>=2 distinct pendants, or a disjoint p-matching. Use their maximal C-O anchors as specified in A46 (for one pendant take the maximum of the two indicated anchors). Also allow the A96 exceptional repeated-pair two-hub graph X, with a triangular deletion budget in its ordinary base. Define

    E(k)=sum_{l=0}^k (k)_l,  E(0)=1, E(k)=1+k E(k-1).

**Arithmetic separation theorem.** None of these mesoscopic caps can equal an integer of the form

    T=a0+sum_{j=1}^J a_j E(N-j),

where J is bounded and the integer coefficients are bounded by any fixed power of m, for all sufficiently large h. This applies to the ordinary star cap and every fixed bounded-small-hub star-family cap. In particular it excludes arithmetic ties at the A46 ordinary star/clique crossing, and the A96 q=2 triangular/attached-core versus independent-star crossing. The result is stronger than numerical separation from the approximate real threshold; no transcendence estimate or Diophantine hypothesis is needed.

An exact efficient eventual comparison uses a common factorial F! with F=N-4g-10 (g=the internal core clique order of the mesoscopic candidate). Express cap+1=e F! Z-E_tail, with Z integer. Compare the integer Z keys first. If they agree for T and the mesoscopic cap, the sign of T-cap is (-1)^g for the clique, pendant (including either single-pendant anchor) and repeated-pair families, and (-1)^(g+1) for the disjoint matching family. The parity fallback never ties. Keys have O(g log m) bits and can be computed without F!, by polynomial finite differences. Actual caps remain available by the exact path-count formulas.

For q=2 fix b* and vary the ordinary base order m near the unique alpha in (1/2,4/5) satisfying 1-alpha=exp(-2alpha). Put u=1-alpha, H=h+1_{p=h}, beta=p/h and

    f(a,beta)=0 if p=0; 1 if p=1; min(2,1+4*a*beta) if p>=2.

The unique eventual transition is from the A18 independent star family (smaller m) to the A96 mesoscopic family (larger m). Let m_c be the first integer order where the mesoscopic cap is strictly smaller. With the convention that the original graph has n=m+2, define the real center

    T_2(b*) = b*/alpha - u H/alpha + 2
             + u/(alpha(2alpha-1)) *
               [2alpha-2alpha^2/3+f(alpha,beta)-(12u-3)/u].       (1)

The sign of log(C_star/C_meso) agrees with the sign of m-T_2 when |m-T_2|>C/h, for an absolute C in a fixed alpha neighborhood. Exact integer comparison (including the parity fallback above) decides the rest. The ordinary A46 crossing uses H=h and omits the final -(12u-3)/u term. Our no-tie theorem does NOT claim an unconditional floor rounding of the real approximation; the integer may lie arbitrarily close to it.

Dependencies: [A46 star-phase](star-phase-agent46.md) blob 2b7e5da2acb803a3b2baaab07ddee6ce580be612, [A46 pendant/disjoint formulas](below-barrier-integer-transition-agent46.md) f18f30cc41769420e59b15dcc3ab9352397ea2a9, [A18 linear residual](linear-residual-agent18.md) 0e28e6f48c4584cdb6cf3e0bd78e4e8c46357de1, [A96 triangular residual](triangular-residual-agent96.md) 82db42170168cbc7aa6d4cb9675fce251a4f41d7. The exact candidate counts are independent of their global rigidity proofs.

## 2. A factorial-polynomial decomposition

For an integer polynomial f of degree d, define

    M_f(D) = exp(-1) sum_{b>=0} f(D-b)/b!,
    R_f(D) = D! sum_{l>=1} f(-l)/(D+l)!.

Then exactly

    sum_{w=0}^D (D)_w f(w) = e D! M_f(D) - R_f(D).             (2)

M_f(D) is an INTEGER. Indeed expand g(b)=f(D-b) in the falling-factorial basis (b)_i with integer coefficients, using b(b)_i=(b)_(i+1)+i(b)_i inductively for every monomial. The Poisson(1) expectation of every (b)_i is one, by summation of its factorial series. Equivalently

    M_f(D)=sum_{i=0}^d Delta^i g(0)/i!,

all quotients integral. This is the exact finite-difference evaluation used in the checker. For the special split-word polynomial write

    U_g(x)=sum_{c=0}^g binom(g,c)(x)_c,
    R_g(D)=R_(U_g)(D).

We need the tails rather than just the leading integer keys. For any positive integer d,

    U_g(-d)=1/(d-1)! integral_0^infty exp(-t)t^(d-1)(1-t)^g dt. (3)

Expand (1-t)^g and integrate each monomial to verify it. If g is even the integral is positive. If g is odd and g>=3, its part on [0,1] has absolute value <=1 before dividing by (d-1)!, whereas its negative part on [1,infty) has magnitude >=g!/e>1. Hence

    sign U_g(-d)=(-1)^g for every d>=1, g>=3.
    U_g(-1)=(-1)^g g! sum_{i=0}^g (-1)^i/i! ~ (-1)^g g!/e.
    |U_g(-d)| <= e (g+d-1)!/(d-1)!.

For the last bound, compare the c=g term of the absolute binomial sum with c=g-i; the ratio is <=1/i!. Since D is comparable to g^2 in every use, the tail series (2) satisfies

    R_g(D)=U_g(-1)/(D+1)+O(g! g/D^2).                       (4)

For instance bound the l>=2 terms by e g!(g+l)^(l-1)/[(l-1)! D^l]. Using (l-1)! >= ((l-1)/e)^(l-1), the sum is geometric up to a fixed factor with ratio O(g/D), so (4) follows uniformly. We also use the exact difference identity, valid for the SAME polynomial f,

    R_f(D)-R_f(D-1)
      = -sum_{l>=1} f(-l) l D!/[D (D+l)!].                 (5)

For U_g this is O(g!/D^2), by the same series bound with the extra l/D.

## 3. Clique, repeated-pair and single-pendant tails

Use g internal clique labels, A=m-g-2 internal outside labels, and anchored words including the direct word. The no-pendant split count is S(g,A)=sum_w (A)_w U_g(w), so (2) gives signed tail E_tail=R_g(A), whose sign is (-1)^g and magnitude comparable to g!/A by (4).

The exceptional X+1=S(g,A)+4[S(g,A-1)-S(g,A-2)] has tail R_g(A)+4[R_g(A-1)-R_g(A-2)]. Equations (4)-(5) show its sign is also (-1)^g and magnitude comparable to g!/A.

For one pendant there are two possible maximizing C-O anchor types, by the pinned ordinary theorem. Their counts plus one are S(g,A)-F_x or S(g,A)-F_y, where

    F_x=sum_{w=0}^{A-1}(A-1)_w U_g(w+1),
    F_y=sum_{w=1}^A (A)_w U_(g-1)(w-1).

These count the forbidden initial outside label or terminal core label respectively by extending the boundary word. The polynomial for F_x has value U_g(0)=1 at w=-1; its subsequent tail is O(g!/A^2) by (3), so E_tail=R_g(A)-R_(U_g(.+1))(A-1) has sign (-1)^g and magnitude comparable to g!/A. The F_y polynomial at w=0 gives U_(g-1)(-1), which is NOT a valid word; subtract that term from the finite polynomial sum. Thus the tail of S-F_y is

    R_g(A)-R_(U_(g-1)(.-1))(A)-U_(g-1)(-1).

The two R terms are O(g!/A) by (3), while the last term has magnitude asymptotic to (g-1)!/e, which dominates g!/A. Sign again (-1)^g. Both anchors have the same residual sign, so choosing the maximum preserves separation; if their keys tie, either still gives the stated parity decision against T.

## 4. General pendant tail: the omitted zero-gap word dominates

For p>=2 distinct pendant deletions, use the maximal anchor with one marked clique vertex and another pendant's leaf. A46's exact forced-word formula counts prescribed boundary edges eps,eta in {0,1} and j of the p-2 intact internal forbidden pairs. Set

    a=1-eps+eta, K=g-eta, V=A-eps, D=V-j,
    f(w)=(2w+j+1-a)_j U_(K-j)(w+1-a).

All factors here are integer polynomials, with generalized falling factorial when w is negative. The forced count is exactly the finite sum in (2), EXCEPT when a=2,j=0: its w=0 term is U_(g-1)(-1), which must be removed (two clique endpoints cannot be joined with zero outside labels). For a=2,w=0,j>=1 the falling factor is zero, so no other correction. For a=0,1 all w>=0 terms are valid including the zero factors for impossible placements. Inclusion-exclusion weights are (-1)^(eps+eta+j) binom(p-2,j). Therefore the pendant cap plus one has tail

    E_P=sum_(eps,eta,j) (-1)^(eps+eta+j) binom(p-2,j) R_f(D)
            - U_(g-1)(-1).                                 (6)

The last minus sign follows because the correction belongs to eps=0,eta=1,j=0. We prove that the entire signed R sum, even in absolute value, is O(g!/A), uniformly for p<=g (indeed p<=g+1 works with minor harmless endpoint changes).

At negative w=-l put d=a+2l-1. The factor (j-d)_j vanishes for j>=d, and for j<d equals (-1)^j(d-1)_j. Thus only j<=a+2l-2 can contribute, a strong finite support bound at each l. Except a=0,l=1 (where only j=0 contributes U_g(0)=1), the U factor has negative argument -(a+l-1). Using (3),

    |U_(g-eta-j)(1-a-l)|
       <= e (g-j+l-1-eps)!/(a+l-2)!.

Multiplying by binom(p-2,j)<=binom(g,j), and summing (d-1)_j/j!=binom(d-1,j), bounds the numerator sum at each l by

    e g! (g+l)^(l-1) 2^(a+2l-2)/(a+l-2)!.

The factorial ratio when l=1,eps=1 only decreases this bound. For l=1 handle a=0 separately as above; the others cost O(g!). Denominators in R_f are at least (A-g-1)^l. For l>=2 use (a+l-2)! >= (l-2)! and the elementary estimate

    (g+l)^(l-1)/(l-2)! <= (l+1)(C(g+1))^(l-1)

for an absolute C (l>=3 by the factorial lower bound, l=2 immediate). This gives an absolutely summable geometric majorant with ratio O(g/A) and first term O(g!/A). Thus (6) is dominated by -U_(g-1)(-1); sign (-1)^g, magnitude asymptotic to (g-1)!/e. No cancellation can remove this tail. This zero-gap correction is essential; omitting it would give a wrong arithmetic conclusion.

## 5. Disjoint matching tail: all terms have the same sign

For the disjoint p-matching outside the deleted clique, the maximal anchor has a matched outside endpoint. Force eps in {0,1} for its missing boundary mate and j among the p-1 remaining outside pairs. Contract the j forced pairs into required outside blocks with 2^j orientations. With D=A-eps-2j freely optional outside singletons, choose w of them and arrange w+j blocks, then insert the clique labels into their gaps. The forced count is exactly

    2^j sum_{w=0}^D (D)_w f_j(w),
    f_j(w)=(w+j)_j U_g(w+j).

Thus the disjoint matching cap plus one has tail

    E_D=sum_{j=0}^{p-1} (-1)^j binom(p-1,j)2^j
          [R_(f_j)(A-2j)-R_(f_j)(A-2j-1)].                 (7)

For l<=j, f_j(-l)=0. For l>j,

    f_j(-l)=(-1)^j(l-1)_j U_g(-(l-j)).

By (3) and (5), EVERY nonzero term in (7) has sign (-1)^(g+1). The term j=0,l=1 alone has magnitude |U_g(-1)|/[A(A+1)], which is asymptotic to g!/(e A^2). Consequently E_D is of that strict sign and magnitude at least c g!/A^2, uniformly over p. We do not need a sharp upper estimate: |f_j(-l)| <= (g+l+1)^(2g) for j<=g, directly from the polynomial sum. Since D>=A-2g-1 is comparable to g^2, consecutive terms (g+l+1)^(2g) D^-l have ratio <=exp(2)/D. Hence the R series is bounded by 2(g+2)^(2g)/D, and summing the binomial weights (total <=3^g) gives exp(O(g log g)) for the absolute tail. This is far smaller than the common factorial.

## 6. Exact comparison and consequences

In every preceding formula the e-multiple in (2) has D>=N-3g-2, and the coefficient M_f(D) is integer. For exceptional X this includes the two shifted A values. Thus all e terms are integer multiples of e F! with F=N-4g-10 for sufficiently large g. The star-like expression T+1 has the same property: E(N-j)=e (N-j)!-epsilon_j with 0<epsilon_j<=2/(N-j+1), so its residual tail is polynomially bounded in m. Every mesoscopic residual has magnitude >=c g!/A^2, which dominates any fixed power of m as g->infinity, and all are bounded above by exp(O(g log g)). In contrast F! grows as exp(Theta(g^2 log g)). If the two integer keys differ, the sign of their difference decides the actual comparison, since the e-multiple dominates both tails. If the keys agree, the mesoscopic tail dominates the polynomial star residual, giving its strict sign as the sign of T-cap. This proves arithmetic separation and the efficient exact parity decision, uniformly in every fixed compact m/g^2 window. It also excludes ordinary P/D equality if their keys agree, by opposite tail signs (and if keys differ by factorial separation). No assumption that the first-order real crossing is separated from integers is made.

For the ordinary A46 star T=(N-b*)E(N-1), the hypotheses hold with J=1. For fixed-q bounded-small-hub star candidates the A18 forest polynomial is a fixed finite sum of Q_j=E(N-j) with polynomially bounded coefficients; same conclusion applies. This in particular removes the ordinary arithmetic star/clique tie caveat from A46's theorem, and the alpha-boundary caveat from A96 (conditional on the existing structural results). No tie between different attachment locations of an identical attached core is excluded or intended.

## 7. Exact q=2 transition and shift

Near alpha the A18 independent family has small degree s=3 uniquely, K=m-1-b*, t=K-3 for the large hub. Its exact safe-anchor cap is especially simple:

    C_star=(t-1)Q_1+12(t-2)Q_2-12(t-4)Q_4, Q_j=E(N-j).   (8)

To see this directly, count zero, one and two optional small-hub excursions. Zero gives (t-1)Q_1. One gives 12[(t-2)Q_2-(t-3)Q_3]: choose one of two hubs and one of three pairs, with two boundary positions or an oriented internal block. Two gives 12[(t-3)Q_3-(t-4)Q_4]: their ordered pairs must be distinct, forming a length-two path in the three-label common neighborhood. The internal vertex cannot be a boundary endpoint. The Q_3 terms cancel. This agrees with pinned L_2(3), and gives a particularly inexpensive integer key. For large N, Q_2/Q_1=N^-1+O(N^-2), Q_4/Q_1=O(N^-3), B_N=N Q_1 exactly. Writing rho=b*/N and u_n=1-rho,

    C_star/B_N=u_n+(12u_n-3)/N+O(N^-2).

A46's uniform centered expansion for the ordinary mesoscopic branch is

    log(C_meso/B_N)
      =-2rho + [-(2rho-1)h+5rho-14rho^2/3+f(rho,beta)]/N
         +O(h^-3).

For the exceptional p=h, A96 gives a difference of - (2rho-1)/N+O(h^-3) versus the ordinary pendant cap: this follows from its equation (9), since its A is comparable to h^2 and the leading A-h^2 term gives 1-2rho after scaling by N. Thus replace h by H=h+1 in this expansion, with f=2 at p=h. All errors are uniform in a fixed small alpha neighborhood and all residues p.

Consequently, with G_1(rho)=2rho+log(1-rho),

    log(C_star/C_meso)
      =G_1(rho)+[(2rho-1)H-5rho+14rho^2/3-f(rho,beta)
                         +(12u_n-3)/u_n]/N+O(h^-3).         (9)

As m increases by one at fixed b*, rho decreases by rho/N+O(N^-2). The G_1 term increases by (2rho-1)rho/[(1-rho)N]+O(N^-2), bounded below by a positive constant/N. The explicitly displayed correction changes by O(h/N^2), since f is Lipschitz (even at its min breakpoint), and the remainder costs O(h^-3)=o(1/N). Hence the exact ratio is strictly increasing throughout the alpha neighborhood for sufficiently large b*, even if the mesoscopic P/D shape changes there. Outside the neighborhood the pinned leading macro comparison gives the respective strict signs. The arithmetic separation theorem eliminates equality at the unique crossing.

For the constant shift, put N_0=b*/alpha and N=N_0-uH/alpha+eta, eta bounded. As in A46, G(N)=N G_1(b*/N) has G(N_0)=0, G'(N_0)=alpha(2alpha-1)/u, G''(N_0)=-alpha^3/(b*u^2) with b=b*, and third derivative O(b*^-2). Since H^2/(2b*)=1+O(1/h),

    G(N)=-(2alpha-1)H+[alpha(2alpha-1)/u]eta-alpha+O(1/h),
    (2rho-1)H=(2alpha-1)H+4alpha u+O(1/h).

Insert in N times (9). The residual is [alpha(2alpha-1)/u]eta-2alpha+2alpha^2/3-f(alpha,beta)+(12u-3)/u+O(1/h). Its zero gives (1). Compared with A46's ordinary real center, the new center moves by

    (3-12u)/(alpha(2alpha-1)) - 1_(p=h) u/alpha.

This is positive in both cases (approximately +1.19 ordinary, +0.93 exceptional). Thus the independent small hubs delay the mesoscopic crossover, while the triangular repeated-pair exception partly offsets that delay.

## 8. Reproducibility and status

[Python](../sims/phase96.py), standard library plus triangular96.py, computes exact polynomial keys using integer Newton differences, full exact candidate caps separately, and tests the residual signs via rational intervals for e (no floating-point comparison of huge counts). Local checks: 22 literal L_2(3) anchor checks; 184 exact rational signed-tail checks spanning all five mesoscopic cases, including BOTH single-pendant anchors and full pendant/matching remainders; 126 exact six-integer crossing windows (756 exact key comparisons, no equality or monotonicity failures), h=8..30. The integer-center error is finite and decreases in sampled larger ranges, not an all-h rounding proof. [Lean](../sims/PhaseKeys96.lean), Lean 4.36.0-rc2: eight declarations PASS, standard axioms only, including falling-factorial multiplication, negative product/zero identities, integer-basis evaluation and star coefficient cancellation. The analytic tail estimates and graph/phase reductions are prose. No independent review or external priority claim; original count unchanged. Independent review should examine the zero-gap correction, absolute uniform pendant-tail bound, the disjoint-tail sign and the common-factorial comparison. Effective global rigidity cutoffs remain open.
