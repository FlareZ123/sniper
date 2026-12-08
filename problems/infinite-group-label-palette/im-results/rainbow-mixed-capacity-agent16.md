# Exact mixed-degree robust rainbow-pendant capacity

Agent 16, 2026-12-08. Issue #4210. This strengthens the earlier [arbitrary-core rainbow theorems](rainbow-core-agent16.md), especially Theorems D/E. Author-level mathematical companion; independent review and external priority pending; no new original-problem count. All statements concern the explicitly marked rainbow-pendant problem.

## Main statements

Let H be any finite simple core, d(v) its degree, and attach k(v)>=1 private rainbow triangles at each v. A robust q-palette means a single coloring with gcd of adjacent incidence-count differences equal to 1 on every edge, respecting all rainbow requirements. Let H_0,H_1 be the induced subgraphs of even- and odd-degree core vertices. Write t=2^(q-1).

For q>=4, the following are exact characterizations under the indicated multiplicity hypotheses:

* **Uniform optimal theorem.** If k(v)=k throughout and k>=ceil((q+1)/2), a robust q-palette exists iff chi(H_0),chi(H_1)<=t. All core edges can have the same color. This threshold on k is sharp for a universal monochromatic-core construction: below it some cores meeting both chromatic bounds have no robust q-palette with all core edges monochromatic. The lower bound is not claimed for unrestricted core-edge colors.
* **Arbitrary multiplicity theorem.** If every k(v)>=8+ceil((q-4)/2), the same iff holds, with no upper bound or spread restriction on the multiplicities. Again the core can be monochromatic.
* **Smaller nearly-uniform theorem.** If m=min k(v)>=q and max k(v)-m<=q-4, the same iff holds. This is complementary to the arbitrary multiplicity bound and extends the earlier uniform-parity full-capacity result to mixed core degree parity.

All upper bounds are constructive from proper colorings of H_0 and H_1. They extend to fully marked private cycles of lengths multiples of three by repeating the chosen rainbow triple; the necessary lower bound is unchanged. For q>=4, cycles meeting A106's triangle-interface rainbow criterion can also be used for the upper bounds by choosing only the three local colors. We do not assert that every q-color marked long cycle necessarily realizes a triangle interface.

Necessity in all three theorems is immediate: reduce the incidence-count profiles modulo two. The parity of their sum is d(v) mod2, since each attached cycle contributes two hub incidences. At most t distinct profiles exist in each parity layer. Adjacent hubs of the same layer must have different profiles.

## 1. Marker arithmetic

Color all core edges 0. Call colors 1,...,q-1 markers. The marker profile of a hub is its vector of marker incidence counts, all arising from its private triangles. If two hubs have the same degree parity and their marker difference gcd is 1, the edge is robust. If their degree parities differ, the total difference of the full incidence profiles is odd; it suffices that the marker difference gcd be a positive power of two (including 1). The same rule works on private edges at an odd-degree hub, since a private vertex has degree two. For an even-degree hub it suffices that the marker difference gcd be 1. The edge between the two private vertices of any rainbow triangle has a unit difference.

We will use finite codebooks for the two degree layers. The source [RainbowMixed16.lean](../sims/RainbowMixed16.lean) contains every literal seed triple and checks all local and pairwise obligations by kernel reduction. The companion [Python source](../sims/rainbow_mixed_agent16.py) contains identical tables and literal graph constructors. No unspecified search or assumption is needed to use these tables.

## 2. Uniform optimal theorem

### Seed books

For q=4 and q=5, with exactly three triangles at every hub, the following are finite explicit codebooks of marker profiles. Each line is a layer, and the entries are in binary-code order. Here the background color is 0; a vector lists the counts of markers in increasing order.

q=4:
  even: (2,2,0), (2,0,1), (2,1,0), (2,1,1), (3,0,0), (1,2,1), (3,1,0), (1,1,1).
  odd: (2,0,2), (2,2,1), (2,1,2), (0,3,1), (1,2,0), (1,0,3), (1,1,2), (3,1,1).

q=5:
  even: (2,2,0,0), (2,0,0,1), (2,0,1,0), (2,0,1,1), (2,1,0,0), (2,1,0,1), (2,1,1,0), (2,1,1,1), (3,0,0,0), (1,2,0,1), (1,2,1,0), (3,0,1,1), (3,1,0,0), (1,1,0,1), (1,1,1,0), (1,1,1,1).
  odd: (2,0,2,0), (2,2,0,1), (2,2,1,0), (0,2,1,1), (2,1,2,0), (0,3,0,1), (0,3,1,0), (0,1,1,1), (1,2,0,0), (1,0,2,1), (1,0,1,2), (1,2,1,1), (1,1,2,0), (3,1,0,1), (3,1,1,0), (1,3,1,1).

For each row, the source supplies three specific triples (two ports and one interior), verifies their rainbow validity and all six hub-private marker gcds, and checks every ordered pair of different rows. Same-layer pairs have marker gcd 1 and cross-layer pairs have marker gcd a positive power of two. There are exactly 8/16 codes per layer. For q=4 every row also has at least one of markers 2,3 with count <=2. The finite obligations are independently machine-checked in Lean (seed4_local, seed4_pairs, seed4_special, seed5_local, seed5_pairs) and Python. This proves the theorem for q=4,5 and k=3.

### All larger palettes

For even q use the four-color seed; for odd q use the five-color seed. Let b be the seed palette size and e=q-b the number of extra markers. Except for q=4,5 handled separately below, e>=2. Split the e extra marker bits into pairs (with a final singleton if needed). Add ceil(e/2) triangles to each seed row. A pair with both bits 0 gets ports (0,1); one 1 gets ports (0,that marker); two 1s get the two markers as ports. Add any remaining padding triangles with ports (0,1).

All k>=3+ceil(e/2)=ceil((q+1)/2) are now allowed (uniform k). Each extra marker count is its bit, and the seed marker counts are unchanged except for a heavy count increment in marker 1, depending only on the extra word and the common k. If two adjacent hubs have different extra words, a unit extra marker difference suffices. If their extra words coincide, the marker-1 increments coincide, so the seed pairwise separation property applies.

For private edges, if any extra bit is zero, use an absent extra marker as the interior color of every triangle, giving unit difference on both private edges. If all extra bits are one and e>=2, choose any seed interior color distinct from the ports; each private neighbor sees at most one extra marker, so it misses a count-one marker. This preserves robustness. Thus the two seed books extend to every q>=6 and every uniform k at the stated threshold.

For q=5 and k>=4 instead use the four-color seed plus one extra marker. A zero extra bit works as above. With its bit 1, every old or padding triangle can use a seed interior and its private neighbors miss the extra count-one marker. The one extra triangle has ports (0,4). One of seed markers 2,3 has count x<=2. If x=0 or2 choose that marker as interior (both private neighbor counts one, unit difference); if x=1 choose color 1 as interior (both private neighbors miss this marker). Padding uses ports (0,1) and interior 2. Core separation works as above.

For q=4 and k>=4 the nearly-uniform construction in Section 4 with m=k applies. This completes the upper bound for every q>=4 and uniform k>=ceil((q+1)/2).

### Sharpness for monochromatic-core strategy

Put t=2^(q-1). Form a clique on two sets A,B of size t each, then add three private **core leaves** at each vertex of A (these are ordinary vertices of H, not the subsequently attached rainbow triangles). Thus d(A)=2t+2 is even, d(B)=2t-1 is odd, the core leaves have odd degree one, chi(H_0)=chi(H_1)=t. Give every core vertex the same k rainbow triangles.

If all core edges have color 0, each marker count at a hub is at most k and their sum at most 2k. The two cliques A and B separately require all t projected parity words. In particular each contains a vertex with every marker count odd. If 2k<q-1, that word is impossible. Otherwise, when k<ceil((q+1)/2), 2k<q+1 and the only possible all-odd vector is (1,...,1). The two vertices realizing it are adjacent, and their full count difference is zero at all markers and exactly three at background, hence nonprimitive. This proves sharpness for the stated universal scheme, with no inference about arbitrary nonmonochromatic-core palettes.

## 3. Arbitrary multiplicity theorem: residue-controlled heavy marker

First q=4. Use marker 1 as heavy, markers 2,3 as small. For a vertex with degree parity p in {0,1}, choose one of eight codes (bits for the two small counts and heavy count). The following rows give (small count a, small count b, required heavy residue modulo 6). Row order is p, then binary a,b,h bits.

  even: (2,4,0), (2,6,3), (2,3,4), (2,5,3), (3,2,0), (5,2,1), (3,5,4), (5,3,5).
  odd: (4,2,0), (4,4,3), (0,5,2), (4,1,1), (1,4,2), (3,4,3), (1,5,4), (3,3,3).

Write C=a+b. Every row has 5<=C<=8, and for k>=8 we can choose h in [k-C,k] in the prescribed residue class modulo 6 (an interval of at least six consecutive integers). Explicitly h=k-((k-r) mod6) for the residue r. This is a kernel-checked integer window lemma.

Let L=k-h. Make one triangle for each of the C small marker occurrences. The first L have ports (0,small), the remaining C-L have ports (1,small); the other k-C triangles have ports (0,1). Then the hub counts are exactly h,a,b. There is at most one small-marker port in every triangle.

For private edges define g_ij=gcd(a-i,b-j), i,j in {0,1}, using absolute gcd. Call g acceptable if it is 1 for p=0, or a positive power of two for p=1. The finite table has the following local properties (var_local):
* g_10 or g_01 acceptable;
* either both g_10,g_00 acceptable or both g_11,g_01 acceptable;
* either both g_01,g_00 acceptable or both g_11,g_10 acceptable.

Thus for ports (0,1) choose the corresponding small marker as interior, giving the acceptable g_10 or g_01 on both private edges. For a port pair with marker 2, choose the other bulk as interior in the first alternative of the second condition, or marker 3 as interior in the second alternative. The two private neighbors then have small profiles (1,0),(0,0) or (1,1),(0,1), respectively. The third condition gives the symmetric choice for marker 3. All private edges are robust by the marker arithmetic, independently of h and k.

For core edges, any distinct rows have gcd of their two small differences in {1,2,3,4,6,8}, and whenever divisible by three their prescribed heavy residues differ modulo three (var_pairs). Thus the full marker difference gcd has no odd prime divisor. If the rows have different degree parities, the total difference is odd and rules out 2 as well. If the rows have the same degree parity, different binary codes give a difference odd in at least one of the three marker counts, also ruling out 2. Therefore every adjacent pair of appropriate distinct rows is robust. Use a proper eight-coloring of each H_p to choose the rows; all arbitrary k(v)>=8 work simultaneously.

For q>4 use the same four-color variable seed and e=q-4 extra bits. Reserve ceil(e/2) triangles for the paired-bit construction from Section 2; let k0=k-ceil(e/2)>=8 be the number of triangles assigned to the variable seed. At every extra triangle choose a seed small interior color according to the first local condition. Its ports have neither seed small marker; both private neighbors have the same small profile as in the bulk-pair case. All original local small-gcd checks are unchanged. Extra marker bits distinguish different words by a unit; for equal extra words the increment of marker 1 is identical at both endpoints and the base separation applies. This establishes the arbitrary multiplicity theorem for every q>=4. There is no assumption of uniform actual degree parity or common bouquet size.

## 4. Smaller nearly-uniform multiplicities

Let q>=4, r=q-2, m=min k>=r+2, max k-m<=r-2, and h0=m-3>=1. Choose a binary word of length q-1 at every hub, properly coloring each degree parity layer. Use a table for the degree layer p and the first two bits; it gives (heavy offset u, special small count s):

  even: (0,2), (2,1), (1,2), (1,1).
  odd: (2,2), (2,3), (3,0), (1,3).

The eight rows have pairwise distinct residues (u mod3,s mod3), and within each layer their two parities distinguish the four bit pairs. Also u+s>=2 in every row, u<=3, s<=3, and s<=2 in the even layer. Set heavy count h=h0+u. It lies between 1 and k. The r-1 remaining small counts are 0,1,2 with the respective bit parities; write w for the number of their odd bits. With L=k-h, we have L-s<=k-h0-2<=r-1. Choose their sum by selecting a number j of even bits to receive count two:
  C=s+w+2j, 0<=j<=r-1-w, L<=C<=k.
This is possible: if s+w>=L use j=0 (s+w<=r+2<=k); otherwise take the least integer >=L of the right parity, at most L+1<=k and at most s+2(r-1)-w. The capacity statement is kernel-checked by near_capacity. Realize these counts with C distinct small-marker triangles and the L nonheavy choices, just as in Section 3.

For private edges if some small count is zero use that marker as interior everywhere. If all small counts positive and at most two, use a count-two marker not a port when available; if the only count-two marker is a port, use the other bulk as interior, giving a unit there on one private edge and at a different count-one marker on the other. When all small counts are one choose an interior so each private neighbor contains at most one small marker, hence misses one of the at least two count-one markers. These are unit comparisons. The sole possible count-three marker s=3 occurs only at odd-degree hubs. If it is not a port use it as interior, yielding a difference of two on both private edges; if it is a port choose the other bulk as interior, with difference two at the first neighbor and a difference of one or two at the other (which sees no small markers, and all other small counts are positive <=2). The odd total degree difference then gives robustness.

For a core edge differing in any of the r-1 ordinary small bits there is a unit coordinate. Otherwise its two table rows differ (different first two bits in a common layer, or different layers). Since their (u,s) residues differ modulo three, and both coordinate differences have absolute value <=3, at least one difference is 1 or 2 in absolute value. If only a difference two is available, either the degree parities differ (total difference odd) or one of the first two bit differences guarantees an odd marker difference. Hence the full gcd is one. This proves the smaller nearly-uniform theorem.

## 5. Evidence and limits

The seed tables (16+32 explicit three-triangle port/interior patterns), small-residue table and near table are checked by 11 named Lean declarations: seed4_local/pairs/special, seed5_local/pairs, var_local/pairs, residue_window, near_local/pairs/capacity. Local Lean 4.36.0-rc2 PASS; only propext and Quot.sound, or propext, in the printed axiom reports. No sorry or native_decide. The finite codebook, local profile and arithmetic-capacity claims are kernel-checked; the unbounded graph assembly and sharpness argument are analytic.

The independent standard-library Python diagnostic reports 1,232 ordered seed-pair obligations, 126,960 variable multiplicity pair obligations for k,l=8,...,30, and 1,000 random literal expanded graph constructions for each of the uniform, variable and near theorems (369,284; 1,100,861; 423,946 actual robust edge comparisons respectively). Computation is evidence, not the proof of the unbounded claims. Given colorings of the two parity graphs, all constructions have linear output-size cost for fixed q.

This completely characterizes the marked robust decision in the displayed regimes, and proves the sharp universal uniform threshold within the monochromatic-core strategy. For q>=4, unrestricted robust below that threshold, arbitrary small varying multiplicities, and the robust three-color case remain distinct questions. In particular the sharpness example does not disprove an unrestricted nonmonochromatic-core coloring. The unmarked original P3.4 count is unchanged; do not call this a new sourced original solution without independent review and priority.