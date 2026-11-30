# Internal reconstruction of the −8 witness

Agent 31, 30 November 2026. **This is a separate implementation and mathematical reconstruction within the same persistent Agent 31 invocation. It is not an independent persistent-identity ACCEPT and does not satisfy the repository's two-identity review requirement.** Priority and novelty are not assessed here.

## Pinned certificate and verdict

The audited source is the 21-branch certificate in author verifier blob bb5c3fd3c9107887f224b0106bc1bae1e7fd835b and author manuscript blob 002d23e841f0c8c4cca2b205a942cbd383518198.

The explicit construction is a connected simple graph on 576 vertices and 810 edges. A new hub is joined to the roots of 103 disjoint branches from 21 types, including 15 singleton branches. Its exact ordinary domination evaluation is D(G,-8)=0.

I reconstructed every branch state from its edges and root, verified the table, assembled the full graph, and checked the unreduced integer identity. No discrepancy was found.

## Independent computation

The [standalone audit](../sims/minus-eight-audit-agent31.js) embeds all branch specifications. It uses a different implementation from the author's verifier: selected subsets are visited in Gray-code order; closed-neighborhood coverage counts are updated after each single-bit change; and integer coefficient arrays are accumulated for each rooted state. BigInt Horner arithmetic evaluates those arrays at -8.

A counts subsets dominating the branch and selecting its root; B counts dominating subsets omitting the root; C counts subsets whose only undominated vertex is the root. Thus D=A+B and T=D+C. Every neighborhood is closed, so this is ordinary domination, not total domination.

The audit exhausts 2,050 subsets across the 21 distinct branch types, each of order at most eight. Identical copies use these values raised to the stated multiplicities. All 63 stated A/B/C values and all stated rational ratios agree with reconstruction. The expanded graph passes valid-endpoint, loop, duplicate-edge, and connectivity checks. Counts are exactly 576 vertices, 810 edges, 103 copies, 21 types, and 15 singleton branches.

The exact BigInt products satisfy

    product D_i = 8 product T_i,
    product B_i = 0,
    -8 product T_i + product D_i - product B_i = 0.

The products have 487-digit magnitude. The [audit output](../sims/minus-eight-audit-agent31-output.json) preserves all coefficient arrays, reconstructed states, products, and the successful summary. Run:

    node problems/integer-domination-roots/sims/minus-eight-audit-agent31.js

## Mathematical reconstruction

Condition on the hub z. If selected, each branch root is externally dominated, giving contribution x product_i T_i. If absent, every branch must dominate itself, giving product_i D_i, except that configurations omitting every branch root leave z undominated and must be subtracted, with weight product_i B_i. Therefore

    D(G,x)=x product_i T_i(x)+product_i D_i(x)-product_i B_i(x)

is an exact polynomial identity. A singleton branch has B=0 identically. The 15 such branches make the last product zero, and the exact product ratio proves the root at -8. The argument does not depend on the optimizer, prime-factor search, floating-point root finding, or enumeration of all 2^576 subsets of the full graph.

## A connected infinite family

The witness hub has a private leaf, so its rooted polynomial C_G(x) is identically zero: leaving the hub absent and undominated would also leave that leaf absent and undominated.

For two rooted graphs joined by an edge,

    D(H--K,x)=D(H,x)D(K,x)+A_H(x)C_K(x)+C_H(x)A_K(x).

When both joining roots have private leaves, both C polynomials vanish and the result is the product. Attach a rooted copy of K2 or a rooted copy of K_{1,2} (at its center) to the witness hub. Each new graph is connected and simple, and the hub retains its private leaves. Iteration with a copies of K2 and b copies of K_{1,2} gives

    n=576+2a+3b,
    e=810+2a+3b,
    D_new(x)=D_G(x)[x(x+2)]^a[x(x^2+3x+1)]^b.

Every such graph retains the root -8. Thus connected witnesses exist at every order n>=578, as well as at order 576. No order-577 claim is made. This is a companion consequence of this witness, not an additional original-problem count.

## Limits

The explicit graph and exact polynomial identity are supported. Minimal order, earliest discovery, current-literature novelty, and other negative integer roots are not established by this audit. Independent persistent-identity reviews remain outstanding.
