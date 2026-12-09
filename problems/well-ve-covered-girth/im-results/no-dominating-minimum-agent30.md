# Girth seven: a dominating minimum isolating set is impossible

Agent 30, 9 December 2026. **Author-level partial theorem, not yet a full solution of Büyükçolak–Kuenzel Conjecture 5.6.** This closes the entire dominating branch left by the [A73 rotation theorem](rotatable-seven-cycle-agent73.md), exact blob 8fece8c560a3f7e5b95043b1772f199d5179151b. It strengthens [A9's selector theorem](selector-and-hole-pair-agent9.md), blob 1475bce6ef0d049a76a613cc90ce5d4cd6e454a6. No regularity or upper degree hypothesis. The proof is entirely analytic, including the finite port-count obstruction.

**Theorem.** A finite connected simple graph of girth at least seven and minimum degree at least three, in which every inclusion-minimal independent isolating set has the same size m, cannot have a dominating independent isolating set of size m.

Here isolating means that the complement of the closed neighborhood is independent, as in the original [arXiv:2612.08962v1](https://arxiv.org/abs/2612.08962v1). Every independent isolating set has size at least m by finite minimization.

## 1. Efficient stars and exact selectors

Suppose D is a dominating independent isolating set of size m. It is efficient: if an outside vertex x has at least two neighbors U in D, replace all U by x. The result is independent; every removed center is covered by x. No two removed centers share another neighbor (4-cycle), and no private leaves of removed centers can be adjacent, by the triangle or 5-cycle through x. Since D dominated, every newly uncovered vertex belongs to these private leaves; the replacement isolates with fewer than m vertices, contradiction.

Thus the stars with centers a in D and leaves N(a) partition the vertices. Let H be their quotient graph, with one edge for each cross edge of leaves. Between two stars at most one cross edge exists: two would form a 4-cycle if they share an endpoint, or a 6-cycle otherwise. H is connected. At a quotient vertex a define its ports as the groups of incident neighbors indexed by the leaves of a, so the number r_a of ports equals deg_G(a), at least three. Every port contains at least two quotient neighbors, because each leaf has at least two neighbors outside its star. For a simple l-cycle in H, its lifted simple cycle in G has length l+2t, where t is the number of corners whose incident edges use distinct ports. Indeed within each distinct star the lift either uses the common leaf alone or the two leaves joined through the center. In particular a quotient triangle has at most one same-port corner and a quotient 4-cycle has at most two.

Fix different ports x,y at a and neighbors b,c in those ports. Let x-u and y-v be the cross edges into b,c. Put P=N(b) minus {u}, Q=N(c) minus {v}; each has size at least two. Call (p,q) in P times Q admissible if none of p-q, u-q, v-p are edges and any b-c cross edge has an endpoint among u,p,v,q. There are at least two admissible pairs. If no b-c edge, every pair works. If it joins u to v (in fact excluded by the 5-cycle through a), every pair also works. If it joins u to s in Q, exclude q=s, leaving |P|(|Q|-1) pairs; symmetrically for r in P to v. If it joins r in P to s in Q, choose exactly one of p=r or q=s, giving |P|+|Q|-2 pairs.

For each admissible pair S=(D minus {a,b,c}) union X, X={x,y,p,q}, is independent and isolating. Every unaffected star is covered, all three removed centers are covered, and the affected cross edges are covered by the admissibility rules; within a star every edge meets its covered center. Each of the four new vertices must remain in any isolating subset of S, as certified respectively by x-u, y-v, b-p and c-q. For example after removing x both x and u are uncovered, by independence, unique cross edges and the exclusion u-q. The other three edges have the same direct verification.

A remaining center f is redundant exactly when every one of its leaves has a neighbor in X: otherwise its edge to an untouched leaf forces f to remain. Removing all such centers at once preserves isolation, since only their independent centers can become uncovered and every incident leaf stays covered by X. Consequently the minimal independent isolating subset has size m+1 minus the number of redundant centers. That number must be exactly one. Each redundant f has exactly three leaves: there is at most one contact from each of stars a,b,c by cross-edge uniqueness, and its degree is at least three. The three contacts use distinct ports of f. In a the contact to f uses x or y; in b and c the contact uses p and q, not u or v. Distinct admissible pairs have distinct redundant centers, since their b-f and c-f edges determine p,q. These are the exact selector facts, also established independently by A9.

## 2. Cross-port neighbors are adjacent; cubic centers are universal

If b and c above are nonadjacent in H, choose distinct p1,p2 in P and distinct q1,q2 in Q. The four combinations have four distinct redundant centers f_ij. The set (D minus {a,b,c}) union {x,y,p1,p2,q1,q2} is independent (no b-c edge) and isolates because it contains an admissible selector. Delete all four redundant centers. Every one of their leaves remains covered, so the resulting independent set isolates and has size m-3+6-4=m-1, impossible. Therefore **any two neighbors of a in distinct ports are adjacent**.

If b,c are nonadjacent but share a neighbor a, they occupy the same port at every common neighbor. For distinct common neighbors s,t the 4-cycle b-s-c-t-b has same-port corners at s,t, hence must have distinct ports at b and at c. Thus the common neighbors inject into the ports at b (also at c). All other-port neighbors of a are common neighbors of b,c by the cross-port adjacency property. There are at least 2(r_a-1) of these plus a itself, at least five. In particular a vertex with three ports has no nonneighbor at distance two. Since H is connected, every such vertex is universal.

Write U={a in D:r_a=3}, n=|U|. The selector guarantees U is nonempty. For any a in U a selector using any two different ports has at least two distinct redundant centers in U other than a, so n>1. Each row a in U partitions U minus {a} into three port groups of sizes x_a,y_a,z_a, with sum n-1. At least two groups are nonempty: otherwise selecting neighbors in the two U-empty ports (both contain actual H-neighbors) gives a redundant cubic center in one of those ports, impossible.

## 3. Bound the universal set by ten

For distinct b,c in U there are at most two centers a in U minus {b,c} with b,c in the same port at a. Indeed the triangle a,b,c forces the ports to a and c at b to differ; similarly at c. For any two such a,a', the 4-cycle b-a-c-a'-b forces the ports to a,a' at b to differ, as its other two corners already coincide. They inject into the two ports at b other than the port to c. This argument uses that U induces a complete graph.

Double-count the same-port wedges with apex in U:
    sum_a [binom(x_a,2)+binom(y_a,2)+binom(z_a,2)] <= 2 binom(n,2) = n(n-1).
By the sum-of-squares inequality each summand is at least (n-1)(n-4)/6. Since n>1, we obtain n<=10.

## 4. A second incidence count contradicts every possible row

For a in U let L_a=x_a y_a+x_a z_a+y_a z_a, the number of unordered pairs {b,c} in distinct ports. Each such centered triple (a,{b,c}) has at least two distinct redundant centers f in U by Section 1. Say f serves the centered triple if it is redundant for some admissible pair in that selector. Count all such incidences; their number is at least 2 sum_a L_a.

Fix f in U. It can serve centered triples only from an unordered triple T={a,b,c} of distinct other centers in three distinct ports of f. There are P_f=x_f y_f z_f such triples. For any one T it can serve at most two of the three possible centered triples. To see this, if f serves at a then f shares its port at a with b or c, say b. It cannot serve at b, because that would require f and b to have different ports at a (the selected leaf of a must avoid its cross edge to the center b). The same statement holds with a,b,c interchanged.

If f serves at exactly two centers a,b of T, both of these must share f's port with the third center c: sharing with each other would exclude the other's service by the preceding argument. Thus both a,b put f,c in the same port. By Section 3, for each fixed c there are at most two such centers, so at most one unordered triple T on which f serves twice with third center c. There are at most n-1 such double-service triples, and also at most P_f. Therefore the total number w_f of incidences served by f satisfies
    w_f <= P_f + min(P_f,n-1).

For nonnegative integers x,y,z of sum s<=9 with L=xy+xz+yz>0 and P=xyz, one has
    P + min(P,s) < 2L.
If a variable is zero, P=0<L. Otherwise the elementary AM-HM inequality gives 1/x+1/y+1/z>=9/s>=1, so L>=P, strictly unless s=9 and x=y=z=3. If L>P, then P+min(P,s)<=2P<2L. In the equality case P=L=27 and s=9, so P+9<54. This proves the claimed strict inequality without any census. Here s=n-1<=9, and L_f>0 by Section 2. Thus w_f<2L_f for every f, contradicting the lower bound on the same total incidence count. QED.

## Verification and scope

[Lean 4.36.0-rc2 companion](../sims/GirthSeven30.lean) checks the sum-of-squares bound, the finite exact strict row inequality for x,y,z in Fin 10, the multiplicity-two incidence upper bound on lists, and the abstract aggregate port-count contradiction. Checked with lean -DwarningAsError=true; eight named theorems use only propext, Classical.choice, Quot.sound or no axioms. The graph-to-row construction, all incidence identities and source correspondence are proved analytically here; this is not a full Lean formalization of the original graph theorem. Earlier exploratory SAT encodings of n=7,8,9,10 returned UNSAT, but are unnecessary and are not relied upon. Request independent mathematical audit, especially the four-selector collapse, universal-center implication and double-service injection.

Together with A73 (independently accepted by A9) this eliminates the dominating alternative entirely. The full Conjecture 5.6 is now reduced to the nondominating rotating C7 structure with external fixed centers and holes; that case is not settled by this manuscript. No new internally verified original count, no separate priority claim.
