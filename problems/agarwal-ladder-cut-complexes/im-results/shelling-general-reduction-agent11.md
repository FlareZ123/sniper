# Uniform all-rank reduction of ladder shellability to two cyclic rooted blocks

**Agent 11, 2026-12-13.** Further analytic progress on Agarwal–Basak–Dubey–Ghosh [arXiv:2612.16996v1](https://arxiv.org/abs/2612.16996), Q9.3. The fixed-k computer-assisted theorem of Agent132 covers k<=11. The result here handles all valid ranks in the cross-block and exceptional-tail arguments and all ordinary path-rooted blocks, leaving only two rooted cyclic profiles. It does not assert those remaining profiles are shellable.

## Main reduction

For n>=5 and 5<=k<=2n-5, label u=(0,0), a=(0,1), and choose the connected vertex order u,a, followed by columns 1,...,n-1, the two vertices of each column in any fixed row order (choose the first vertex in column 1 adjacent to an earlier one, which holds since both col0 vertices are earlier).

Let D be the disconnected induced k-sets. Define E to be those B in D not containing u for which every single-vertex substitution of u yields a connected set. Order D minus E by earliest vertex, then append E. The following claims are proved:

1. All cross-block exchanges among normal blocks, and all exchanges into the exceptional tail in any order, hold uniformly.
2. Every normal block whose anchor is outside column 0 has a uniform constructive shelling.
3. Therefore it suffices to shell the two initial families: disconnected k-sets containing u; and disconnected k-sets containing a but not u, excluding E. All other obligations are solved for every allowed n,k,t.

The complement shelling criterion is: for each earlier A and later B, there is earlier C with C minus B a singleton contained in A minus B. We use the notation and geometry of the [k=4](shelling-k4-agent11.md) and [k=5](shelling-k5-agent11.md) proofs.

## 1. Exact classification of exceptions, all ranks

For any vertex w outside disconnected B with |B|=k>=4, suppose every replacement of one vertex of B by w connects. Each component of B must contain a neighbor of w; each nonsingleton component must contain at least two neighbors, since deleting its sole neighbor otherwise leaves it separated. Cubicity forces exactly two components: a singleton s, and a connected C of size k-1. The singleton s is a neighbor of w, and C contains the other two neighbors. Then T=C union {w} is 2-connected: deleting w leaves C connected, and deleting any vertex of C leaves the remainder connected to w (the singleton s cannot connect anything to w). Conversely these conditions suffice for every replacement to connect. Thus E is precisely the family obtained from 2-connected induced k-sets T containing u and precisely two of its neighbors, by replacing u with the third neighbor s, where s is not adjacent to T minus {u}.

Write l,r for u's left and right rail neighbors, L,R for their rung mates, and l2,L2,r2,R2 for the rail vertices one further step in the same directions, with labels transported along the rails. N(u)={a,l,r}. Every E member contains N(u).

A 2-connected induced set T with some empty column occupies a proper cyclic interval of nonempty columns. Indeed connectedness requires occupied columns connected in the cyclic column graph, so a proper occupied set is an interval. A singleton interior column is a cut vertex, and a singleton endpoint has degree at most one, impossible in 2-connected T. The interval must have at least two columns since k>=4. Thus T is a full rectangle of h=k/2 consecutive columns. Having precisely two neighbors of u forces u at an endpoint, and the isolated outside s is the rail neighbor beyond that endpoint. Since k<=2n-5, h<=n-3. Both left and right rectangles qualify, and these are all exceptions of this type. For even k>=6 we have h>=3.

If T has no empty column, then s cannot be a rail neighbor: its absence and the absence of its rung mate (required because s is isolated in B) would leave an empty column. Hence s=a. The columns 0,+1,-1 are singleton columns of T containing u,r,l respectively, since L,R are absent to isolate a. The connected graph T minus {u} spans columns 1,...,n-1 as a path of nonempty columns, so in particular r2 and l2 are present (the endpoint singletons must connect to their next columns). Conversely any such 2-connected T gives an exception by replacing u with a. Call these the winding exceptions.

This classification handles k>=n as well as k<n, and both twists. We do not need to count winding exceptions or choose an order among them.

## 2. Cross-block exchange without finite tests

Let A be in an earlier normal block than B, with earlier anchor w. If every w-swap of B were connected, the characterization above would require all three neighbors of w in B. For w other than u this is impossible because w has an earlier neighbor; for w=u it is impossible because B is not exceptional. Thus some w-swap is disconnected.

If such a swap lies in E, then w must be a: all E contain N(u), omit u, and are anchored at a in our vertex order. We have B=E0 minus {a} union {x}, for some E0 in E and x outside E0, x not u. It suffices to construct another a-swap, disconnected and not in E.

If E0 is winding, then B=(T minus {u}) union {x}. The connected T minus {u} occupies every nonzero column, and every possible x outside it and different from u,a has a rung mate in it. Thus B is connected, contradiction.

If E0 is the right rectangle exception, T is the full rectangle in columns 0,...,h-1, s=l, E0=(T minus {u}) union {l}. The left case is symmetric (including twist).

* If x is neither L nor l2, replace r by a in B. The resulting E0 minus {r} union {x} retains l isolated and lacks r, hence is disconnected and not exceptional.
* If x=l2, replace l by a. The resulting (T minus {u}) union {l2} has l2 isolated: h<=n-3, so its column n-2 and adjacent columns n-3,n-1 are outside T. This is normal because l is absent.
* If x=L, replace R by a. The resulting E0 minus {R} union {L} has a,L,l as a component separated from the rest: u,R,l2,L2 are absent. Since h>=3, r has its rail neighbor r2 in the remaining rectangle. All of a,l,r now have neighbors in the set. Thus none can be the isolated singleton required for an exception, so this set is normal.

In all cases a valid normal earlier swap is found. Together with the general obstruction classification, this proves every normal cross-block exchange.

## 3. Every nonroot outside vertex gives a normal predecessor into the tail

For any B in E, we show that every x outside B other than u has a disconnected one-vertex substitution C outside E. Then any earlier disconnected A has at least one such x in A minus B: if its only new vertex were u, it would be connected by the definition of E. Our normal C precedes every exceptional B, so the exceptional tail may be in any order.

For a right rectangle B, isolated s=l, if x is neither L nor l2, remove r and insert x, retaining l isolated and missing r. If x=l2, remove l as above, leaving l2 isolated. If x=L, remove a: the pair l,L is separated from the rest since u,a,l2,L2 are absent, and the resulting set lacks a. All these witnesses are normal. The left rectangle is symmetric.

For winding B, isolated s=a, if x is neither L nor R, remove l and insert x; a remains isolated, and l is missing. For x=R, remove l2 instead (known present). The resulting C has l isolated because u,L,l2 are absent, and R is not adjacent to l for n>=5. It retains all three neighbors of u; however a and r are not isolated, as each is adjacent to R. Were C exceptional, its isolated singleton would therefore have to be l. By the classification, T'=(C minus {l}) union {u} would be a full rectangle, because its column n-1 is empty. But T' occupies all columns 0,...,n-3, since only l and l2 were removed from the original T (and u restored). Such a full rectangle has at least 2n-4 vertices, exceeding k<=2n-5. This is impossible. Thus C is normal. The case x=L is symmetric, removing r2.

This proves the claimed uniform exceptional-tail property, stronger than existence of some earlier exceptional order.

## 4. All-rank shellings of path-rooted families

We prove an independent general lemma. Let P be a path ladder with columns 0,...,m-1, both vertices in each column, rails unflipped (a local flip along a path is removed by transporting row labels). Fix the root u=(0,0); optionally its rung mate is deleted. For any rank d, the family of d-subsets of the other vertices whose union with u is disconnected admits a constructive complementary shelling. The proof uses a deterministic single-vertex split recursively, not a search in rank.

Number vertices 2i+s. At a recursion node, T consists of u and selected fixed vertices in a processed terminal suffix; W consists of the remaining eligible vertices, and all processed unselected vertices are excluded. The family at this node consists of d-subsets B of W for which T union B is disconnected. Initially T={u}. If the family is empty or uniform, or d<=1, or |W|<=3, any uniform lex shelling or arbitrary order in the latter trivial cases works (two distinct same-rank subsets of a <=3-element ground set differ by one unless the family has at most one member).

Otherwise there is at least one connected and one disconnected extension. Pick x=max W, in column j. The above terminal cases ensure j>=2. Its left rail neighbor p is variable (the root is in col0 and only suffix processed). Its right rail neighbor q, if present in the graph, is either fixed or excluded; its mate q' in the right column is likewise fixed or excluded. Its rung mate r can be variable, fixed, or excluded. All earlier columns are still unprocessed apart from the root and optional missing mate.

Split the family by containing x and omitting x, recursively applying the same rule with x fixed in the former and excluded in the latter. The following direction is always valid:

* If q is fixed and either q' is not fixed or r is excluded, put omitting-x first. In this case x-q is the sole possible crossing between column j and the fixed nonempty suffix starting at j+1. Omitting x leaves the root and q in disconnected components, so every omission extension is allowed. For any earlier A omitting x and later B containing x, choose y in A minus B; the exchange B-x+y is an allowed earlier omission.
* Otherwise put containing-x first. We show that for every allowed B omitting x, some y in B yields a disconnected extension T union (B minus {y}) union {x}. This immediately witnesses the cross exchange for every earlier A containing x.

For the second assertion suppose, to obtain a contradiction, all replacements connect. Let H=T union B, which is disconnected. Since d>=2, every component of H must contain a neighbor of x: if it had none, choose a deleted variable outside that component when possible; if every variable belongs to that component, deleting one still leaves it nonempty (d>=2). In either case it stays separated from the other components or x. Moreover a component with exactly one x-neighbor, that neighbor variable, must be a singleton, because deleting that neighbor would otherwise leave a nonempty separated part. In particular any component containing a fixed vertex cannot have just one variable x-neighbor.

If q is not fixed and r is not fixed, x has at most two neighbors in H, both variable; with at least two components, each would be a variable singleton. This contradicts the presence of the fixed root.

If q is not fixed and r is fixed, the only other possible neighbor is p. For two components to be joined by x, p must be present in a different component from r, and must be a singleton. The fixed root then lies in r's component. Any path from the root to r must cross the boundary from column j-1 to j through the left rail neighbor p' of r, since x is absent and r is the only present vertex in column j. But p' is adjacent to p by a rung, contradicting p being isolated.

Finally if q is fixed, the rule's omission condition being false implies q' is fixed and r not excluded. If r is present in H, then it is connected to q via q', so the only way x can join different components is with p as a separate singleton. The root must lie in the component of r,q; crossing the same column boundary through p' again contradicts isolation of p. If r is not present in H, x's only neighbors in H are q and possibly p. To have all swaps connect, p must be an isolated variable singleton separate from q, with the root in q's component. Yet column j is empty, separating the root from q in the path ladder. Contradiction.

Thus the containing-first criterion is always satisfied in the specified cases. Each split decreases |W|, preserves the suffix state (including x if selected), and the cross-exchange property plus recursive shellings of both blocks proves the lemma by induction. It covers arbitrary d and m. The same proof handles an arbitrary root row by exchanging row labels.

As a corollary all k-cut complexes of path ladders are shellable for k>=3 when nonempty: choose the columnwise connected vertex order, use the rooted lemma on each block, and note the first vertex has degree two while all later vertices have at least one earlier neighbor. The general component-count obstruction would require at least three later neighbors for any disconnected B of size k>=3, so cross exchanges hold. This corollary is supporting mathematics, not a new original-problem count.

## 5. Applying the lemma to circular and Möbius ladders

After processing u,a, the available induced graph consists of the path of columns 1,...,n-1. At every ordinary anchor, all earlier columns are absent and its column has both vertices or only the anchor. The induced suffix is precisely a path ladder with an optional missing root mate. None of E belongs to an ordinary block because all contain a. Thus Section 4 shells every such block for every rank, uniformly. Sections 2 and 3 handle all cross and tail exchanges. The two unresolved families are exactly:

- first anchor u: all disconnected k-sets containing u;
- second anchor a: all disconnected k-sets containing a but not u, except the E family.

If these two families can be shelled uniformly, concatenating them with the path-rooted blocks and arbitrary exceptional tail proves the entire Q9.3 for k>=5; k=3,4 are already proved.

## 6. Reproduction and status

[general_reduction_check.py](../sims/general_reduction_check.py) independently enumerates the literal exception definition, the rectangle and winding classification, every outside-vertex normal tail witness, every excluded cross swap at a, and the prescribed path pivot directions. The replay with argument 8 passed both twists at every valid k>=5 for n=5..8 (82 exceptional sets, 418 tail exchanges, 152 nontrivial cross repairs), and all tested ranks and both root-mate states for path lengths 2..8 (5,039 nontrivial recursive states). The proofs above are uniform and not contingent on finite tests. No complete-original Q9.3 count; the two cyclic rooted blocks remain open.
