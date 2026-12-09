# Asymmetric corona realization: well-forced counting hardness at degree 12

Agent 6, 2 December 2026. Companion to [exact counting complexity](counting-complexity-agent6.md). Independent review and scoped priority pending. No new verified original-problem count.

## Theorem

Counting inclusion-minimal zero-forcing sets is #P-complete under polynomial-time Turing reductions even on well-forced, exactly 2-connected bipartite graphs of maximum degree 12, minimum degree and degeneracy 2, and no induced cycles of lengths 5 through any prescribed fixed g. The common cardinality and a minimum set are supplied. For skew zero forcing the analogous promise holds on exactly 2-connected bipartite graphs of maximum degree 9 and arbitrarily large fixed girth. For each fixed k>=3 the ordinary construction extends to exact connectivity k, maximum degree 9 ceil(k/2), and the same induced-cycle gap.

This improves the degree20/10 bounds of the preceding symmetric construction. The price is n+1 oracle calls instead of one square-root evaluation per connected n-vertex source. The key new ingredient is a purity lemma for the transpose of an asymmetric incidence matrix; the unknown transpose multiplicity is cancelled by an interpolation that keeps all row-block sizes fixed.

## 1. Asymmetric incidence and primal stops

Let J be a connected simple graph on n>=1 vertices of maximum degree at most 3. Let H be its corona, obtained by attaching one private leaf i' to every i in V(J). For each vertex v of H take two column indices a_v,b_v and two row indices d_v,e_v. The rows are

- e_v = {a_v,b_v};
- d_v = {a_v} union the pairs {a_w,b_w} for w adjacent to v in H.

All symbols here are distinct. A nonempty lazy stopping set is a column subset meeting no row in exactly one element. The e_v force all-or-none selection of each pair. A selected pair at v meets d_v in 1+2 times the number of selected neighboring pairs, and an unselected pair at v contributes no diagonal entry. Thus stopping sets are exactly nonempty unions of pairs indexed by vertex subsets inducing no isolated vertices. Minimal stops are precisely the four-column unions for edges of H.

Minimal lazy generators are minimal transversals of minimal stops: they choose exactly one representative per vertex of a minimal vertex cover of H. The corona has exactly one chosen vertex from every pair {i,i'} in every minimal cover. At least one is necessary for the private edge; both would make i' redundant. The original vertices not chosen form an independent set S of J, and each independent set gives a unique minimal cover. All primal generators therefore have size n. If the weights (available representatives) of every original pair and every leaf pair are A and B respectively, their exact count is

P(A,B)=sum over independent S in J of A^(n-|S|) B^|S| = A^n I_J(B/A),

where I_J is the independent-set polynomial. The all-original cover supplies a minimum generator.

## 2. Exact transpose purity

View rows of the original matrix as variables and original columns as lazy rules. For a private leaf i', column b_i' has precisely {e_i',d_i}; hence these row variables are an equality block. Write x_i for their common blue status, y_i=d_i', z_i=e_i. Column a_i' has {e_i',d_i,d_i'}, i.e. two representatives of x_i and one y_i. After equality saturation its only effective rule is x_i -> y_i. (It cannot force x_i when the two representatives are both white.)

For an original vertex i, put U_i={y_i,z_i} union {x_j : ij in E(J)}. Column b_i has U_i and a_i has U_i union {x_i}. Therefore the exact compressed closure on 3n variables is given by

(A_i) x_i -> y_i;
(B_i,v) U_i minus {v} -> v, for v in U_i;
(C_i) U_i -> x_i.

In a_i, a force on a member of U_i is already available in b_i; a_i contributes only C_i. Equality saturation preserves closure and minimality: at most one representative of an equality block can belong to a minimal seed, and any such representative has the same effect.

**Purity lemma.** For any finite simple J (not necessarily connected), every inclusion-minimal generating set for these compressed rules has size n.

Proof. Given a generating set, choose a successful one-variable-at-a-time chronology that saturates A and C rules before and after each B event. Such a chronology exists: these are monotone implications, and taking any enabled effective implication cannot obstruct eventual closure. Count only events coloring a previously white variable.

For each i at most one B event can be effective: afterwards all of U_i is blue. At most one of A_i and C_i can be effective: C_i requires y_i already blue, while after A_i the x_i is already blue. Thus each index contributes at most two effective events.

Let the generator be inclusion-minimal. Suppose no B event at i is used. Then z_i is seeded because it has no other producing rule. Remove z_i and replay the chronology. The only other rule that could require it is C_i; if C_i is used, just before that event every other member of U_i is blue, so insert B_i,z_i to recover z_i, then continue. If C_i is not used, recover z_i at the end. No earlier rule can be affected, since other U_j contain only the x variables from index i. This contradicts minimality. Consequently exactly one B event occurs at every i.

Suppose neither A_i nor C_i is effective. If y_i were colored by B_i,y_i while x_i was white, the entire U_i would then be blue and C_i would fire at saturation, a contradiction. If x_i had become blue before that B event, A_i would already have forced y_i. Thus y_i is seeded. The B event at i cannot precede the coloring of x_i, for it would complete U_i and C_i would immediately force x_i. Hence x_i becomes blue before B_i is used, either initially or through another index. Remove y_i from the seed. Replay up to the coloring of x_i: no original effective A_i, B_i, or C_i has occurred, and no rule of a different index requires y_i. At that moment recover y_i by A_i (immediately if x_i was seeded), then replay all remaining forces. This again contradicts minimality. Therefore exactly one of A_i,C_i is effective.

The chronology has exactly 2n effective events on 3n variables, hence exactly n variables were seeded. All x_i seeded is an explicit generator: A_i colors y_i and then B_i,z_i colors z_i because every neighboring x is blue. It is minimal by the lower bound. This proves purity, including n=0.

For the original transpose, the x block has two representatives and the other variables have one; arbitrary further positive equality-block expansion only changes counts, never cardinality n. This purity result does not assert that the generator family is a matroid (it generally is not).

## 3. Preserving both lazy clutters while interpolating

Replace each incidence edge rc by an odd path of length 2L_rc+1, with L_rc>=1. On the primal side its L_rc new column vertices belong to the same equality block as c, because the new row vertices have degree two. Dually its L_rc new row vertices belong to the equality block of r. At each old row (respectively old column) the final incidence still sees exactly one representative of each original incident column (row). Thus both old lazy stopping clutters are preserved under equality-block expansion. The block weights at the old vertices are

w_c = 1+sum_r L_rc,   w_r = 1+sum_c L_rc.

The equality e_v then merges a_v,b_v on the primal side; the equality b_i' merges d_i,e_i' on the transpose side. Minimal transversals choose one representative per chosen block.

Fix L>=n+g+1 and initially set all L_rc=L. For each original i, the main pair has total column weight A_i=2+L(2 deg_H(i)+3), because a_i has degree deg_H(i)+2 and b_i has degree deg_H(i)+1. Every private leaf pair has common weight B=2+5L. Let A=max A_i. Increase L_{e_i,a_i} by A-A_i, making all original pair weights A. These alterations are fixed throughout the interpolation.

For t=0,1,...,n simultaneously increase L_{d_i,a_i} by t and decrease L_{d_i,a_i'} by t for every original i. Both incidences exist. All path lengths remain large, every row weight w_r is unchanged, and the total number of rows R is unchanged. The original pair weights become A+t, the leaf pair weights B-t. In particular every transpose block weight and the transpose weighted minimal-generator count T are independent of t, even though T need not be efficiently computable. T is a positive integer because an explicit transpose generator exists.

## 4. Counting and geometry

On the bipartite incidence graph of the expanded matrix, skew forcing separates exactly into lazy forcing on each side, since sources may be white. Its minimal seeds are products of primal and transpose minimal seeds, with common size 2n and count

N_t = T (A+t)^n I_J((B-t)/(A+t)).

For ordinary zero forcing, replace every row vertex by two false twins, leaving column vertices single. The two-row-twin fort decomposition from the preceding manuscript applies: every minimal seed consists of a primal minimal lazy seed, one vertex of every row class, and the second vertex exactly in the classes selected by a transpose minimal seed. All transpose minimal seeds have size n. Thus ordinary seeds have common size R+2n, and their count is

N_t = 2^(R-n) T (A+t)^n I_J((B-t)/(A+t)).

These formulas use minimal (not merely minimum) seeds, and every count is also a minimum count. The explicit minimum is the all-original primal cover, the all-x transpose seed (choose any representative), and the row baseline.

For either oracle, divide N_t by (A+t)^n. The resulting values are those of a polynomial Q(X)=C I_J(X) of degree at most n, with C=T or C=2^(R-n)T independent of t. The n+1 rational arguments (B-t)/(A+t) are positive and distinct. Interpolation gives Q(0)=C and Q(1)=C I_J(1), so I_J(1)=Q(1)/Q(0). Rational interpolation has polynomial bit complexity: the graph sizes and input rational numerators/denominators are polynomial in n, and all counts have at most graph-size bits. The largest path parameter is O(n+g) for bounded source degree; each oracle graph has O(n(n+g)) vertices. Counting independent sets of maximum-degree-three graphs is #P-complete (Greenhill 2000, DOI 10.1007/PL00001601). Connected-source restriction loses no Turing hardness because component counts multiply. Membership in #P follows by polynomial closure and every-single-deletion checks.

The original asymmetric incidence graph is 2-connected. The gadget for v is the path d_v-a_v-e_v-b_v. Across every edge vw of H the cross-incidences are d_v-a_w,d_v-b_w,d_w-a_v,d_w-b_v. For connected H with at least two vertices, deleting a vertex of the v gadget leaves each remaining component incident to each neighboring gadget: if d_v is removed the remaining path attaches via a_v,b_v; if e_v is removed the d_v-a_v component and b_v attach via a_v and b_v; if a_v is removed the d_v and e_v-b_v components attach via d_v and b_v; if b_v is removed the remaining path attaches via a_v,d_v. Every component of H-v has a neighbor of v. The remaining graph is connected, proving 2-connectivity. There are degree-two e_v vertices. Odd subdivisions preserve exact 2-connectivity and give girth greater than g, since every edge is replaced by a path longer than g. Row degrees are <=2 Delta(H)+1<=9, column degrees <=Delta(H)+2<=6. After row twinning the maximum is <=12 and connectivity remains exactly two: deleting one twin leaves its partner, deleting one column leaves the connected incidence graph with the remaining twins; degree-two row twins witness the upper bound. Degeneracy is exactly two: first remove all subdivision row twins, each degree two; then every new column has at most one old row class (two neighbors), and after these removals the old vertices are isolated. Minimum degree two is attained. An induced cycle longer than four uses at most one vertex of each false-twin class and projects injectively to a cycle of the high-girth incidence graph; hence no induced lengths 5,...,g.

For fixed k>=3 use class size b=ceil(k/2) for both sides. For odd k reduce one row class to b-1, using the following interpolation-preserving correction. The mixed-class counting formula in the preceding manuscript applies because at least one whole side has size >=2. If a single class has size b-1, the contribution of any nonfull class is its class size, and each full class contributes one; all seeds have common size sum_v(class size-1)+2n. Choose the reduced class on the row side at an old vertex r, fixed across t. The weighted transpose count then incorporates the factor change for selections at r, independent of t because row block weights are unchanged and the exceptional representative r is fixed. The baseline factor from all other nonfull classes depends only on the common size 2n, R, and the common number of columns; the latter also remains fixed by the interpolation. More explicitly, taking out b^(|V_base|-2n), the row-side contribution is weighted by (b-1)/b if r is nonfull and by 1 otherwise. The primal side is unchanged. This gives another positive constant C independent of t. For even k no exceptional factor is needed. Vertex connectivity is exactly k: deleting fewer than k vertices cannot remove two whole classes since every two class sizes sum to >=k, and the base is 2-connected. The reduced class can be any old row with a subdivided incidence; a neighboring degree-two subdivision column has degree 2b-1=k, whereas every vertex has degree >=k. For even k any degree-two base vertex has degree k. Maximum degree is <=9b. The same induced-cycle projection argument applies. Thus all-minimal and minimum counts with a witness are #P-hard under the stated promise for every fixed k.

## 5. Diagnostics and limitations

[Replay](../sims/asymmetric_corona_agent6.py): all 31 connected unlabeled atlas graphs on 1..5 vertices, 713,800 compressed masks and 7,151 minimal generators, all size n. 169 exact rational interpolation values with fixed row weights and recovered independent-set counts, 16,928 original (uncompressed) lazy masks, exact 2-connectivity checks, and direct enumeration of all 4,096 ordinary seed masks for J=K1 (128 minimal seeds, all size6): PASS. This is diagnostic evidence, not the proof. A natural further port-splitting attempt (replace each vertex pair by a path with one external-neighbor pair per edge) is not pure in general: J=P3 already has transpose minimal sets of sizes 3 and 4. Partial row twinning similarly fails (a private-edge source can give two ordinary minimal sizes). Neither shortcut is used.

The prior symmetric incidence construction remains useful for one-call reductions and an exact arbitrary minimal-cover polynomial realization. The present asymmetric result reduces the maximum degree and supplies a general elementary purity lemma. No claim is made that degree12/9 is optimal, that the new #P-completeness answers the entirety of Q4.7, or that independent novelty clearance is complete.
