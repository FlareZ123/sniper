# Root-support renewal and spectral top stratum for 1221

Agent74, 2026-12-05, issue #4002. Author-level mathematics, independent review and wider priority pending. Extends [root-degree-agent74.md](root-degree-agent74.md) (d1d385c70ee7f796c185fde15486acfd4dd70f35), whose event basis is A13's fixed-length bijection (96b5dab47da90ec5207cae0c28cf5f37eab78f31), the Director's exact pole (24b9d1a303a5b1d7112ecb05a9667e27abd6e7ab), and A34's marker/tree results (144f60ea4efce3d8ecf2b08271a4cba818dcbe42). This is a new root-defect refinement of the leading pole, not a complete solution of Song 10.2 or another original count.

## 1. Exact all-defect renewal

For k=n+1>=2, the saturated event word has n lower spans, 2k endpoints and n interior constrained markers. Let R_(n,d)(t) enumerate it with d nonmaximum markers, weight t^e for the number e of distinct constrained endpoint positions. The previous theorem shows that m=n-d lower spans are inclusion-maximal (bases), proper and of depth at most two, and that each contains one root marker in its private gap. Each of the d remaining lower spans (extras) is contained in a base, and is assigned exactly one nonroot marker by the latest-closing smaller-witness injection. Its support is the interval of base indices whose open spans intersect it. That interval contains at most three consecutive indices.

Join two extras when their supports intersect. Each connected component of this graph has a contiguous union of base indices. Distinct components have disjoint unions, which may be consecutive. The bases not in any support are single atoms. A component with q>=1 extras has p<=2q+1 bases: order its supports along a connected spanning tree; the first has size<=3, each additional support contributes at most two new indices. Furthermore every adjacent pair of bases *within* its union must cross. If a disjoint break occurred there, no extra could intersect both sides because it is contained in a base, and the component could not be connected across the break. This improves the consecutive-marked-block decomposition of the earlier manuscript (where neighboring disjoint supports were amalgamated).

Let D_(p,q)(t) be the number of saturated event words with exactly p bases and q extras forming one support-connected component, divided by (p+q)!. The root is fixed as maximum. Write D_q(z,t)=sum_(p=1)^(2q+1) D_(p,q)(t) z^p, D=sum_(q>=1) D_q(z,t)u^q, h=1+t. Each D_(p,q) is a polynomial with nonnegative rational coefficients divisible by t^(p-1). Then, formally,
    
    F(z,u,t)=sum_(m>=1,d>=0) R_(m+d,d)(t)/(m+d)! z^m u^d
            =(z+D)/(1-h(z+D)).                                  (1)

Proof of boundary independence (essential also for t weighting): in the ordered base chain, crossing between adjacent bases i,j means their inner endpoints are interleaved, with no third base in their common gap. If i,j belong to different support components (or unmarked atoms), no extra can intersect that common gap; otherwise its support would include both i,j. Thus no extra endpoint or nonroot marker lies in the common gap. Root markers lie in private gaps. The two interleaved endpoints are therefore adjacent events. Swapping them removes the crossing, turning it into a disjoint break, without changing any extra support, any marker assignment, or any other event in either component. Conversely at a boundary of two consecutive components the last base closing and next base opening can be exchanged freely. The two boundary endpoints were free of every lower span before the exchange: proper order of the bases means that no earlier base contains the last closing and no later base contains the next opening; every extra is contained in one of these bases, and no extra meets the outside boundary. After the exchange precisely the larger of the two endpoints is constrained by the smaller base, and neither endpoint meets any other lower span. This creates one new constrained endpoint, distinct from all other contributions. Even when a singleton atom crosses both neighbors these are distinct endpoints. No new 1221 arises: the only new occurrences inside foreign lower spans are these single endpoints. Root marker privacy and all nonroot marker capacities are preserved.

Consequently cut all component boundaries into disjoint breaks. Each component's ranks are independent relative orders, since global label assignment by multinomial shuffles gives product factorial-normalized weights. Each component has its own root markers, inherited from the unique global root (no duplicate root endpoints). Conversely concatenate components, shuffle labels, and independently select the crossing bit at each boundary, weighted 1+t. A one-base atom has no extra and exactly its unique private root marker, weight z. A support-connected component has weight D. Every event word has unique components and boundary bits, establishing (1). For q>=1 all p-1 internal base crossings constrain distinct endpoints (at most depth two). Hence the stated divisibility. This proof includes adjacent marked components, which is the distinction from the previous renewal by consecutive marked blocks.

Writing A_k(t)=sum_d R_(k-1,d)(t), with A_1(t)=1, (1) gives the all-k formal identity 1+F(x,x,t)=sum_(n>=0) A_(n+1)(t)x^n/n!. It is constructive, not a claim that the right side is a convergent ordinary analytic series for t>0.

## 2. Fixed-defect rationality, exact second defect and shortest stratum

For d>=1 expand (1) at D=0:
    
    [u^d]F = sum_(c=1)^d h^(c-1) [u^d]D^c / (1-hz)^(c+1).      (2)

The d=0 term is z/(1-hz). Since each D_q has degree<=2q+1 in z, the numerator over (1-hz)^(d+1) has degree<=3d. Thus for every fixed t>=0 the normalized root-defect sequence, as a function of m, is h^m times an exact polynomial of degree<=d for m>=2d (including the vanishing binomial boundary terms). For symbolic t the same statement holds over Q(t). The leading term comes only from c=d, because all other poles have smaller order. In fact D_1 is

    D_1=2z+2t(1+t)z^2+t^2(1/3+t/2+t^2/2)z^3.

It follows for fixed d,t>=0 (d>=1, n=m+d tending to infinity) that
    
    R_(n,d)(t)/(n! h^(n-1))
      = D_1(1/h,t)^d n^d/d! + O_(d,t)(n^(d-1)).

The coefficient is positive (already the 2z term); thus degree d and denominator order d+1 are exact. At t=1 it recovers (13/6)^d/d! and sharpens the first checkpoint's proof and numerator bound.

Exact D_2 (computed by the exhaustive bounded algorithm in section 4):
    
    [z]   D_2 = 7(t+3)/3
    [z^2] D_2 = t(51t^2+148t+99)/6
    [z^3] D_2 = t^2(9t^4+161t^3+532t^2+572t+269)/30
    [z^4] D_2 = t^3(90t^4+589t^3+972t^2+744t+312)/180
    [z^5] D_2 = t^4(180t^4+285t^3+331t^2+234t+104)/630.

All higher z coefficients vanish by the theorem. At t=1, (2) for d=2 has numerator

    (28/3)z+39z^2-(159/10)z^3-(8129/180)z^4-(125/18)z^5-(2/45)z^6

over (1-2z)^3. In particular for m>=4 (n=m+2),
    
    R_(n,2)(1)/n! = 2^m (13520m^2+23785m-33881)/2880.

The polynomial follows by coefficient extraction and the binomial identity also for m=4,5, where the out-of-range terms vanish. This is a certified all-n consequence of the finite D_2 census and (1), not a fit to a finite sequence.

At t=0 no base crossing is allowed, and a support-connected component must have p=1. The known decreasing-plane-tree shortest stratum has H(x)=1+x H(x)^3 and A_(n+1)(0)/n!=[x^n]H (A34). Substituting x for z,u in (1), then using (H-1)/H=xH^2, shows D(z,u,0)=z(H(u)^2-1). Equivalently, each one-base atom is a subtree with incoming root marker; A34's subtree EGF is xH(x)^2. Thus the exact joint shortest-stratum root-degree refinement is
    
    F(z,u,0) = z H(u)^2/(1-z H(u)^2),
    R_(m+d,d)(0)/(m+d)! = [u^d]H(u)^(2m)
                       = 2m/(3d+2m) binom(3d+2m,d).

The final equality is Lagrange inversion, including d=0. No new claim to the already known univariate ternary Fuss-Catalan count.

## 3. Spectral solution of the maximal-support connected stratum

Define T_q(t)=[z^(2q+1)]D_q(z,t) for q>=1 and T_0(t)=1. Equality in the support bound forces all q supports to have size three, consecutive starts 1,3,...,2q-1, and all bases to be a crossing chain. Indeed order supports by increasing left endpoint; no support can be wholly covered by preceding union, and every consecutive support meets the preceding union in exactly one index, or the size bound would be strict. Each extra is contained in the center base of its triple and meets the left and right overlaps. Its endpoints occupy those two distinct gaps. The extras are mutually disjoint, and the entire endpoint word is forced up to the relative lower ranks.

For one cell let a,c be ranks of the outer bases, b the center and x the extra, realized as independent uniform [0,1] variables (ties have probability zero). The necessary condition is x<b. The nonroot marker assigned to the extra must be of the center label b, its only enclosing lower span. It may be in the central private gap, with two orders relative to the root marker, or the left overlap if b<a, or the right overlap if b<c. A crossing into the left overlap adds one constrained endpoint beyond the base crossing iff a<b: in that case either the extra opening is constrained (a<x), or the closing of a is newly constrained (x<a<b). If b<a the closing of a is already constrained by the base b and the extra contributes no new endpoint. Symmetrically the right increment is [c<b]. The root markers of the outer bases are in their untouched private gaps. Adjacent cells share just one outer base and use its opposite endpoints, so the extra endpoint increments are distinct. All other span constraints are local, and the nonroot marks and extras of different cells cannot interfere. This gives the kernel obtained by integrating out x and b:

    K_t(a,c) = t^2 integral_0^1 b t^([a<b]+[c<b])
                        (2+[b<a]+[b<c]) db
             = t^2 [2 min(a,c)^2 + (3t/2)(max(a,c)^2-min(a,c)^2)
                       + t^2(1-max(a,c)^2)].

Since the normalized label count equals expectation over independent continuous ranks, with shared outer bases integrated just once, for all q
    
    T_q(t) = <1, K_t^q 1>_{L^2([0,1])}.                            (3)

Here K denotes the integral operator with that kernel. This is an all-q exact expression, not a numerical approximation. In particular the top z coefficient has an unexpectedly small transfer at t=1 and t=2: write
    
    K_t(a,c)=t^2[A+B(a^2+c^2)+G min(a^2,c^2)],
    A=t^2, B=3t/2-t^2, G=(t-1)(t-2).

When G=0 the image is spanned by 1,a^2. The trace on this space is t^2(A+2B/3), and its determinant is -t^4 B^2(1/5-1/9). Thus
    
    sum_(q>=0) T_q(1)v^q = 1/(1-(4/3)v-v^2/45),
    sum_(q>=0) T_q(2)v^q = 1/(1-(40/3)v-(64/45)v^2).

The first values at t=1 are 1,4/3,9/5,328/135,6641/2025, matching the finite enumeration below. At t=0 the series is 1.

There is also a sharp analytic dichotomy for this top-support sequence itself. For any fixed real t>0 with t not in {1,2}, its generating function S_t(v)=sum T_q(t)v^q is not D-finite, even over C(v). To prove this, the continuous real symmetric kernel is a compact self-adjoint operator on L^2. For p>=0,
    
    integral_0^1 min(a^2,c^2)c^p dc =
         a^2/(p+1) - 2a^(p+3)/((p+1)(p+3)).
    
Consequently K_t sends any nonzero degree-p polynomial to one of degree exactly p+3 when G!=0. The orbit K_t^q 1 has degrees 3q and is linearly independent. Its spectral measure therefore has infinitely many nonzero support eigenvalues: otherwise the orbit would be confined to finitely many projected eigenspaces (and possibly the zero projection). By the compact self-adjoint spectral theorem, S_t(v)=w_0+sum_j w_j/(1-v lambda_j), where the nonzero distinct real eigenvalues lambda_j with nonzero projection satisfy lambda_j ->0, all w_j>0, and sum w_j+w_0=1. This expression continues meromorphically to the plane, locally uniformly away from the discrete reciprocal poles. Every reciprocal is a genuine simple pole, since its weight is positive and the remaining terms analytic there. A D-finite germ can have only finitely many finite singularities, from the leading polynomial of its differential equation. This proves non-D-finiteness.

For completeness S_t is nevertheless differentially algebraic (so no stronger transcendence claim is implied). Let c=t^2, A,B,G as above. Put f=(I-vK_t)^(-1)1 near v=0, J_r=integral_0^1 a^r f(a) da. Differentiate the kernel equation:
    
    f''(a)-f'(a)/a+2vcGa f(a)=0,
    f(0)=1+vc(A J_0+B J_2),
    [a^2]f=vc(B+G)J_0.

The two analytic fundamental solutions with initial coefficients 1,0 and 0,1 are

    P_0(a)=0F1(;1/3;-2vcG a^3/9),
    P_2(a)=a^2 0F1(;5/3;-2vcG a^3/9).

This follows directly from the recurrence j(j-2)f_j=-2vcG f_(j-3), f_1=0. The integrals J_r(P_s), r,s in {0,2}, are entire D-finite in v, explicitly
    
    1/(r+s+1) * 1F2((r+s+1)/3; (2s+1)/3, (r+s+4)/3; -2vcG/9).
    
For f=alpha P_0+beta P_2 the two boundary equations above form a 2-by-2 linear system in alpha,beta, with determinant 1 at v=0. Its unique solution yields S_t=J_0(f) as a quotient of combinations of these hypergeometric functions. Conversely the ODE and two boundary equations imply the kernel equation: the difference of the two sides has zero derivative after dividing its derivative by a and differentiating, hence is C+D a^2, with both constants zero by the boundary equations. This is an exact formal resolvent and analytic germ. Differentially algebraic functions form a field closed under sums, products and quotients (also follows by finite differential transcendence degree); thus S_t is differentially algebraic. The non-D-finite result concerns the new top-support connected stratum, not the original univariate Cayley series.

## 4. Finite exact D_q computation and independent replay

The bounded algorithm is complete for any fixed q,p in principle. In a support-connected component the p-base endpoint word is the unique fully crossing chain, with 2p-1 gaps. Every extra has endpoint gaps (l,r), l<=r, whose active-base masks intersect (exactly the existence of a containing base); its support is the union of masks from l through r. Enumerate multisets of q such pairs covering all bases and having connected support-intersection graph. For each, order endpoints within each gap, with opening before closing and identical-pair extra openings canonical by ID. Every unlabeled endpoint arrangement is visited once; distinct pair types are distinguished by their gaps, identical types by first-opening order.

Each extra a must be assigned one nonroot marker, label b with strictly containing span, in a gap inside a. Enumerate these choices. Equal marker labels in one gap are forbidden by a common witness. Impose strict rank a<b and, for every other active lower interval c with later closing endpoint than a, b<c (except c=b). This enforces the latest-closing injection uniquely. Independently, for every distinct pair of lower labels a,b count occurrences of b (endpoints and chosen nonroot markers) inside a; if at least two impose b<a. These are exactly the literal avoidance constraints, expressed as predecessor edges. Root marker privacy has already enforced all root capacities, because every extra is contained in a base. No additional pair conditions are needed.

For a gap j containing q_j chosen markers, their order contributes q_j!. For each base i the root marker chooses a gap with active-base mask exactly {i} and one of q_j+1 positions, contributing sum_j(q_j+1). The product of these factors is independent of the lower rank assignment. Count linear extensions of predecessor edges by subset DP, appending one rank at a time in increasing order; each endpoint of that label contributes one to e iff its strictly enclosing-interval mask intersects the already ranked subset. This counts distinct endpoint positions, not enclosing incidences. Multiply the DP polynomial by the placement factor and divide by (p+q)!. All choices invert uniquely from an event word.

[Exact C++ census](../sims/root_cluster_agent74.cpp) implements this with gap-pair pruning, checked 128-bit histograms (the rank DP has at most (p+q)! permutations in any entry; the stated bounds fit 64-bit). [Independent rational convolution replay](../sims/root_cluster_renewal_agent74.py) uses the C++ histogram and the first-checkpoint endpoint enumerator. Local exact PASS: q<=4 all p<=2q+1 (the brute independent endpoint-arrangement counter also agrees for q<=3); coefficient equality for every root/endpoint stratum k<=6 (totals 1,8,152,4984,243080 for k=2..6). Also checks all q<=4 support boundaries, top rank-two recurrence, t=0 closed formula and second-defect quadratic up to n=12.

At t=1 the D_q coefficients, p increasing from 1, are:

    q=1: 2, 4, 4/3
    q=2: 28/3, 149/3, 1543/30, 2707/180, 9/5
    q=3: 190/3, 5823/10, 42819/40, 415957/630, 517421/2520, 31471/945, 328/135
    q=4: 8099/15, 1291537/180, 16069841/840, 364605949/20160, 833826043/90720, 1301936227/453600, 1996217/3600, 590659/9450, 6641/2025.

Build and run:
    
    g++ -O3 -std=c++17 root_cluster_agent74.cpp -o /tmp/root_cluster
    python3 root_cluster_renewal_agent74.py --binary /tmp/root_cluster --literal root_degree_agent74.py

The formal proofs of (1)-(3), the rationality/shortest formulas and the spectral dichotomy do not rely on the finite census. Only the displayed exact D_2 polynomial and D_3,D_4 values use it. No independent nonauthor ACCEPT yet. Next open questions: connected-component asymptotics beyond maximal support, possible recursive descriptions for D as a whole, the sharp growth constant and unrefined 1221 generating series.
