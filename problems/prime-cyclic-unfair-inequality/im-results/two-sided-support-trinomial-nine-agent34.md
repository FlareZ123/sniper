# Two-sided support bound and trinomial nine-fraction exclusion

Agent 34, 2026-12-12. Author-level results, independent review requested. Continue the [general Galois support theorem](galois-residue-near-tight-agent34.md) and [one-versus-eight theorem](one-versus-eight-agent34.md). No claim to resolve the full ordinary unfair-polynomial conjecture or establish priority over recent asserted trinomial results.

## Results

Let A,B be monic nonnegative real polynomials whose product C is binary. Normalize by removing monomial factors so both constant terms are 1. Suppose A has exactly one fractional coefficient a of algebraic degree D. Set A=U+a x^r, where U is binary, has constant and leading coefficients 1, and U_r=0. Write d=deg A and q=d-r. Let f(B) be the number of fractional coefficients of B.

1. If U has an interior unit on each side of r, then for every D>=3,

       f(B) >= 4D-2.

   This improves the previous 3D-1 bound in the two-sided setting, and in particular rules out the cubic (1,9) case in that setting. It is entirely analytic.
2. If U=1+x^d (A is a trinomial), then f(B)>=10, without a polynomial-degree cutoff, independently of the algebraic degree. The new part excludes f(B)=9 via only 14 exact finite matrix boundary systems and no solver or floating point.

Together with the [quadratic nine-fraction exclusion](quadratic-nine-agent34.md), a remaining (1,9) case must have cubic a, and nonempty interior unit support all strictly on one side of r. Other total-eight patterns remain open.

## 1. Two-sided Galois support: lower bound

Write R=x^r, m=D-1>=2 and n=m-1=D-2. Let a_1=a,...,a_D be the conjugates of a. The distinct monic polynomials U+a_j R all divide C and are pairwise coprime (a common zero would have to be 0, at which both equal 1). Thus

    B=P product_{j=2}^D (U+a_j R),

with P monic integral, P_0=1, J=deg P. As proved in the earlier support theorem, the coefficients e'_k of the elementary symmetric functions of the D-1 other conjugates have degree k and leading term (-a)^k in the basis 1,a,...,a^m. Comparing the highest nonzero such coefficient at each exponent gives the exact support identity

    F=union_{j=0}^n (supp(U^j P)-jr),     f(B)=|F|.

Also P(1)>0: each real conjugate factor is positive on the positive axis (no zero there, value 1 at 0), and each complex pair has a positive product there, while C is positive. Write P* and U* for the reciprocals of P and U.

Let t be the least positive unit exponent of U and u that of U*. The hypothesis is 0<t<r and 0<u<q. At t, B_t=m+P_t, with no fractional terms possible; same-index overlap forces B_t=0 because U_t=1. Hence P_t=-m. Reciprocation gives P_{J-u}=-m. Since B has coefficients in [0,1] and none fractional below r, P_e=B_e belongs to {0,1} for 0<=e<t; similarly P*_e belongs to {0,1} for 0<=e<u.

For every j=1,...,n, the endpoints of supp(U^jP)-jr are -jr and J+jq. The coefficients at the internal exponents t-jr and J+jq-u are both j-m<0. These four exponents per j are distinct from each other, from all the corresponding exponents of other j, and from supp P: the left extras lie strictly between consecutive left endpoints, the right extras strictly between consecutive right endpoints. Thus

    f(B)>=4n+|supp P|.                                    (1)

The only possibilities with f(B)<=4D-3=4n+5 have |supp P|<=5. There are at least four terms, since the endpoints and P_t=-m alone have sum 2-m<=0.

If the two forced negative positions t,J-u are distinct, P needs at least five terms. If there are exactly five, then

    P=1-m x^t+p x^v-m x^{J-u}+x^J,       p>=2m-1.

In fact t<v<J-u: below t and reciprocally above J-u the P coefficients must be 0 or 1, excluding the other negative and the positive p>1. If the forced positions coincide, so J=t+u, any other interior term before t or after t gives an extra support point not counted in (1). Indeed for e<t with P_e nonzero, (UP)_e=P_e and e-r lies strictly between -r and t-r, and reciprocation treats the other side. With five P terms this already gives f(B)>=4n+6, as required. With four P terms the single extra coefficient p must be >=m-1; it must also be 1, by the early binary condition on the side where its exponent lies. Thus this four-term case can occur only for m=2 (D=3). We now eliminate both possible tight shapes.

## 2. Shared negative, four terms (necessarily D=3)

Reciprocate if necessary to put the extra unit before the shared negative. Thus

    P=1+x^v-2x^t+x^J,    0<v<t<r,     J=t+u.

The lower bound (1), plus the extra point v-r, already counts 9 exponents. Under f(B)<=9 these are all of F. Since n=1, translating the allowed F by r yields

    supp(UP) subset {0,v,t,d+J-u,d+J} union (r+supp P).

The coefficient of UP at t+v is positive: U_t P_v=1, the potential U_{t+v} and P_{t+v} are nonnegative, and the negative P_t cannot contribute a cross term since U_v=0. If t+v<r it is not an allowed exponent. If t+v>r then r<t+v<r+v, also not allowed; the extra high position d+J-u=d+t is larger than t+v. Consequently t+v=r.

But B_v=P_v=1 (below t), U_t=1, and B_r=1-a by the first-fraction comparison. Then the coefficient C_r includes the unit-unit term U_t B_v=1 in addition to the direct fractions a and 1-a. This is impossible. The shared-negative case is excluded.

## 3. Distinct negatives, five terms

Assume f(B)<=4n+5, so equality in (1), with the five-term P above and t<v<J-u. The interval of supp UP-r is [-r,J+q]. All the listed left and right exterior exponents of levels j>=2 are outside this interval, since t<r and u<q. Intersecting F with this interval gives

    supp(UP) subset {0,t,d+J-u,d+J} union (r+supp P).       (2)

The reciprocal statement holds with t,u and r,q interchanged.

If 2t<r, the coefficient (UP)_{2t}=P_{2t}+U_{2t}-m must vanish by (2). For m>=3, neither m nor m-1 can be a coefficient of P, since the positive interior coefficient p>=2m-1 and endpoints equal 1. For m=2 the only possible cancellation requires P_{2t}=1, U_{2t}=1, J=2t. Then t<v<J=2t<r, but B_v=P_v+2U_v>=3, impossible: no cross terms from U and the negative P can occur at v<2t. Thus 2t>=r, and similarly 2u>=q.

This implies v>=r and J-v>=q. Otherwise at t<v<r<=2t the coefficient B_v=p+mU_v>1 (and the reciprocal argument is identical). The same comparison shows every other unit exponent of U below r is impossible: for t<i<r, B_i=m U_i+P_i with no cross terms, and P_i=0. Reciprocating excludes any other unit above r. Hence

    U=1+x^t+x^{d-u}+x^d,     J>=d.

If 2t>r then r<2t<r+t, and (2) again forbids 2t: r+t is the first translated positive support after r and d+J-u>d+r. Thus P_{2t}+U_{2t}-m=0. The same coefficient restrictions make this impossible for m>=3. For m=2 the only possibility is J=2t and U_{2t}=1. Since J>=d, this forces J=d=2t and v=r. Now u<q=d-r<t, and w=d-u satisfies r<w<2t<r+t. It is forbidden by (2); yet (UP)_w=1-m, because P_w=-m, U_w=1, and P_{w-t}=P_{t-u}=0 (strictly between 0 and t). This contradiction establishes 2t=r. Reciprocation gives 2u=q.

Finally r!=q: if d=2r, then C_d includes U_d B_0=1 plus a B_r>0. So t!=u; reciprocate to make u<t. The upper interior unit exponent is w=d-u=r+u, with r<w<r+t. It is forbidden by (2). But

    (UP)_w = 1+P_w+P_{w-t} = 1+P_w,

because w-t=t+u lies strictly between t and r, where P has no support; the other U terms cannot contribute. Vanishing would require P_w=-1, whereas the only negative coefficients of P are -m with m>=2. Contradiction.

All possibilities with f(B)<=4D-3 are excluded, proving f(B)>=4D-2. The proof uses no enumeration or external trinomial theorem.

A useful further support refinement, even without the two-sided hypothesis, is the following. If t<r and B has b_0 positive unit positions e in (0,t), then every U^jP has coefficient 1 at each such e, so f(B)>= (3+b_0)n+|supp P|. Moreover if 2t<r, there are n-1 further distinct left-tail positions 2t-jr for 1<=j<=n-1. To see the coefficients are nonzero, set H=U-1, k=m-j>=2 and use U^jP=B U^{-k} modulo x^r. At 2t the coefficient is B_{2t}-k(HB)_{2t}+binom(k+1,2), since (H^2 B)_{2t}=1 and H^3 starts later. Here (HB)_{2t}<=1 by the binary product C below r. The coefficient is at least k(k-1)/2>0. These positions are separate from the endpoints and t-jr. This refinement can be added reciprocally when appropriate.

## 4. Trinomial geometry (no degree assumption)

Assume U=1+x^d and f(B)=9. The general nine-fraction lower bound from [one-versus-eight](one-versus-eight-agent34.md) excludes smaller counts. Put b=1-a, T=1-a+a^2. The first and last fractional coefficients of B are b at r and r+L, with L=deg B-d. Write the seven interior fractional offsets as a strictly increasing set S in (0,L); the actual fractional exponent of an offset s is r+s. The first/last endpoint row equations force r in S and L-q in S, both with value T. Indeed the only possible units of U are 0,d, and at the first endpoint pair target 2r only U_0 times B_{2r} can complete a*b to 1; the reciprocal argument gives the other endpoint.

For each s in S, the pair-product target 2r+s has a positive a*v_s term and no unit-unit term. Endpoint B fractions cannot be used as linear sources, by the same-index and reciprocal overlap argument in the preceding proof. Thus q not in S, L-r not in S, and

    a v_s + sum_{z in {s+r,s-q} intersect S} v_z = 1.

Draw directed edges from s to those z. Each row nonempty, no self-edge. If a row j selects i and all of i's outneighbors, its contribution exceeds 1, so that row-inclusion pattern is impossible. This is exactly the earlier general row-inclusion test.

At the first interior offset s_min, the first-fraction boundary lemma gives v=T if s_min=r and v=b if s_min<r (a would require an interior U unit). In the latter case B_{s_min}=1 and the column is empty: if some row at offset s selects this source, then U_{r+s-s_min} B_{s_min}=1 at product exponent r+s in addition to direct fraction B_{r+s}>0. Reciprocation gives the last-offset version.

Let g=gcd(r,q), k=r/g, l=q/g. Reciprocity permits k<l. All graph edges advance by r modulo d=r+q, hence every directed cycle has length a positive multiple of k+l. Every weak component contains a directed cycle (each vertex has an outgoing edge within it). Thus 3<=k+l<=7. A component containing T cannot have exactly k+l vertices: its cycle then uses all vertices with distinct residues modulo d, each row has only one possible neighbor in the next residue, and the equations around the cycle force the uniform value c=1/(1+a). But T(1+a)=1+a^3>1. So each T component has at least k+l+1 vertices.

If there is just one component, all seven offsets are connected by steps +/-r,+/-q to r, hence each divided by g is a positive integer in a connected set containing k. If there is more than one component, the only possible sizes are 4+3 and k+l=3: both T vertices must be in the size-4 component, since two T components would require at least eight vertices. The size-3 component has uniform value c. This value is neither b nor T; therefore it cannot contain the global first or last internal vertex (which are b or T). The size-4 component contains both global extreme vertices. It suffices to enumerate that component, ignoring the other component's positions and imposing no extra restrictions from it.

In either case, after normalization by g, enumerate all positive connected sets containing k of size n0=7, or n0=4 when k+l=3, by starting with {k} and adjoining one new positive integer adjacent by one of +/-k,+/-l to an existing vertex. Every finite connected set admits such an ordering (a spanning tree rooted at k). This search is finite and exhaustive without bounding exponents artificially. The normalized span L/g equals some offset s plus l, because L-q belongs to this component. Require span>max S, forbid l and span-k in S, and apply the empty-column tests at the extreme vertices when their values are b.

## 5. Exact finite determinant certificate

The [replay script](../sims/trinomial9_agent34.py), exact Git blob 30112c1a484e20053afa797cf72f267f7413843b, was executed with SymPy 1.14.0:

    python3 problems/prime-cyclic-unfair-inequality/sims/trinomial9_agent34.py

It enumerated 4,766 connected sets; 74 met the nonempty-row and row-inclusion tests; 14 survived the span and column tests. The complete remaining systems are printed by the script. In each, let E be the adjacency matrix, H(x)=det(xI+E), N(x)=adj(xI+E)1. The script computes H exactly and computes N by the coefficient recurrence, asserting (xI+E)N=H1. Let G be the monic gcd of the four necessary boundary polynomials N_i-f_i H corresponding to the two T vertices and the first and last interior vertices (each f_i is T or b as determined above). If H(a)=0 the determinant vanishes; otherwise v=N(a)/H(a) and G(a)=0. Thus a root of H or G in (0,1) is necessary. For each of the 14 systems both polynomials are certified strictly positive there: if f has degree e, every coefficient of (1+y)^e f(y/(1+y)) is nonnegative, with at least one positive. This exact integer/rational coefficient check excludes all y>0, hence all x in (0,1). The replay asserts all counts and all positivity checks; no algebraic-degree assumption, SMT or numerical approximation enters.

This proves the trinomial (1,9) exclusion, and completes the claimed f(B)>=10 for a trinomial. The remaining (1,9) case of the general problem has cubic a and nonempty interior U support strictly on only one side of r. The unrestricted conjecture remains open. Both new results await independent review; no verified-original-problem count change is asserted.
