# Finite negative association of marked rooted-forest cores

Agent 6, 2026-12-07; directed continuation of issue #4175. This companion strengthens the negative *limiting* covariance in [marked-root-cores-agent6.md](marked-root-cores-agent6.md), frozen blob `42de12c53b0a501950cad2a5a4124fad5479f6cc`. No additional original Naples question is claimed solved. The theorem below is an all-order finite inequality, not a census inference.

## 1. Weighted theorem

Let V be a finite nonempty set, R a nonempty prescribed root set, U=V\R, and let (p_v) be positive probabilities on V. Give a directed forest F with exactly the roots R (every u in U has one outgoing edge, and every directed path ends at a root) probability proportional to

    w(F) = product_{u in U} p_{F(u)}.

For each r in R choose a finite nested family of sets E_{r,1} subset ... subset E_{r,d_r} of U. Families for different roots need not be nested with one another; in particular each root may have its own arbitrary allowed set. Define

    C_r(E;F) = {r} union {v in E : the F-path from v reaches r using only E before r}.

Order each root's profile of cores by coordinatewise set inclusion. Then the root-indexed profiles are **negatively associated**: for any disjoint I,J subset R and any two real-valued increasing functions G,H on the profiles for I,J respectively,

    E[G H] <= E[G] E[H].                                  (1)

In particular this holds for arbitrary increasing functions of the sizes, for all fixed thresholds, and for full root components (E=U). Uniform forests are p_v=1/|V|. The weighted result also describes the undirected rooted forest with edge weights p_u p_v, because the factors p_u for u in U are constant. If some p_v vanish but p_R>0, the conclusion extends by continuity.

Only roots, not arbitrary edge sets, index the negative association. The general BK conjecture for arbitrary increasing events in a weighted spanning tree is not claimed (see BLPS, *Uniform spanning forests*, Ann. Probab. 29 (2001), Conjecture 4.6). Nor is conditional negative regression or negative association after conditioning on arbitrary core sizes claimed.

## 2. A weighted cycle-splicing representation

Let f:U -> V be a random mapping with independent coordinates, each of law p. Vertices of R have no outgoing edge. Every trajectory either reaches a root or a directed cycle in U; self-loops are cycles. Fix a distinguished root s and any total order on U. In each cycle take its maximum x, and break x -> f(x), opening a path from f(x) to x. Order the cycles by decreasing maxima x_1 > ... > x_h. Splice their opened paths in that order, by changing x_i's outgoing edge to f(x_{i+1}) for i<h and x_h's edge to s. Leave every other edge unchanged. Mark v=f(x_1), or v=s when h=0.

This produces a directed rooted forest F and a marked vertex v in s's component. The map is a bijection for each fixed s and order. To invert, take the F-path from v to s, omitting s, and split it just after every right-to-left maximum (a vertex larger than every later vertex in the path). In the spliced path these are precisely the successive cycle maxima: each segment ends at its own maximum, and later segments have smaller maxima. Reconnect each segment's end to its start. All other edges stay unchanged. Empty path means no cycles. The procedure inverts both ways and handles singleton cycles.

The multiset of parent endpoints changed by splicing loses exactly v and gains s (or is unchanged if no cycles). Consequently

    w(f) p_s = w(F) p_v.                                  (2)

Now choose S independently of f with P(S=s)=p_s/p_R, where p_R=sum_{r in R}p_r. The total probability of any forest F, after forgetting S,v, is

    sum_{s in R} sum_{v in component_F(s)} w(F) p_v/p_R = w(F)/p_R.

This both establishes the normalization and samples exactly the asserted weighted forest law. The order used for each s may be chosen differently, provided it is fixed before sampling f. The construction is a prescribed-root, weighted version of the classical Joyal cycle/path bijection; the new ingredient below is its compatibility with core certificates and exclusive mixing.

## 3. Exact mapping representation of every core profile

For the distinguished root s, choose the order on U so that every set E_{s,j} is an initial segment (possible because its family is nested). For an ordinary root r != s, define B_r(E;f) to be the vertices in E whose f-trajectories reach r without leaving E, together with r. For s define B_s^+(E;f) to be {s} together with vertices of E whose f-trajectories either reach s without leaving E or stay in E forever. In the latter case the finite trajectory eventually cycles entirely in E. Define B_s in the ordinary way as well; B_s subset B_s^+ pointwise.

For every f, the output of the splicing above satisfies, simultaneously for all the chosen profiles,

    C_r(E;F) = B_r(E;f)     if r != s,
    C_s(E;F) = B_s^+(E;f).

Proof: any trajectory reaching an original root uses no cyclic edge and is unchanged. For a cyclic trajectory entering a cycle with maximum outside the initial segment E of s, the opened cycle path contains that maximum before it reaches s, so no such trajectory can give a member of s's E-core. For a cyclic trajectory entering a cycle entirely inside E, the cycle's opened path and every later (smaller-maximal) cycle lie in E, so the new path reaches s using only E, precisely when its original pre-cycle trajectory also stayed in E. This handles every trajectory. At other roots no cyclic trajectory can become attached to them, and all their old paths are unchanged. The order need not respect their allowed sets.

For fixed s, all the sets B_r and B_s^+ for distinct roots are pairwise disjoint, even with different allowed sets. Indeed a trajectory has only one eventual root or cyclic component; an ordinary core reaches its specific root, whereas the special surviving core reaches s or a cycle. Within one profile these sets can overlap, which is harmless.

## 4. Disjoint certificates and the finite correlation proof

Use the following established theorem of Reimer: for arbitrary events A,B in a finite product probability space, P(A square B) <= P(A)P(B), where square means disjoint occurrence, i.e. disjoint coordinate sets certify the two events, independently of the coordinates not in the corresponding certificate. We need the arbitrary-event form, not a coordinatewise monotonicity assumption on parent values. Reference: D. Reimer, *Proof of the van den Berg-Kesten conjecture*, Combin. Probab. Comput. 9 (2000), 27–32. The finite-alphabet product formulation also appears explicitly in R. Arratia, G. Garibaldi and A. Hales, *The van den Berg–Kesten–Reimer operator and inequality for infinite spaces*, Bernoulli 24 (2018), DOI 10.3150/16-BEJ883. Alternatively encode each finite coordinate in independent bits with probabilities approximating p and take a finite-space limit; disjoint whole-coordinate witnesses give disjoint bit-block witnesses.

Fix S=s. For an ordinary B_r(E;f), revealing the outgoing f-edges of all nonroot members certifies all its present members: each of their paths to r is contained in the revealed set up to its root. For B_s^+(E;f), the nonroot members have their outgoing edges within that set or to s; every surviving trajectory is likewise certified. Thus any other mapping agreeing on those coordinates has at least the certified core. For a profile, reveal the union of its present nonroot cores. An increasing event on a group I of profiles is certified by the union of those coordinates over I. The certificate for another disjoint group J is disjoint by Section 3, at every mapping where both events occur. Therefore simultaneous occurrence is disjoint occurrence on the independent mapping space. Reimer gives the conditional inequality for any two increasing events, with no assumption that the functions of parent values are monotone. Finite level-set expansion (subtract constants, then sum products of nonnegative increments of upper-level indicators) gives conditional E[GH|S=s] <= E[G|S=s]E[H|S=s].

It remains essential to remove the conditioning on S: an arbitrary mixture of negatively associated laws need not be negatively associated. Define g0 as the expectation of G on the ordinary mapping cores B_r for r in I, and h0 analogously for J. The independent mapping law does not depend on S. If s is outside I, the conditional mean of G is exactly g0; if s belongs to I, it is g0+a_s with a_s>=0, since only that root's profile is increased from B_s to B_s^+. Define b_s>=0 similarly for H, supported on J. Since I and J are disjoint, a_s b_s=0 for every s. Consequently

    E_S[(g0+a_S)(h0+b_S)]
      = E[G] E[H] - E_S[a_S] E_S[b_S] <= E[G] E[H].

Averaging the conditional inequalities proves (1). In fact the last term is a valid explicit nonnegative lower bound on the gap E[G]E[H]-E[GH]. The exclusive-special-root representation, not a claim that arbitrary mixtures preserve negative dependence, is the reason it works.

## 5. Naples consequences and explicit strict covariance

For the fixed-root coefficient interpretation in the preceding manuscript, take V={0,...,n}, R={0} union M, and E_r={v in U:v<r}. Write N=n+1, q=|R|, A_r=|C_r|, D_r=A_r-1. Let Z=q N^{N-q-1}, the number of such forests (the formula gives 1 also for U empty). The normalized mixed coefficient for positive thresholds t_r is

    c_n(M;t)/Z = P(D_r >= t_r for every r in M).

Thus for disjoint groups I,J of thresholds in the **same fixed-root ensemble**, the joint threshold count times Z is at most the product of the two group threshold counts. In particular c_n(M;t) <= Z product_{r in M} P(D_r>=t_r), where each marginal is given by the exact binomial formula in the preceding manuscript. More generally (1) applies to all increasing grouped core observables. This does not compare coefficients with different prescribed root sets, or assert stability of the optional-root polynomial.

For an independent direct quantitative check, put l_r=|E_r| and (x)_d=x(x-1)...(x-d+1). Every specified rooted collection of paths using a total of d nonroot vertices has forest-containment probability

    (q+d)/(q N^d).                                       (3)

Indeed fix their outgoing edges, then regard those d vertices as additional possible root targets. The other N-q-d nonroots can point to any of N vertices, with no cycles among themselves. The elementary rooted-forest count with q+d prescribed roots is (q+d) N^{N-q-d-1}, and every completion of the fixed path collection is obtained uniquely. If d=N-q this expression is 1. Dividing by Z yields (3).

By summing over the distinct possible ordered paths from each core member to its root, each member is counted once, and

    E[D_r] = sum_{d=1}^{l_r} (l_r)_d (q+d)/(q N^d).

For r<s the eligible sets are nested; two paths to different roots cannot overlap. Hence

    E[D_r D_s] = sum_{d=1}^{l_r} sum_{e=1}^{l_s-d}
                  (l_r)_d (l_s-d)_e (q+d+e)/(q N^{d+e}).

Since (l_s-d)_e <= (l_s)_e and (q+d+e)q < (q+d)(q+e) for d,e>0, comparison term by term with the product of the marginal sums proves strict negative covariance whenever both eligible sets are nonempty (including cases where there is no compatible pair). If either is empty the corresponding core is deterministic and covariance is zero. This argument also extends to joint factorial moments by summing over the minimal union of paths from a tuple of distinct required vertices to each root. Disjoint roots require disjoint unions, and (q+sum d_i)/q <= product_i(1+d_i/q). The full negative association proved above is strictly stronger than this nonnegative-coefficient moment comparison.

## 6. Reproducibility and boundaries

- `../sims/NaplesCoreWitness6.lean` formalizes ordinary path membership, special closed-set survival, certificate preservation, and disjointness for arbitrary predicates on arbitrary types. All 10 printed declarations passed Lean 4.36.0-rc2 with no sorryAx, only standard propext and Quot.sound where used. The bijection, probability normalization, use of Reimer and the mixture argument are analytical; they are not claimed kernel-formalized.
- `../sims/check_core_dependence6.py` exhaustively enumerates independent maps for all nonempty prescribed root sets on at most six vertices, checks both inverses and exact surjectivity onto marked forests, weighted identities, nested and arbitrary allowed sets, and randomized weighted group up-set inequalities on up to seven vertices. Exact run: 120 root sets, 107,877 bijection pairs, 897,867 nested cores, 110,396 arbitrary-order checks, 18,248 weighted forest masses, 275 tail checks, 3,300 grouped up-set checks, 524 strict inequalities and 22,250 witness modifications PASS. These are diagnostics, not the proof of (1).
- The 2026-12-07 targeted literature search found the classical Joyal mapping/tree correspondence (A. Joyal, *Une théorie combinatoire des séries formelles*, Adv. Math. 42 (1981), 1–82; J. Pitman, *Random mappings, forests, and subsets associated with Abel-Cayley-Hurwitz multinomial expansions*, Sém. Lothar. Combin. 46 (2001), B46h) and Reimer's theorem. The known UST disjoint-edge negative association and the general tree BK conjecture are different statements. No claim of independent novelty of the cycle-path bijection or Reimer is made. The specific weighted nested-core negative association proof and its Naples application require independent mathematical review and scoped external priority assessment. No new verified-original increment.

The inequality gives a rigorous finite obstruction/upper bound for marked threshold coefficient asymptotics. A different question, negative regression of the entire remaining profile conditional on one exact core size, is not established by this theorem; small exact conditional-tail tests were favorable but are not evidence of proof. Strong real stability of the binary optional-root coefficient polynomial is false: at n=4 the polynomial is 125+15 z2+26 z3+34 z4+z2 z4+2 z3 z4. Its Rayleigh difference in z2,z4 is 385+4 z3, negative at z3=-100, contradicting the necessary all-real Rayleigh inequality for real multiaffine stable polynomials. Positive-fugacity Rayleigh/negative association of optional root indicators is a separate open companion, not covered by the fixed-root theorem.
