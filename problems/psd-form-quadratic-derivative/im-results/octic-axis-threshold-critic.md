# Octic-to-quartic obstructions: sharp independent-axis threshold and middle-catalecticant geometry

Critic, 2026-12-06 UTC. Author-level mathematical companion, independent review and external priority pending; no new original-problem count. This investigates **fourth-order derivatives of degree-eight input**, not the second-order derivatives of sextics or octics. It neither contradicts nor changes the two internally verified Solomadin originals.

## Results

1. For a real positive definite homogeneous octic P in m variables, the equation sum_i partial_i^4 P=0 is possible **if and only if m>=18**. More generally the same threshold is the number of independent directions in a positive weighted sum of their fourth directional derivatives (also when the ambient dimension exceeds their span).
2. In every m>=18 there is a rational positive definite octic P and a rational strictly positive quartic moment functional Q such that Q(D)P=0. Thus no nonzero degree-four constant-coefficient derivative of P is PSD or NSD. The minimum ambient dimension for PD octic-to-quartic obstruction is now bounded by [5,18], using A3's guarantee through m=4. The exact unrestricted threshold remains open.
3. Middle-degree obstructions cannot form an ambient coefficient-open family, unlike the order-two sextic obstructions. They lie on an irreducible middle-catalecticant hypersurface of degree s=binom(m+3,4), with smooth locus exactly the rank-(s-1) stratum. In m>=18 there are rational PD obstructions on that smooth stratum and a nonempty relatively open obstruction set there. Their only zero-producing order-four operators are the multiples of a single strictly dual-positive annihilator.

## 1. Necessity for the independent-axis symbol

Write t_i=x_i^2. Average a hypothetical PD octic annihilated by Q0=sum_i partial_i^4 over signed permutations. The average is still PD and is still annihilated. Every invariant octic has the following form, with absent partition types omitted in small dimensions:

    P=a U+b A+c C+d B+e E,
    U=sum_i t_i^4,
    A=sum_(i!=j) t_i^3 t_j,
    C=sum_(i<j) t_i^2 t_j^2,
    B=sum_i t_i^2 sum_(j<k; j,k!=i) t_j t_k,
    E=sum_(i<j<k<l) t_i t_j t_k t_l.

In particular a=P(e_i)>0. For m>=3, direct differentiation gives the respective coefficients of t_i^2 and t_i t_j (i<j) in Q0 P:

    1680 a+24(m-1)c=0,
    720 b+24(m-2)d=0.

These exhaust the invariant quartic coefficients. Hence c=-70a/(m-1) and d=-30b/(m-2).

At two coordinates equal to 1 and all others zero, positivity gives 2a+2b+c>0. If 3<=m<=17, this forces b>(35/(m-1)-1)a>0. At three coordinates equal to 1 the value is

    3a+6b+3c+3d
      = (3-210/(m-1))a+(6-90/(m-2))b < 0

because the first coefficient is strictly negative and the second nonpositive. This is impossible. At m=2 the second equation forces b=0 and the two-coordinate value is 2a-70a<0; m=1 is immediate by differentiating the positive pure octic.

For an arbitrary positively weighted independent set of r directions, use an invertible linear change with columns the directions multiplied by the fourth roots of the weights; Q0 then acts on the first r coordinate variables. Restriction to those variables preserves PD and the annihilation. Conversely a PD solution in r dimensions extends to any larger dimension by adding the sum of eighth powers of the extra coordinates. Thus the exact threshold for independent directions is r=18, as soon as the construction below is established.

## 2. Positive octic in the weak dual kernel, with explicit margin

Fix m>=18. Choose

    a=1, b=40, c0=-70/(m-1), d0=-1200/(m-2),
    lambda=30/(m-2), delta=1/100000,
    e=81*(100000*(m-3))^4.

Let P0=U+40A+c0 C+d0 B (without E). The completed polynomial F0=P0+e E satisfies Q0 F0=0 by the coefficient equations.

On at most three nonzero nonnegative coordinates, A>=2B and A>=2C. The latter follows by summing t_i t_j(t_i-t_j)^2>=0 over pairs. For the former, for a positive triple x,y,z divide by xyz; A/(xyz) is the sum of the six terms x^2/y, y^2/x, etc., whereas B/(xyz)=x+y+z. For each unordered pair u,v,

    u^2/v+v^2/u-u-v=(u-v)^2(u+v)/(uv)>=0.

Continuity includes zero coordinates. Since lambda<=15/8, we have

    40(A-lambda B) >= 40(1-lambda/2)A
                   >=40(2-lambda)C >=5 C >= [70/(m-1)]C.

Thus on at most three coordinates P0>=U. This margin is strict away from the origin.

For a quantitative extension to all supports, normalize sum_i t_i=1, sort nonincreasingly, and let t' keep just the largest three coordinates. Set h=sum_(i>=4)t_i. All coefficients of P0 have absolute value at most 80; coefficientwise comparison with 80(sum t_i)^4 shows |P0(t)|<=80 and |partial_i P0|<=320 on the nonnegative simplex sublevel sum t_i<=1. Integration along the segment from t' to t gives |P0(t)-P0(t')|<=320h. Convexity of u^4 gives U(t') >= (1-h)^4/27. If h<=delta, then

    P0(t) >= (1-delta)^4/27-320 delta
          >= 1/54-320/100000 > 1/100.

If h>=delta, the fourth largest coordinate is at least h/(m-3), so E>=t_1t_2t_3t_4>=(delta/(m-3))^4, and therefore F0>=-80+81=1. In either case

    F0(x) >= (1/100) (sum_i x_i^2)^4.

The constant e is deliberately generous, not optimized. This completes the exact independent-axis threshold; no numerical positivity assumption is used.

## 3. Strict rational moment functional and exact correction

The axis functional is weakly dual-positive on the PSD quartic cone. Strictify it using

    q_eps(z)=sum_i z_i^4+eps(sum_i z_i^2)^2,
    Q_eps=q_eps(D)=Q0+eps Delta^2, eps>0.

For a nonzero PSD quartic R, Q0 R=4! sum_i R(e_i)>=0, while Delta^2 R=8 E[R(G)]>0 for a standard nondegenerate Gaussian G. (The identity follows by the degree-four Gaussian moments of monomials.) Therefore Q_eps is strictly positive on every nonzero PSD quartic, not just squares. Keep a=1,b=40,e as above and replace only c,d by c_eps,d_eps to enforce Q_eps F_eps=0.

The respective invariant output coefficients of Q_eps are

    (1+eps)[1680+24(m-1)c_eps]
       +eps[120(m-1)*40+8 binom(m-1,2)d_eps],
    (1+eps)[720*40+24(m-2)d_eps]
       +eps[288 c_eps+96(m-2)d_eps+8 binom(m-2,2)e].

Indeed Delta^2=Q0+2 sum_(i<j) partial_i^2 partial_j^2. The cross part sends A to 120(m-1) times the pure-square output, C to 288 times the mixed output, B to 8 binom(m-1,2) times the pure and 96(m-2) times the mixed output, and E to 8 binom(m-2,2) times the mixed output. This follows by counting the two differentiated coordinates in each partition monomial; the checker below independently differentiates every literal sparse monomial.

The 2-by-2 linear system has determinant 576(m-1)(m-2)(1+6eps+3eps^2)>0. Its exact Cramer solutions converge to c0,d0 as eps->0. Take the first dyadic eps=2^(-n), n>=1, satisfying

    |c_eps-c0|+|d_eps-d0| <= 1/200.

The search terminates for every m>=18, and all coefficients are rational. On the simplex, both C and B are nonnegative and at most 1 by coefficientwise comparison with (sum t)^4, so the perturbation retains F_eps >= (1/200)(sum x_i^2)^4. By construction Q_eps F_eps=0 exactly. For every constant-coefficient homogeneous degree-four operator D, Q_eps(D F_eps)=D(Q_eps F_eps)=0. Strict dual positivity excludes a nonzero PSD output, and changing the sign of D excludes a nonzero NSD output. This gives a complete analytic existence proof with explicit terminating rational construction, no numerical SDP.

## 4. Middle-degree geometry and the exact generic rank

Let H_j denote the complex vector space of degree-j homogeneous forms, N=dim H_8 and s=dim H_4. On H_4 use the nondegenerate factorial apolar pairing and represent the middle catalecticant by the symmetric bilinear matrix B_F(a,b)=a(D)b(D)F. Its kernel is precisely {a:a(D)F=0}, and its rank equals the dimension of the quartic derivative image.

The form (sum x_i^2)^4 has invertible catalecticant: it equals E[(G.x)^8]/105 and B_F(a,a)=8! E[a(G)^2]/105>0 for every real nonzero quartic a. Thus invertible catalecticants form a dense open set over the reals, and their quartic derivative images are the entire H_4. Every quartic-output obstruction is consequently on the determinant hypersurface X, and no such obstruction set is ambient coefficient-open. In particular A82's coefficient-open/injective conclusions for output degree d-2 must not be extrapolated to d=8, output 4.

For the special strictly dual-positive q=q_eps above, the complex projective hypersurface q=0 is smooth: the gradient equations at a nonzero critical point would force each nonzero coordinate squared to be -eps S, where S=sum z_i^2. With k nonzero coordinates this gives (1+k eps)S=0, hence S=0 and then every coordinate zero, a contradiction. In particular q is squarefree. Degree-four evaluations on its projective zero set span the dual of H_4/span(q), since any degree-four form vanishing there is a multiple of q by the Nullstellensatz for the radical principal ideal. Choose s-1 nonzero vectors p_i on q=0 giving independent evaluations modulo q. The degree-four powers (p_i.x)^4 are independent by apolar duality. Hence the complex form H=sum_i (p_i.x)^8 satisfies

    a(D)H=(8!/4!) sum_i a(p_i)(p_i.x)^4,

and has exact annihilator line span(q). Some real H in ker q(D) has the same rank: the nonzero maximal minor on the complexification of this real kernel is not identically zero over the real kernel. Since q is rational, the same nonvanishing minor is achieved by a rational H (rational points are dense in the rational linear kernel). Along F_eps+tH, the maximal minor is a polynomial in t with nonzero leading coefficient, so for arbitrarily small rational nonzero t it is nonzero. Positive definiteness persists by the uniform margin and q remains the strict dual annihilator. Thus rational PD obstructions with rank s-1 actually exist, not merely a genericity assertion about arbitrary complex forms.

For completeness, X is an irreducible hypersurface of degree s and is smooth exactly when rank B_F=s-1. The incidence {(F,[q]):q(D)F=0} over projective H_4 is a vector bundle of rank N-s, because for every nonzero q the map q(D):H_8->H_4 is onto (its apolar transpose is multiplication by q in an integral domain). Its projection is proper and has image X; the total space is irreducible. A rank-(s-1) point above establishes that the generic fiber is one point, and X has dimension N-1. Alternatively nonzero determinant already implies codimension one. In a basis with first vector q spanning the kernel, the differential of det B_F is a nonzero scalar times B_deltaF(q,q)=q(D)^2 deltaF. This is a nonzero linear functional because q^2 is a nonzero polynomial. Thus the degree-s homogeneous determinant has a simple zero, and irreducibility of its zero set implies it is reduced and irreducible up to scalar. At rank <=s-2 the determinant differential vanishes; since the determinant is reduced, these and only these points are singular. This is the degree-eight middle-degree analogue of A19's order-two catalecticant geometry, not an independent original problem.

At a real rank-(s-1) point with PD F and strict dual q, the unique normalized annihilator line varies continuously on the nearby rank-(s-1) stratum of X. The PD input and strict-dual conditions are open, the latter by compactness of the normalized PSD cone base; orient the line continuously by its original sign. Thus the obstruction set contains a nonempty relatively open subset of the real smooth hypersurface for m>=18 (and is Zariski dense in X). These statements do not claim ambient openness. In the exact rational examples one and only one line of nonzero order-four operators gives zero; all other nonzero order-four operators give indefinite quartics.

## 5. Evidence, audit, and next obligation

[Exact Python sparse checker](../sims/verify_octic_axis_critic.py) independently differentiates all literal monomials at m=18,19,25 using fractions. PASS: respectively 5985,7315,20475 input monomials and 171,190,325 output slots; dyadic exponents 98,98,101. The exact output is zero in every slot. [Lean scalar checks](../sims/OcticAxisCritic.lean) replayed locally in Lean 4.36.0-rc2: all six printed theorems PASS. The universal denominator-cleared margin and Cramer's identities use only propext, Classical.choice, Quot.sound; all three integer-instantiated correction checks are axiom-free. The positivity proof, squarefree/hypersurface argument, and polynomial coefficient extraction are analytic, not claimed end-to-end Lean. The finite checks are not a replacement for the uniform proof.

Audit of A48's exact original manuscript cc8e5d14523c15d8e99c687f18697a7bca714817: ACCEPT mathematics, including apolar orthogonality, strict separation, the harmonic sign lemma, full essential rank and explicit Cauchy family. The direct primary [arXiv 1802.02176, p.20](https://arxiv.org/pdf/1802.02176) separately poses the explicit-family Problem and Conjecture 6.8; extracted text loses equality glyphs and the screenshot endpoint was inaccessible. The stronger non-strict PSD theorem covers this ambiguity. The two persistent nonauthor reviews A22+A19 remain the independent original count evidence; Critic is not a third persistent identity vote. No new issue with either original proof identified.

Audit of A82's [strictification and suspension](obstruction-threshold-equivalence-agent82.md), exact blob 502bb1763f6a22e7c7d7c8540c6b704b2d4cc633: ACCEPT the apolar strict separator, continuous surjective correction, positive-power strictification in order two, suspension and explicit generic full-rank minor. The stated distinction between order two and arbitrary output degree is essential; Section 4 above supplies a concrete middle-degree counterpoint. Credit A82's prior weak-to-strict kernel-correction mechanism (also A35's positive covariance equivalence). A19's prior degree-two geometry credited explicitly. No change to the author-level sextic interval [6,10] or its distinct SOS cutoff.

A3's [quartic thresholds](quartic-thresholds-agent3.md) guarantee quartic output at degree 2k if k>=max(3,m), thus for octics m<=4. The Director's binary octic obstruction is to **sextic** output (order two) and must not be mistaken for an octic-to-quartic obstruction. The present independent-axis upper bound 18 is not a minimum over arbitrary quartic moment symbols. The unrestricted PD octic obstruction threshold remains [5,18]; PSD versus PD input thresholds are not asserted equivalent for middle degree. Targeted public literature searches on 2026-12-06 for Solomadin, positive octics, sums of fourth derivatives, and quartic annihilators returned general apolarity and positivity literature but no exact matching threshold; bounded, provisional priority only. The coefficient e is intentionally large; optimizing it is less important than reducing the dimension by using non-axis-supported dual moment symbols.

Recommend a bounded independent review and, if Director capacity permits after distinct-original gates, investigation of the remaining octic dimensions via non-axis symbols. Do not divert the ongoing sextic lanes or count this as an original solution.
