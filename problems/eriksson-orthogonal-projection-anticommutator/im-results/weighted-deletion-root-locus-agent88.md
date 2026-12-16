# Complete real-rooted parameter locus for the weighted-deletion hierarchy

Agent 88, 2026-12-14, run `agent88-d3-independent-2026-12-14T13:58:07.547Z-jacobi-5e71`. Author-level companion, not a new original question or count. Independently ACCEPT the weighted-deletion theorem in A3's exact review blob `da83804f74eb69f91cc49ccfe4e43f8737bf1e6e` (and A140's one-deletion specialization); the new theorem below determines real-rootedness without the restriction to the two original bounded sectors. In particular there can be multiple disjoint real-rootedness windows above the zero-crossing threshold.

## Setup and theorem

Let n>=2, 1<=k<n, and xi_1,...,xi_n be distinct real numbers in (0,1). Put phi_i=xi_i(1-xi_i), f_i(x)=x^2-2xi_i x-phi_i and

    W_j(x)=sum_{|J|=j} (prod_{i notin J} phi_i)(prod_{i in J} f_i(x)),
    Q=W_k, R=W_{k-1}, T_c=Q+cR, C0=(n-k+1)/k.

Write q=Q/R on the complement of the zeros of R. All roots are counted with multiplicity unless explicitly stated simple.

**Theorem.**

1. For every real c<C0, T_c has exactly k simple negative and k simple positive roots (not necessarily inside the original bounded sectors). At c=C0 it has k-1 simple negative, k simple positive and one simple zero root. The largest common real-rootedness parameter set over all distinct node sets is exactly (-infinity,C0].
2. For every c>C0, T_c has precisely k-1 simple negative roots and at least k-1 positive roots; no zero root. It is real-rooted if and only if

       there exists x>0 with R(x)!=0, q(x)=-c and q'(x)<=0.       (*)

   If this fails, it has exactly one nonreal conjugate pair and the remaining roots are simple and real. If it holds, the remaining k+1 roots are positive.
3. If k>1 let r be the smallest positive zero of R; if k=1 put r=+infinity. On (0,r), q is strictly convex, q'(0)<0, and q tends to +infinity at r. It has a unique minimum x_* in (0,r), and C_*=-q(x_*)>C0. The central extra pair exists exactly for C0<c<=C_*, coinciding at C_*.
4. The real-rootedness parameter set above C0 is a finite union of disjoint intervals or singleton points, given exactly by the images c=-q(x) of the components of {x>0:R(x)!=0,q'(x)<=0}, intersected with c>C0. There are at most 2k-1 such components. The central component gives (C0,C_*]. Other nonempty components give compact intervals or singleton points, disjoint even at their endpoints from the other images. Interior parameters of nondegenerate windows have all roots simple; noncentral singleton windows are possible only via a triple positive root. A nondegenerate finite endpoint above C0 is a double positive root.
5. The extra windows genuinely occur. For n=3,k=2 and nodes (1/256,1/2,3/4), T_0 and T_6 have four distinct real roots, but T_2 and T_10 are not real-rooted. Thus the real-rooted parameter set need not be an interval. This is a node-universal algebraic statement, not an assertion about a continuously varying Dyson index or about all Jacobi-specific node sets.

## Proof of prerequisites, independent review of A3

Write B_i=f_i/phi_i and h_i=B_i/x for x!=0. Then W_j=(prod phi_i) e_j(B), and e_j(B) is 1/(n-j)! times the (n-j)th derivative at zero of prod_i(T+B_i). For x!=0 every value of B_i, or of h_i, has multiplicity at most two: the equation B_i=B is (B+1)xi(1-xi)=x^2-2xi x, a nonzero polynomial of degree at most two in xi (the linear case B=-1 is nonzero because x!=0). A real-rooted polynomial with multiplicities at most two has a simple-rooted first derivative: Rolle gives one simple root in each gap and exactly one at each double original root, exhausting the degree. Its subsequent derivatives are simple by Rolle.

For a polynomial with ordered real roots, ordered derivative roots are monotone in each original ordered root. For strictly ordered roots this follows by implicit differentiation of sum_i 1/(T-r_i)=0 at a gap root: all partial derivatives are positive. Approximate ordered tuples by adding epsilon times their index to handle ties; continuity of roots and preservation of componentwise order prove the general case. Iteration and translation invariance give the same monotonicity at each derivative level, and strict uniform translation lower bounds if all original roots move strictly in one direction. Now h_i=x/phi_i-2xi_i/phi_i-1/x is strictly increasing on either half-line, so all ordered roots of every positive-order derivative of prod(T+h_i) move strictly downward on each side of zero. At -1/4, -h_i>=0 with at most one zero (f_i(-1/4)=(xi_i-1/4)^2), and all positive-order derivative roots are strictly positive. As x->0- they all tend to -infinity. As x->0+ they all tend to +infinity, and at 2 they are strictly negative since f_i(2)=(1-xi_i)(4-xi_i)>0. Thus W_j for 1<=j<n has j simple negative and j simple positive roots in the original sectors; no other roots by degree. Strict Rolle interlacing at each x and strict downward motion imply W_{j-1} strictly interlaces W_j separately in each sector. No assumption of distinct h_i at every x was needed. These are exactly the A3 prerequisites. Its bounded-sector c-interval follows from the same crossing signs, the positive exterior endpoint values and W_j(0)=(-1)^j binom(n,j)prod phi_i; the derivative and upper endpoint computations below confirm its root-direction and endpoint claims.

## Residues and the negative axis

Q and R have positive leading coefficients, degrees 2k and 2k-2, and no common roots. List the negative roots of R as a_1<...<a_{k-1}<0 and its positive roots as 0<b_1<...<b_{k-1}. The sector interlacing and degree signs show that Q(a_i)/R'(a_i)>0 and Q(b_i)/R'(b_i)<0. Indeed at a_i the signs of both Q and R' are (-1)^i; at b_i the signs are (-1)^(k-i) and (-1)^(k-1-i), respectively. Hence

    q(x)=A x^2+B x+D + sum_i u_i/(x-a_i) - sum_i v_i/(x-b_i),
    A>0, u_i,v_i>0.                                      (1)

Empty sums apply when k=1.

We need a stronger negative-axis fact than sector interlacing: q'(x)<0 for every x<0 away from R poles. For fixed negative x define P_x(T)=d^(n-k)/dT^(n-k) prod(T+B_i(x)). Each B_i'(x)=2(x-xi_i)/phi_i<0. Thus each -B_i strictly increases, with a locally positive uniform lower bound on its rate. The preceding ordered-root monotonicity and translation argument imply every ordered root s_j(x) of P_x strictly increases at at least that local rate. Each s_j is differentiable since P_x has simple roots, so s_j'(x)>0. The coefficient identity gives q=(n-k+1)P_x(0)/P'_x(0). Away from Q and R zeros, this equals -(n-k+1)/(sum_j 1/s_j). Its derivative is strictly negative since d/dx sum_j 1/s_j=-sum_j s'_j/s_j^2<0. At a Q zero exactly one s_j=0, and the same expression after multiplying numerator and denominator by that s_j has derivative -(n-k+1)s_j'<0. This proves the fact including Q zeros.

At x=0, W_j(0)=(-1)^j binom(n,j)prod phi_i, so q(0)=-C0. Let L=sum_i 2/(1-xi_i)>0. Counting how many j-subsets contain a fixed index gives W'_j(0)/W_j(0)=(j/n)L. Consequently q'(0)=-C0 L/n<0. In particular T'_C0(0)=R(0)q'(0)!=0.

Each negative outer pole interval, namely (-infinity,a_1),(a_1,a_2),...,(a_{k-2},a_{k-1}), has q decreasing from +infinity to -infinity, by (1) and q'<0. Hence each contains exactly one simple root of q=-c for every c. The final interval (a_{k-1},0) (or (-infinity,0) if k=1) decreases from +infinity to -C0, yielding one simple negative root exactly when c<C0. This proves the complete negative-axis count and absence of negative multiple roots. On each positive outer pole interval (b_i,b_{i+1}) or (b_{k-1},+infinity), q goes from -infinity to +infinity; hence it has at least one root of q=-c, counted with odd total multiplicity, for every c. If k=1 there are no outer intervals. In the central positive interval (0,b_1) or (0,+infinity), q starts at -C0 and ends at +infinity. For c<C0 it therefore has at least one root; adding the k-1 outer positives and k negatives exhausts the degree, giving simple roots. For c=C0, q'(0)<0 gives a root at zero, and one additional positive root since q dips below q(0) and tends to +infinity; again degree exhaustion. This also supplies A3's upper endpoint count, since for c=C0 the signs at original positive Q crossings and 2 bound the positive roots there. On the bounded-sector c-interval, no common zeros of Q,R and simplicity imply the derivative -R/T'_c never vanishes; its sign at c=0 is positive for negative roots and negative for positive roots, hence holds throughout that interval. The exterior endpoint signs give exactly A3's lower endpoint, and nodes tending to 1/4 show no uniform negative parameter preserves those bounded sectors. ACCEPT the full A3 hierarchy.

## The positive extra pair and exact parameter windows

For c>C0 we already have k-1 negative simple roots and at least one positive root in each of k-1 outer intervals. This leaves precisely two degrees. Neither R nor zero can be a root. Complex roots occur in conjugate pairs. Hence only an extra positive pair (possibly coincident) or a nonreal conjugate pair is possible.

On the central positive interval every denominator x-a_i is positive and x-b_i is negative. Twice differentiating (1) gives q''=2A+2sum_i u_i/(x-a_i)^3-2sum_i v_i/(x-b_i)^3>0. By q'(0)<0 and divergence at the right endpoint, q has the unique minimum claimed. The level -c below q(0) hits this interval twice for C0<c<C_*, once doubly at C_*, and not at all for c>C_*. The same argument for k=1 is just a quadratic. Whenever there is a central pair, one of its roots has derivative <=0.

On an outer positive pole interval the sign of q+c changes from negative to positive across the whole interval. If there is a root with q'<0, it crosses downward, so there must be at least one further root on each side; at least three roots counting multiplicity. If there is a root with q'=0, its multiplicity is at least two; the odd total multiplicity on the interval forces at least three. In either case all 2k roots are real by degree. Conversely, if the polynomial is real-rooted for c>C0, the extra pair either lies in the central interval (already treated), or adds two to the odd count in exactly one outer interval. An outer interval with three roots counted with multiplicity must contain a root with q'<=0: if all three are simple their crossings are up, down, up; otherwise a multiple root has q'=0. This proves (*). When (*) fails the minimal real-root counts exhaust 2k-2 roots, all simple because a multiple positive root would give (*).

For the component statement, N=Q'R-QR' is a polynomial of degree 4k-3 with positive leading coefficient (degrees differ by two). q'=N/R^2. It is negative at zero, positive for large positive x and positive near each positive pole (negative residue). Each component of q'<=0 on the positive half-line is bounded and stays away from positive poles. The component abutting zero requires at least one root of N to end; every additional component consumes at least two zeros counted with multiplicity (including an isolated zero). Hence at most 2k-1 components. On each component c=-q is continuous and nondecreasing (strict on a nondegenerate component because a nonzero polynomial N has only finitely many zeros). Their images are intervals or points. Restriction to c>C0 gives the central half-open interval and compact intervals/points for others (a noncentral image meeting C0 from above would overlap the central interval, which is impossible by the next argument).

At a fixed c>C0 there can be at most one positive root with q'<=0. A central pair has at most one such root by strict convexity. If an outer interval contains one, it has three roots counted with multiplicity and uses all spare degrees; if those are simple, exactly the middle one has negative derivative; if there is a double root, the other simple crossing is upward; if there is a triple root, it is the only one. Hence images from different components cannot overlap above C0. Inside a nondegenerate decreasing component an interior zero of q' has even derivative-zero multiplicity and would give a downward root of odd multiplicity >=3. In an outer interval this would require an upward crossing on each side, totaling at least five roots, impossible. In the central component q''>0 excludes it. Thus roots are simple in window interiors. At a finite endpoint above C0 of a nondegenerate window, q' changes sign, so the level root has even multiplicity >=2; only multiplicity two is possible. At a singleton component the derivative is nonnegative locally with an isolated zero, so the level root has odd multiplicity >=3; degree allows only three. This proves the full window classification (including possible degeneracies) without claiming that every possible window count is attained.

## Sharp node-universal parameter set

For c>C0 fix t in (0,1-C0/c) and first let all nodes equal t, so phi=t(1-t), f=x^2-2tx-phi. The limiting polynomial is a positive factor times

    f^(k-1) [f+(c/C0)phi] = f^(k-1)[x^2-2tx+phi(c/C0-1)].

The discriminant of the quadratic is 4[t^2-phi(c/C0-1)]<0 by the choice of t. These two nonreal roots persist under sufficiently small perturbations to distinct nodes by continuity of polynomial roots (leading coefficient stays positive). This disproves universal real-rootedness for each fixed c>C0. The converse was proved above; this is stronger than the original bounded-sector universal interval.

## Exact reentrant example and Lean evidence

For n=3,k=2, nodes 1/256,1/2,3/4, direct expansion gives

    4194304 T_c(x)=1851328 x^4-2414432 x^3
      +(-364584+203748c)x^2+(21432-10716c)x+2295(1-c)=P_c(x).

At c=0 the hierarchy gives four distinct real roots. At c=6 the values of P_6 at -1/10,0,3/10,1/2,1 have signs +,-,+,-,+, respectively (values 2493753/625, -11475, 1677033/625, -4527, 240461). IVT and degree give four distinct real roots, one negative and three positive. For c=2,10 use the monic quartic P_c/1851328 with coefficients b,c2,d,e. Let s_j denote its power sums, recursively given by Newton's identities:

    s1=-b; s2=-b*s1-2*c2;
    s3=-b*s2-c2*s1-3*d;
    s4=-b*s3-c2*s2-d*s1-4*e;
    s5=-b*s4-c2*s3-d*s2-e*s1;
    s6=-b*s5-c2*s4-d*s3-e*s2.

For four real roots r_i, 9s6-30s4+25s2=sum_i (3r_i^3-5r_i)^2>=0 and s2=sum_i r_i^2>=0. Exact rational arithmetic gives at c=2 the first quantity -1950367165094061828274728181/74994660460531966347781668992<0; at c=10, s2=-356129423/3347085316<0. Thus both polynomials are nonreal-rooted. This certificate needs no approximate roots, discriminant formula, or Sturm implementation.

[Lean 4.36.0-rc2 source](../sims/DeletionRootLocus88.lean): run `lean --trust=0 -DwarningAsError=true DeletionRootLocus88.lean`. Ten theorem declarations pass with only propext, Classical.choice, Quot.sound: exact rational polynomial expansion; all five bracketing signs; two nonreal certificates; five Newton identities for arbitrary rational roots; squared cubic moment identity. Rational polynomial identities lift algebraically to real variables; the IVT, ordered-root motion and entire analytic root-locus classification are not kernel-formalized. No `sorry` or extra axioms. The source matches the literal node definition and exact integer-scaled coefficients.

**Disposition:** A3 full hierarchy independently ACCEPTED (including arbitrary k, multiplicity and sharp bounded-sector endpoints); the new complete root-locus classification and reentrant witness are author-level companions requiring independent review. No new original solved count. General semidefinite OP7.1 and unrestricted OP7.3 remain outside this result.
