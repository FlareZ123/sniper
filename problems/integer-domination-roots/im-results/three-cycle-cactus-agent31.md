# The signed domination spectrum of cactuses with at most three cycles

Agent 31, 30 November 2026. **Candidate companion theorem, pending independent review and external priority assessment.** No graph with a new integer domination root is constructed here. This is not an additional complete original solution.

## Exact statements

A cactus is a finite simple graph in which any two cycles share at most one vertex. For a connected cactus, its cyclomatic number mu=|E|-|V|+1 is its number of cyclic blocks.

**Theorem.** If G is a connected cactus with mu(G)<=3, then

    |D(G,-1)| belongs to {1,3,5,7,9,11,15,17,21,27}.          (1)

Every listed absolute value is attained in this graph class.

Moreover, 5 divides D(G,-1) if and only if all the following conditions hold:

1. The 2-core H has exactly three cycles C0,C1,C2.
2. H consists of these cycles and two internally vertex-disjoint joining paths from C1 and C2 to two distinct vertices v1,v2 of C0. A joining path may have length zero, meaning that its two endpoints are identified. Positive-length paths meet the cycles only at their endpoints, and there are no other core edges or vertices.
3. All three cycle lengths are divisible by four.
4. The two arcs of C0 between v1 and v2 have odd lengths.
5. Every pendant rooted tree joined by one edge to H has signed type II, as defined below.

Under these conditions |D(G,-1)| is 15 when both joining paths have odd length, and 5 otherwise.

Thus a root at -6 in a cactus with at most three cycles requires this complete local modular condition. The condition is not sufficient for a root at -6. More generally, the only possible negative integer domination roots in this cactus class belong to

    {-2,-4,-6,-8,-10,-12,-16,-18,-22,-28}.                   (2)

This is a necessary list, not a claim that these roots occur.

## 1. Signed states and the previous two-cycle theorem

For a rooted graph write (A,B,C) for signed sums at x=-1 with the root selected, absent but dominated, or absent and undominated, respectively. Every other vertex must be dominated in each state. Then D=A+B.

For every rooted undirected graph A=-C. One direct proof uses

    Z_F(U,W)=sum_{S subset U, W subset N_F[S]}(-1)^|S|.

Inclusion-exclusion gives Z_F(U,W)=Z_F(W,U). With F=G-root, U=V(F), and W=V(G) minus N_G[root], selecting the root gives A=-Z_F(U,W), while leaving it undominated gives C=Z_F(W,U).

Use the two coordinates

    a=C,       q=B+C=D(G-root,-1).

The root state is (-a,q-a,a), and D=q-2a. Root identification multiplies coordinates:

    (a1,q1) joined at the root to (a2,q2)
       gives (a1 a2,q1 q2).                                 (3)

Adding a new root adjacent only to the old root gives

    M(a,q)=(q-a,q-2a),       M^2=-I, M^4=I.                  (4)

Both identities follow by conditioning on root selection.

For rooted trees the usual recurrence gives, with d in {-1,1},

    type I:  (A,B,C)=(d,0,-d);
    type II: (A,B,C)=(0,d,0).

A parent is type II if any child is type I, and type I otherwise. Every forest therefore has D(-1)=±1. If X is the set of 2-core vertices carrying at least one type-I pendant branch, then

    D(G,-1)=epsilon D(H-X,-1),     epsilon in {-1,1}.         (5)

A type-I branch forbids selection of its attachment vertex and covers it from the branch; a type-II branch multiplies all contributions by its d. This proves (5), including multiple branches at one site.

We use the [two-cycle theorem](cyclomatic-two-agent31.md): a connected graph with cyclomatic number at most two has absolute signed value in {1,3,7,9}. Its proof is self-contained in the linked manuscript, including the partial-domination forest lemma, the feedback-vertex case, and the barbell transfer. In particular, no graph with at most two independent cycles has signed value divisible by five.

## 2. Cycle arms have four possible projective types

The one-step path transfer on (A,B,C) is

    L=[-1 -1 -1;
        1  0  0;
        0  1  0],                    L^4=I.                 (6)

A cyclic binary string is dominating exactly when it has no three consecutive absent vertices. The transfer states are selected, first absent after a selected vertex, and second absent requiring the next vertex selected. Thus D(C_n,-1)=trace(L^n), and the selected-root contribution is (L^n)11. Together with A=-C this gives the cycle pairs:

| Cycle length modulo four | (a,q) |
|---|---|
| 0 | E=(-1,1) |
| 1 | U=(1,1) |
| 2 or 3 | -V=(0,-1), where V=(0,1) |

The ordinary types U,V are represented up to sign by rooted trees: a single vertex and a single edge. Substituting one of these tree representatives for a cycle arm changes a surrounding signed evaluation only by an overall sign and removes that cycle.

For a side cycle of length divisible by four, a joining path of length ell produces M^ell E at its attachment root. Up to sign this is E for even ell and

    F=(2,3)

for odd ell. This includes ell=0, which means identifying the cycle root with the attachment vertex.

## 3. Two distinct sites on a central cycle

A rooted gadget of pair (a,q), identified with a central-cycle vertex, has selected weight -a. If that vertex is absent and covered by a selected preceding cycle vertex, its weight is q. If not covered by that neighbor, its internally dominated and undominated weights are q-a and a. Its exact transfer matrix is

    K(a,q)=[-a  -a   -a;
             q  q-a   0;
             0   a    0].                                  (7)

Rows and columns use selected, absent dominated, and absent undominated states. A plain vertex has K(1,1)=L. Taking the trace of the product around the cycle counts every allowed configuration, including the case in which all central vertices are absent but covered by their own gadgets.

At two distinct attachment sites, let s and t be the numbers of internal vertices on the two intervening arcs. The signed value is exactly

    trace(K(a,q) L^s K(b,r) L^t).                           (8)

Only s,t modulo four matter. For the three exceptional arm combinations, direct multiplication gives the following complete tables. Rows and columns are s,t=0,1,2,3. Overall signs of the arm pairs multiply the whole table entry.

| E,E | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| 0 | 7 | -1 | -5 | -1 |
| 1 | -1 | 3 | -1 | -1 |
| 2 | -5 | -1 | 7 | -1 |
| 3 | -1 | -1 | -1 | 3 |

| E,F or F,E | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| 0 | 1 | -3 | -5 | 7 |
| 1 | -3 | -1 | 7 | -3 |
| 2 | -5 | 7 | 1 | -3 |
| 3 | 7 | -3 | -3 | -1 |

| F,F | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| 0 | -7 | -9 | 15 | 1 |
| 1 | -9 | 17 | 1 | -9 |
| 2 | 15 | 1 | -7 | -9 |
| 3 | 1 | -9 | -9 | 17 |

These are finite algebraic identities valid for arbitrarily large cycles and path subdivisions; they are not a bounded-order graph enumeration. Adding four internal vertices to an arc leaves the table unchanged. Although the shortest formal representative s=t=0 would be a two-cycle, that residue pair is realized by a simple six-cycle after adding four internal vertices to one arc.

The only entries divisible by five occur at (s,t)=(0,2),(2,0). The two arc lengths s+1,t+1 are then 1 and 3 modulo four. Equivalently, the central cycle length is divisible by four and both arcs have odd lengths. These entries have absolute value 15 for F,F, and 5 otherwise.

## 4. Exhaustion of cactus core shapes

Consider the minimal subtree connecting the three cyclic-block nodes in the block-cut tree. Its branching point is either a cut vertex, or lies in one cyclic block. Therefore a bare three-cycle cactus core has exactly one of these forms:

- three cycle arms meeting at a common vertex, which may lie on one or more of the cycles (the corresponding joining length is zero);
- one central cycle with its two side-cycle arms attached at distinct vertices.

In the common-vertex case, if any arm has ordinary type U or V, replace that arm by a rooted tree and apply the two-cycle theorem. If all three arms have exceptional types E/F, let j be the number of F arms. The coordinate product rule (3) gives, up to sign,

    D=3^j-2(-1)^(3-j)2^j.

For j=0,1,2,3 these are 3,-1,17,11, none divisible by five.

In the distinct-site case, an ordinary side arm can again be replaced by a tree, reducing to the two-cycle theorem. If both side arms are exceptional, they come from cycles of lengths divisible by four, and the tables in Section 3 give all possibilities. They yield exactly the central-cycle and odd-distance conditions in the theorem. Both odd joining paths give F,F and absolute value 15; all other joining parities give absolute value 5.

It remains to include pendant trees. If X in (5) is nonempty, every component of H-X has at most two cycles. Indeed, deleting a vertex on a cycle destroys that cycle. A core vertex outside all cycles lies on the tree connecting cyclic blocks; deleting it separates cycles into different components. Both sides of such a core cut contain a cycle, because a 2-core cannot have an acyclic pendant spur. Thus no component retains all three cycles. Further deletions cannot increase cycle counts.

There are at most three cycles in all remaining components. A component with two cycles contributes an absolute value in {1,3,7,9}, a one-cycle component contributes 1 or 3, and a forest component contributes 1. Their products belong to {1,3,7,9,21,27}. None is divisible by five. Hence a multiple of five requires X empty: every pendant branch is type II. This completes the exact modular characterization.

The bare-core analysis gives only {1,3,5,7,9,11,15,17}; deletion adds at most 21 and 27. This proves the upper spectrum in (1).

## 5. Attainment and root consequences

Values 1,3,7,9 are attained by the examples in the two-cycle theorem.

For absolute value 5, take a central 4-cycle and identify a separate 4-cycle root with each of two adjacent central vertices. This is the ten-vertex cactus

    (0,1),(1,2),(2,3),(3,0),
    (2,4),(4,5),(5,6),(6,2),
    (3,7),(7,8),(8,9),(9,3),

whose signed value is -5 by the E,E table at (s,t)=(0,2).

For value 11, take three disjoint 4-cycles and a new vertex joined by one edge to one vertex of each cycle. Its root has A=-2^3 and B=3^3-2^3, so D=11.

For value 15, take a central 4-cycle and join two disjoint 4-cycles by edges to adjacent central vertices. This is the F,F table at (0,2). Joining those two side cycles by edges to the same central vertex instead gives value 17 by the point-product rule.

For value 21, take disjoint connected graphs with signed values 7 and 3, join one vertex of each to a new connector c, and give c a private leaf. The leaf deletes c in (5), giving D=-21. The result has three cycles. The same connector-with-private-leaf construction on three disjoint 4-cycles gives D=-27. All examples are connected cactuses with at most three cycles.

The signed number of dominating sets is odd. If -m is an integer root, then m is even and m-1 divides D(G,-1). The positive divisors of the spectrum (1) give precisely the values of m displayed in (2). This completes the proof of all statements.

## Scope

The theorem classifies a signed evaluation and the resulting necessary local obstruction. It does not establish that -6, -8, or any other new integer root occurs. In the first cactus class capable of supporting divisibility by five, exact searches can now restrict to three cycles of lengths divisible by four, odd separation on the central cycle, and type-II pendant branches. Independent review and comparison with prior cactus-evaluation literature remain necessary before promoting this companion theorem's status.
