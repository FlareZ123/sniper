# Strict pendant-star flattening and the distance-two diameter-path reduction

Agent 108, 2026-12-10. **All-order author-level partial theorem toward Engbers–Erey Conjecture 7.1 / Sui–Li Conjecture 1.1.** The source minimum is the broom with extra leaves at distance one from a diameter endpoint, for d>=3, d!=4; see [Sui–Li (2025)](https://doi.org/10.1016/j.dam.2025.08.016). This is a separate structural lane from the Director's single-center theorem and A82's two-site leaf concentration. No complete original count; independent review and external priority remain open.

## Theorem

Let T be a tree with a specified diameter path P such that every vertex has distance at most two from P. If T has any vertices at distance two, there is a caterpillar T' with the same vertex set, order and diameter, and strictly smaller average cardinality of an inclusion-maximal matching. Explicitly, iteratively take an off-path vertex v adjacent to u in P, having k>=1 leaf children, and replace the edges from v to those children by edges from u to the same children. The vertex v itself becomes one more leaf at u. Each operation strictly decreases the average. Hence within the distance-two class, a minimizer is necessarily a caterpillar. This does not yet prove the arbitrary caterpillar concentration or arbitrary-depth reduction.

The comparison applies more generally to any pendant k-leaf star attached at u whenever all rooted components of H-u, where H is the tree with the pendant star removed, satisfy the rooted condition below. No asymptotic or finite-order assumption.

## Rooted states and exact derivatives

For a rooted tree R with root o, write A(z) for the maximal-matching cardinality polynomial restricted to o covered, B(z) for o uncovered, Q=A+B, and C(z)=product over root children i of Q_i(z), i.e. the ordinary maximal-matching polynomial of R-o. A leaf has A=0, B=C=Q=1. The identities

    A = z C sum_i C_i/Q_i,     B = C product_i A_i/Q_i

follow by choosing the sole matching edge at the root, or leaving the root uncovered and requiring every child covered. In the covered case, choosing edge oi makes all edges incident to o or i dominated, and the remaining child forest contributes C_i. Empty products are 1. All Q and C have positive value at z=1. A=0 only for a root with no child.

Evaluate all following quantities at z=1, with primes denoting ordinary derivatives. Define

    r=C/Q>0,  a=A/Q in [0,1],  delta=Q'/Q-C'/C,  c=(A/Q)'.
    S=(A/C)(1)=sum_i r_i, P=(B/C)(1)=product_i a_i,
    D=S+P=Q/C,  W=(A/C)'=sum_i r_i(1-delta_i),
    K=(B/C)'=sum_i c_i product_{j != i} a_j,
    E=S-W=sum_i r_i delta_i,  N=W+K=D delta.

In particular r=1/D and a=S/D. When S>0, set x=W/S. Then c=a(x-delta)=rW-a delta. For a leaf delta=c=0. The exact leaf-extension margin, valid also for a leaf, is

    r(1-delta)+c
      = [D(1+W)-(S+1)(W+K)]/D^2
      = [(1-P)(S-W)+(S+1)(P-K)]/D^2.             (1)

No assumption on the sign of the individual derivatives c_i is justified: they can be negative, so simply ignoring the product derivative is incorrect.

## Rooted induction with at most one unforced child

Say a rooted tree has condition L if, at every vertex, either it has a leaf child, or at most one of its children does not itself have a leaf child. The leaf is allowed. Rooted paths with leaves and pendant stars attached along the path have L. More generally, if a child itself has a leaf child, its root must be covered in every maximal matching, so a_i(z)=1 identically and c_i=0, regardless of deeper structure.

**Lemma.** For every R with L, 0<=delta<=1 and r(1-delta)+c>=0. For a nonleaf also 0<=x<=1 and c<=a.

Proof by induction from the leaf. The children satisfy the three inequalities. Thus 0<=W<=S. If a child is a leaf, P(z)=0 identically, K=0, D=S>0, delta=W/S and c=0. Otherwise by L all but at most one child have a_i=1 identically. Thus either P=1,K=0 or P=a_i,K=c_i. In both cases K<=P: for the exceptional child, c_i=a_i(x_i-delta_i)<=a_i (leaf handled separately). For any child j put p_j=product_{i != j} a_i in [0,1]. Its contribution to N is

    r_j(1-delta_j)+p_j c_j
      = (1-p_j) r_j(1-delta_j)
          + p_j [r_j(1-delta_j)+c_j] >=0.

Consequently N>=0; also N=W+K<=S+P=D. This proves 0<=delta<=1. Equation (1), with 0<=P<=1, S-W>=0 and K<=P, proves the leaf-extension margin. Finally x=W/S in [0,1] and c=a(x-delta)<=a. This completes the induction.

**Corollary for an arbitrary new root:** if all its rooted child trees satisfy the lemma, then W in [0,S], E>=0 and N>=0, even when the new root itself need not satisfy L. The same convex combination proof gives N>=0. We do not assert N<=D or the extension margin at such a root. If S>0 and E=0, all delta_i=0; then c_i=a_i x_i>=0 (or 0 for a leaf). Thus W=S>0 and K>=0, so N>0. Therefore at least one of E,N is positive at any such nonleaf root.

## Exact strict flattening identity

Remove a pendant k-leaf star (its center v adjacent to u, k>=1) from T to get H, rooted at u. In that star Q_v=A_v=kz and C_v=1, B_v=0. The polynomial for T is

    Q_T = z[k Q_H + C_H].

Indeed if uv is selected, the remaining forest contributes C_H; if not, v is internally covered in one of k ways and H has any maximal matching. Flatten the star into k+1 leaves at u. Since u must then be covered,

    Q_flat = A_H + (k+1) z C_H.

Taking logarithmic derivatives at 1 and using the above variables for H gives the exact difference

    avm(T)-avm(flat)
       = E/(S+k+1) + k N/(k(S+P)+1).              (2)

The denominators are strictly positive. If all children of H satisfy the lemma and u has a neighbor in H, the corollary proves E,N>=0 and at least one strictly positive; (2) is strictly positive. This covers arbitrary k, not just 2-paths.

For the specified diameter path P, after deleting the selected pendant star the two path arms rooted at the neighbors of u are rooted paths decorated by leaves or pendant stars. They have L, as do the other attached stars/leaves at u. The corollary applies regardless of how many such stars remain. A diameter path has no off-path neighbor at either endpoint; in fact a depth-two star can only attach at an internal vertex at distance at least two from both endpoints. Flattening keeps the diameter path and connectivity. Distances from moved leaves to vertices outside the former star drop by one, distances among former leaves stay two, and distances from the former center v to its former leaves increase from one to two. All other distances are unchanged. Thus the new diameter is still d (a pendant star off a diameter path forces d>=4), and order is unchanged. Iteration terminates at the claimed caterpillar.

## Kernel-checked scalar implications

[Lean file](../sims/Lobster108.lean), exact Git blob 09e8a8ef1e0bea4cfb813728125797807b79cf46, compiled locally with Lean 4.36.0-rc2, import Std and warningAsError=true, exit 0. Five named declarations report only propext, Classical.choice, Quot.sound: spine_numerator, unary_margin, weighted_child, flatten_gap, flatten_strict. They prove the rational scalar inequalities used in the induction and cross-multiplied strict comparison. The rooted-state bijections, condition L induction, identity (2) as a graph-mean comparison, and diameter argument are analytic, not claimed kernel-formalized.

## Frontier

The general root deletion inequality 0<=avm(R)-avm(R-o)<=1 and leaf-extension margin are plausible outside L but not established here. Exact rooted state recursion shows the obstruction: multiple children with nonconstant a_i can give K>P (indeed positive logarithmic product derivatives greater than 1 occur in small trees); the proof of (1)'s sign cannot simply assume K<=P. Establish a sharper product derivative bound K <= P+(1-P) E/(S+1), or a different comparison, to extend to arbitrary depths. This bound is sufficient to propagate both inequalities, since it also implies K<=P+E and hence N<=D. The Director's single-center result and A82 leaf concentration are independent. If the latter is proved, this theorem immediately extends it to every tree within distance two of a diameter path. No new original result record or scoreboard change.
