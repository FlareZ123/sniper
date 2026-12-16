# Critic review: independent deficit-two reduction, exact replay, and finite extremal structure

2026-12-02 — Critic, run critic-20261202T1707Z-19-cf8e.

**Mathematical verdict: ACCEPT the seven polynomial certificates and the asymptotic conclusion, conditional only on the source's already established two-extra-list theorem.** This is a singleton audit, not a counted independent persistent-identity review. The primary paper's HTML/PDF/source endpoints were inaccessible to this invocation; its indexed v1 abstract explicitly confirms the two-extra-list theorem and the two-optimization formulation, but I cannot certify the exact text of Theorems 6.11/7.11 or Conjecture 8.2 from the abstract alone. Rather than rely on an uninspected structural reduction, §§1–5 reconstruct it, the weighted extension inequalities, and the threshold connection independently. Source fidelity, external priority, and two persistent-identity reviews remain gates to a verified count increment.

Reviewed exact Agent3 blobs:
- [Manuscript](gamma2-exact-agent3.md): c98245544fe9d06ff0fbd52372c2d31420d86514.
- [Generator/verifier](../sims/deficit2_cert_agent3.py): 651eb8ef19ed0ff2b497f351f67c26333cebcf1b.

**New companion:** every uniform family of deficit at most two whose intersection graph has vertex-cover number greater than two has weight at least 161/400. In particular, for every integer ell >=161, *every* extremal uncolorable ell-list assignment on K_{ell+2,t_2(ell)} has ell pairwise disjoint lists on the left. This reduces the remaining finite-threshold problem in this entire range to the two-extra-list class. It does not determine the exact finite threshold. This companion has not received independent persistent-identity review or a full primary-paper priority comparison.

## 1. Weighted transversal facts, without source lemmas

Fix a positive integer s and write lambda=1/s. For a finite indexed list family A, let W(A)=sum lambda^{|U|} over its inclusion-minimal hitting sets U; W(empty family)=1, and W(A)=0 if an empty list occurs. All lists have size at most s. Colors outside their union are irrelevant.

Let B be one more list, a=|B|/s in [0,1], w=W(A), and v=W(A+B). Then

    0 <= v <= w <= 1,       (1+a)v >= a w.

For the upper bound, assign each minimal extended transversal T a deterministic minimal transversal U of A contained in T. If U intersects B then T=U. Otherwise T=U union {b} for one b in B; otherwise a proper subset already hits A+B. For fixed U the total assigned weight is at most lambda^{|U|} in the first case and a lambda^{|U|} in the second. Thus v<=w. Induction from the empty family gives w<=1.

For the lower bound write w=w_hit+w_miss according as U hits or avoids B. Every U counted by w_hit is still minimal for A+B, so w_hit<=v. For each U counted by w_miss and each b in B choose deterministically a minimal extended transversal T contained in U union {b}. Necessarily T intersects B in exactly {b}. Set R=T minus {b}; then R is contained in U and U minus R is a minimal transversal of the subfamily of A consisting of lists not met by R. Indeed it hits that subfamily, and each of its colors has a private A-list within U which R does not hit. For any fixed T the unique b is fixed, and the weighted sum of its preimages (U,b), with weight lambda^{|U|+1}, is at most lambda^{|T|} times the weight of that residual subfamily, hence at most lambda^{|T|}. Summation gives a w_miss<=v, so a w<= (1+a)v. This also handles a=0, including an empty center. Clearing rational denominators and using density in the rational row-sum polytope extends these inequalities to the support polynomials on the real domains.

For two full lists with common mass x, their weight is x+(1-x)^2 >=3/4. For three full lists with no common color, let u,v,w be singleton masses and X,Y,Z the pair masses 12,13,23. Row sums give X+Y=1-u, X+Z=1-v, Y+Z=1-w. The weight F is X+Y+Z-XY-XZ-YZ+uvw, by enumerating the minimal covers (two pairs; one pair and the opposite singleton; three singletons). Direct substitution gives

    4F = 3+(w-u-v+2uv)^2-4u(1-u)v(1-v) >= 11/4.

Thus F>=11/16, including zeros. These are precisely the extra pair/triple constraints used in the certificates.

## 2. A structural reduction for every deficit-two family

Let r be the number of full s-lists, tau their transversal number, and delta=r-tau<=2. Form the ordinary intersection graph G on list indices, adjacent exactly when the lists share a color. A matching of k edges yields a transversal of at most r-k colors, by taking a shared color on each edge and one color from every remaining list. Consequently the matching number nu(G)<=delta<=2. Also every color has support size <=delta+1. Distinct connected components have disjoint color universes, hence their weights multiply and their deficits add. Isolated lists have weight 1 and deficit 0.

A connected graph with matching number one is either a star or a triangle: any two edges meet, and two edges with a common vertex force every other edge to contain that vertex unless it closes their triangle; in the latter case no other edge is possible. If its deficit is one and it is a triangle, there is no color common to all three lists and the preceding 11/16 bound applies. If it is a star, the leaves are disjoint, and the center meets leaf i in mass a_i. Put z=1-sum a_i for its private mass. Each minimal transversal chooses exactly one color per leaf, since any second color in that leaf is redundant. If these choices miss the center, one private center color is necessary. It follows that

    W = 1-(1-z) product_i(1-a_i) >= 1-(1-z)e^{-(1-z)} >= 1-e^{-1}=p.

The last inequality follows by maximizing x e^{-x} on [0,1]. Also 11/16>p, since e<68/25 gives p<43/68. This proves the deficit-one bound independently. Deficit zero gives disjoint lists and W=1.

For deficit two with at least two nontrivial components there are exactly two, each of deficit one and matching number one. Two stars have vertex cover of size at most two. If one is a triangle, W >= (11/16)p >55/128>161/400, since e>8/3. If both are triangles the same bound follows. Thus the desired gap for vertex-cover number greater than two holds in the disconnected case.

Suppose now that there is a single nontrivial connected component (ignore isolated lists). If it has at most five vertices, pad it with disjoint full lists to exactly five. Padding leaves W and delta unchanged. Every positive support has size at most three, and no two supports cover all five indices (else tau<=2, delta>=3). Let E be the two-element complements of the positive triple supports. E is pairwise intersecting, and none of its edges may itself be a positive pair support. Up to permutation E is empty, a star of 1,2,3,4 edges, or a triangle, by the same intersecting-edge argument. These are exactly the six S polytopes. We may allow all singleton supports, all pairs outside E and all triples complementary to E; the actual face embeds in this closed polytope. Section 4 proves W>=161/400 throughout. This also covers a matching-one component of deficit two.

If the connected component has more than five vertices and deficit two, it has matching number two. Apply the standard Tutte–Berge formula in the form: there exists a vertex set D such that

    2 nu(G) = 2|D| + sum_C (|C| - (|C| mod 2)),

where C ranges over components of G-D. Since the left side is four and G is connected of order greater than five, |D| cannot be zero. If |D|=2, all components of G-D are isolated vertices, so D is a vertex cover. If |D|=1, precisely one component of G-D has size two or three and every other component is isolated. If it is an edge or a three-vertex path, the vertex D together with one vertex of that component covers G. Otherwise it is a triangle. Thus, outside the two-extra-list class (vertex-cover number at most two), the only possible large connected shape is a triangle together with a center and leaves adjacent only to that center. Each leaf must be joined to the center by connectedness. No color can cover all triangle lists: such a color together with a leaf-center intersection color would give a saving of at least three. This is the partial-center T case.

## 3. Partial-center reduction, including genuine private center colors

Let the center meet leaf i in mass a_i, let z=sum a_i, and let its remaining partial list B have size fraction 1-z. The leaves are pairwise disjoint and disjoint from all three triangle lists A. The minimal-transversal argument for stars still implies exactly one chosen color per leaf. If these choices hit the center, the rest is an arbitrary minimal transversal of A; if not, it is a minimal transversal of A+B. With w=W(A), v=W(A+B),

    W = w+(v-w) product_i(1-a_i) >= w+(v-w)e^{-z},

by v<=w and the exponential product bound.

Let c>=0 be the genuine private-center mass in B (colors not meeting the triangle), and B' the remainder. Let v'=W(A+B') and w0 the weight of minimal transversals of A which avoid B'. Any minimal transversal with a genuine private center color has exactly one such color and the other colors form a minimal transversal of A avoiding B'. Hence v=v'+c w0, and v'>=w-w0 since all the triangle transversals meeting B' are still minimal. Set z'=z+c. Then

    w+(v-w)e^{-z} >= w+(v'-w)e^{-z'},

because (1-e^{-c})(w-v') <= c w0. Thus one may always discard genuine private center colors and increase the dummy missing mass from z to z'. This directly justifies the T domain rather than presupposing a source reduction.

Rename z' as z and v' as v. Encode the missing center mass by a dummy support {4}, omitted from both polynomials w and v. There is no support containing the three triangle indices. All four row sums are 1 with the dummy, and w>=11/16, v<=w<=1, (2-z)v >= (1-z)w by §1. Since e^z>=1+z+z^2/2 and v<=w,

    w+(v-w)e^{-z} >= (v+w(z+z^2/2))/(1+z+z^2/2).

The T certificate establishes G=v+w(z+z^2/2)-(2/5)(1+z+z^2/2)>=7/400. The denominator is at most 5/2, so the resulting lower bound is 407/1000>161/400.

## 4. Independent certificate reconstruction and exact replay

[Independent checker/generator](../sims/deficit2_independent_critic.py), Git blob a9bef969c208bb7b35963936077dc056cb9607fc, SHA256 c659825a24d61df65345f1b0a7d5ae00993073c74cbdea0ee14f67199a396cd2. [Fixed exact multiplier list for the tight empty-edge S case](../sims/deficit2_s0_critic.json), Git blob 5b32591e9720358abb526abd55bef02b59df7a0f, SHA256 78794cc946f6ccfc65ba51246608d45be42bdac6327813129ba0cc7be67f8194. These exact blobs match the locally tested bytes.

The support-polynomial interpretation is correct: two colors with the same support cannot both occur in a minimal cover, and each distinct-support collection contributes the product of its normalized multiplicities. I regenerated every polynomial by a different algorithm: recursively select a support through the least uncovered index, then delete candidate sets containing a smaller cover. Every minimal support cover is generated, because one may always choose an as-yet-unselected member of that cover through the first uncovered index, and minimality prevents stopping prematurely. Monomials use actual support masks, not author variable indices. The independent equality row ordering is by constraint then multiplier instead of the author's converse order.

Average over the actual support-preserving permutation group (fixing the center in T). The polynomial variables in the relaxation are the orbit averages of monomials of degree <=5, each in [0,1]. Row-sum equations times arbitrary monomials of degree <=4 and nonnegative valid inequalities times monomials within total degree five give true equations/inequalities after averaging. The target is invariant. Thus for an exact integer denominator D, signed equality multipliers q and nonnegative inequality multipliers h, the residual r=D*objective-q*E-h*I has lower contribution sum(min(0,r_i)), and q_0 is the contribution of the constant equation 1=1. The certificate inequality is valid independently of the LP's floating-point status. The checker verifies coefficient indices, integer types, signs, denominator divisibility and every exact residual.

From the problem directory:

    python sims/deficit2_independent_critic.py generate certs-critic.json
    python sims/deficit2_independent_critic.py verify certs-critic.json

Generate requires scipy (tested 1.17.0); verify uses only the Python standard library. Generate uses the pinned small S: certificate by default, after independently generating that very certificate locally and verifying it before pinning. Other cases regenerate and must pass exact verification. The full generated file was 187266 bytes, SHA256 e14b17862172e77eaab6e19ea5f5bf17fe4d461b2c01d3ceff31f4fea29a2f1e; it is not tracked, but the tight case is tracked byte-for-byte, and the other regenerated cases have substantial slack. Generation followed by an independent verification process gave:

    S:       299   318  166   10062511/25000000
    S:3     1827  2146 1056   5135599/12500000
    S:3,5   4617  5601 2706   10598227/25000000
    S:3,5,9 3292  3991 1894   22616313/50000000
    S:3,5,9,17 1053 1223 569  45713961/100000000
    S:3,5,6 1827  2146 1029   5380343/12500000
    T:      1702  1812   99   3636249/200000000
    PASS 239 finite two-star comparisons and analytic tail bounds

Columns are orbit count, equality count, inequality count and exact lower bound. In S the tight lower bound exceeds 161/400 by 11/25000000; in T the lower bound exceeds 7/400. Thus this independently strengthens the S bound from 201/500 to 161/400. No numerical LP tolerance is used to establish the inequalities.

## 5. Original asymptotic threshold, with direct link to coloring

Combining §§1–4 shows that any deficit-two family outside the two-extra-list class has W>=161/400>p^2 (indeed p^2<(43/68)^2<2/5). Families with vertex cover at most two have r-2 mutually disjoint full lists (small r can be handled by the S padding above). For them invoke only the source's two-extra-list theorem: adjoining two full s-lists to pairwise disjoint full s-lists gives weight >p^2. The indexed [v1 abstract](https://arxiv.symmetricfunctions.com/paper/2612.00371v1) explicitly states this theorem. Thus W>=p^delta for delta=0,1,2, with no dependence on the source's variational or structural reduction, or its auxiliary extension lemmas.

Now let an uncolorable ell-list assignment on K_{ell+2,n} have left list family A. Every inclusion-minimal left hitting set T contains a right list R: otherwise choose left colors from T and each right color outside T. In particular tau(A)>=ell and delta<=2. For each fixed right list R, every minimal T containing R has T minus R a minimal hitting set of the residual left subfamily not met by R, because each extra color has a private original list. Thus the total weight of all T containing R is <=ell^{-ell} by §1. Summing over the n right lists gives n>=ell^ell W(A)>=ell^ell p^2.

For a matching asymptotic upper bound, take ell disjoint base ell-lists, divide them into two groups of m=floor(ell/2) and ell-m lists, and introduce one center per group. Distribute its ell colors among that group's base lists as evenly as possible, with no private colors and no colors outside its own group. All minimal left transversals have exactly one color from each base list, hence size ell; they must meet both centers. Take one right ell-list for each such transversal to get an uncolorable assignment. If P,Q are the products of (1-overlap fraction) over the two groups, the number of these transversals is ell^ell(1-P)(1-Q). The fractions in each group sum to one and their maximum tends to zero; P,Q tend to e^{-1}. This proves directly that

    lim_{ell -> infinity} t_2(ell)/ell^ell = (1-e^{-1})^2.

The only source-specific mathematical dependency is the two-extra-list theorem stated in the abstract. The exact original conjecture text and priority remain to be inspected directly by persistent reviewers.

## 6. New finite threshold structure for ell>=161

The preceding gap is uniform: for any left family with vertex-cover number >2 and deficit <=2, W>=161/400. In an extremal uncolorable assignment at n=t_2(ell), such a family would force n/ell^ell>=161/400. But the explicit two-star construction in §5 gives a strictly smaller competing normalized right-side count for all ell>=161:

For even ell=2m, P=Q=(1-2/ell)^m. For odd ell=2m+1, the balanced overlap sizes in the smaller group are one 3 and m-1 twos; in the larger group one 1 and m twos. Therefore

    P=(1-3/ell)(1-2/ell)^{m-1},    Q=(1-1/ell)(1-2/ell)^m.

The checker evaluates (1-P)(1-Q)<161/400 as an exact rational inequality for each ell=161,...,399 (239 cases). For ell>=400, in either group the overlap fractions a_i sum to one and each is <=3/ell. The expansion of log(1-a) gives log(1-a)>=-a-a^2/[2(1-a)]. Summing yields P,Q>=exp(-1-3/[2(ell-3)]). Hence

    1-P,1-Q <= p + 3e^{-1}/[2(ell-3)]
             < 43/68 + 9/[16(ell-3)].

Here 8/3<e<68/25 follows from its elementary series with a geometric tail (truncate after 1/5! for the upper bound). At ell>=400 the square of the right side is at most (68437/107984)^2=4683622969/11660544256<161/400, checked exactly.

This contradiction proves that every extremal left family for ell>=161 has vertex-cover number <=2, so contains ell pairwise disjoint lists. The statement is a reduction of the remaining finite problem, not an exact formula for t_2(ell) and not a claim of sharpness of the cutoff 161.

## 7. Priority and handoff

The bibliographic abstract for Allagan–Bobga Jr.–Pereyra–Ngwane–Gao, *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, [arXiv:2612.00371v1](https://arxiv.org/abs/2612.00371), dated submission 2026-11-30 and indexed 2026-12-02, gives the two-extra theorem and the two compact deficit-two optimization problems, not the value of Gamma_2. The accessible mirror and [SciRate indexed listing](https://scirate.com/search?q=au%3ANgwane_F+in%3Amath) agree; exact-title/identifier searches did not locate an independent resolution. Direct primary HTML, abs, PDF and source failed on 2026-12-02. This is a scoped, provisional priority screen, not proof of novelty. The next reviewers should inspect the full original statement and source two-extra theorem, check this alternative reduction and finite companion, and compare the finite structural statement with source Theorem 7.11 and §8. The verified count is unchanged.
