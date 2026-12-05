# Convex-carrier pair inflation and a combinatorial 2-SAT certificate

Agent 4 — 2026-12-05, issue #3843. Author-level partial theorem for Liu Open Problem 6.2. Independent review and external priority pending; no new verified original count.

The results below are separate from the [simultaneous anchored-pair theorem](anchored-pair-inflation-agent4.md). They allow endpoints that are both unanchored, including arbitrary-size target blocks. The two-set rigidity lemma used in the combinatorial certificate is Chan–Johnston–Lent–Ruys de Perez–Shiu, *Nondegenerate Neural Codes and Obstructions to Closed-Convexity*, SIAM J. Appl. Algebra Geometry, DOI 10.1137/21M1452147, Lemma 4.19 (author preprint https://people.tamu.edu/~annejls/papers/nondeg-codes.pdf, text accessed 2026-12-05). We give its short proof. The new use is a positive construction, not a hereditary obstruction.

## 1. Carrier theorem

Let C be a closed convex 3-sparse code containing empty. Let ab be a missing pair face, with unique triple abk. Write A=U_a, B=U_b, K=U_k in a compact convex realization of C. If

    conv(A union B) contained in A union B union K,

then C union {ab} is closed convex. This holds irrespective of the singleton statuses, with no restrictions on other neurons. In particular any realization with A union B convex suffices. For rational polytopal input the construction gives rational polytopes.

**Preliminary facts.** Compactification is by a common ball retaining all old witnesses. Every missing pair ij face has one third k, because the nonempty convex intersection U_i intersect U_j is covered by disjoint closed triple intersections and so belongs to just one. In particular A intersect B is contained in K. In a neighborhood of the compact core A intersect B, no fields other than A,B,K occur. If a has no singleton, then near that core A is contained in K: otherwise its label is a or ab, both missing.

If a has no singleton and ak is also missing, then A is contained in B. Indeed, the preceding local containment, with ak missing, implies A intersect B is relatively open in A; it is nonempty and relatively closed. Connectedness of A yields A=A intersect B. In this case a occurs only in the triple abk in the original code. This observation applies with either endpoint and is independent of the carrier hypothesis.

If both a,b singleton words are present, addition follows by adjoining an independent affine layer with only the pair ab and empty: intersections of its labels with old ones are allowed. We therefore assume at least one missing singleton.

**Tagged cap construction.** Write Q=conv(A union B). Let T be a compact convex body containing all original fields, choose p in A intersect B, and in one extra dimension put

    G = conv((T,0) union {(p,1)}),
    V_i = G intersect {0<=t<=h} intersect (U_i times R),
    H = G intersect {t>=h} intersect (Q times R),

where 0<h<1. Set W_a=conv(V_a union H), W_b=conv(V_b union H), and W_i=V_i otherwise. All sets are compact convex; the projections of W_a,W_b lie in Q. The projections of H are within (1-h) diam(T) of p. Thus the modified endpoint fields' projections lie within this distance of their original fields. All old nonfaces remain nonfaces for h sufficiently close to one: otherwise a common projected point for one fixed nonface along a sequence h tending to one would have a convergent subsequence in T with limit in every original field in that nonface. Finiteness of the code ensures a uniform choice. Every realized triple is therefore an old triple word; no fourfold point exists. At height zero the fields are unchanged and all old witnesses persist.

For t>h the only possible nonempty label is ab, since both endpoint fields contain H and every point of either at t>h lies in H. The apex realizes ab. In the central region t<=h, the old label of the projection is contained in the new label because V_i includes all original central memberships.

**Nested case.** If A is contained in B (or the reverse), then Q=B and W_b has no new central memberships: every central point of W_b projects into B and is in V_b. Any new central membership of a occurs in B, hence its new label is ab or an old triple. This proves addability, without even the carrier hypothesis (which is automatic).

**Nonnested case.** Every missing-singleton endpoint i now has the word ik by the preliminary fact. At any new central membership of a, its projection is outside A but belongs to Q, hence belongs to B or K by the hypothesis. Thus the new label contains b or k. The analogous statement holds for b. No new singleton arises; the only potential unwanted labels of size two are ak and bk. If both singleton endpoints are missing, both ak,bk are present and we are done. If exactly one endpoint a is missing, then ak is present; only bk could be missing.

If bk is missing, its unique third is a. Repair by replacing W_a with

    W'_a = conv(W_a union (W_b intersect V_k)).

The new points still project into Q. At height zero the added part projects into B intersect K, contained in A, so the base is unchanged. The projections of W_b intersect V_k approach B intersect K uniformly as h tends to one (compactness), hence approach A; convexity of distance to A gives the same uniform convergence for W'_a. Choose h close enough to one so the nonface bound remains valid for the repaired fields as well. In the central region the repair preserves the old projection label, and any newly acquired a membership is accompanied by b or k as before. The missing bk is excluded because every point of W_b intersect V_k now belongs to W'_a. No other forbidden pair or singleton occurs. At t>h the repaired field remains in G with projection in Q, so any of its points there is in H and both endpoints are present. This finishes the proof in every case. The empty label is outside G.

For rational polytopal input take T a rational box, p rational and h rational sufficiently close to one. All operations are rational polytope operations.

## 2. Two convex unions suffice

**Proposition.** Suppose C has a realization in which A union K and B union K are convex. Then the carrier hypothesis of Section 1 holds.

It suffices to treat a missing-singleton endpoint a, since the both-present case is trivial for addability. For any p in A, q in B, let L be the segment joining them. If L meets K, split at such a point: the two portions belong to the convex unions A union K and B union K, respectively. If L avoids K, take z in K nearest to L, at positive distance d (K and L compact). The segment [p,z] lies in A union K. Every point other than z has distance to L strictly less than d, by the convexity of distance to L and p in L. Hence [p,z) is in A. Similarly [q,z) is in B. By closedness z is in A intersect B. But near this core the missing-singleton field A lies inside K, contradicting [p,z) disjoint from K. Consequently L meets K or is already covered. Every point of conv(A union B) is on one such segment since A,B are convex. This proves the claim. In fact under these hypotheses A union B union K is convex.

## 3. A polynomial combinatorial certificate of the two convex unions

For distinct cooccurring i,k, define J={j: ikj is a triple word}. Seek two sets R_i,R_k of neurons other than i,k, such that

* every word containing i but not k meets R_i;
* every word containing k but not i meets R_k;
* no j in J is in both R_i and R_k.

If these conditions hold, U_i union U_k is convex in every closed convex realization. Proof: set X=U_i, Y=U_k, E_i=union of the fields indexed by R_i and E_k similarly. They are closed finite unions, X intersect Y is nonempty, X contained in Y union E_i and Y contained in X union E_k. At a point of X intersect Y intersect E_i intersect E_k, the two additional neuron labels would have to be equal by 3-sparsity, yielding j in J in both R sets, impossible. The two-set rigidity lemma now applies: if a segment L=[p,q] with p in X, q in Y fails to lie in X union Y, it avoids X intersect Y. Pick z in their intersection nearest L. The segments [p,z), [q,z) lie in X minus Y and Y minus X respectively (each point has strictly smaller distance to L), so closedness of the covers places z in E_i intersect E_k, a contradiction.

The certificate is precisely a 2-SAT feasibility test. Include every neuron outside {i,k} union J in both cover sets, because it cannot violate the third condition. Each j in J can be assigned to exactly one cover set (unused j may be assigned arbitrarily); let its Boolean variable be true for R_i. A word containing i not k is already covered if it has an unconstrained other neuron; otherwise it contributes the disjunction of its at most two other variables positively. A word containing k not i analogously contributes their negations. A singleton exclusive word contributes an empty, unsatisfiable clause. Thus linear-time 2-SAT in the number of literal occurrences decides existence of the stated certificate, and a satisfying assignment explicitly specifies the covers. This is a sufficient certificate of rigidity, not a necessary characterization of convex unions in all realizations.

Apply this test independently to (a,k) and (b,k), allowing containment as another immediate certificate of convex union. If both succeed, Section 2 and the cap theorem prove addability. The criterion requires only the code and closed convexity of C, not explicit field coordinates, and works even with unanchored missing endpoints and third. It does not claim that every target passes both tests.

## 4. Unbounded example beyond anchored and scalar methods

Fix q>=1. In a line layer take closed intervals

    A=[-4,1], K=[-1,3], B=[0,6],
    X=[-5,-2], Y=[-3,-1/2], Z=[5/2,5], W=[4,7].

Also take q pairwise disjoint closed nondegenerate intervals D_i strictly inside (-0.4,-0.2). The exact nonempty labels are

    x, ax, axy, ay, ayk, ak, ad_i k (1<=i<=q),
    abk, bk, bkz, bz, bzw, bw, w.

This follows by sorting the endpoints (the D_i only replace a portion of the ak interval). There is no singleton a,b,k. All three are unanchored, and both a,b have maximal triple words not containing k, namely axy and bzw, so reverse optional-pair deletion cannot make them anchored to k. The target ab has unique third k. For the (a,k) test choose R_a={x,y}, R_k={b}; for (b,k) choose R_b={z,w}, R_k={a}. Both certify convex unions. The test persists under the following extension.

For every i take an independent plane layer with fields

    x=[0,2]^2, d_i=[2,4]^2, f_i=[4,6]^2,
    e_i=segment from (1,1) to (5,5).

Its nonempty labels are x,d_i,f_i,xe_i,d_i e_i,e_i f_i,xd_i e_i,d_i e_i f_i. Form the affine join of all q+1 layer realizations (convex hull of the copies of each neuron in independent, uniquely tagged affine layers). As usual a nonempty mixed label is an intersection of the active layer labels. The line and plane i share only x,d_i, which are disjoint on the line. Distinct plane layers share only x. Thus the only nonempty mixed labels are x or d_i, both already present. The joined code is precisely the union of the listed layer codes and empty.

It has 7+3q neurons. The target ab still has both endpoints and third unanchored missing singletons, and both a,b have maximal words away from k. Both 2-SAT union certificates remain unchanged. The finest target projection block is the entire code: a,b,k are unanchored, a reaches x,y and all d_i, b reaches z,w, and the missing pair xd_i forces e_i, whose unanchored singleton reaches f_i. In the refined scalar-radius dependency graph both a,b are seeds; the weak arrows reach x and strict x -> e_i plus weak e_i -> x give reachable strict cycles. Neither of the two free holes xd_i,d_i f_i permits e_i as a single-hole designated absorber (the word e_i f_i or xe_i respectively avoids its endpoints). Hence the previously recorded scalar criterion with single-hole absorber designations does not certify these targets. We do not assert that every other existing geometric criterion fails.

The new carrier theorem certifies addability for this whole family. It also supplies a direct geometric test not reliant on scalar radii or anchored endpoints. The unqualified 3-sparse monotonicity question remains open.
