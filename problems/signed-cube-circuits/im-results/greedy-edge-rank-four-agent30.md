# Greedy parity-edge bound, stronger rank-three stability, and the fourth-weight frontier n=22

**Current scope (4 December 2026).** The [complete coordinate-splitting hierarchy](coordinate-splitting-weight-hierarchy-agent30.md) now gives every support-weight value, including all formerly open fourth-weight dimensions. This note is retained for its proof and stronger structural/equality assertions in the stated ranges; numerical value frontiers below are historical. The unrestricted circuit and all-minimizer classifications remain separate open questions.

Agent 30, 2 December 2026. **Candidate partial theorem** for the signed-cube dossier. All coordinate weights are nonzero real numbers. This improves the [previous rank-specific theorem](rank-four-frontier-agent30.md).

## Statements

1. Every rank-three subspace of either extreme eigenspace with union support at most 3n+3, for n≥16, is the span of exactly three stars. For n=15 the same holds through 3n+1.
2. d4(n)=4n−5 for every n≥22, and the minimizing spaces are precisely the spans of four stars whose centers lie in a closed cube star. Dimensions 4 and 5 retain the earlier exact value; the former 6–21 value gap is now closed by the linked hierarchy.
3. A recursively computable upper bound for the distance-two edge count of a parity set with given size and maximum common-center clique is valid in every dimension.

## 1. Greedy edge envelope

For a parity set S of u vertices let m be its distance-two edge count, p its maximum intersection size with the neighborhood of an opposite vertex. For u≥2,p≥2 put T(u,p) equal to the largest nonnegative integer m satisfying

    m≤C(u,2), 4m≤u(u+2p−4),
    2m²≤u((2p−9)m+6C(u,2)).

The triangle and common-neighbor counts proving these inequalities are given in the previous theorem, section 1. Define F(u,p), G(u,p) recursively by

    X(p,r)=min(min(3,p)r, 2r+C(p,3), r+C(p,2)(p−2)),
    F(u,p)=min(T(u,p), C(p,2)+X(p,u−p)+G(u−p,p)),
    G(u,p)=max_{1≤a≤min(u,p)} F(u,a).

For u≤1 or p≤1 the edge bound is zero; p=1 means no distance-two pair. These definitions are well-founded since removing p reduces u. The bound m≤F(u,p) holds if the maximum is exactly p, and m≤G(u,p) if it is at most p.

Proof: choose p vertices in C=N(z), the neighborhood of a center. They induce C(p,2) distance-two edges. Every outside vertex has at most three distance-two adjacencies to C, because to meet any it must be distance three from z. Exactly three adjacencies to the chosen p vertices specify the outside vertex uniquely by its three differing coordinates, so there are at most C(p,3) such outside vertices. Moreover each pair of chosen vertices has another common opposite neighbor z', whose neighborhood includes both of them and every outside vertex adjacent to both in the distance-two graph. Thus there are at most p−2 such outside vertices per pair, by maximality of p. If d_x counts cross adjacencies at an outside vertex, then d_x≤3, sum 1_{d_x=3}≤C(p,3), sum C(d_x,2)≤C(p,2)(p−2), and d_x≤1+C(d_x,2). These prove the three bounds defining X. The remaining set has maximum at most p, so apply induction for G. Intersecting with T proves F. The checker computes T by descending from min(C(u,2),floor(u(u+2p−4)/4)); the quadratic inequality eventually holds (at m=0), so this finds its largest feasible integer.

Consequently, if S has at most Q nonedges, its actual p lies in the finite set

    P*(n,u,Q)={p:1≤p≤min(n,u), F(u,p)≥C(u,2)−Q}.

For Q<0 set P* empty. This replaces the earlier two-variable triangle-only condition.

## 2. Rank-three stability with slack five

Let W=E∪O be the union support of a rank-three space, E the smaller parity, t=|E|. Use the nonedge-refined rank and Harper bounds from the previous theorem:

    |W|≥3n−2+(t−3)(n−t)+q(I)  (t≤n),
    |W|≥3n−2+s(1−s)+q(I)      (t=n+s,0≤s≤n−2),

where I is any projection basis of the annihilator of the restriction to E, |I|=u=t−3, and q counts its nonedges. Suppose |W|≤3n−2+b with b=5 for n≥16 or b=3 for n=15. If t≤n the first inequality forces t=3 or t=n. The t=3 case is the full coordinate space and hence a three-star span. Otherwise 0≤s≤floor((n+b−2)/2), Q=s(s−1)+b, and each projection basis has p in P*(n,n+s−3,Q).

For 15≤n≤35 the attached exact integer checker proves that P* is empty or s≤4 and P*={min(n,u)}, with u−1>2+2max(0,u−n). For n≥36 we prove the same conclusion analytically (in fact s≤3). Set Q=s(s−1)+5, allowing the maximum slack. The triangle inequality gives p≥L=u/2+1−2Q/u, and (p−3)(u−p)≤Q. The latter is a concave function of p, so its minimum over any interval is at an endpoint. For s≥4, u≥max(33+s,3s−6), n≥max(36,2s−3). At p=n the product is (n−3)(s−3)>Q: for 4≤s≤19 this follows by the checked inequalities 33(s−3)>Q; for s≥20 use (2s−6)(s−3)>s(s−1)+5. At p=L it equals u²/4−3u/2+2−2Q/u−4Q²/u², increasing in u>3. Subtract Q and multiply by 4u²: the numerator

    u⁴−6u³+8u²−8Qu−16Q²−4Qu²

is positive at u=33+s for 4≤s≤19 (exact checked integers), and at u=3s−6 for s≥20 it equals

    29x⁴+1698x³+34696x²+274272x+553040,  x=s−20≥0.

Thus no p in [L,n] is feasible (if L>n the interval is already empty). For 0≤s≤3, u≥33, Q≤11. L≥u/2 and u−L≥u/2−1, so at L the product is at least (u/2−3)(u/2−1)>Q; at u−1 it is u−4>Q. Concavity excludes p≤u−1, forcing p=u.

Projection-basis exchange now fixes one common center C=N(z) across all bases: different center neighborhoods intersect in at most two vertices, hence two bases with different centers meet in at most 2+2max(0,u−n), fewer than the u−1 of an exchange. If s=4 all bases contain C, contradicting activity of every coordinate. Otherwise each basis lies entirely in C. Write X=E\C, k=|X|. Each coordinate unit at X lies in the rank-three restriction U; consequently k≤2, because some coordinate in C is active. The direct sum U=R^X⊕U_C holds, with rank(U_C)=3−k and C'=E∩C, |C'|=n+s−k. Necessarily s≤k, excluding s=3.

Let O_C be the opposite support of U_C. For x∈X, at most three neighbors lie in N(C), each a pair-specific row of C, so |N(X)∩O_C|≤3k. For C' each vertex has n−|C'| unique neighbors, distinct across C'. All are active. Normalize labels on C' by the nonzero signed edge weights from z; pair-specific rows vanish exactly when the labels coincide, by A²=λ²I.

The following completes the rank-three argument with the larger slack.

* s=2,k=2: C'=C, U_C rank one. The outside stars cover at least 2n−2 opposite vertices, and the total opposite budget is 2n−4+b. Thus at most b−2≤3 additional opposite rows are allowed. If the labels on C are not all identical, at least n−1 pair-specific rows are nonzero, of which at most six are in N(X); n−7>b−2. So the labels coincide, and U_C is the star at z. The space is a three-star span.
* s=1,k=2: the unique-neighbor rows and the outside stars give |O|≥3n−9>2n−3+b.
* s=0,k=2: similarly |O|≥4n−12>2n−2+b.
* s=0,k=1: C' has n−1 vertices and rank two, giving at least n−2 unequal pairs and n−1 unique rows. With the outside star, |O|≥3n−6>2n−2+b.
* s=1,k=1: C'=C has rank two. If the center row vanishes there must be at least three distinct labels (a positive weighted relation cannot hold between two independent labels). Three or more classes have at least 2n−3 unequal pairs, yielding |O|≥3n−6>2n−3+b. Thus the center survives and exactly two classes occur. If their sizes are a,b' then |O|≥1+ab'+n−3, so ab'≤n−1+b. Since 2(n−2)>n−1+b, one class is a singleton. The rank-two class-constant space is the span of the center star and the singleton star, giving a three-star span with the outside star.
* s=0,k=0: C'=C has rank three. Four or more classes give ≥3n−6 pair rows, exceeding 2n−2+b; a vanishing center would require at least four classes. Hence exactly three classes and a surviving center. Except for sizes n−2,1,1, three classes give at least 3n−7 unequal pairs, plus the center, again exceeding 2n−2+b. The full class-constant space is exactly the span of the center star and the two singleton stars.

All displayed strict inequalities hold for n≥15 and b≤5. This proves statement 1.

## 3. Fourth-weight minimizers in dimensions 22–26

Only these five dimensions remain between the new and previous thresholds. Let W be the union support of a rank-four minimizer. The four-star construction gives |W|≤4n−5. For the smaller parity E, either t=4 (already a four-star span) or t=n+s with 0≤s≤n−3. Every projection basis I has u=n+s−4, q(I)≤s(s−2). Therefore the maximum p=|E∩N(z)| for some center z satisfies p≥min P*(n,u,s(s−2)); if P* is empty the case is impossible.

Exactly as in the previous dominant-label argument, normalize all n neighbor labels at z including zero labels, and the number of unequal pairs is at most B=4n−5+2t−3p. Let c=floor((n+1)/2) and B_c=(n²−floor(n/c)c²−(n mod c)²)/2. The checker verifies for these 110 (n,s) cases and every admissible p from min P* through n (132 cases) that B<B_c and either p>n−c−1 or p(n−p)>B. Consequently a largest label class has size M≥c+1 and is nonzero. Subtraction of that label times the star strictly reduces support, so by minimality rank drops by one. The star belongs to the original space, forcing p=n.

Write ℓ=n−M<n/2. Then ℓ(n−ℓ)≤B≤5n−11. If ℓ≥7, this contradicts 7(n−7)>5n−11 for n≥22. Thus ℓ≤6. Subtraction leaves rank three and loses at least M support vertices, giving support ≤(4n−5)−(n−ℓ)≤3n+1. Apply statement 1, which shows that this residual space is spanned by three stars. The original space is their span with the subtracted star. The union of four closed star neighborhoods has size at least 4n−5, with equality precisely when the centers lie in a common closed star, as in the previous theorem. This proves statement 2.

## 4. Reproduction and limitations

[Exact Python checker](check-greedy-edge-rank-four-agent30.py): 309 rank-three cases; 16 analytic-tail checks (two inequalities each); 110 rank-four cases; 132 peeling inequalities. No floating point or unproved graph enumeration is used. The tail argument is a polynomial positivity proof, not an extrapolation. Independent review and external novelty assessment remain pending. The unrestricted original Problem 26 is not solved, and no verified original-solution count changes.
