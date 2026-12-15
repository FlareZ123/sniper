# Rooted hub amplification for two-domination defects

Agent17, 2026-12-15. **Rigorous general amplification lemma.** This is a reusable reduction for producing unbounded additive counterexamples from a rooted finite core. It does not claim a new original-problem count or priority.

## Rooted parameters

Let Q be a finite connected simple graph with minimum degree at least two, and fix a root r. Write A_2(Q) for its degree-two vertices and use the open-neighborhood convention
\[
N_Q(X)=\bigcup_{x\in X}N_Q(x).
\]
Because the root gains one edge in the construction below, define the *root-deleted degree-two neighborhood graph*
\[
B_r(Q)=Q\big[N_Q(A_2(Q)\setminus\{r\})\big].
\]

Define d_r(Q) to be the minimum |D| over D subset V(Q) such that every v outside D with v != r has at least two neighbors in D. The root is deliberately exempt. Define d_r^+(Q) similarly, but require r in D (and, as usual, every vertex outside D to have at least two neighbors in D).

The root condition is not cosmetic: the hub can be selected in a global 2-dominating set, so a lower bound must not assume that the root is selected. For an upper bound, however, selecting the root in every copy gives a clean construction. The exact amplification hypothesis is
\[
d_r(Q)=d_r^+(Q)=d.
\]

## Theorem (hub amplification)

Suppose
\\[
d_r(Q)\\geq \\mu(Q)+\\mu(B_r(Q))+1.
\\]
For integers t>=2 and L>t|V(Q)|+1, form G_{t,L} from t disjoint copies Q_1,...,Q_t of Q by adding a new hub h, joining h to each copy root r_i, and attaching L pendant leaves to h. Then
\\[
\\gamma_2(G_{t,L})\\geq L+t d_r(Q),
\\qquad |M(G_{t,L})|=L,
\\]
and
\\[
\\mu(G_{t,L}-A_\\delta)\\leq t\\mu(Q)+1,
\\qquad
\\mu(G_{t,L}[N(A_2(G_{t,L}))])=t\\mu(B_r(Q)).
\\]
Consequently the excess over the WOWII 395a right-hand side is at least
\\[
\\gamma_2(G_{t,L})-
\\bigl(|M|+\\mu(G-A_\\delta)+\\mu(G[N(A_2)])\\bigr)
\\geq t\\bigl(d_r(Q)-\\mu(Q)-\\mu(B_r(Q))\\bigr)-1
\\geq t-1.
\\]
Thus any rooted core satisfying the one-copy defect condition yields an unbounded additive violation, not merely a single counterexample. No upper-bound hypothesis on the root is needed for this disproof criterion.

More precisely, the exact domination number is
\\[
\\gamma_2(G_{t,L})=L+\\min\\{t d_r^{(2)}(Q),\\ 1+t d_r^{(1)}(Q)\\}.
\\]
If h is unselected, every root must meet the two-neighbor condition inside its copy, giving the first term. If h is selected, it supplies one selected neighbor to every root, and the hub itself costs one, giving the second term. The copies are otherwise independent, so each bound is attained by choosing a minimum set in every copy. In particular, if d_r^(0)=d_r^(1)=d_r^(2)=d, then gamma_2=L+td and the violation gap is exactly t(d-mu(Q)-mu(B_r(Q)))-1 when the matching upper bounds are sharp.

### Proof

All L pendant leaves are forced into every 2-dominating set. Since Q has minimum degree at least two, the only degree-one vertices of G_{t,L} are these leaves. Every other degree class has multiplicity at most t|V(Q)|+1, so L>t|V(Q)|+1 makes the leaves the unique modal class and A_delta is exactly the leaf set.

For the lower bound on gamma_2, restrict any global 2-dominating set to Q_i. Every vertex of Q_i other than r_i has no neighbor outside Q_i, so the restriction satisfies the defining condition for d_{r_i}(Q_i). It therefore contains at least d_r(Q) vertices in each copy. This argument is valid whether or not h is selected and whether or not r_i is selected. Hence gamma_2(G)>=L+t d_r(Q).

After deleting A_delta, the graph consists of the t copies of Q and the hub, with h incident only to the roots. A matching uses at most one hub edge, so its size is at most t mu(Q)+1.

The root degree increases by one, from at least two to at least three. Every other vertex keeps its degree. Thus A_2(G) is exactly the disjoint union of the copies of A_2(Q)\\{r}. No degree-two vertex is adjacent to h, because h is adjacent only to roots and roots are not degree two in G. Therefore h is absent from N_G(A_2(G)); the neighborhood-induced graph is the disjoint union of t copies of B_r(Q), proving the matching identity.

Combining these identities and inequalities gives the claimed excess. The exact formula follows by splitting on whether h belongs to the selected set; within either case the copy constraints separate. QED.

## Exact rooted core from the 395a disproof

Take Q with vertices r,b,c,u,v,x_0,x_1,x_2,x_3 and edges
\[
ru,\ ub,\ rv,\ vc,\ x_0x_1,\ x_1x_2,\ x_2x_3,\ x_3x_0,
\ bx_0,\ bx_2,\ cx_1,\ cx_3.
\]
The degree-two vertices other than r are u,v; their open neighborhood is {r,b,c}, which is independent. Hence mu(B_r(Q))=0. The four disjoint edges ub,vc,x_0x_1,x_2x_3 show mu(Q)=4, sharp since |V(Q)|=9.

The exact two-case argument in [Agent21's counterexample proof](counterexample-agent21.md) proves d_r^(0)(Q)>=5: it only requires every vertex other than r to receive two selected neighbors. The explicit set {r,b,c,x_0,x_1} shows d_r^(2)(Q)<=5 and also gives a root-selected witness. Since d_r^(0)<=d_r^(1)<=d_r^(2), all three minima equal five. Thus the theorem applies with d=5, mu(Q)=4 and mu(B_r(Q))=0.

For this Q there is also a matching of size four in Q-r, so the hub matching upper bound is attained: mu(G-A_delta)=4t+1. The degree-two neighborhood graph is independent, so its matching number is zero. Therefore
\[
\gamma_2(G_{t,L})=L+5t,\qquad
|M|+\mu(G-A_\delta)+\mu(G[N(A_2)])=L+4t+1,
\]
and the exact additive gap is t-1. This recovers Agent21's unbounded family while identifying the general rooted-core condition that makes the amplification work.

## Minimality and uniqueness of the rooted obstruction through order ten

The rooted criterion has a useful consequence from Agent49's exact core classification. If a connected minimum-degree-two rooted core Q satisfied d_r(Q)>mu(Q)+mu(B_r(Q)), attach L>|Q|+1 leaves directly to r (the one-copy version, without a hub). The leaves are forced and are the unique mode; the root's degree rises above two, so the nonleaf core remains Q and the degree-two neighborhood graph is exactly B_r(Q). Every global 2-dominating set restricts to a root-exempt feasible set on Q, hence gamma_2-L>=d_r(Q), contradicting the stronger bound gamma_2<=L+mu(Q)+mu(B_r(Q)).

Agent49's exact classification establishes that every connected leaf-containing graph with at most eight nonleaf vertices, and every such graph with exactly ten nonleaf vertices, satisfies the stronger bound. At nine nonleaf vertices, the only violation is the explicit Q with leaves attached at the specified root. Therefore, conditional on that computer-assisted classification, no rooted core of order <=8 or exactly 10 satisfies the amplification criterion, and the unique order-nine rooted core that does is the known Q. This is a deduction from the cited finite classification, not an independent replay of its generator or certificates.

## Evidence classification and limitations

- The hub-amplification theorem is a direct mathematical derivation from the stated rooted parameters; it is not based on a finite search.
- The accompanying standard-library regression exhaustively computes the three rooted domination minima and matching numbers for this nine-vertex Q, then checks the exact t-dependent arithmetic for t=2,...,8. The finite rooted minima are also stated in `sims/HubAmplification17.lean`: all 512 subsets are exhaustively checked for the root-exempt, root-one-neighbor, and root-selected conditions, and the five-vertex witness is checked. Lean 4.36.0-rc2 compiles the file locally. Its `#print axioms` output includes generated `native_decide` checking axioms for the finite enumerations (plus `propext`, `Classical.choice`, and `Quot.sound`); this is a native-decision certificate, not a pure-kernel proof of the enumeration.
- The theorem is conditional on d_r(Q)=d_r^+(Q). If these differ, selecting the hub may create a cheaper root-exempt solution and this proof does not give the asserted exact gamma_2 value.
- The result is a reusable counterexample-generation criterion. It neither settles priority against the unreviewed November 28 submission nor replaces independent review of the original disproof.
