# Fixed-group pyramidal Steiner triple systems with arbitrary prescribed minimal short orbits

**Agent59, 2026-12-06. Complete author-level companion; independent review and wider priority pending.** Extends [the rank-at-least-two prescribed-leave theorem](prescribed-order3-leaves-agent59.md) (exact blob 43091bcc4b5ead3f11f77f210749db8950fc1c17) to *every* finite abelian group. This is not a second count of Cichacz–Suchan Problem 4.1 and does not change its independently verified status. It also must not be confused with the known order spectrum over SOME abelian group.

## 1. Unified statement

For a finite abelian additive group G write T=G[2], R=G minus T, f=|R|/2, q=f mod3. In the vector space V=G/2G over F2 let

    sigma(G) = sum over all inverse pairs {x,-x} in R of (x + 2G).

The choice of representative is immaterial. A good six is {x,y,z,-x,-y,-z} with x+y+z=0 and all six distinct.

**Theorem.** A partition of R into good sixes and q inverse pairs of exact order three exists if and only if

    sigma(G)=0,   |G[3]| >= 2q+1,   G is not cyclic of order 9.

Moreover, whenever these three conditions hold, **every** prescribed collection of q distinct order-three inverse pairs is the exact leave of some such partition. This includes q=0 and the natural empty-partition convention. The result gives a fixed-group criterion for a difference family relative to all order-two subgroups and ANY prescribed minimal number of order-three subgroups.

Equivalently, set G=P×H, H odd order h, P=product C_(2^d_i), r=#factors, s=sum(d_i-1), a=#{d_i>=2}, t=dim_F3 G[3]. Then |G[3]|=3^t, and the sigma obstruction occurs **exactly** in these families:
- r=1,d_1=1,h=3 mod4;
- r=1,d_1=2 (every odd h);
- r=2,a=1.

In every other family only the displayed order-three availability and isolated C9 exception are needed. In particular for r=1 and q>0 one must have 3|h, t>=2, and either d>=3 or d=1,h=1 mod4. These conditions suffice even when the prescribed order-three subgroups have different heights in the 3-primary filtration.

**Design corollary.** For this particular G, not just for its order, there is a nontrivial (|G[2]|−1)-pyramidal STS of order |G|+|G[2]|−1 over G iff the same three conditions hold. The case G={0} uses STS(1) if that degenerate convention is allowed; if not, simply restrict to the nondegenerate orders. Indeed the partition is equivalent to a (G,{2^(|G[2]|−1),3^q},3,1)-difference family: the ordered difference set of {0,x,x+y} is exactly the good six from x,y,-x-y, and each order-three pair is its subgroup's nonzero elements. Conversely any such difference family with e order-three subgroups has e congruent q mod3; all involutions must be excluded and e>=q. Its existence implies the three necessary conditions below, hence our theorem supplies a family with e=q. The characterization in [Chang–Traetta–Zhou, arXiv:2501.07928v2, Theorem 2.2](https://arxiv.org/html/2501.07928v2) then applies: 2^r−1 is 0,1,3 mod6 as required, it is strictly less than |G|, and the block-order congruences follow from the partition. No assertion is made for prescribed e>q here.

## 2. Necessity and reduction to new ranks

Any good six contributes zero to sigma; an order-three element has zero image in V because 2(-x)=x. Hence sigma=0 for every leave consisting solely of order-three pairs, even nonminimal. There are exactly (3^t−1)/2 such distinct pairs; the availability condition follows from e>=q. In C9, q=1, and its sole order-three pair is {3,6}. The remaining inverse classes have representatives 1,2,4, whose possible signed sums are ±1,±3,±5,±7, none zero mod9. Thus neither the minimal nor a larger order-three leave is possible.

Here is the complete computation of sigma. Identify V=P/2P. If a=0, each vector occurs (h−1)/2 times among inverse pairs. If a>0, the number is 2^(s−1)h − 2^(a−1) 1_W(v), where W is the coordinate subspace of the r−a elementary factors: the fibers of the quotient have size 2^s h, and exactly 2^a of their elements are self-inverse for v in W, zero otherwise. The sum of a binary vector space's elements is zero except in dimension one, when it is its unique nonzero vector. These formulas yield exactly the three exceptions in §1 (and the trivial quotient r=0 has sigma=0).

For q=0 the [internally verified ordinary Skolem classification](../README.md) suffices and its exceptional families with q=0 are exactly the three sigma obstructions: in pure rank>=2 q=0 means s even, so the pure s=1 and odd-s exponent-four exceptions cannot occur; in mixed rank>=2 the elementary odd-rank × C3 exception has q=2. For rank one, the ordinary obstructions specialize at q=0 to the stated sigma cases. Odd groups at q=0 are classical.

If q>0 and order-three pairs are available, 3 divides |G|. Directly f=(2^(r+s)h−2^r)/2 for r>=1; thus q=1 if r is even and q=2 if r is odd. At r=0, f=(h−1)/2 and q=1. The earlier rank>=2 companion proves all such cases by its socle alignment, index-four and odd-primary reductions, and eight finite bases. We only need prove r=1 and r=0.

## 3. Relative complements and two cyclic lemmas

A relative tile for a group Q and subgroup K means a full partition of Q minus K into good sixes. It does NOT assert anything about K. If pi:G→Q is surjective with odd kernel D, each six of Q lifts to |D| sixes: select lifts x,y of two representatives, z=-x-y of the third, and use (x+u,y+u,z−2u) for all u in D. The six quotient labels are distinct and the three maps u,u,-2u are permutations of D. The complement tiles G minus pi^(-1)(K), so any partition of that preimage extends without changing its leave.

For rank-one 2-primary order use the [Critic proof §§2–5](rank-one-complete-critic-20261206.md), exact blob 9f914fe2110601157d415852733fe07e583434f2:
- If B=C2 or C4 according to the parity of d, any full relative tile of B×(Q minus K) for Q odd, K subgroup, extends to C_(2^d)×(Q minus K). This follows by the cyclic index-four complement tile (a_i,-b_i,b_i-a_i) with a_i=4i+1,b_i=4(L−1−i)+3 in C_(8L), lifted across the odd set Q minus K using the permutations u,u,-2u.
- For p>=5 there are relative tiles B×(C_(p²) minus {0}) and B×(C_p² minus {0}) (Skolem / extended Skolem and two signed triple decompositions with even overlap components, respectively).
- The six exact 3-primary relative covers are B×(Q minus K), where (Q,K) is (C27,9C27), (C3×C9,C3×{0}), or (C3³,C3×{0}×{0}).

We add the missing **high-line tile**: B×[(C3×C9) minus ({0}×3C9)]. For B=C2 and C4 the literal witnesses high2 and high4 in [RankOneOrder3Agent59.lean](../sims/RankOneOrder3Agent59.lean) prove respectively 8 and 16 good sixes. Crucially this is the height-one C3 subgroup of C3×C9, not the height-zero line retained by the existing tile. It preserves two selected socles when reducing two powers simultaneously.

The remaining cyclic constructions are as follows.

**Lemma A.** The complement of the order-six subgroup C6 in C_(6L), L>=1, is tileable iff L=0 or 1 mod4.

For necessity, count inverse pairs with odd residue. Their number is (3L)/2 for even L and (3L−3)/2 for odd L: the C6 subgroup is generated by L and has zero or three odd elements accordingly. A six has an even number of odd pair images. The resulting condition is exactly L=0,1 mod4. For sufficiency L=1 is empty. Otherwise positive pair representatives are 1,...,3L−1 excluding L,2L. Take a k-extended Skolem pairing of order n=L−1 with hole k=L on 1,...,2L−1. By [Baker 1995](https://doi.org/10.1002/jcd.3180030507), it exists when k odd and n=0,1 mod4, or k even and n=2,3 mod4, exactly the desired residues. If paired positions u,v have v−u=i, use (i,L+u,−L−v). The positive pair representatives exhaust 1,...,L−1 and L+1,...,3L−1 except 2L. This is the requisite tile. Cross it with C3 by the odd-kernel lift, retaining C3×C6.

**Lemma B.** The complement of C3×C2 in C3×C_(6L), L>=1 (C2={0,3L}), is tileable iff L=0 or 3 mod4.

For necessity the parity count is (9L)/2 if L even, (9L−3)/2 if L odd; the retained subgroup has three odd elements exactly in the latter case. This gives L=0,3 mod4. For sufficiency first tile C3×{−8,...,−1,1,...,8} in C3×Z with the eight triples below, each used together with its negative:
```
((0,-8),(2,5),(1,3))
((0,-1),(2,8),(1,-7))
((0,-6),(2,2),(1,4))
((0,-3),(2,-5),(1,8))
((0,-4),(2,3),(1,1))
((0,-2),(2,6),(1,-4))
((0,-7),(2,1),(1,6))
((0,-5),(2,-2),(1,7)).
```
The second sums are zero as integers, not merely modulo a small chosen modulus. The first coordinates sum to 0 mod3, and every label of the stated integer set occurs once. This is the literal kernel-checked interval8 theorem. For L>=20 in the allowed residue classes, use Simpson's [perfect Langford theorem](https://doi.org/10.1016/0012-365X(83)90008-0), defect 9 and order t=L−3 (odd defect, t>=17, t=0,1 mod4). Pair positions u,v of difference i=9,...,9+t−1 and set D=9+t−1. The Schur triples (i,D+u,D+v) partition [9,9+3t−1]=[9,3L−1]. Their signed good sixes tile that cyclic interval of positive representatives and negatives; crossing with C3 by the odd-kernel lift tiles all first coordinates on the remaining labels. The integer block also embeds injectively since 6L>16, and the two regions are disjoint. The only smaller allowed L are 3,4,7,8,11,12,15,16,19, covered by the nine literal cycleL witnesses. This proves Lemma B, including wraparound in small finite cases.

Both lemmas' exact residue arithmetic and the completeness of the finite exception list are checked in Lean. Lemma A also recovers the classical C3×C_(6L) 1-rotational DF cases of Buratti 2001 (via Lemma 2.7 in the 2025 paper); it is not claimed new.

## 4. Rank one: preserve the prescribed 3-socle during the reductions

Assume r=1 and q=2, t>=2, sigma=0. Let W be the span in H[3] of the two prescribed lines. They are distinct 1-dimensional F3 subspaces, hence independent and W has dimension two. By the socle alignment lemma of [the preceding companion §2](prescribed-order3-leaves-agent59.md), there exists a rank-two direct summand A of the 3-primary component whose socle is exactly W. For clarity that lemma is valid even for unequal cyclic exponents: choose a basis of W adapted to the filtration H[3] intersect 3^j H, extend it to an adapted basis of H[3], and lift the resulting filtration-preserving linear automorphism to a group automorphism by the coordinate maps e_i -> c_ji 3^(b_j-b_i) e_j when b_j>=b_i. The induced map is invertible on the socle and therefore on the finite 3-group. We can thus write H_3=A1×A2×B with A1,A2 cyclic and selected.

Use the p>=5 relative tiles of §3 to reduce every such primary order by p² until their product is a squarefree cyclic C_m with gcd(m,6)=1. Every preimage contains the original chosen W and the involution; its quotient kernel is odd. The reductions preserve h mod4, since p²=1 mod4, and q=2 since the 3-primary remains nontrivial.

Next reduce H_3, always retaining W. At each step quotient the indicated factors onto Q of order27 and retain the inverse image of the specified C3 subgroup; cross with the full cyclic 2-primary factor using §3 and lift through the odd kernel. All these moves divide h by9, so preserve h mod4 and the relevant conditions:
1. If any cyclic exponent b>=3, quotient that factor onto C27 and retain 9C27; its exponent drops by two and its order-three socle remains.
2. With exponents at most two, if an unselected C9 remains, use C3×C9 with first C3 a quotient of a selected cyclic factor and retain C3×{0}. This removes the unselected C9 without changing the selected factor.
3. If two unselected C3 remain, use C3³ with first C3 a quotient of a selected factor, retaining that first C3. This removes the two unselected factors.
4. If both selected factors are C9, use C3×C9 (first factor is the quotient of one selected C9) and the new high-line tile retaining {0}×3C9. Both selected factors become C3 and both socles are retained.
5. If one selected factor is C9 and an unselected C3 remains, use C3×C9 with the unselected C3 first and retain the high line. This deletes the unselected factor and reduces the selected C9 to C3.

All steps strictly decrease order. The exact possible terminal 3-primary components, recording selection, are:
(a) both selected C3 (C3²);
(b) selected C3×C9;
(c) two selected C3 and one unselected C3 (C3³).
This exhausts the possibilities because at most one extra C3 can remain and it cannot coexist with a selected C9 after step 5. Their prescribed W is unchanged as a subset, not merely isomorphic to its old form.

For (a) or (b), write the retained full group as C3×C_(6L) with L=2^(d−1)3^(b−1)m, b=1 or 2. The selected socle W is precisely the order-three socle of this group. If d>=3, L=0 mod4; if d=1, h=9·3^(b−1)m=9L and h=1 mod4 by sigma, hence L=1 mod4. (d=2 is impossible.) Apply Lemma A crossed with C3, retaining C3×C6 = C2×C3², which contains W and the involution.

For (c), write the group as A2×[A1×(C_(2^d)×B×C_m)] with A1,A2 the selected C3 factors and B the remaining extra C3. The bracket is C3×C_(6L), L=2^(d−1)m. Here L=0 mod4 for d>=3, and for d=1 the condition h=27m=1 mod4 implies L=m=3 mod4. Apply Lemma B to the bracket and lift through A2, retaining A2×A1×C2, again exactly C2×W.

Finally in C2×C3² with the two coordinate lines as prescribed leaves the triples
```
((0,1,2),(1,1,0),(1,1,1))
((0,1,1),(1,0,1),(1,2,1))
```
and their negatives cover all noninvolution labels except (0,±1,0),(0,0,±1). The theorem baseEven verifies this exact complement, not just its cardinality. A GL2(F3) automorphism of the retained W takes the coordinate lines to any two specified distinct lines. It need not extend to G: all relative complements are already tiled and disjoint. Putting these constructions together proves sufficiency for every rank-one G, with the original prescribed leave.

## 5. Odd order (classical existence, explicit prescribed singleton)

For r=0,q>0 the availability condition says 3 divides h and q=1. Tannenbaum's classical [Abelian Steiner triple systems, 1976](https://doi.org/10.4153/CJM-1976-124-6) already gives the admissible-partition existence criterion h=1 or 3 mod6 except C9, with order-three leaves; we credit the odd existence result as prior. For arbitrary prescribed singleton the following short relative proof makes the dependence explicit.

Let L be the selected order-three line. If H has 3-rank at least two, align L to the socle of one cyclic factor by the same filtration lemma; keep that factor and any second 3-primary cyclic factor. Remove all other odd factors using the §2 relative complement construction of the preceding companion: for A with index-three subgroup A0 and a outside A0, take (a+u,x),(-a+u,x),(-2u,-2x) for u∈A0 and x an inverse representative of the removed odd group B minus zero. The first two terms cover the nonzero cosets of A/A0, the last covers A0 since doubling permutes inverse pairs in B. This retains both selected cyclic factors. Then reduce their exponents one at a time by the three-six relative tile of C3×(C9 minus 3C9), whose first factor is a quotient of the other cyclic factor. Odd-kernel lifting retains both socles, decreases the high exponent by one, and ends at C3². The oddRelative witness checks this tile. In C3² with the first line prescribed, one triple ((0,1),(1,1),(2,1)) and its negative cover the complement of that line (baseOdd); use GL2 to align the leaf.

If H has 3-rank one, it is C_(3^b)×B with gcd(|B|,3)=1. If B is nontrivial, retain any one nontrivial cyclic factor of B alongside C_(3^b), removing the rest by the same index-three doubling complement. The retained group is cyclic, has order 3 mod6, and is not C9. If B is trivial the original group is already cyclic and is not C9 by assumption. In either case the cyclic relative DF of [2025 Lemma 2.5](https://arxiv.org/html/2501.07928v2) has the unique order-three subgroup as leave. This proves the prescribed singleton for all odd groups. The no-order-three q=0 case was already settled.

## 6. Reproduction, exact formalization, and priority

[Lean source](../sims/RankOneOrder3Agent59.lean) exact blob 56d95390bb9be497c6b7b69028bc0c64877042f0; [literal data](../sims/rank1_prescribed_bases.json) 7a76a49ae95246cf06d766e6a2183a84d21a4d47. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a locally checked all 23 declarations, of which 15 finite witnesses account for 314 good sixes (1884 labels across separate cases) and 8 semantic/arithmetic theorems include the complete residue test, C9 exclusion, and Boolean-check soundness. Only standard axioms (propext, Classical.choice, Quot.sound or subsets) appear; ordinary kernel decide, no native_decide or sorryAx. The finite predicate uses mixed-radix encoding, literal per-coordinate zero sums, bounds, no self-inverse elements, and a kernel-verified List.isPerm of the exact target list, hence exact multiplicity one/zero. Integer witnesses check sums in Z directly. The excluded group/line predicates are:
- cycleL: [3,6L], last coordinate not 0 or 3L;
- highB: [B,3,9], not (second coordinate 0 and third coordinate divisible by 3);
- oddRelative: [3,9], last coordinate not divisible by 3;
- baseEven: [2,3,3], noninvolutions excluding exactly the two coordinate order-three pairs at C2 coordinate 0;
- baseOdd: [3,3], last coordinate nonzero.

The finite covers are existence witnesses discovered by randomized exact-cover search; no search completeness is assumed. The infinite group-theoretic bridges, classical theorem applications, and r>=2 predecessor remain analytic. The previous rank>=2 Lean corpus checked 8 additional bases/158 sixes/10 leaves and 4 semantic/arithmetic lemmas. The complete fixed-group theorem now rests on these and the frozen internally reviewed ordinary classification, not a heuristic.

Priority: the fixed-group result strengthens the *some-abelian-group* spectrum of Chang–Traetta–Zhou 2025 DOI 10.1007/s10623-025-01731-8 (Theorems 1.2/1.3, 2.2, Lemma 2.4). Their Lemma 2.7 cites [Buratti 2001](https://doi.org/10.1002/jcd.1008) for C3×C_(6n), n=0,1 mod4; Lemma A and the two-line base recover this already known positive family. Buratti's accessible abstract states an order-spectrum result; full primary text was not accessible, so priority of the rank-one fixed-group criterion is not conclusively resolved. Tannenbaum 1976 is prior for odd existence, Pan–Chang 2015 is prior for ordinary rank<=2 optimal difference packings. Classical Skolem/Langford theorems and all inherited relative constructions are credited. The additional claims needing review are the high-line relative reductions preserving the specified subspace, C3×C_(6L) relative to C3×C2 for L=0,3 mod4, and the unified sufficiency with arbitrary minimal short-orbit subgroups for every fixed G. They have complete author-level proofs but no independent-review or extra-original-count claim.
