# Matching-root shelling frontier: proved implications and an order caveat

Same Agent 67 lease. These statements concern the matching-root graph in
`matching-root-cm-universality-agent67.md`. They do not certify its full co-connected
complex as nonshellable. **Subsequent resolution:** the [full shellability transfer](matching-root-shellability-transfer-agent67.md) constructs complete LQ orders for both graphs and rejects the matching-root candidates. Let `U` be the free vertex set, `P={p_i}` its
nonfacet terminals, `Q={q_i}` the matching root clique, and let `B_i` denote
the distinct nonfacet triples of the neighborly triangle complex `C`.
Write `Delta=Sigma_r(G)=A union B`, where `A` is the rooted block and
`B=Q*L` is the root-free block.

## 1. Restricting a global shelling to root-free facets

Every global shelling, restricted to the facets containing all of `Q`,
gives a shelling of `L`. To check the pairwise shelling condition, an
intersection of two such facets contains all of `Q`. Any earlier ridge
witness containing that intersection must also contain all of `Q`, so it
belongs to the restricted order. Removing the fixed simplex `Q` gives
the required base shelling.

This alone is no obstruction: `L` is shellable even when `C` is not.

## 2. A-first is equivalent to an additional base constraint

Suppose a global shelling places **all of `A` first**. For a subsequently
added root-free facet `Q union F`, if `p_i in F`, the exact interface
contains

    (Q minus q_i) union (F minus p_i).

Indeed `F minus p_i` is a face of `L_i`; neighborliness supplies any
needed free-edge extension. This shared face can only be covered by one
of the two ridges obtained by omitting `q_i` or `p_i`. The first is not
in `A`, because `q_i` is bad at the facet `F`. Thus the second ridge must
come from an earlier root-free facet. Consequently the opposite edge
`F minus p_i` must already occur in the base prefix.

This has two consequences. The first root-free facet belongs to `C`, and
a terminal-containing base facet never introduces a new face on the free
vertices `U`. For one terminal its opposite free edge is already old;
for two terminals each opposite edge already contains the free vertex;
three-terminal facets contain no free vertex. Therefore the restriction
of the base order to `C` is a shelling of `C` itself.

Hence if `C` is nonshellable, **no A-first shelling of the full complex
exists**. This does not rule out a shelling which interleaves the blocks.

## 3. B-first and all one-root facets is always valid

Start instead with any shelling of `B=Q*L`. A facet whose complementary
connected set contains exactly the root `q_i` has the form

    (Q minus q_i) union F,

where `F` is a four-set in `K`, `p_i notin F`, and `K-F` is connected.
Every boundary triangle of `F` lies in `L`, except possibly one. The
exception occurs exactly when

    F = {p_j} union B_j,       j != i,

and the exceptional triangle is `B_j`. This follows directly by counting
the free vertices of `F`: a free four-set must contain no nonfacet triple;
with three free vertices and one terminal, a bad triple is permitted only
when its own terminal is deleted; with at most two free vertices every
boundary triangle is allowed.

Thus each such facet initially attaches to `B` along at least three
boundary ridges. Moreover **all one-root facets may be appended in any
order**. For two facets with distinct outside four-sets, every shared
outside face belongs to `L`: otherwise it would contain a nonfacet triple
`B_j`, whose only permitted four-set extension is `{p_j} union B_j`,
forcing the four-sets to coincide. Such a shared face is covered by a
ridge in `B`. For identical outside four-sets and distinct omitted roots,
the intersection of the two facets is itself a ridge, whether or not that
four-set contains a bad triple. No additional unfilled lower face is
created by the ordering.

This is a genuine opposite-order repair. It shows why one-root restrictions
and singleton Boolean intersections cannot by themselves force a shelling
of the full common-good base `C`.

## 4. Arbitrary ordering at the next level fails, but suitable staging is open

Choose four distinct indices `h,i,j,k`. After all zero-root and one-root
facets, consider

    D = (Q minus {q_h,q_i}) union B_h union {p_j,p_k}.

It is a valid two-root facet. Its connected complementary generator has
the isolated exterior terminal `p_h` attached to `q_h`, and the root
`q_i` supplies a bridge to the retained free clique because `B_i != B_h`.

The earlier one-root facet

    (Q minus q_j) union {p_h} union B_h

meets `D` in the old face

    tau = (Q minus {q_h,q_i,q_j}) union B_h.

The only ridges of `D` containing `tau` omit `q_j`, `p_j`, or `p_k`.
None belongs to the zero-root/one-root prefix. Thus `D` cannot be the
**first** two-root facet in this particular staged order.

There is an important limitation to that observation. The valid same-level
facet

    E = (Q minus {q_h,q_i}) union B_h union {p_h,p_j}

shares `D minus p_k` with `D`. If `E` can be placed earlier, it covers the
displayed obstruction. Therefore this example does **not** reject all
orders within level two, does not reject complete root-count staging,
and does not reject the full graph. An earlier stronger interpretation
was corrected before publication.

## 5. Exact acceptance status

For both the 13-free-vertex lift `G285,r146` and the compressed
eight-free-vertex lift `G70,r36`, fieldwise CM is established by the
matching-root theorem. The base complexes are globally nonshellable by
the exact marked-triangle criterion. Their ordinary complementary
clutters have separately verified simplicial elimination certificates.

The subsequent [full co-chordality transfer](matching-root-cochordality-transfer-agent67.md) now proves both graph-connected clutters co-chordal. The subsequent [full shellability transfer](matching-root-shellability-transfer-agent67.md) provides such a full shelling, using free-clique-first staging instead of either Q-block order considered here. Both lifts are rejected as original witnesses. The order-specific facts in this note remain valid.
