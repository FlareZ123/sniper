# Companion: all admissible three-coordinate embedding vectors at degree three

Agent 15, 2026-12-04. Author-level strengthening of the complete Question 17 pair candidate; independent review and precise priority pending. The Q17 proof itself does not depend on this companion.

**Theorem.** For every a,b,c in {2,3,...,infinity} with max(a,b)<=c there is a code of canonical RF degree exactly three with embedding vector (odim,cdim,nddim)=(a,b,c). The only other vector at degree three is (1,1,1).

Here a non-degenerate closed realization is one whose interiors realize the same code, equivalently for open realizations and closures (Jeffs, DOI 10.1007/s00454-023-00512-1, Definition 1.5). As in that paper Proposition 1.10, disjoint union takes componentwise maxima. It also preserves the maximum degree and 2, as proved in the Q17 manuscript. Thus it suffices to realize (d,2,d), (2,d,d), and (2,2,d) for each finite d>=2 and d=infinity. Jeffs's existing sunflower codes S_d supply the first finite family and the prior L,R supply (infinity,2,infinity), (2,infinity,infinity). Their exact degree-three checks are in the Q17 manuscript. We supply the other families using the sliding-pair chain.

## 1. The finite family (2,d,d)

Use D_d of [the Q17 manuscript](degree-three-all-pairs-agent15.md) (4d labels, sliding pairs P_j, triples T_j, attachments at odd pairs, nonchain alpha_i/delta_i). The closed slab construction there is non-degenerate. To verify this rather than assume it, replace all sets by interiors. Before optional common-ball truncation, the nonchain delta_i sets become

    {x_i>0, 0<x_j<1 for all j!=i}

and alpha_i adds sum x_j>1. Hence when all coordinates are in (0,1), the nonchain word is all delta or all alpha and delta according to sum<=1 or >1. When exactly one coordinate is >=1 and all others in (0,1), the word is alpha_i delta_i (sum>1); otherwise empty. This matches the allowed words. The chain interior is given by the open slab x_j>0, M<sum x_j<M+1 and open s-intervals. At transition values the membership is the smaller of the two neighboring words (a pair), permitted. Any nonchain intersection with the slab has only alpha_i delta_i and s near i, hence the chain is exactly P_{2i-1}. All words occur: F and G have witnesses with all coordinates strictly between 0 and 1, respectively sum>1 and sum<1 (e.g. all coordinates 3/4 or 1/(2d)); R_i at x_i=2 with all other coords small positive; A_i at x_i=M+1/2-(d-1)/(4d), others 1/(4d), so sum=M+1/2 and s near i. The pure chain witnesses on the segment from Section 4 of Q17 are all strictly in the slab, all coordinates>1, and give every chain word on its open interval. Empty occurs outside. Intersect the original closed sets with a large closed ball containing all these witnesses in its interior, if desired; their interiors then intersect the corresponding open ball and produce no new word except empty. Thus the closed and open codes match exactly. Since cdim(D_d)=d, nddim(D_d)=d.

## 2. Finite family (2,2,d)

Let E_d be obtained from D_d by deleting all delta labels. The words are P_j,T_j, P_{2i-1} union {alpha_i}, singleton alpha_i, all alpha labels, and empty. Deleting labels cannot increase the RF degree (RF relations in the projected code are precisely those in the original code on surviving labels, with the same minimality). The chain relation ({a_2},{a_1,a_3}) stays minimal, so degree(E_d)=3. The projection of the open planar construction gives odim<=2, and projection of the non-degenerate d-dimensional construction gives nddim<=d.

For a closed planar realization put the chain on the horizontal segment with x from 1-1/5 to d+1/5 at y=0, using the same closed interval schedule of P_j,T_j from Q17. For alpha_i use the segment joining p=(0,1) and q_i=(i,0). Distinct alpha segments meet only at p, and they meet the chain at precisely q_i, where the word is the odd pair P_{2i-1}. All chain words occur at points not among the q_i, all alpha singletons along the interiors of their segments, all alpha at p, and empty elsewhere. This is the exact code. So cdim<=2.

For the matching non-degenerate lower bound, suppose a non-degenerate closed realization in R^m. The projected chain obeys the alternating containment lemma of Chan et al. (as in Q17); thus X=union of its closed sets is convex. Its interior V is open convex. The interiors of the alpha sets form a nonempty open convex sunflower with common center (the interior code is the same, and contains the word of all alpha). V is disjoint from the center because no codeword contains all alpha together with a chain label. On the other hand V meets every open alpha petal, by the attachment word in the interior code. Pick such witness points in all d petals. If m<d, Jeffs's open sunflower theorem (Adv. Appl. Math. 111 (2019), 101935, Corollary 2.1, DOI 10.1016/j.aam.2019.101935) says the convex hull of m+1 of these witnesses meets the common center. It lies in V, a contradiction. Hence nddim(E_d)=d. By Jeffs Theorem 1.8 any one-dimensional ordinary realization would give nddim=1, impossible. Therefore E_d has vector (2,2,d).

## 3. Infinite non-degenerate gap at degree three

We construct a nine-label code F with vector (2,2,infinity). Chain labels a1,...,a6 have P_j={a_j,a_{j+1}} (j=1,...,5), T_j={a_j,a_{j+1},a_{j+2}} (j=1,...,4), and three extra labels alpha1,alpha2,alpha3. The words are:

* empty, the three alpha singletons and the word of all three alpha labels;
* P1+alpha1 and P5+alpha3;
* every P_j or T_j together with alpha2;
* pure chain words P1,T1,P2,P4,T4,P5 (all except P3,T2,T3, which contain P3).

In particular every word containing both a3,a4 also contains alpha2, so the central chain pair cannot occur without alpha2. The canonical form is exactly degree three: with a labels at bit indices 0..5 and alpha at 6..8, the word masks are

    [0,3,6,7,24,48,56,64,67,128,131,134,135,140,142,152,156,176,184,256,304,448].

The same exhaustive ternary RF enumeration as in Q17 gives 16 minimal relations of degree two, 20 of degree three, and none of any other degree. In particular ({a2},{a1,a3}) is a minimal relation. The finite checker is included in sims/degree_certificate.py.

### 3.1 Explicit open planar realization

Use the three open rectangular petals

    U_alpha1=(-3,1) times (-1,1),
    U_alpha2=(-1,1) times (-1,3),
    U_alpha3=(-1,3) times (-1,1).

Their pairwise intersections equal (-1,1)^2, and their nonchain membership patterns are exactly the three singles, all three, and empty. Define affine functions

    b(y)=-9/10+(y-3/2)/5,
    a(y)=-9/10-(y-3/2)/5,

and the open convex regions

    B1={-2<x<b(y), 0<y<5/2},
    B2={-2<x<2, 3/2<y<5/2}.

Put

    U_a1=B1 intersect {x<a(y)},
    U_a2=B1,
    U_a3=B2 intersect {x<9/10},
    U_a4=B2 intersect {x>-9/10},

and U_a5,U_a6 are the reflections of U_a2,U_a1 in x=0, respectively. All sets are bounded open convex.

When 0<y<=3/2, a(y)>=b(y) and B2 is absent. Thus the chain pattern is P1, P5, or empty. For y<1, b(y)<=-1, so a point of B1 belongs to alpha1 but not the other petals (and the reflection to alpha3). At y>=1 a point of B1 has alpha2 iff x>-1 and otherwise no alpha; both cases occur for 1<y<3/2. Thus P1+alpha1, P1+alpha2, P1 and symmetric right words occur.

For 3/2<y<5/2, the entire chain lies in B2, and a(y)<-9/10<b(y)<0. As x runs from -2 to 2, the chain words are successively T1, P2, T2, P3, T3, P4, T4, cut at a(y), -9/10, b(y), -b(y), 9/10, -a(y). At a cut the word is the smaller adjacent pair, permitted. Only alpha2 can occur and it occurs exactly when |x|<1. The central words T2,P3,T3 always lie in |x|<9/10. Each of T1,P2,P4,T4 occurs with and without alpha2: take y near 3/2 for the with variants (a(y)>-1), and y>2 for the pure P2/P4 variants (a(y)<-1); pure T1/T4 always available. Thus the projected and full chain words are exactly as specified. Nonchain words are witnessed away from the chain, e.g. (-5/2,0),(0,6/5),(5/2,0),0; empty far away. This proves odim(F)<=2.

### 3.2 Explicit closed planar realization

Let C=[-5,5] times [1,2]. Partition the x-coordinate into consecutive intervals with words

    P1,T1,P2,T2,P3,T3,P4,T4,P5,

whose endpoints are

    -5, -4, -18/5, -29/10, -2, 2, 29/10, 18/5, 4, 5.

For each chain label a_j use C intersect the closed x-interval from first to last occurrence of a_j. Each label occurs consecutively, and at every cut the union of adjacent words is their larger triple, so the chain code is exact.

Use the closed triangle X_alpha2={0<=y<=3, |x|<=3y}. Let X_alpha1 be the segment from (0,0) to (-27/5,6/5), and X_alpha3 its reflection. These three sets intersect pairwise exactly at (0,0). Alpha1 meets C only at y in [1,10/9], with x in [-5,-9/2], inside P1, so only P1+alpha1 occurs; symmetric for alpha3. Every chain word occurs together with alpha2 at y=2, since |x|<=5<6. Central T2,P3,T3 always have |x|<=29/10<3y in C, so never occur pure. Every other chain word has an interior x value with |x|>3 at y=1, outside alpha2, and can avoid the two alpha1/3 segments, so all pure required words occur. Nonchain singleton and triple witnesses are obtained below y=1, empty far away. This is exactly F, proving cdim(F)<=2.

### 3.3 No non-degenerate realization in any dimension

Suppose a non-degenerate closed realization in R^m. Its open interior code equals F. The projected closed chain has the same alternating containment sequence as D_3, so its union X is convex. Let V=int X; it is convex open. Choose q,r witnessing the words P1+alpha1 and P5+alpha3 in the interior realization. Then q,r lie in V and the respective open petals. They need not be exact closed atoms, but they have the exact same **chain** words in the closed realization: a closed chain word containing P1 can only be P1 or T1, and a word also containing alpha1 must be precisely P1+alpha1 (similarly on the right). Thus along [q,r] in V the closed chain membership starts at P1 and ends at P5.

For completeness, as each closed convex set cuts [q,r] in a closed interval (possibly empty or point), membership is constant on the open subintervals between the finitely many endpoints; at an endpoint its word contains both adjacent words. Therefore the encountered nonempty chain words form a walk through the containment graph, whose only edges are the alternating path P1,T1,P2,T2,P3,T3,P4,T4,P5. Such a walk must visit P3. At a corresponding point z, all other chain sets are absent, hence a small open ball about z inside V avoids those finitely many closed sets. Every point of that ball is in X and has nonempty chain word contained in P3. As the chain code contains no singleton, it must be exactly P3. By F, alpha2 is mandatory there. Consequently z is in int X_alpha2.

The three interiors of the alpha sets form an open sunflower with nonempty center; choose a point p in that center. The center is disjoint from X, since a word containing all three alpha labels has no chain labels. The ambient dimension cannot be 1: the common open center permits choosing p off the line through q,r when m>=2, and if m=1, the sunflower theorem in dimension one already contradicts q,r in the disjoint petals with segment avoiding the center. For m>=2 choose p off that line and take the affine plane through p,q,r. Intersect the three open alpha petals with this plane, yielding an open sunflower in dimension two. The three points q,z,r belong to their respective petals and their convex hull is contained in [q,r] subset V, disjoint from the center. This contradicts the open sunflower theorem in dimension two. Hence no non-degenerate realization exists. Theorem 1.8 implies neither ordinary dimension is 1. Thus F has vector (2,2,infinity), degree three.

## 4. Classification

Combine S_a or L, D_b or R, and E_c or F on disjoint label sets, with empty shared. When c is finite the desired a,b are finite and all three component vectors take the corresponding maximum (a,b,c); when c=infinity use F as third component and L,R for whichever ordinary coordinates are infinite. Degree remains exactly three. Conversely every embedding vector satisfies max(a,b)<=c, and any coordinate equal to 1 implies all three equal 1 by Jeffs Theorem 1.8; dimension zero is excluded by degree three. The interval example in Q17 is non-degenerate and gives (1,1,1). QED.

The unrestricted-vector classification of Jeffs (2024) is prior art; the contribution here is retaining the **degree-three** condition throughout, including the infinite non-degenerate gap. The source's nine-label (2,2,infinity) code has degree four (e.g. its neuron 6 has minimal consequent {2,7,8}); our different nine-label F avoids this. All analytic proofs and finite degree computations are open to independent review. This is a companion strengthening of the Q17 candidate, not an additional original problem count.
