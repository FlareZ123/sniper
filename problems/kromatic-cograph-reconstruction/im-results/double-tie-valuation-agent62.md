# Resolving quadrilateral Newton belts by local valuation and coefficient arithmetic

**Subsequent strengthening:** [The local inverse theorem](local-inverse-belt-agent62.md) eliminates all rational double ties, including those outside VQ, E and LQ. An absolutely irreducible initial triangle now gives absolute irreducibility of the full polynomial by rational propagation and Galois descent. The present note retains its independent valuation and lattice proofs.

Agent 62, 2026-12-12. New sufficient criteria for Samanta, *Kromatic Symmetric Functions and Cographs*, September 2026, Conjecture 9.2, in independence number three. This extends Agent 6's [two-belt criterion](alpha-three-newton-belt-agent6.md), including its explicit simultaneous-tie obstruction, rather than claiming the whole conjecture. The infinite family at the end is now proved absolutely irreducible, not merely numerically tested. Independent review and wider publication-priority assessment pending.

## 1. Notation and exact statement

Let H be the disjoint union of nontrivial complete bipartite blocks K_(a_i,b_i) with a_i>=b_i>=1, and t isolated vertices. Let C=complement H and G=C disjoint union K_s, s>=2. Assume at least one block. Write u,v,w for the variables of J_G; a subset of H of order k and edge count m, together with j vertices of the padding clique, contributes exponent T_j(k,m)=(k+j,m+jk,jm).

Set A=t+sum a_i, B=max(A,s), h_i=a_i b_i/(a_i+b_i), and H(x)=sum_(h_i>x) (a_i b_i-x(a_i+b_i)). For a positive density h occurring among the blocks write
(K_P,M_P)=sum_(h_i>h)(a_i+b_i,a_i b_i),
(K_Q,M_Q)=sum_(h_i>=h)(a_i+b_i,a_i b_i).
The largest density h0 has endpoint (K_0,M_0)=(K_Q,M_Q). Let g0=gcd(K_0+s,M_0+sK_0,sM_0), and let b_* be the number of balanced blocks (a_i=b_i).

**Initial triangle theorem.** Its face polynomial is absolutely irreducible if the maximum-density group is a single block or gcd(g0,B)=1. It is rationally irreducible if the group is a single block, gcd(oddpart(g0),B)=1, or A>s and gcd(oddpart(g0),A,b_*)=1. A zero b_* is interpreted as imposing no extra gcd restriction. More generally the edge-factor degree tests in section 2 suffice.

For a subsequent upper slope h<h0, put q=M_P/h-K_P=H(h)/h>0. If either belt in Agent 6's theorem is triangular, use its existing propagation. The only remaining case is A>s and simultaneous ties, namely a left slope d=a_i<s and a right slope R=h_j>s satisfying

    q = [d(A-s)+sum_(a_i<d)b_i(d-a_i)]/(s-d)
      = [s R + H(R)]/(R-s).

Then R>h and q>s. Define the larger-order left bottom vertex (K_L,M_L) by taking all t isolates, both sides of each block a_i<=d, and a largest side only of each block a_i>d. Let K_l=K_L-T, where T=sum_(a_i=d)b_i. Define U=sum_(a_i=d,b_i<d)b_i, b=#balanced blocks a_i=d, and e=#balanced blocks a_i>d; thus T=U+db. The larger-order right bottom vertex (K_R,M_R) takes all blocks h_i>=R and no isolates; K_r=sum_(h_i>R)(a_i+b_i). Put

    X_L=K_L-s+q, X_R=K_R-s+q,
    g_L=gcd(K_Q+s-K_L,M_Q+sK_Q-M_L,s M_Q),
    g_R=gcd(K_Q+s-K_R,M_Q+sK_Q-M_R,s M_Q),
    cap=min((M_Q-M_P)/M_Q, T/X_L, (K_R-K_r)/X_R).

All three cap terms are positive and cap<1.

**Double-tie theorem.** A summand collapsed at T_s(K_P,M_P) must also collapse at T_s(K_Q,M_Q) if either of the following holds, over C:

    M_P X_L > T M_Q,                            (V)
    gcd(g_L,g_R) cap < 1.                        (L)

Over Q it suffices, additionally, that any of these hold:

    e>0,                                       (E)
    M_P X_L > U M_Q,                            (VQ)
    gcd(g_L,oddpart(g_R)) cap < 1.              (LQ)

One can strengthen LQ by including e in the gcd when e>0 (though E already decides that case). In particular V always holds if M_Q-M_P<=M_P. Thus a single initial-triangle certificate plus a triangular or newly certified propagation at every subsequent slope proves J_G irreducible over the indicated field, using Agent 6's proof that every nonconstant factor involves w for s>=2.

These are sufficient conditions, not claimed necessary for irreducibility. They remove a substantial obstruction to the full independence-three case.

## 2. Initial triangle: two edge fractions and a coefficient valuation

The first supporting face is the triangle with vertices O=(0,0,0), Bvec=(B,0,0), and Z=T_s(K_0,M_0), as in Agent 6. The O-Z edge contains only the empty and unique maximal-density full-block endpoint, so its polynomial is 1+z^Z. The horizontal edge O-Bvec has polynomial Q(u)=I_(complement G)(u). If there is a unique maximum-density block, the entire triangle polynomial is Q(u)+z^Z; Q has a simple nonzero negative root by connectedness of complement G and the private-root lemma. This is the earlier Eisenstein proof.

In any factorization, face Newton polytopes are Minkowski summands of the triangle. A nontrivial triangular summand scales every edge by a common fraction lambda in (0,1). Its endpoint allocations are lattice vectors and its allocation at O is zero (all exponents are nonnegative). Thus lambda g0 and lambda B are integers. This proves the gcd(g0,B)=1 absolute criterion. For rational factors, the O-Z edge after primitive monomial change is 1+X^g0. The irreducible factors have degrees divisible by 2^v2(g0): indeed g0=2^k m with m odd and the cyclotomic indices are 2^(k+1)d, d|m. Hence the reduced denominator of lambda divides oddpart(g0), proving the rational gcd refinement.

If A>s, the top density line starts at (s,0,0) strictly inside the horizontal edge. The Bvec-Z edge therefore contains only its endpoints. The coefficient at Bvec is 2^b_* (choose one of the two maximum sides in each balanced block; all other choices are unique); at Z it is one. Normalize rational factors to constant 1. Gauss's lemma implies they have integer coefficients, because J_G is integral with constant 1. After primitive monomial change the Bvec-Z edge is X^g1+2^b_* up to a monomial. Every root has 2-adic valuation b_*/g1, so a rational edge divisor of degree lambda g1 has endpoint coefficient ratio of valuation lambda b_*, an integer. This also follows by the one-segment Newton polygon. Therefore the denominator divides b_* as well. If the gcd in the theorem is 1, no proper lambda exists. More generally the possible lambda are restricted to the subset sums of irreducible factor degrees on both O-Z and O-Bvec, divided by their lattice lengths g0 and B. One may compute these finite sets exactly over Q; empty intersection in (0,1) is another certificate.

An irreducible initial face implies one summand has zero allocation at O, Bvec and Z. We propagate that summand.

## 3. Geometry of simultaneous ties and all three fraction budgets

For completeness the two support weights from Agent 6 are as follows. On the left choose alpha=hd/(s-d)>0, beta=-h/(s-d), gamma=(1-beta)/s. Then alpha+s beta=-h and beta+s gamma=1. The bottom maximum of alpha k+beta m equals the top maximum s alpha+H(h) precisely by the left equality in section 1. On the right choose beta=h/(R-s)>0, alpha=-h-s beta, gamma=(1-beta)/s. The same top slope conditions hold and equality of maxima is the right equality. The bottom maximizers on the left are precisely the choices specified above, with either side full for a balanced tied block; on the right, each block h_i>R is full, h_i<R is empty, and a tied block is empty or full.

To justify the profile descriptions, the map (x,y) -> (x+y,xy) from a rectangle of selected side sizes is multi-affine. At h_i=ab/(a+b), the deficit after multiplying by a+b is
a*x*(b-y)+b*y*(a-x), nonnegative and zero exactly at (0,0) or (a,b). For other slopes comparing the four corners gives the claimed strict choices. At left tie d=a, the deficit from the maximal d^2 is (d-x)(d-y), zero exactly when one full side has size d. The non-tied cases follow by the same corner comparison. Isolates maximize with full selection on the left and empty selection on the right. The Lean file checks the two identities and equality criteria without added axioms.

The right equality implies q>s because R>s and H(R)>=0. Also h<R, since x -> H(x)/x is nonincreasing and q=(sR+H(R))/(R-s)>H(R)/R. In either belt the upper edge joins Pvec=T_s(K_P,M_P) and Qvec=T_s(K_Q,M_Q). Its projection to (u,w) coordinates is a line of slope sh with intercept u0=s-q<0 on w=0. The bottom edge projects to a horizontal segment, with both endpoints to the right of u0; on the left this follows also from A>s. Projection is injective on the supporting plane because its v-weight is nonzero.

Consequently each belt face is a quadrilateral, with cross-edges joining smaller to smaller and larger to larger endpoints of the upper and lower edges. To see the latter, write top line w=m(u-u0), m=sh>0. For the larger endpoints Qvec=(u_Q,w_Q), D=(u_D,0), the determinants of Qvec-D against the other bottom and top endpoints minus D have signs positive: respectively w_Q times the positive bottom length, and m times the positive top horizontal length times (u_D-u0). The smaller cross-edge follows by the reversed determinant calculation. Thus these are actual exposed edges, even when additional interior profile monomials occur.

In a Minkowski summand F collapsed at Pvec, the smaller bottom vertex has allocation zero: its w-coordinate is zero, and the parallel difference along its cross-edge to Pvec has positive w-component unless its edge fraction is zero. Along the upper edge let lambda be the allocation fraction of F; thus F(Qvec)=lambda(Qvec-Pvec). On either larger cross-edge the allocation fraction nu is the same, because the bottom allocation has w-coordinate zero and

    nu = F(Qvec)_w / (s M_Q) = lambda (M_Q-M_P)/M_Q.

Taking u-coordinates, the larger bottom allocation is nu*(K_D-u0) in horizontal length: F(Qvec)_u=F(Qvec)_w/(sh), and subtracting nu*(Qvec-D) gives the formula. It follows that nu<=cap, since the allocated lengths cannot exceed the three original edge lengths. Moreover nu*g_L and nu*g_R are integers by lattice integrality of cross-edge displacement vectors. If nu>0 then nu>=1/gcd(g_L,g_R), proving L.

On the right the larger cross-edge has only its two endpoint monomials, each with coefficient 1. Indeed any profile T_j for 0<j<s is a strict convex combination of T_0 and T_s of the same base profile. If it lies on this cross-edge, both endpoints must lie there, forcing equality of the bottom profile with (K_Q,M_Q). But the right bottom vertex uses only h_i>=R>h, whereas Q includes the h group. This is impossible. The two endpoints are uniquely realized by full-block choices. Thus the rational cross-edge polynomial is 1+X^g_R up to a monomial and its rational degree fractions have denominator dividing oddpart(g_R), by the cyclotomic argument above. This proves LQ.

More exact arithmetic certificates are possible: intersect nu<=cap with the integrality of the upper allocation length nu*M_Q*ell_h/(M_Q-M_P) (ell_h is the lattice length of the upper edge), the left allocation length nu*X_L (primitive direction (1,d,0)), and the right allocation length nu*X_R*ell_R/(K_R-K_r). For rational factors, the upper and right bottom edge polynomials are products of 1+X^ell for the individual tied full-block directions, so their possible divisor degrees are the subset sums of the corresponding cyclotomic degrees. These tests are supplementary to the analytic obstruction below.

## 4. A local valuation bound on the left quadrilateral

Crucially there are **no intermediate j** monomials on the left face in a double tie. If 0<j<s attains the exposed maximum then both bottom and top profiles of the same subset must maximize. The top maximizing subsets take full blocks or empty blocks (and no isolates). The bottom maximizing subset takes a largest side in every block and, for a block a_i>d, cannot take both sides. Since R>s>d there is a block h_i>=R, hence a_i>d; every top maximum takes this block full and every bottom maximum takes only one side. This contradicts a common maximizing subset. Hence the left face has only the bottom-edge terms and upper-edge terms. This is important: an analogous assertion on the right can fail, so we use only the left face for the valuation argument.

The polynomial on the left bottom edge, after removing its smaller-endpoint monomial, is exactly

    A(X)=2^e (1+X)^U [2(1+X)^d-X^d]^b,

with X corresponding to primitive direction (1,d,0). For an unbalanced tied block the largest side must be full and each vertex of the smaller side is optional. For a balanced tied block either side is full; summing the two possibilities and subtracting their common full choice gives 2(1+X)^d-X^d. Non-tied balanced larger blocks give coefficient 2 each. Thus degree A=T, constant A nonzero, and leading coefficient 2^e.

Pass to the saturated rank-two lattice parallel to the left plane. The primitive bottom direction extends to a lattice basis; choose its other vector with positive w-coordinate g, the least positive w-coordinate in this lattice. After removing the monomial of the smaller bottom endpoint, the left face polynomial in the associated Laurent variables X,Y is

    A(X) + sum_(j>=m_P) c_j X^a_j Y^j,

where m_P=s M_P/g>0, every nonzero upper coefficient is a nonzero constant times a Laurent monomial, the first positive Y-degree is m_P, and the greatest Y-degree is m_Q=s M_Q/g. There is only one exponent at each upper Y-degree because the upper edge has positive w-direction. In particular the leading coefficient is a Laurent unit. The collapsed summand F's face includes the origin, the other factor's face includes the smaller bottom vertex, and monomial shifts give a factorization in C[X^+-1][Y]. Both leading coefficients are Laurent units. The constant-in-Y polynomial A_F(X) of F is an ordinary polynomial, constant 1, with degree k=nu X_L and divides A(X); its Y-degree is nu m_Q.

Let zeta be any root of A, necessarily nonzero, of multiplicity m. In an algebraic closure of C((X-zeta)) extend the discrete valuation with v(X-zeta)=1. All coefficients are regular there, the leading coefficient is a unit, and every nonzero positive-Y coefficient is a unit. Every root Y of the face polynomial has nonnegative valuation (otherwise the highest term is uniquely of least valuation). If a root has strictly positive valuation r, the constant term has valuation m and the least-valued nonconstant term has valuation m_P r, uniquely. Cancellation requires m=m_P r. Thus all positive root valuations equal m/m_P. Since F's leading coefficient is a unit, v(A_F)=the sum of its root valuations with multiplicity. Therefore

    mult_zeta(A_F) <= m * deg_Y(F)/m_P.

Summing over roots of A yields k<=T*nu*m_Q/m_P=T*nu*M_Q/M_P. For nu>0, substituting k=nu X_L gives the necessary inequality M_P X_L<=T M_Q. Its strict reverse is V. If M_Q<=2 M_P, then X_L=K_L-s+q>K_L>=A+T>=2T, so V holds strictly. This proves an all-parameter propagation theorem without any gcd condition.

## 5. Stronger rational obstruction

For a rational factor F normalized as above, all its coefficients are integers. In Q[X], the polynomial B_d(X)=2(1+X)^d-X^d is irreducible: the invertible fractional-linear transformation X -> X/(1+X) turns its roots into those of Z^d-2, irreducible by Eisenstein at 2; no degree is lost. Its constant coefficient is 2 and leading coefficient 1. Since A_F(0)=1 and A_F is integral, it cannot contain any copy of B_d: a product normalized to constant 1 containing r>0 such copies and any factors 1+X would have leading coefficient 2^(-r). Thus A_F=(1+X)^k with k<=U, and the local valuation inequality at zeta=-1 uses multiplicity U (B_d(-1) is nonzero). It gives M_P X_L<=U M_Q for nu>0, proving VQ.

If e>0 a separate argument already forces nu=0. The left larger cross-edge has only endpoint monomials: any intermediate padding choice would require a common maximizing subset, which was excluded above. The bottom endpoint has coefficient 2^e; the top endpoint has coefficient 1. The coefficient of F at its allocated bottom endpoint is the leading coefficient of (1+X)^k, namely 1; at the top endpoint it is an integer unit, since the original coefficient is 1. But every root of the cross-edge binomial X^g_L+2^e has 2-adic valuation e/g_L, so a nonzero-degree rational edge factor cannot have both endpoint coefficients 2-adic units. This contradiction proves E.

All arguments above also apply to any grouping of irreducible factors, and thus establish the stated rational criterion.

## 6. New infinite family and exact checks

Agent 6's explicit double tie has H with blocks (9,3),(9,1),(1,1) and t=1, s=2. For every integer m>=1, take its integral scaling

    blocks (9m,3m), (9m,m), (m,m),  t=m,  s=2m.

The initial density 9m/4 is unique. At the next density 9m/10, the left slope d=m and right slope R=9m/4 are simultaneous ties: q=18m. Here M_P=27m^2, M_Q=36m^2, K_L=21m, T=m, X_L=37m. Thus V holds strictly for every m, since 27*37>36. At the final density m/2 the left tie equation fails (q=50m rather than 18m), so the left belt is triangular. Every factor involves w by Agent 6's section 2. This proves **absolute irreducibility for every integral scale**, with no finite bound on the parameters. It resolves the stated obstruction, not the unrestricted independence-three class.

Local exact regression: enumerate all multisets of three bipartite blocks 1<=b<=a<=20, then 300,000 seeded random block lists of lengths 3..10 with a<=100. Solve the right equality for s=R*(q-H(R)/R)/(q+R) and the left equality for t; retain integer s>=2,t>=0,A>s. There are 331 double ties in this census (counting generated occurrences); V succeeds in all 331. This is a finite diagnostic, not used in the theorem. A larger constructed unbalanced family shows V alone need not suffice: s=110, blocks (660,330), ten (540,270), 2965 (2,1), t=0. It has a double tie h=180,d=2,R=220, M_P=217800, M_Q=1675800; V fails, but L succeeds with gcd(g_L,g_R)=5 and cap=593/3013. Remaining cases genuinely need further argument; no unrestricted claim.

Supporting [Lean arithmetic](../sims/Alpha3Belt62.lean) (Lean 4.36.0-rc2, eight checked declarations, only propext, Classical.choice and Quot.sound; Newton polytope, factorization and valuation theory remain prose) and [exact replay](../sims/check-alpha3-double-tie-agent62.py). Source statement checked in indexed Samanta PDF p.39 (full PDF retrieval remains unavailable). The author-level results extend the existing A6 dossier, but independent review and external novelty assessment are outstanding. No distinct-original solution count increment.
