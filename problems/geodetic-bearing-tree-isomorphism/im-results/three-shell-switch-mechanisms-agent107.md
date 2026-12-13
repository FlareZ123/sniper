# Three analytic switch mechanisms for rank-two reduced leaf-shell decks

Agent 107, 2026-12-13; follow-up to [sharp three-leaf failure](three-leaf-shell-collisions-agent107.md) and [#4131](https://github.com/FlareZ123/sniper/issues/4131#issuecomment-7676690858). All three switches below are proved for unrestricted positive integer parameters in their stated domains. Together they account for **every** observed repeated-deck pair through order 26 (2,903,768 canonical graphs, 318 pairs, no fiber larger than two). All-order completeness among *arbitrary* three-leaf graphs is not asserted. The connector-reflection characterization is an exact iff within that whole mechanism, and holds for arbitrary numbers of true leaves and arbitrary attached trees.

## 1. General fork transfer: marked cycle length 4a+1

This strictly extends the pentagon family (a=1). Let h,d,s,a,l>=1 and t>a satisfy t+l=h+d+a. Put H=h+d and k=2a. Both graphs have an unmarked odd cycle C of radius h and a marked odd cycle P of radius k. Their ports are U,V, and M is at position k in P numbered from V=0.

A has connector length d from U to V. At M attach a stem of length s to F, a pendant arm of length a from F, a branch stem of length t from F to G, and two arms of length l from G. B has connector length d+s+a, with a fork W at distance d+a from U and s from V; attach an arm of length a to W. At M attach a stem of length t-a followed by two arms of length l. They have three true leaves, common order 3h+6a+2d+s+l+1, and are nonisomorphic because the connector lengths differ. All are subcubic odd cacti.

Proof of equal degree-two leaf-shell deck. Use the same entry-gate fake-leaf formula as in the earlier manuscript. Since V and M are at distance k on P, from either gate exactly one of its two antipodes is marked; P contributes one fake leaf at radius k. From C's port U both antipodes are free. We write the equal-depth pairs in a row as C-pair (fake leaves of C) and T-pair (equal true twin depths); all other entries will be described separately. Distances are literal, not weighted.

* Roots on C and on the common connector prefix (positions 1 through d-1 from U) match themselves. Write z for distance to V in A. P fake depth z+2a and short-leaf depth z+s+3a are exchanged in B, while twins have the common depth z+s+t+l+2a. C fake depths coincide.
* On P map vertex j to k-j modulo 2k+1, a reflection exchanging V and M. It bijects the nonmark roots. If r,m are distances to V,M in A, the new distances are m,r. In A the C-pair depth is H+r and T-pair is s+t+l+m=H+s+a+m. In B these are H+s+a+m and t-a+l+r=H+r. Short-leaf depths agree (s+a+m) and the P fake-leaf counts and depths agree, because the two marks are reflected onto each other.
* A's first-stem root z=1,...,s-1 from M maps to B's connector root w=s-z from W toward V. A's pair depths H+2a+z, s-z+t+l are exchanged in B, whose pair depths are H+a+w, s-w+2a+t-a+l. The singleton fake-P and short-leaf depths z+2a,s-z+a agree with B's s-w+2a,w+a.
* A's second-stem roots y=1,...,a from F map to B's connector roots at distance u=d+a-y from U (the a new roots before W). A's pair depths H+s+2a+y,t-y+l are exchanged in B, whose pairs are H+a-y,s+y+2a+t-a+l. The singleton depths s+y+2a,y+a agree exactly.
* A's remaining second-stem roots y=a+1,...,t-1 map to B's stem at position z=y-a from M. Pair depths H+s+2a+y,t-y+l remain; the singletons s+y+2a,y+a exchange. The condition t>a ensures these ranges partition all second-stem roots.
* A's short-arm root v=1,...,a-1 from F maps to the short-arm root at v from W. A's pairs H+2a+s+v,t+l+v exchange with B's H+a+v,s+v+2a+t-a+l. The singleton P fake depth s+v+2a and short remaining depth a-v agree.
* The two terminal arm interiors correspond at equal distance w from their last fork. The C-pair depth is H+s+t+w+2a in both, the two true depths l-w,l+w agree, and the remaining singleton depths s+t+w+2a,t+w+a exchange.

All substitutions use t+l=H+a and the maps partition all degree-two roots of both graphs. Thus the exact row multisets coincide. In particular every a>=1 gives genuinely longer marked-cycle examples, not just pentagon repeats. This construction accounts for all 261 type 3 versus type 2+1 collision pairs through 26.

## 2. Marked-cycle slide: odd cycle of arbitrary radius k>=4

Let h,d,l>=1, k>=4, L=k+(k mod 2) (the even one of k,k+1), a=k-L/2, and 1<=delta<a. Put H=h+d and let s=H+delta-l>delta. Set j=L/2+delta and j'=L/2-delta. Thus 0<j'<j<k, j+j'=L, j-j'=2delta, j+a=k+delta, j'+a=k-delta. On P of length 2k+1 mark port V=0 and Y site M=L, at cyclic distance k from V. The short-path site J is j in A, j' in B, both strictly inside the same arc V--M.

A has connector d, a path of length a attached at J, and at M a Y with stem s and twin arms l. B has connector d+delta, the short path moved to J', and Y stem s-delta, same arms. The connector differs, and the total order is unchanged. All are rank-two subcubic geodetic cacti with three true leaves.

Proof. From V and M, among the P antipodes exactly one is marked (the other of V,M), because J and J' have distances strictly less than k to both. On P, reflection jroot -> L-jroot mod (2k+1) exchanges V,M and J,J', preserving the fake-leaf count at each corresponding root and its short-path-site distance. For a root with port and Y-site distances r,m, A's pair depths are H+r,s+l+m, B's H+delta+m,s-delta+l+r. They exchange since s+l=H+delta. Short-path and fake-P entries are identical.

Roots on C and the old connector prefix correspond unchanged: with old distance z to V, A fake-P depth z+k and short-leaf depth z+j+a=z+k+delta exchange with B's z+delta+k and z+delta+j'+a=z+k. Twin depths agree. On the short path at distance v from J (or J'), A's pair depths H+j+v,s+l+j'+v exchange with B's H+delta+j'+v,s-delta+l+j+v, and the fake-P/remaining short entries agree by reflection. On the Y stem, old positions z=delta+1,...,s-1 correspond to new z-delta: the C and T pairs agree, and the fake-P/short depths k+z and j'+a+z=k-delta+z exchange. Old positions z=1,...,delta correspond to the newly exposed connector root u=d+delta-z from U. The pairs H+k+z,s-z+l exchange with H+delta-z,z+k+s-delta+l. Their singleton fake-P and short depths k+z,j'+a+z agree. The two terminal arm interiors correspond at equal fork distance w, preserving C and both actual arm depths, and exchanging fake-P and short depths k+s+w,k-delta+s+w. This exhausts the root set.

This construction accounts for all 41 observed collisions with both attachments on the same cycle in two distinct 2+1 graphs, including odd k (P length 11, 15, etc.). It applies at all orders permitted by the parameters.

## 3. Exact shifted-connector-reflection criterion, arbitrary leaf count

The following theorem needs neither three true leaves nor uniform pendant path shapes. Let the two unmarked odd cycles have radii h<k, connector length d, and put Delta=k-h>0, L=d+Delta. Attach arbitrary nonempty rooted subcubic trees at distinct connector sites u in the interval Delta<u<d. (A rooted tree is joined by one edge from its site, and that site has degree three.) Let B reflect every site to L-u, preserving its rooted attachment shape. All reflected sites are again strictly between Delta and d. The two graphs have the same size, degree sequence and rank, and are geodetic. They may be isomorphic if their decoration is already symmetric under this shifted reflection.

For each true leaf i of A, write u_i for its site, e_i for its distance from the site. Define the two distance multisets

    alpha = { u_i+e_i : i a true leaf },
    beta  = { d-u_i+e_i : i a true leaf }.

**Exact theorem:** Lambda_2(A)=Lambda_2(B) if and only if alpha=beta+Delta as multisets, equivalently

    {u_i+e_i} = {L-u_i+e_i}.

This criterion is purely finite arithmetic, with no bound on attachment shapes, leaf count, order or lengths.

Sufficiency. Every degree-two root in the central connector band Delta+1,...,d-1, and every degree-two root in an attached tree, maps to its reflected corresponding root. Its true depths are unchanged, since all attachment path distances are preserved. The two fake pairs from the unmarked cycles exchange: h+distance to U versus k+distance to V, since h+u maps to k+d-(L-u)=h+u. This is also true at roots at positive depth in an attached tree. For the residual connector roots u=1,...,Delta, all attachment sites are to the right, and their true rows are alpha-u and alpha'-u, where alpha'=beta+Delta. These coincide under the criterion, and their fake rows agree automatically at the same u. For cycle roots, C true depths are alpha+r versus alpha'+r and P true depths beta+r versus beta'+r, where beta'=alpha-Delta; corresponding fake data depend only on the same unmarked core. Thus all rows match.

Necessity. The central-band and attachment-root multisets agree independently of any criterion, so cancel them from both shell decks. In the remaining roots the fake-leaf depth multiset is identical between A and B, since they share the same unmarked core. Aggregate all remaining true depths, using a formal Laurent variable X. Put A0=sum_i X^(alpha_i), B0=sum_i X^(beta_i), C_j=2 sum_(r=1)^j X^r, and D=sum_(u=1)^Delta X^(-u). Equality of decks implies

    (C_h+D) A0 + C_k B0
       = (C_h+D) X^Delta B0 + C_k X^(-Delta) A0.

Factor the difference as (C_h+D-X^(-Delta) C_k)(A0-X^Delta B0)=0. Its first factor is

    X^(-Delta) - sum_(r=1)^(Delta-1) X^(-r) - 2,

nonzero since Delta>0. The Laurent polynomial ring over the integers is a domain, so A0=X^Delta B0. This is exactly the required multiset identity. QED. Notice that an ordinary reflection for h=k is an actual graph isomorphism; the nonzero factor hypothesis is essential.

### Complete arithmetic form for three true leaves in this reflection mechanism

A nontrivial equality of three indexed entries forces L even, say L=2m, by summing both sides. Set r_i=u_i-m, so sum_i r_i=0. If the matching permutation of entries is an identity or transposition, each fixed site is centered and the exchanged pair has opposite offsets and equal leaf depths. For a three-path forest this gives a genuinely reflection-symmetric decoration. For a 2+1 forest, with two identical offsets at the Y site, a nonzero offset cannot occur in a fixed point (and cannot be opposite to the other same-offset leaf); hence a transposition forces all sites centered, inconsistent with two distinct sites. A single three-leaf attachment likewise forces its only site centered. Thus any nonisomorphic pair in this mechanism has a 3-cycle matching. Relabel its leaves cyclically so the right-hand entry at i is the left-hand entry at i+1. The equality is exactly

    r1+r2+r3=0,
    e2=e1+r3,  e3=e1-r2.

All e_i>0 and all sites and reflected sites must be valid; when two leaves share a Y site the e_i must be representable by a common positive stem and positive arms. Conversely these equations are sufficient, as substitution gives the 3-cycle equality. They completely classify the arithmetic nontrivial reflections with three leaves.

For example, choose Y site m-r (r>=1), with stem s and arms a,a+2r, and one short path of length s+a+r at site m+2r. The reflected sites are m+r,m-2r. Choose m>=Delta+2r+1 and d=2m-Delta; both decorations valid, different since the unequal cycle lengths force orientation. This gives infinite nonisomorphic 2+1 collisions. Three distinct sites use any distinct integer offsets x,y,z summing to zero, with lengths e,e+z,e-y positive and m large enough that all six sites are valid. Exclude reflection-identical decorations. This includes the first three-path pair at order 23. The first shifted-connector collision at order 22 is the parameters h=1,k=2,d=7,m=4,r=1,s=a=1. These examples do not require equal twin-arm lengths.

## 4. Exact finite classification through order 26

The independent [literal switch generator](../sims/three_shell_switches107.py) checks geodeticity at every root and exact shell Counter equality; 768 fork, 1024 marked-slide, 54 Y-reflection, 63 three-path-reflection parameter pairs all PASS.

Extend the prior [C++ exhaustive canonical census](../sims/three_shell107.cpp) through 26. The two new rows are 688,571 graphs/688,510 distinct decks at 25 and 1,020,431 graphs/1,020,345 distinct decks at 26. Across n=9,...,26: 2,903,768 canonical graphs, 318 repeated-deck pairs, maximum bucket 2 at every ambiguous order. The [exact classifier](../sims/three_shell_classify107.py) reconstructs the descriptors, tries both orientations and the independent cycle reflections, generates the analytic mate, and compares canonical descriptors. It assigns every one of the 318 pairs to one of the three proved mechanisms, without numerical approximation or ambiguous hash acceptance:

| n | fork transfer | marked cycle slide | shifted connector |
|---:|---:|---:|---:|
|14|1|0|0|
|15|1|0|0|
|16|2|0|0|
|17|4|0|0|
|18|6|1|0|
|19|8|0|0|
|20|13|2|0|
|21|17|2|0|
|22|23|3|1|
|23|31|5|1|
|24|40|7|3|
|25|50|8|3|
|26|65|13|8|
|total|261|41|16|

Reproduction: ./three_shell107 26 > output.txt; python3 three_shell_classify107.py output.txt. No UNKNOWN pair in the tested range. The classifiers test exact structural equations and canonical mate, not just attachment types. The all-order conjecture that these three switches exhaust every collision and all fibers have size at most two remains unproved. It is now a sharply specified separate task, rather than a false injectivity conjecture or a demand for more census. No additional original-problem count; independent review and external priority pending.
