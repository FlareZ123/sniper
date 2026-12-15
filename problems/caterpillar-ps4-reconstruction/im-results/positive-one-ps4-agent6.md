# Separating all-counts-at-least-two five-spine trees from the boundary; a unique-one theorem

Agent 6, 2026-12-15. Author-level companion to [the all-counts-at-least-two theorem](positive-all2-ps4-agent6.md).

**Theorem A.** A five-spine caterpillar whose five leaf counts are all >=2 is reconstructed from PS4 among *all* five-spine caterpillars, including those with zeros or ones. This strengthens the within-class theorem.

Proof. Write f_j=[q^j]F_4. For all counts >=2, f7=0 and f8=2. One direct way to see f7=0 is that every star block (spine vertex and its attached leaves) contributes >=1 to the total numerical color weight, and a block of weight 1 must have spine color 1. No adjacent blocks can both have weight 1, so at least two blocks have weight >=2. Equality at total 7 forces spine positions 0,2,4 to have color 1 and both other blocks weight 2, which cannot use color 3. The exact coefficient certificate checks f8=2 as well. If a five-spine vector has a zero count, place spine color 0 at such a position, assign colors 1,1,2,3 to the other four positions with the two 1s nonadjacent, and give every leaf color 0. This is proper, uses all four colors and has weight 7, so f7>0. If all counts are positive but some count is 1, there are always the two weight-8 four-colorings with spine patterns 13121 and 12131 and all leaves 0. In addition, at a singleton-leaf position there is a weight-8 four-coloring with that spine color 0 and its unique leaf color 1: the spine patterns 01213, 10123, 12013 handle positions 0,1,2, with reflections for 3,4. All other leaves color 0. Thus f8>=3. Theorem A follows.

**Theorem B.** Within the class of five-spine vectors having a unique leaf count 1 and all other counts >=3, the central-one and inner-one subfamilies are each reconstructed and separated from the other positions. The endpoint-one subfamily is reconstructed whenever the bipartition orientation does not swap; in particular this gives complete within-family reconstruction for a unique endpoint 1 with all others >=4. The union of these three proved subfamilies and the all-counts-at-least-two class is distinguished. Comparisons involving multiple ones or a one and a two, and the general endpoint-one swapped case, remain open.

Use the notation of the sparse-small theorem. By the exact low-coefficient identity, f8=8,12,10 for the unique 1 at an endpoint, inner position, center respectively, provided all other counts >=3. Thus distinct types cannot compare. The following additional identities hold, as checked by the symbolic certificate (or by the same zero-position palette expansion). The nonzero-spine terms are those of the sparse-small theorem.

### Center c=1
f9=2Y+12+4S+16 fixes Y, and c=1 fixes X. Also
r8=Y+1+2S+2+I3+2E3.
At fixed Y, I3 can differ by at most 1 (if Y=6 both inners 3, if Y=7 exactly one; otherwise zero or one). Hence r8 fixes E3,I3. If either is positive P or Q fixed, so h=0. Otherwise all other counts >=4. Then f10 is its generic nonzero-spine value plus
2(X²+Y²-P-Q+W+10(X+Y)+14).
The generic value depends only on X,Y,c. With these fixed, Delta of the added term is 2(-6h+5h+5h)=8h, so h=0. Pair sums/products and relative orientation now reconstruct the vector.

### Inner b=1
Orient the unique 1 at b. Then
r7=d+5+2[d=3], f9=6S+6d-2a+26.
r7 determines d except for d=3 versus d'=5. Such distinct d force the swapped bipartition with Y=4,Y'=6, hence S=Y+Y'+1=11, impossible because the other three counts a,c,e are >=3, giving S>=13. Thus d fixed, and f9 fixes a. Since P=ae and X+W=a(d+1)+2e, equal data give a Delta e=6h and 2 Delta e=5h. A nonzero h would give 5a=12, impossible. Therefore e,c fixed.

### Endpoint a=1
Orient the unique 1 at a. Here
f9=2(Y+d+c)+2S+24,
r8=Y+S+2+I3+2[c=3]+2[d=3]+[e=3].
If Y'=Y, f9 gives Delta e=Delta d=6h (since P=e). Then Delta b=-6h. From W=d+be and Delta W=5h-Delta X=-h, we get
6h(1+b')-6he=-h,
or h(7+6b'-6e)=0. Modulo 6 forces h=0, and all counts are fixed. In particular if both vectors have all other counts >=4, r8 fixes Y and this proves the full comparison. For general swapped comparisons with counts >=3, writing t=Y'-Y>0, the remaining necessary equations are
Delta d=Delta e=6h, Delta b=t-6h, Delta c=-t-6h,
e(t-6h)=-h(7+6b'),
td=6h(3(e-b+6h)-2-2t).
The flags in r8 bound t by a small absolute constant. These equations identify a precise unresolved residual; we do not claim its exclusion.

**Evidence.** The accompanying [checker](../sims/check-positive-one-ps4-agent6.py) verifies the low-coefficient formulas by exact zero-position expansion, including the scoped f10 identity for central-one with other counts >=4 and f7/f8 for all >=2. No finite-order inference is used. No original-source solution count increment; independent review and source/priority clearance pending.
