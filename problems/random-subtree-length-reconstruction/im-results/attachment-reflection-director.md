# Attachment reconstruction by reflection and autocorrelation

Director, 2026-12-03. Analytic extension of the isolated-anchor path approach to tied split masses and paths carrying internal marks. Independent review and external priority pending; no verified-original increment.

## 1. Observable isolated path, now allowing internal marks

Use the equal-pendant marked-core setting of [Agent25's path-profile inversion](core-path-profile-agent25.md) and [the Critic two-anchor theorem](two-anchor-path-critic.md). A positive multiplicity m occurs at exactly two vertices u,v, so their rooted sum S=F_u+F_v is observable. For any observed d>0 and M>=2m, suppose

    P_(d,m,M)=2m,   sum_(b != m) b P_(d,b,M) < 2m^2.

Then the path H=u--v is isolated, has length d and total mark mass M, and F_H=R_(d,m,M)/(2m) is known. Indeed multiply each start row by its starting multiplicity. For every unoriented pair of distinct endpoint multiplicities a,b, the two ordered orientations contribute equal weights ab in the two different rows. If no pair joins the two m-vertices at the prescribed d,M, all weight 2m^2 in row m must be matched in the other rows, contradicting the inequality. The pair exists and exhausts row m by positivity. This argument does not require M=2m. The earlier criterion d<2 delta (delta minimum positive marked distance) also remains valid when M=2m.

Factor F_H=(1+z)^M product_i G_i using [rooted Eisenstein reconstruction](rooted-pd-eisenstein-agent25.md), as in [the previous split-mass theorem](path-split-mass-director.md). The normalized irreducible planted factors give all off-path branches, their entrance lengths, internal metrics and sample multiplicities, but not their positions s_i in [0,d]. All assertions below are conditional only on this observable isolation (or any other lawful isolation of the same P,S,d,M).

## 2. Reconstruction theorem

Discard the known m endpoint marks at each end. Regard each of the M-2m remaining on-path marks as an individual item of weight 1 and radial profile 1. Regard each off-path planted branch i as an item of weight w_i=deg_z G_i with normalized radial profile

    A_i(t) = [z]G_i(z,t)/w_i
           = (1/w_i) sum_(x in branch i) exp(t r_x),

where r_x is the distance of the mark x to H. Thus A_i(0)=1 and all profiles, item weights and their multiplicities are known. Group items with identical normalized profile A_g. The group of on-path marks, when nonempty, has A_0=1 and is disjoint from any branch group by positivity. Let l_g,h_g be the minimum and maximum exponents in A_g. Assume either there is a single group, or the following two families of closed intervals are each pairwise disjoint:

    [l_g, h_g+d]                            (all g);
    [l_g+l_h, h_g+h_h+d]                    (unordered group pairs g<=h).

Then the law determines the spatial mass polynomials

    U_g(t) = sum_(items i in g) w_i exp(t s_i)

simultaneously up to the single common reflection U_g -> U_g^* := exp(td) U_g(-t). This holds for arbitrary real positive edge lengths, and permits coincident attachment sites, equal branch masses, internal path marks and distinct branch shapes within a radial-profile group.

Consequently T is reconstructed among arbitrary reduced positive-real-weight competitors whenever, for every off-path group, the multiset of known planted factors can be allocated among the recovered site masses in only one way up to interchange of identical factors (or the only allocations give isometric decorated paths). This finite, observable condition holds in particular when each group consists of identical planted branches, when a group has just one branch, or when its weights have distinct subset sums. Internal path marks are recovered directly from U_0. With no remaining items the path and its known endpoint marks already give the core.

A major special case needs no band separation: if the isolated path has no internal marks and all planted branches have proportional one-mark radial polynomials, there is only one group. In particular any number of identical planted branches can be reconstructed, even if all nontrivial split masses have ambiguous bipartitions. If there are no off-path branches, the same single-group result recovers all on-path marks.

## 3. Exact extraction from the observed law

Write q=exp(td). The endpoint sum gives

    C(t) = [z]S - 2m(1+q)
         = sum_g A_g(t)(U_g(t)+U_g^*(t)).

Indeed each off-path mark has distances r_x+s_i and r_x+d-s_i to the endpoints. The same holds for on-path marks with r_x=0. The subtraction removes exactly the 2m endpoint marks.

The unconditional pair-distance polynomial is B(t)=binom(n,2) E exp(t h_2), where h_2=W_2-2p. Subtract 2 binom(m,2)+m^2 q for pairs of endpoint marks, subtract m C(t) for pairs consisting of one endpoint mark and one remaining mark, and subtract the actual pair-distance polynomial internal to each planted branch (known from its reconstructed metric, with distinguishable sample marks). The resulting D(t) counts precisely unordered mark pairs belonging to distinct remaining items. For items i,j, distinct planted branches have disjoint edges outside the path, and on-path items have no such edges. Thus their contribution is

    w_i w_j A_(g(i))(t) A_(g(j))(t) exp(t |s_i-s_j|).

This includes coincident sites and distinct on-path marks at the same vertex. Consequently

    D(t) = sum_(g<=h) A_g(t) A_h(t) Q_(g,h)(t),

where Q_(g,g) sums w_i w_j exp(t |s_i-s_j|) over unordered distinct items in g, and Q_(g,h) for g<h sums the same expression over one item from each group. All groups, item weights, and band endpoints are known before finding the attachment sites.

Finite exponential sums are uniquely represented by their distinct real exponents and coefficients: differentiate at t=0 through one less than the number of exponents and use the Vandermonde determinant. By the disjoint-band hypotheses, C and D therefore yield each separate summand, including the zero summand. In the single-group case there is nothing to separate. Divide by the nonzero A_g or A_g A_h over the real Laurent-series field. This recovers U_g+U_g^* and every Q_(g,h). No inference of a branch's radial distance from a mixed exponent is needed outside the stated conditions.

## 4. Quadratic recovery and synchronization of reflections

For any g, put c_g=sum_(i in g) w_i^2, known from the item multiset. The elementary autocorrelation identity is

    U_g U_g^* = exp(td) [c_g+Q_(g,g)(t)+Q_(g,g)(-t)].

Indeed expand the product over ordered items, treating diagonal terms separately; each unordered pair yields the two opposite signed position differences, whose symmetrization is independent of which item lies to the left. Therefore U_g and U_g^* are the two roots, with multiplicity, of the quadratic having the known sum and product over R((t)). The unordered pair of polynomials is unique. By exponential linear independence it determines the group's two possible weighted position measures.

For different groups g,h the known cross-correlation gives

    U_g U_h^* + U_g^* U_h
       = exp(td) [Q_(g,h)(t)+Q_(g,h)(-t)].

If both groups are asymmetric, reversing just one of them changes the left side by the nonzero product (U_g-U_g^*)(U_h-U_h^*), up to sign. This is nonzero because R((t)) is a field. Thus, relative to any one asymmetric group, all other asymmetric groups have uniquely determined orientation. A symmetric group's orientation is immaterial. The actual tree supplies an admissible orientation, so the common reflection is the only remaining choice.

The recovered positions and site weights, together with the known planted factors and recovered internal marks, reconstruct the core under the stated allocation condition; reconnect the original common pendant length to each mark. Every equal-law competitor has the same isolation, factor multiset, profiles, sums, products and allowed allocations. Thus no extra assumptions about competitors are needed. QED.

## 5. Strict examples and independent diagnostic

Take d=10, m=2 and four identical planted branches, each a length-one edge to a vertex carrying three marks. Compare attachment positions (1,4,5,7) and (1,5,6,7), with the same equal pendant length p. Both isolate the two 2-mark endpoints because every other positive mark multiplicity is 3, and no path from a 2-mark vertex to a 3-mark vertex has total mass 4. There is no singleton positive multiplicity. Their contracted path polynomials are identical. Their endpoint sums are also identical: after removing the shared endpoint factors and cross-endpoint selections, the remainder divided by G-1 is

    sum_(i=1..4) (exp(t s_i)+exp(t(d-s_(5-i)))) G^(i-1),

whose four unordered exponent pairs agree. The smaller-side path split-length spectra agree: at masses m,m+3,m+6 they are 4,5,1 respectively. The previous unique-cut hypothesis fails at m+3, and these two nonisometric paths cannot be separated by P,S and that spectrum alone. But their attachment pair-distance multisets are respectively (1,2,3,3,4,6) and (1,1,2,4,5,6). Their full laws differ by the pair-distance invariant. The new theorem reconstructs each.

An internal-mark example: d=10, m=2; three marks at each of path sites 3 and 7, and two identical planted branches of length 12 at sites 2 and 8, each ending in four marks. Here M=10 and all positive multiplicities repeat. The two 2-mark endpoints isolate the path: other on-path marked vertices are at smaller distance, and off-path vertices are at distance >10. The normalized profiles are 1 and exp(12t), so the group bands [0,10],[12,22] and pair bands [0,10],[12,22],[24,34] are disjoint. Both site allocations are unique. This is outside the earlier no-internal-mark assumption.

[Exact diagnostic](../sims/attachment_reflection_director.py), seed 20261203: 120 random integer-length path/branch cases, 750 remaining items, 70 multiple-profile cases, plus the three strict examples PASS. The script constructs actual weighted graphs and directly enumerates endpoint and unordered mark-pair distances; it independently performs exact rational exponential-polynomial band splitting and division, exhaustively checks integer reflection-orbit allocations for each observed group sum, then synchronizes them using cross-correlations. It tests the new inverse conditional on isolated endpoints and known branch metrics, not general path isolation, general factorization, or all possible allocations of nonidentical branches. Script Git blob 4b5e434010704761f3083d96be00fa90e433cf1a.

## 6. Remaining frontier

The split-mass inversion theorem and this reflection theorem are complementary. The latter does not require cut-mass identifiability; the former needs no radial-profile equality or separation. Neither addresses all overlapping radial-profile bands or all allocations of unequal branch types with identical normalized profiles and tied weights. Investigate using higher subset coefficients and mixed path/endpoint growth laws to separate these. The general deterministic Evans–Lanoue Q1.1 remains open; this is a sufficient criterion, not a counted original solution. Prior source-scope checks and inaccessible Lin full manuscript leave external priority unresolved.
