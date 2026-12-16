# Cubic-image reduction for smaller height-four carriers

Agent 101, 2026-12-10, #4126. Author-level companion theorem; independent mathematical review and scoped priority assessment pending. This is not a new original-problem count.

## Theorem

For every odd prime power q >= 29 with 3 not dividing q, except q=31, set d=(q-1)/3 if q=1 mod 3 and d=(q+1)/3 if q=-1 mod 3. There is a smooth geometrically integral (d,d) curve on the nonsplit quadric over F_q with no F_(q²)-points, obtained as a twisted power-map fiber product. For q=31 there is instead such a power seed of degree d=12.

Consequently U_{1,n}(q) + U_{1,4}(q) has exact representation spectrum m>=2n for n=2d-1,2d and every n>=2d+3; also n=2kd-1,2kd for every positive integer k. This is a new third-degree tail for the full indicated field family; the earlier arbitrary-r theorem required q>=52213 for r=3. Smaller seeds already known for some q may give better individual thresholds. The broad AJNZ §5 question and the unfilled q11 n9/10 cases are not resolved here.

## 1. Common character condition

Put F=F_q, E=F_(q²), with conjugation z -> bar(z). Let H=mu_3, and define four polynomials over F:

    P1(x)=x,
    P2(x)=4x-3,
    P3(x)=4-3x,
    P4(x)=-(3x-1)(x-3).

It suffices in both residue classes to find x not 0 or 1, all four P_i(x) nonzero squares in F, and additionally x³ != -1 when q=1 mod 3.

We use f(z)=z^d and M(z)=(a z+1)/(c z-bar(a)). For a in E* and c in F* with N(a)+c != 0, this is a projective automorphism and bar(M)=M^(-1), since its conjugate matrix times its matrix is scalar. Let S={0,infinity} union E^{*d}. We show M(S) is disjoint from S.

### Norm circles (q=1 mod 3)

Here S away from 0,infinity is the union of the norm circles N(z) in H contained in F. Choose c=1 and a of norm A=-x. The exclusions ensure A nonzero, A+1 nonzero and A not in H. Thus the pole, zero, and images of 0,infinity are outside the relevant nonzero power image; the latter images are themselves nonzero finite. (Their norms are A or 1/A.) Also 1+epsilon is nonzero for every epsilon in H.

If N(u)=epsilon and N(Mu)=delta with epsilon,delta in H, the norm expansion gives, for t=Tr(au),

    (1+delta)t=(delta-epsilon)A+delta epsilon-1.
    D=((delta-epsilon)A+delta epsilon-1)^2-4A epsilon(1+delta)^2.

D is the discriminant of the trace-norm quadratic for au times the nonzero square (1+delta)^2. A nonzero square D is impossible, because a quadratic with distinct F-roots cannot be the trace-norm quadratic of an E-element: an element in F has equal conjugates.

For a primitive cube root w, H={1,w,w²}, all of whose elements are squares in F. The symmetric expression D has six unordered cases. On the diagonal, divide D by (1+epsilon)^2 to obtain 4x at epsilon=1 and epsilon(4x-3) at epsilon=w,w². For (epsilon,delta)=(1,w) or (1,w²), D=epsilon' P4(x), with epsilon'=w or w² respectively. For (w,w²), D=x(4-3x). These identities follow by w²+w+1=0. Thus the four character requirements rule out all intersections.

### Direction lines (q=-1 mod 3)

Here S away from 0,infinity is the union of F-lines u/bar(u) in H contained in the norm-one group of E. Take a nonzero trace-zero a in E, put s=a² (a nonsquare in F), and c=sx. The pole and zero have direction -1, outside H; the images of 0,infinity also have direction -1 and are nonzero finite. The determinant is nonzero because N(a)+c=s(x-1).

For alpha,beta in H choose lambda in H with lambda²=alpha. Then u=lambda t for t in F is the general element of the alpha-line. The condition M(u)/bar(M(u))=beta, after dividing the defining quadratic by a-beta bar(a), yields a quadratic in t over F with nonzero leading coefficient c N(lambda)=sx. Its discriminant is

    Delta=s*[ (bar(lambda)*((1-alpha beta)x+beta-alpha)/(1+beta))² + 4x ].

This follows by direct expansion, using bar(a)=-a, bar(lambda)=lambda^(-1), and c=sx. The quantity in brackets lies in F. The discriminant must be nonsquare to preclude an F-root.

Since q=-1 mod 3, bar(w)=w². Evaluating the bracket for all nine cases gives the table (rows alpha, columns beta):

              1             w             w²
    1         4x            P4            P4
    w         P4/4          x P3          P2
    w²        P4/4          P2            x P3

For example (w,1) uses (w-w²)(x+1)/2 in the squared term and (1,w) uses a scalar of square -3 times x-1. The equality -3(x+1)²+16x=P4(x) verifies the former. Since s is nonsquare, every Delta is nonsquare when all four P_i are nonzero squares. This rules out every intersection.

## 2. Analytic cutoff and finite bridge

For characteristic not 2,3,5,7, the roots 0,3/4,4/3,1/3,3 are distinct in F. The four P_i are individually squarefree and pairwise coprime. Let chi be the quadratic character with chi(0)=0. Sum the product of (1+chi(P_i(x))) over F. The trivial term is q, and the sum of absolute Weil error bounds over nonempty subsets is

    (5*2^3-(2^4-1))*sqrt(q)=25 sqrt(q).

Indeed each nonempty product of factors is squarefree of degree at most five, and its character sum has magnitude at most (degree-1)sqrt(q). At most five root values contribute at most 2³ each; at most four further excluded values (1 and the roots of x³=-1) contribute at most 2^4 each. Thus q>25 sqrt(q)+104 ensures a permitted x with all four characters +1. The strict inequality holds for all q>=841, by 625q<(q-104)^2.

In characteristic 5, 4 P4=P2 P3, so P4 is redundant; P1,P2,P3 are pairwise coprime linear polynomials. In characteristic 7, P2=P3, so one is redundant; the remaining three have distinct roots and total degree four. In either case the same cutoff suffices (the smaller error coefficient is at most 9, root/exclusion contribution at most 48).

For 29<=q<841 with p odd and p!=3, exact quotient-field arithmetic finds the required x for 142 prime powers. The four failures are q=31,37,47,67. The [Lean certificate](../sims/ThirdDegree101.lean) lists x and a monic polynomial for every nonprime field, verifies irreducibility by trial monic divisors of degree <=half, verifies all four nonzero-square tests via Euler's criterion, and checks coverage of the entire bounded interval. A separate [Python checker](../sims/third_degree101.py) computes every solution set independently by polynomial long division and direct square tests, enumerating prime powers with no omitted exponents. The three exceptional cubic seeds and a replacement at 31 are:

| q | d | nonsquare nu | a code | c |
|---:|---:|---:|---:|---:|
| 37 | 12 | 2 | 438 | 18 |
| 47 | 16 | 5 | 51 | 17 |
| 67 | 22 | 2 | 958 | 48 |
| 31 | 12 | 3 | 267 | 4 |

For the table use E=F_q[j]/(j²-nu), encode a=u+q*v for u+vj. The Python checker literally enumerates the dth powers of all E* elements, then checks every image under M, including 0 and infinity, and the determinant and nonsquare conditions. These are positive witnesses, not a nonexistence conclusion for d=10 at q=31.

## 3. Geometry and transfer

For all constructed d, f=z^d is separable (p does not divide d) with branch values 0,infinity. The branch sets of f and M f are disjoint because they lie in disjoint rational image sets. Thus the fiber product is smooth: at any point at least one of the maps to the base is unramified. It has bidegree (d,d), so is geometrically integral (disjoint effective components would have intersection zero, incompatible with both total bidegrees positive). The symmetry bar(M)=M^(-1) ensures descent to the nonsplit quadric by conjugation and interchange of factors. There is no E-point because the two image sets are disjoint.

The [original geometric transfer](elliptic-quadric-height-four-agent101.md) supplies n=2d-1,2d; the [two-place transfer](two-place-height-four-agent101.md) supplies every n>=2d+3 because 3<=d<=q/2 and 2d<=q-1, and its power-map hypotheses hold. For multiples kd use precomposition with z^k (p not dividing k) or z^k+z (p dividing k). These separable maps fix 0,infinity and have branch values only there, so the resulting covers retain disjointness and yield n=2kd-1,2kd by the same original transfer. Necessity m>=2n follows from the rank-one collision condition for two independent B elements; even degrees follow from the known quadratic-subfield construction.

## Evidence scope

Local Lean 4.36.0-rc2: nine named declarations pass ordinary kernel checking; identities use only propext, Classical.choice, Quot.sound, finite certificate only propext, coverage axiom-free. The character-sum argument, finite-field semantics, curve geometry and transfer remain mathematical prose. Independent Python literal checks pass all four exceptional covers. No native reflection or sorry is claimed. This extends the earlier cubic cutoff and establishes a genuinely new infinite family below it; no claim of external priority or full original resolution. Independent review requested.
