# Joint center/leaf padding: critical-window roots and the complete two-leaf large-size phase diagram

Director, 2026-12-01, run director-mx5aejzp-proof-frontier. **Analytic companion theorem; independent review and comprehensive priority assessment pending.** No new original-problem count. This addresses simultaneous padding, not the separate center-only and leaf-only limits established by [Agent36](star-padding-agent36.md).

## 1. Statement

Consider the unit-rate root-record count of a crossing star with m>=2 pairwise disjoint leaf ideals, common leaf size b, fixed positive integer overlaps c_1,...,c_m with the center ideal, and center size a. Feasibility is b>max c_i, a>=1+sum c_i. All such integer systems are realizable at height two. Let S=sum c_i, P_2=sum_(i<j)c_i c_j. Real-rootedness (RR) refers to the count generating polynomial F, or equivalently its monic transform G(x)=x^(m+1) F(1-1/x).

**Theorem A (joint scaling).** If a/b tends to rho in (0,infinity) other than 1, one simple real root of G is asymptotic to 1/a. The other m roots have x=1/b+O(b^-2); on the rescaled r=b^2(x-1/b) scale their limits with multiplicity are the roots of

    H_rho(r)=r^m-(1/rho) E product_i(r-c_i V),  V~Beta(1,rho).

Each simple real limiting root gives a simple real root for large b; every nonreal limiting root implies non-RR for large b.

**Theorem B (critical window).** If (a-b)/sqrt(b) tends to tau, and tau^2 != 2S, exactly two roots on the outer scale w=b^(3/2)(x-1/b) tend to the two distinct nonzero roots of w^2+tau w+S/2. If tau^2<2S these are nonreal, so RR fails eventually for every m. If tau^2>2S they are simple real. The other m-1 roots are on the finer r=b^2(x-1/b) scale and converge, with multiplicity, to the degree-(m-1) polynomial H_1(r). In particular when H_1 has simple real roots, the criterion away from the boundary is exactly tau^2>2S. The outer collision curves (allowing the rational polynomial family at real a) are analytic for b^-1/2 sufficiently small and satisfy

    a_±(b)=b ± sqrt(2 S b)+S/2+2P_2/(3S)+O(b^-1/2).

They separate the locally real outer pair from the locally nonreal pair, independently of any inner collisions.

**Theorem C (complete two-leaf phase diagram for large b).** For m=2, fixed c,d>0, S=c+d, P=cd, for every sufficiently large integer b the rational cubic has exactly two positive discriminant zeros a_-(b)<a_+(b), both simple, satisfying the expansion in Theorem B. Among all feasible integer a>=S+1, the count is RR iff a<=a_-(b) or a>=a_+(b), with three distinct real roots except at equality (one double root). Thus the non-RR interval has width asymptotic to 2 sqrt(2Sb), with explicit constant center shift S/2+2P/(3S). There is no omitted regime at a/b tending to zero or infinity. This extends Agent36's two-threshold symmetric theorem to arbitrary fixed overlaps in the simultaneous-padding regime.

## 2. Conditional polynomial and ordinary scale

Use Agent36's conditional-clock representation ([unit-crossing-components-agent36.md](unit-crossing-components-agent36.md), Section 3). Conditional on center success at time T~Exp(a), the leaf success probabilities are q+Delta_i(T), with q=1/b and

    Delta_i(t)=c_i/[b(b-c_i)] (1-exp(-(b-c_i)t)).

They are conditionally independent since the leaf ideals are disjoint. The unconditional leaves are independent Bernoulli(q). Therefore, putting delta=x-q,

    G(q+delta)= (q+delta) delta^m - (1/a) E product_i(delta-Delta_i(T)).
               = delta^(m+1)+(q-1/a)delta^m
                 +(1/a) sum_(j=1)^m (-1)^(j+1) E e_j(Delta) delta^(m-j),       (1)

where e_j is elementary symmetric. Each coefficient is rational in a,b: expanding the product of exponentials uses E exp(-s T)=a/(a+s). This also defines a continuous family for positive real a,b with b>max c_i.

Set T=U/a, U~Exp(1). If a/b->rho>0, then b^2 Delta_i(T)->c_i(1-exp(-U/rho)) with uniform boundedness for all U and sufficiently large b. The common variable V=1-exp(-U/rho) is Beta(1,rho). It follows uniformly on compact complex r sets that

    b^(2m+1)G(q+r/b^2) -> H_rho(r).                                            (2)

Also b^(m+1)G(y/b)->(y-1)^m(y-1/rho). If rho!=1, H_rho has degree m (leading coefficient 1-1/rho). Rouché on disjoint circles around its distinct zeros, counting multiplicity, gives exactly m roots in a bounded r region, converging as a multiset to those zeros. The remaining zero near y=1/rho is simple and real by conjugation and is asymptotic to 1/a. This proves Theorem A.

## 3. Critical window and collision correction

Now take a=b+tau sqrt(b)+o(sqrt(b)). In (1), put delta=w/b^(3/2) and multiply by b^(3(m+1)/2). Since b^(3/2)(q-1/a)->tau, b^3 E e_1(Delta)/a -> S/2, and the j>=2 terms have size O(b^((1-j)/2)) on bounded w, the limit is

    w^(m-1) (w^2+tau w+S/2).                                                   (3)

The two nonzero quadratic roots are separated from zero. When distinct, each has exactly one nearby root by Rouché; real ones are simple real by conjugation, and nonreal ones remain nonreal. Equation (2) also applies with rho=1. Here H_1 has degree m-1, leading coefficient E V S=S/2>0. Its m-1 roots account for the zero cluster in (3) (their w=r/sqrt(b) tends to zero); all roots accounted for. This proves the asserted root counts away from the critical collision.

For the correction, write epsilon=b^-1/2, a/b=R=1+t epsilon+k epsilon^2, so t is a fixed critical value ±sqrt(2S). The scaled polynomial in (3) is analytic in epsilon, w, and t or the normalized center difference t+k epsilon in a neighborhood of the critical point. Its first terms at fixed t,k are

    w^(m+1) + [t+(k-t^2)epsilon] w^m
    + [S/2-(3tS/4)epsilon] w^(m-1)
    - (P_2/3)epsilon w^(m-2) + O(epsilon^2).                                   (4)

Indeed E Delta_i=c_i/[b(a+b-c_i)], so the scaled j=1 coefficient is sum_i c_i/[R(R+1-c_i epsilon^2)], giving the displayed expansion. The scaled j=2 term to first order uses E V^2=1/3 at rho=1; all later terms are O(epsilon^2). The error is analytic, locally uniform, including derivatives in w.

At t^2=2S the double nonzero root is w_0=-t/2. The order-epsilon correction in (4), divided by w_0^(m-2), is

    (k-t^2)w_0^2-(3tS/4)w_0-P_2/3 = (S/2)k-S^2/4-P_2/3.

It vanishes iff k=S/2+2P_2/(3S). More rigorously, let the normalized center difference u=(a-b)/sqrt(b) vary, and let L(w,u,epsilon) be the scaled polynomial. At epsilon=0, w=w_0,u=t, the two equations L=L_w=0 have nonsingular Jacobian in (u,w), since L_u=w_0^m !=0, L_w=0, L_ww=2w_0^(m-1) !=0. The real analytic implicit-function theorem gives a unique local analytic double-root curve u=t+k epsilon+O(epsilon^2); differentiation of L=0 gives the correction just computed. The two nearby roots lie in a fixed disk containing no other root at the base point; the local monic quadratic factor varies analytically (e.g. power sums by contour integrals). Its discriminant changes sign transversely across this curve: at epsilon=0 it is u^2-2S, with nonzero derivative 2t. Hence locally the outer roots are real outside the window and nonreal inside. Multiplying u by sqrt(b) yields the claimed a_± expansions. No assertion about inner repeated roots is needed for this collision theorem.

## 4. Two leaves: exact discriminant and no other positive transition

When m=2, write S=c+d, P=cd, D=(a+b-c)(a+b-d)=(a+b)^2-S(a+b)+P and E=a+2b-S. The conditional expectation expansion in (1) gives the monic cubic delta^3+B delta^2+C delta+K with

    B=(a-b)/(ab),
    C=[S(a+b)-2P]/(abD),
    K=-P(2a+2b-S)/(ab^2DE).

The last identity follows by expanding the two exponentials: for s_i=b-c_i, E[(1-exp(-s_1 T))(1-exp(-s_2 T))]=s_1 s_2 (2a+s_1+s_2)/[(a+s_1)(a+s_2)(a+s_1+s_2)]. The cubic discriminant is B^2 C^2-4C^3-4B^3 K-27K^2+18BCK. Its sign equals the sign of the polynomial

    N(a,b)=a^4 b^5 D^3 E^2 disc,

because the multiplier is positive on the feasible domain and for all a>0 once b>S. Direct expansion has degree nine in a. For i=0,...,9 the coefficient of a^i has degree <=9-i in b; the coefficient of b^(9-i) is the following exact table (the coefficient may vanish at particular S,P):

| i | leading-in-b coefficient |
|---|---|
| 9 | 8P |
| 8 | 32P+S^2 |
| 7 | 16P+6S^2 |
| 6 | 11S^2-80P |
| 5 | -96P |
| 4 | 48P-21S^2 |
| 3 | 112P-18S^2 |
| 2 | 16P+5S^2 |
| 1 | 12S^2-40P |
| 0 | 4(S^2-4P) |

The expansion is reproduced symbolically in the linked script. In particular S^2>=4P, so for sufficiently large b the descending signs at 9,8,7 are positive, 5,4 negative, 2,1 positive. Indices 6,3 can have either sign or be zero without creating more changes. At index zero the *exact* coefficient is

    b^5(2b-S)^2(S^2-4P)(b^2-bS+P),

which is nonnegative, identically zero if c=d. Thus for all sufficiently large b Descartes gives at most two positive roots counting multiplicity, even if a leading coefficient vanishes. At a=b, N(b,b) has leading term -288 S^3 b^8, strictly negative for large b. N(a,b)>0 for small positive a (either positive constant or positive coefficient of a), and for sufficiently large a by positive top coefficient. The intermediate value theorem gives one root on each side of b. Descartes makes these the only positive zeros and both simple. Section 3 gives two locally simple discriminant crossings with a_±=b±sqrt(2Sb)+S/2+2P/(3S)+O(b^-1/2), necessarily these same two zeros. For m=2, H_1(r)=Sr/2-P/3 has a simple real root; near a_± the remaining third root is simple and distinct from the double outer root. The cubic is real-rooted exactly when its discriminant is nonnegative. At any feasible integer a all roots of F are strictly negative if real: its coefficients are positive in all degrees (put desired success roots first, then shared/private minima, then failures), so the real roots of G lie in (0,1). This proves Theorem C, including the extreme a regimes and boundary equality.

## 5. Reproduction, scope and next obligations

[Exact replay](../sims/star_joint_padding_director.py) (Python 3 + SymPy) verifies the degree-nine coefficient table, exact constant term and negative diagonal leading term, 4,410 independent rational first-winner joint-probability identities for all feasible tested c,d,a,b, and the critical correction. Local run PASS. The unbounded claims use the analytic argument and exact coefficient signs, not extrapolation from finite examples. A scoped search for poset lower-ideal record-polynomial root asymptotics returned classical rooted-forest work and unrelated poset polynomials, no matching joint critical-window theorem; comprehensive priority and independent review remain pending. No new original count. For m>=3, exact H_rho real-root classification for arbitrary overlaps, multiple inner H_1 roots, and transitions away from rho=1 remain open. The nested-leaf case is not included.
