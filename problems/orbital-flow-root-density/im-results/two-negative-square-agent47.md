# Square flow domination for two-negative-edge double covers

Agent 47, 2026-12-02. Analytic companion, independent review and external priority pending. The original density problem Cameron 72(2) is already counted once. This excludes a new all-rank class from the remaining subcubic order-two root question.

## Theorem

Let H be a connected bridgeless loopless multigraph, with an unbalanced signing that can be switched to at most two negative edges. Let L be the connected double cover. Define P_J(y)=T_J(0,y)=(-1)^r F_J(1-y), where r is cycle rank. Then coefficientwise

    P_L(y) >= P_H(y)^2 / y.                           (1)

For a signing with exactly one negative edge, equality holds (the lift is a two-edge sum of two copies of H). If H is subcubic, a signing switching to two negatives but not one gives strict inequality at every y>0. Thus a connected bridgeless subcubic host with a free involution of nonzero fixed term and quotient whose voltage class has a representative of at most two negative edges has no orbital real root x<1. This covers arbitrarily high rank and does not assume that H is a minor of L.

## Four-terminal boundary polynomials

Choose a switched representative with negative edges uv and ab, and delete them to obtain R. The four endpoint positions u,v,a,b are labeled even if some vertices coincide. R is connected: otherwise a cut of H lies in the two deleted edges, and bridgelessness makes both deleted edges precisely that cut, contrary to unbalancedness.

For any finite field of sufficiently large odd characteristic, assign four nonzero terminal values t_u,t_v,t_a,t_b summing to zero. Write f_R(t) for the number of nowhere-zero flows on the edges of R with the specified boundary divergence (several labels at one vertex contribute their sum). By inclusion-exclusion over zero edge coordinates, f_R(t) is a polynomial in q, the field order, depending only on the subset-sum vanishing pattern of t. Indeed for any retained-edge subgraph, a solution exists exactly when every connected component has zero sum of its terminal labels, and then the number of unrestricted solutions is q to the cycle rank of that subgraph.

Let A denote pairing uv|ab, B pairing ua|vb, C pairing ub|va, and let 1_A denote the indicator that both pairs in A have sum zero, likewise B,C. No terminal value vanishes, and the total sum is zero. A proper nonempty zero-sum subset is necessarily a pair. A subgraph that admits the boundary flow either keeps all terminals in one component or splits the labels into two zero-sum pairs, with other components allowed to contain no labels. Thus

    f_R(t)=a(q)+b(q)1_A+c(q)1_B+d(q)1_C.              (2)

The coefficients are defined by the respective partition classes in inclusion-exclusion. Alternatively the generic pattern and the three single-pair patterns determine them uniquely for large odd q. Pair-pattern intersections have exactly two pairings, since all three would force 2t_u=0.

For r_R the ordinary cycle rank, set

    U=(-1)^r_R a(1-y),
    V=(-1)^(r_R+1) b(1-y),
    W=(-1)^(r_R+1) c(1-y),
    Z=(-1)^(r_R+1) d(1-y).

Then

    U,V,W,Z >=_c 0,    U >=_c V+W+Z.                  (3)

Here is a direct proof, valid for arbitrary connected R with four labeled terminal positions. For a nonloop nonbridge edge e, boundary-flow deletion/contraction gives f_R=f_(R/e)-f_(R-e). Contracting identifies terminal positions if necessary, with their values summed; the individual labels are retained. The deleted graph is connected and its cycle rank is r_R-1, so the normalized vector (U,V,W,Z) is the sum of the two minor vectors. For a loop the vector is y times that for loop deletion. Repeat until the connected graph is a tree (possibly a single vertex). For a tree the internal flow is uniquely determined by the signed terminal sum on either side of every edge cut. If an edge separates zero or four labels, the vector is zero. Every 1+3 split has nonzero sum. All 2+2 splits in a tree give the same pairing, since distinct 2+2 partitions are incompatible as tree cuts. Consequently the count is either 0, 1, or 1 minus the indicator of one pairing. Every terminal tree satisfies (3). Nonnegative addition and multiplication by y prove (3) for R. This argument also treats all contractions with coalescent terminal labels, and uses no assumption of generic position on the graph.

## Square identity

For ordinary H, the reinserted edge variables enforce pairing A. Over an odd field the cardinality of A is (q-1)^2, and each intersection A with another pairing has cardinality q-1. Thus, writing t=q-1,

    F_H/t = t(a+b)+c+d.

In L the four crossed edges run from the first sheet to the second; their endpoint permutation is pi=(u v)(a b). It preserves each of the three pairings. Therefore (2) gives f_R(pi t)=f_R(t), and simultaneous sign reversal of all boundary values also preserves the counts. The lift flow polynomial is the sum of f_R(t)^2 over all four nonzero values summing to zero. The number of such tuples is t(t^2-t+1) (the flow polynomial of four parallel edges). Each pairing has t^2 tuples, each pairwise intersection has t tuples, and the triple intersection is empty. Hence

    F_L/t = (t^2-t+1)a^2
             +2t a(b+c+d)+t(b^2+c^2+d^2)
             +2(bc+bd+cd).

Both identities hold as polynomial identities since they hold over all sufficiently large odd finite fields. Subtract the square of F_H/t, put t=-y, and substitute the normalized variables. Since r_H=r_R+2 and r_L=2r_H-1 is odd, this yields exactly

    P_L/y - (P_H/y)^2
      = (1+y)[U^2-W^2-Z^2 + y(2UV-V^2) +2V(W+Z)].   (4)

Every term in the bracket is coefficientwise nonnegative by (3). For example U^2-W^2-Z^2 >=_c (V+W+Z)^2-W^2-Z^2 >=_c 0, and 2UV-V^2=V(2U-V)>=_c0. This proves (1).

If the signing has just one negative edge, deleting it leaves H connected and the two crossed copies of that edge are a two-edge cut. For each nonzero boundary value, the two identical sides have F_H/(q-1) flow choices, giving F_L=F_H^2/(q-1), equivalently equality in (1).

For a two-negative representative on a bridgeless H, any bridge of R that separates a crossing pairing B or C can be switched across its cut to change both original negatives to positives and that bridge to the unique negative. A bridge of R cannot separate zero/four labels or pairing A, because it would be a bridge of H. If there is no crossing-pair bridge, every original bridge of R has a 1+3 terminal split. Contract all nonbridge edges, allowing loop deletions with their y factors; no nonbridge becomes a bridge during contractions. This gives one deletion-contraction summand whose final tree has only 1+3 splits. Hence U-(V+W+Z) is a nonzero polynomial. In (4) the first term is then strictly positive for all y>0. In particular (1) is strict unless the class switches to a single negative. This strictness argument in fact holds without the degree restriction.

A connected bridgeless subcubic H with at least two edges has connected graphic and cographic matroids (no cut vertex). Its P_H/y has constant term beta>=1 and leading coefficient one. If its cycle rank is at least two it is strictly greater than 1 for every y>0. Thus (1) gives P_L>P_H for y>0, excluding cancellation in the order-two Burnside average when rank-drop parity is odd; even parity needs no comparison. The rank-one cycle case has even (zero) drop. Together with the earlier propagation and beta endpoint results, any remaining subcubic root x in (0,1) therefore requires a switched representative with at least three negative edges in every switching class.

## General k-negative reduction and the obstruction to a naive extension

Let the k negative edges of a minimal switched representative be deleted to form R. R is connected: a disconnected component cut would contain only negatives, switching that component strictly reduces their number. There are 2k endpoint labels paired by the fixed-point-free involution pi. Repeated nonbridge deletion/contraction on R and loop deletion gives a positive normalized linear combination of terminal-tree templates: for each connected terminal tree T, f_T(t) is the indicator that every tree-edge terminal cut has nonzero sum. A deletion contributes a sign canceled by the cycle-rank normalization; a loop contributes y. Thus one may write

    (-1)^r_R f_R(1-y;t)=sum_T w_T(y) f_T(t),

in the sense of the finitely many subset-sum patterns, with nonnegative polynomial weights. The individual finite-field values are interpreted as their polynomial expressions for each pattern.

For a tree T, let H_T be T with one chord per terminal pair. Let K_(T,U) be the graph formed from disjoint copies of terminal trees T,U by connecting each label i in T to pi(i) in U with an edge. Then exact flow counting gives

    P_H = sum_T w_T P_(H_T),
    P_L = sum_(T,U) w_T w_U P_(K_(T,U)).

The signs agree because r(H_T)=k and r(K)=2k-1, and all tree templates are connected. Thus a sufficient condition for square domination at arbitrary k is copositivity, coefficient by coefficient, of the symmetric matrix with entries

    y P_(K_(T,U)) - P_(H_T) P_(H_U).

The termwise version is false already for k=3. With labels 0,...,5 and paired chords 01,23,45, take

    T = {05,12,25,34,45}
    U = {03,13,14,15,25}.

Both P_(H_T) and P_(H_U) are y+2y^2+y^3. The cross graph has

    P_(K_(T,U)) = y+3y^2+4y^3+3y^4+y^5,

whereas their product divided by y is y+4y^2+6y^3+4y^4+y^5. The diagonal lifts instead each have P=y*4+11y^2+11y^3+5y^4+y^5. These polynomials can be reproduced by ordinary deletion/contraction or the retained-edge subset formula. This is a counterexample to a proposed proof strategy, not to the square conjecture for actual covers. The [follow-up cut-reduction theorem](cut-reduction-agent47.md) strengthens this obstruction: arbitrary two-template positive mixtures already violate square domination, so only the constrained cone of templates arising from actual common networks (or a different invariant) remains a viable route.

## Scope

All claims above are analytic. The exact four-terminal identity is consistent with the classical flow-cut decomposition literature (e.g. Decomposition formulas for the flow polynomial, European Journal of Combinatorics 26 (2005), 1086–1093, DOI 10.1016/j.ejc.2004.05.004). The particular signed-cover square comparison and the positivity of the boundary partition vector are not established as prior results by the scoped search; independent review and priority remain pending. The full arbitrary-signing square inequality is a conjecture only.
