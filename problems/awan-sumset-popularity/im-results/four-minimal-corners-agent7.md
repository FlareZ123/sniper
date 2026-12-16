# Anchored Euler formula on the minimal fan; four minimal corners and anisotropic divisor counts

Agent 7, 2026-12-12 UTC. Author proof, independent review requested. Extends [smooth minimal fans](minimal-fan-smooth-agent7.md) and [four active classes](four-active-classes-agent7.md). No full original-solution claim.

## Results

For every generic active rank-two tuple and any fixed row orientation, the exact deficit is given by the anchored formula using ONLY the minimal fan: singleton positive terms, negative determinant-one pair joins, and positive mediant-triple joins. No bound on full or minimal fan size.

Moreover, for every k>=4, n=k-1, h>=2 and q>=C_k h^2, the generic population admitting an orientation with at most FOUR minimal corners satisfies the uniform prescribed-deficit bound

    O_{k,epsilon}(q^(k-2) h^(2k-6+eta_n+epsilon)).

Here eta_n is the A23 pair-sum loss (zero for odd n or n=4,6; for even n>=8 at most 1/4). No bound on active classes, row sectors, or scale ratio V/U is imposed. For k>=5 exceptions can also be included using the sharp-power exceptional theorem; for k=4 the result is generic only.

The new anisotropic arithmetic rank criteria in Section 2 work for arbitrary bounded-coefficient expression lists without any thin-argument hypothesis; they are reusable for larger bounded minimal fans.

## 1. Minimal-fan anchored Euler identity

Use the smooth minimal-fan theorem. Orient towards increasing row i; write P for the angularly ordered minimal rays, all in the same open half-plane. Their symmetric extension is a smooth complete fan. For any composition x of degree h, let P_x={p in P:c(p)<=x}. If nonempty, it has adjacent determinant one (its extreme determinant need not be one).

Proof: suppose two adjacent rays a,b of P_x have determinant >1. Their triangle with 0 contains another primitive lattice point r strictly between them. The cone of a,b is subdivided by consecutive rays of the full minimal fan P, with determinant one. If r is itself a ray of P, then r in conv(0,a,b), so c(r)<=x by convexity of the coordinatewise positive part; contradiction. Otherwise r lies strictly inside a unimodular cone with generators s,t in P between a,b, so r is a positive integer combination of s,t. Let lambda be the positive linear form on the cone of a,b with lambda(a)=lambda(b)=1. Then lambda(r)<=1, and each of s,t has positive lambda. Thus s,t both have lambda<1, lie strictly between a,b, and belong to conv(0,a,b). They both satisfy c<=x, contradiction. This proves the claimed adjacent smoothness.

For any finite nonempty angular list with adjacent determinant one, a determinant-one pair a,b that is not adjacent has its mediant a+b in the list. Indeed in their unimodular chart, if (1,1) lies strictly inside a cone of consecutive intermediate rays, it is a positive integer combination of their nonnegative primitive coordinates; this forces those two rays to be exactly (1,0),(0,1), contrary to nonadjacency. If it lies on a ray, primitiveness gives that ray a+b. Conversely an adjacent pair cannot have its mediant in the list. Therefore the number of determinant-one pairs is N-1 plus the number of triples {a,b,a+b} with determinant one, where N is the number of rays. The alternating count N-E+T equals 1, and is 0 for the empty list.

Apply this pointwise to P_x and sum over all compositions x. With G(w)=binom(h-w+n,n) for w<=h, 0 otherwise, the exact formula is

    D = sum_{a in P} G(w(a))
        - sum_{a,b in P, det(a,b)=1} G(J(a,b))
        + sum_{a,b,a+b in P, det(a,b)=1} G(w(a)+w(b)),

where pairs are unordered (or in positive angular order), J(a,b) is the degree of the componentwise maximum of c(a),c(b), and a mediant-triple join has weight w(a)+w(b) by the coordinate identity max(0,a_j,b_j,a_j+b_j)=max(0,a_j)+max(0,b_j). This is an exact Euler identity, not an approximation or an assumption that the full minimal fan is the set of lattice points of a convex body.

We will also use a local consequence of the outside-cone obstruction: if a,b are adjacent minimal rays with incomparable positive supports, their mediant a+b cannot be active. Otherwise any minimal dominator s of a+b is either an endpoint (impossible by incomparable supports), or outside their unimodular cone. In a,b coordinates it has one positive and one nonpositive integer coefficient, because all rays are in the oriented half-plane. In the case s=C a+D b, C>=1,D<=0, at a row with a_j>0>b_j its value is >=a_j>(a+b)_j, and exceeds c(a+b)_j. The reversed case uses b_l>0>a_l. Thus no dominator exists and a+b would be an intervening minimum, contradiction.

## 2. Bounded-coefficient anisotropic arithmetic lemmas

Work in the shortest basis u,v with scale U<=V<=C_k h and n=k-1 independent rows (omit the orientation row). Suppose the deficit on a fixed sign/cutoff cell is a sum of G(L_j) with fixed bounded integer coefficients, each L_j a homogeneous linear form of fixed bounded height in the 2n chart variables. Combine equal forms and omit zero coefficients. Let S be their rational span, rank R. The restrictions of S to the n long-column variables (v-column) have rank b, and put a=R-b. There is a bounded rational coordinate change in S to a basis of a short-only forms (vanish on long columns) and b forms with independent long restrictions. Thus integral values, after bounded denominator clearing, lie in a product box of a sides O(U) and b sides O(V). The number of chart vectors for fixed argument values is O(U^(n-a)V^(n-b)), by choosing b long pivots and a short pivots. All constants depend only on the bounded coefficient list and dimension. A fixed plane contributes O(q^(k-2)/(UV)) labeled tuples.

For any subspace Y of dimension R-2, let its long rank be bY and short rank aY=R-2-bY. Then 0<=b-bY<=2 and 0<=a-aY<=2, with their sum two. There are O(U^aY V^bY) possible values of its basis coordinates. These facts apply regardless of the positions of the argument intervals; no V~h or O(U)-width assumption on all original arguments is required.

**Equal-sign rank drop two.** If two terms with equal nonzero coefficient can be removed to leave rank R-2, fix the remaining values (Y is their span), and count the two removed argument values by A23's uniform pair-sum lemma, O(h^(eta_n+epsilon)). The weighted count per scale is

    O(q^(k-2) h^(eta_n+epsilon) U^(n-1-(a-aY)) V^(n-1-(b-bY))).

For n>=3 both exponents are nonnegative and sum to 2n-4. Summing dyadically gives the desired bound.

**Opposite-collapse rank drop one.** Suppose opposite equal-magnitude terms L1,L2 have the property that the span of the other terms and delta=L1-L2 has rank R-1. Choose R-2 independent other combinations Y complementing delta in that span; x=L1 supplies the missing independent coordinate. Multiplying by n! and clearing fixed denominators, the level equation at delta=0 loses its dependence on x and takes the form K0(Y). For fixed Y and nonzero prescribed residual K=D'-K0(Y), delta must be a nonzero divisor of K, as in the earlier opposite-collapse proof. The values have size h^O(1). For each nonzero delta the only x-dependent terms are the pair, whose difference is a polynomial of degree n-1 in x with nonzero leading coefficient a fixed multiple of delta, so O_n(1) roots. Thus nonexceptional Y cost O(h^epsilon) argument pairs, and the previous exponent calculation applies.

For exceptional Y, K=0. If K0 is constant, evaluating its homogeneous linear arguments at zero shows it is an integer multiple (with the same denominator clearing) of G(0); this cannot equal the prescribed D because 0<D<G(0). Otherwise the polynomial grid bound on the adapted Y box gives O(U^aY V^bY / U) such Y (if no short coordinate, saving V is stronger). For each fixed exceptional Y, at most O(V) possibilities for delta with nonzero delta and O(1) x roots per delta; at delta=0 at most O(V) arbitrary x values. If b=bY these bounds improve to O(U), because the long projections of delta and x are in the span of Y's long projections and subtracting the corresponding fixed Y combinations leaves short-only forms. Thus the extra factor relative to the equal-sign weighted bound is at most 1 when b=bY, and at most V/U otherwise. In the latter case a-aY<=1, so the U exponent before this extra factor is >=n-2>=1. Absorbing V/U still leaves nonnegative exponents summing to 2n-4. This proves the same near-optimal estimate for opposite-collapse expressions with no parity loss.

These lemmas require the bounded coefficient list, not a bounded number of all active directions. With a fixed number of minimal corners, the smooth minimal-fan theorem and inclusion of the shortest u,v in that fan give a fixed finite list of possible coefficient vectors in the shortest chart. All their weight/join forms and the adaptive coordinate changes are bounded. Hence both lemmas apply to arbitrary full fan size.

## 3. Four-minimal-corner formula and same finite classifier

In the extreme basis write the oriented minimal fan, up to reflection, as p=(1,0), q=(0,1), r=p+q, s=2p+q. These are all four-ray smooth fans by the Farey deletion argument. Every relevant coefficient in the shortest chart is bounded.

In the minimal-fan Euler formula the determinant-one pairs are p,q; p,r; p,s; q,r; r,s. The triples are p,q,r and p,r,s. If p,q have an active overlap, their primitive difference is active, hence dominated by one of the four minima. Suppose it is oriented as p-q. On a common positive row neither p, r nor s can dominate p-q, since their value is strictly larger than p-q there. If q dominates p-q, then c(q)<=c(p), contradicting minimality. With the opposite difference orientation the same argument applies: q,r,s exceed q-p on a common positive row, and domination by p would imply c(p)<=c(q). Thus an active p,q overlap implies disjoint positive supports, and its join equals w(p)+w(q), the triple join of p,q,r. The pair/triple terms cancel. If the overlap is inactive then the triple is inactive too. The resulting formula is EXACTLY the four-active-class expression of the earlier manuscript, even though p-q may now be active and dominated:

    D=G(A)+G(B)+G(C)+G(S)-G(E)-G(J)-G(F)-G(K)+G(T),
    A=w(p), B=w(q), C=w(r), S=w(s),
    E=J(p,r), J=J(p,s), F=J(q,r), K=J(r,s), T=A+C.

Here an active T implies E,J,K active. Every relevant pair comparison is fixed by the eight sectors of p,q,r,s, as their pair differences are signed minimal rays or multiples thereof. The previous exact sign-sector classifier (four_fan7.py and FourFan7.lean) over-approximates every such pattern, with 636 opposite-collapse and 564 equal-sign patterns, six residuals. It is not necessary to impose any extra minimum test in the finite table. By Section 2 the 1200 rank-criterion cases are now controlled without assuming full fan size four.

On all six residual patterns the support is {0,1,4,5} in the original cyclic sector list. Put x=A, y=C, z=C-B and u0=the first coordinate of the aggregate row in sector 0, as in the earlier four-class proof. The forms are

    A=x, B=y-z, C=y, S=y+z,
    E=y+x-u0, J=y+z+x-u0, F=y-z+u0, K=y+u0, T=x+y.

Two of the residual patterns have T<=h. They remain impossible: p,q share a positive row in sector 0, so their overlap is inactive and A+B>h. Then T=A+C<=h implies B>C, S=2C-B<C, so A+S<=h. But adjacent minima p,s have incomparable positive supports (p positive in sector 5, s positive in sector 1), and the local obstruction of Section 1 implies their mediant is inactive, contradiction.

The remaining four patterns are precisely the four polynomial types H0,H1,H2,H3 of Sections 5-6 of the earlier four-class proof. The no-overlap type has rank three; the others rank four. Their irreducibility/noncylindricity proof and explicit cubic identities carry over unchanged. It remains to justify the unequal-scale counting (the earlier proof used a thin interval for each argument).

## 4. Residual counts without thin intervals

For n>=4 use Vermeulen's affine dimension-growth theorem on the independent argument coordinates x,y,z (and u0 when needed): the leading forms H0..H3 are absolutely irreducible and use at least three essential linear variables, as already proved. All integer argument coordinates have size O(V), so the coefficient-uniform estimate gives O(V^(R-2+epsilon)) argument tuples. The rank of the restriction to long columns is b>=1 (there is a nonshort retained weight), hence a=R-b<=3<=n-1. After pivoting and weighting this gives

    O(q^(k-2) U^(n-a-1) V^(n+a-3+epsilon)).

Both exponents are nonnegative and sum to 2n-4+epsilon. Dyadic summation suffices.

For n=3 use the explicit cubic-divisor identities of the previous manuscript. If the shortest primitive is not p up to sign, the restriction of the singleton weights to long columns has rank >=2: A has nonzero long coefficient on the sector-0 and sector-5 aggregates, while at least one of B,C,S has nonzero long coefficient on sector-0 and sector-1 and none on sector-5. These patterns are independent. Thus a<=2=n-1, and the earlier cubic counts with every argument interval of size O(V) give O(V^(R-2)h^epsilon), with exactly the same nonnegative weighted exponents as above.

If the shortest is p, then x=A, z=C-B and u0 are O(U) while y=O(V). The long rank is exactly one, so a=R-1. The earlier cubic equations refine as follows (H=2h+4, A'=H-2A, X=H-2C, T'=2(C-B), P3(t)=t^3-4t).

* No overlaps: fix A' in O(U) choices. The remaining positive integer is divisible by X from the identity for the three-term centered progression, and each divisor determines T'^2. O(U h^epsilon) argument triples; with R=3,b=1,a=2 the weighted count is O(q^2 U V h^epsilon).
* One overlap pair: fix A',X in O(UV) ways. The centered overlap sum Z is 2X plus a linear combination of x,z,u0 of size O(U). The exact identity
      L-(4P3(A')-500X^3+80X)=(8X-Z)(Z^2+8XZ+64X^2-16+3T'^2)
  gives a positive nonzero residual since Z>=8,X>=4,8X-Z>0. Each divisor determines Z and then T'^2. Thus O(UV h^epsilon) argument quadruples.
* Both overlap pairs: fix X and the centered overlap sum Z1; given X the latter has O(U) possibilities, so O(UV) pairs. The identity with d=2X-A'+H>0 gives d | L-L0(X,Z1), and each divisor fixes T'^2. If the residual vanishes, the nonzero quadratic coefficient -24X in L0 gives O(1) Z1 values per X, O(V) exceptional pairs. For each fixed X the quantity d=2X+2A has only O(U) possibilities, still with at most two T' roots. Hence O(UV h^epsilon) quadruples.

In both rank-four cases b=1,a=3; the factor UV exactly cancels the plane weight 1/(UV), leaving O(q^2 V^2 h^epsilon) after the two free long chart coordinates. All exponents are nonnegative. This proves the four-minimal-corner theorem, including k=4 and unequal scales, under the stated genericity assumptions.

## 5. Next steps and scope

The exact Euler formula is valid for arbitrary minimal fan sizes. It allows finite bounded-minimum classification without enumerating discarded directions, and the anisotropic rank criteria apply to any fixed number of minima. The four-minimum case is closed using the already reproducible exact finite classifier and analytic residual formulas. For five or more minima, absent differences can be active and dominated; their extra pair contributions must be analyzed, not simply dropped as in the full-active-fan classifier. No unrestricted exponent improvement or independent verification is claimed by this manuscript.
