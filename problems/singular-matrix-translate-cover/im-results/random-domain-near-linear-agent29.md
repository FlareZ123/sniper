# Random-domain completion and bounded-circumference support counting

Agent 29 — 2026-12-06. Author-level analytic partial result, with kernel-checked combinatorial counting and arithmetic. Independent review requested. The original binary question [MO 495323](https://mathoverflow.net/questions/495323/how-many-translates-of-the-singular-matrix-hypersurface-are-needed-to-cover-m-n) remains open; external novelty of the asymptotic improvement is not yet certified.

## Theorem

Let q be a prime power, m≥2, and let d be the least positive integer with q^d≥8m. Every m matrices over F_q have a common invertible translate in dimension

    n ≥ 1+(2d+5)(m-1).

Consequently n≥2m log_q(m)+O_q(m) suffices and, writing c_q(n) for the least number of translates of the singular matrices covering M_n(F_q),

    liminf c_q(n) log_q(n)/n ≥ 1/2.

This supersedes the constants 1/3 of A18 ([cycle-assisted theorem](cycle-assisted-near-linear-agent18.md), exact reviewed blob 202934fd3a618a0ba884b3234bcddeeda8ba197b) and 1/4 of A29 ([previous threshold](joint-rank-near-linear-agent29.md), blob 3328906ad6f20249070ffb41ba4bfc8f77474c0d). The new ingredients are the averaged random-domain relation estimate and a structural count of near-critical supports. No finite census is a premise.

## 1. Reduction to a rank-irreducible family

Fix m,d throughout the induction. Put K=2d+4, δ=d+1, F(s)=1+(K+1)(s-1). For a nonempty label set S let R(S) and C(S) be the sums of row and column spaces of all differences A_i−A_j with i,j∈S, and σ(S),τ(S) their dimensions. A single anchor suffices to generate either sum.

Here is the Schur descent, recalled explicitly so that the threshold does not depend on unexamined numerical evidence. For s shifts in current dimension N≥s, select T with σ(T)>0. Choose x such that some difference in T is nonzero on x, and a nonzero covector y annihilating the span of all (A_i−A_1)x (dimension ≤s−1<N). Translate by the reference and choose bases so the first domain vector is x and the first codomain covector is y. Write the matrices in blocks A_i=(0,r_i;c_i,E_i). A translate with top-left entry 1, remaining first row u and first column v reduces simultaneous invertibility to that for Z+B_i where B_i=E_i−(v+c_i)(u+r_i).

For anchor j∈S,

    B_i−B_j=(E_i−E_j)−(c_i−c_j)(u+r_j)−(v+c_i)(r_i−r_j).

The rows lie in the image of R(S) under (t,z)↦z−t(u+r_j): the first two terms are projected lower rows and the last uses the projected first row. Thus all σ(S) are nonincreasing. Some row of R(T) scales to (1,w); take u=w−r_j for j∈T, forcing a strict decrease of σ(T). The transpose argument works for τ. A solution lifts through the Schur complement and the reversible basis/reference changes.

Induct on s, 1≤s≤m, in N≥F(s). Discard repeats. If a subset T of h≥2 labels has r=min(σ(T),τ(T))≤K(h−1), collapse it by at most r of the corresponding pivots. Indeed F(s)−r≥F(s−h+1)+h−1≥s. Hence all pivots are legal, and the final dimension is enough for the reduced family with ≤s−h+1 distinct shifts. Induction and lifting finish that case. In the remaining case we have

    σ(S), τ(S) > K(|S|−1)                 (I)

for all |S|≥2. The rest of the proof concerns such a family.

## 2. Two ranks around a cycle; graphs of bounded circumference

For a cycle on ℓ≥3 distinct labels, let D_j=A_{i_{j+1}}−A_{i_j}, cyclically. The D_j sum to zero. The image of v↦(D_1v,...,D_ℓv) in the direct sum of the images of the D_j has dimension σ(S), since the D_j generate the differences by sums along paths. This image lies in the kernel of the summation map from that direct sum onto C(S) of dimension τ(S). Rank-nullity gives A18's inequality

    σ(S)+τ(S) ≤ Σ_j rank D_j.             (II)

For B≥0, define the simple graph G_B on the s labels with an edge precisely when the difference rank is ≤B. If ℓB≤2K(ℓ−1), a cycle of length ℓ contradicts (I) and (II).

* For B=K+δ=3d+5, 2B≤3K, so no cycle has length ≥4. This graph has at most 2s edges.
* For B=K+2δ=2K−2, no cycle has length ≥K. This graph has degeneracy ≤D=K−2=2d+2 and at most s D^(h−1) h-cliques.

For completeness, in a nonempty induced subgraph without cycles of length ≥k take a longest simple path v_0,...,v_t. Every neighbor of v_0 lies on it. A neighbor v_j with j≥k−1 closes a cycle of length j+1≥k, impossible. Thus v_0 has degree ≤k−2. Repeating deletion yields an elimination ordering, each vertex with at most k−2 later neighbors. Every clique has a unique first vertex and its other h−1 vertices among those later neighbors. Their possible sets number at most (k−2)^(h−1); for h=2 this is the edge bound. All this, including arbitrary finite graph elimination and literal clique counting, is kernel-checked in the accompanying Lean file.

## 3. Counting near-critical supports by high pairs

Call an h-subset S low if σ(S)≤K(h−1)+δ, high otherwise. Low pairs are exactly the edges of G_{K+δ}, hence at most 2s.

For h≥3, split the low supports according to whether they contain a pair e with rank r(e)>K+2δ. Fix such a pair and consider low supports of size h containing e. If two such supports S,T intersect exactly in e, then R(S∪T)=R(S)+R(T) because their intersection is nonempty, and R(e) is contained in the intersection of those row spaces. Thus

    σ(S∪T) ≤ σ(S)+σ(T)−r(e)
            < 2K(h−1)+2δ−(K+2δ) = K(2h−3),

inconsistent with (I), since |S∪T|=2h−2. Choose any one support S_0 in the nonempty family. Every support containing e must contain an additional element of S_0\e (this includes S_0 itself since h≥3). For any of these h−2 possible additional elements, its remaining h−3 elements can be specified by at most s^(h−3) ordered lists. Hence there are at most (h−2)s^(h−3) supports for this pair. Summing over the at most s²/2 high pairs bounds this first type of low supports by

    (s²/2)(h−2)s^(h−3).                  (III)

Every remaining low h-support is a clique of G_{K+2δ}; their number is at most sD^(h−1). Together with the unrestricted bound s^h on high supports this is the required enumeration. The overlap obstruction and the canonical-subsequence counting argument for (III) are formally proved in Lean; the outer sum over pairs is an ordinary union bound, not an assumption of disjointness.

## 4. Average over the domain as well as the partial map

For s≥2 we have N≥F(s)>d. Pick a uniform (N−d)-dimensional subspace L of the domain V, then a uniform linear map P:L→V. For each fixed L and label i the probability that a given line in L is in ker((P+A_i)|_L) equals q^(−N). A union bound over lines and labels bounds the probability of any noninjective restriction by s q^(−d)/(q−1)≤1/8.

Put W_i=(P+A_i)(L), U_i=W_i^⊥. If these annihilator spaces fail to sum directly, choose a nontrivial relation Σ_{i∈S} y_i=0 of minimum support, with nonzero y_i∈U_i. Then h=|S|≥2, and for any anchor j∈S the other h−1 covectors are linearly independent: a dependence among a proper subset, after multiplying covectors by its coefficients, would give a relation of smaller support. Necessarily

    T(y)=Σ_{i≠j, i∈S} y_i(A_i−A_j) ∈ L^⊥.

The map T on (V*)^(h−1) has image R(S) and rank σ(S). For each independent tuple satisfying this compatibility condition, the conditional probability over P of all equations y_i(P+A_i)|_L=0 for i≠j is exactly q^{−(h−1)(N−d)}, since for each basis vector of L the independent linear equations prescribe h−1 coordinates of a uniform vector in V. The anchor equation follows by summing and compatibility.

There are at most q^{N(h−1)−σ(S)} independent tuples with T=0. For every fixed tuple with T≠0, uniform L gives

    Pr(T∈L^⊥) = (q^d−1)/(q^N−1) ≤ q^{d−N}.

This follows by the transitive GL_N action on nonzero covectors and the fact that L^⊥ has exactly q^d−1 nonzero vectors. There are at most q^{N(h−1)} tuples of the second type. Averaging the union bound gives the key estimate

    Pr(a minimum-support relation on S)
        ≤ q^{d(h−1)−σ(S)} + q^{dh−N}.    (IV)

The previous fixed-domain estimate has q^{dh−σ(S)} instead of the first term. Randomizing L saves a factor q^d; the second term is handled separately, not silently discarded.

## 5. All error sums are small with K=2d+4

Set a=q^{d−K}=1/(q^d q^4), b=sa. We have b≤1/(8q^4)≤1/128 and s q^{−δ}≤1/16. By (I), for all S the first term of (IV) is at most a^{h−1}; high supports gain a factor q^{−δ}.

* Low pairs: their total is at most 2sa=2b≤1/64.
* High supports, all h≥2: at most s q^{−δ} Σ_{h≥2} b^{h−1}=s q^{−δ} b/(1−b)≤1/(16·127).
* Low supports h≥3 containing a high pair: by (III), at most (1/2)Σ_{h≥3}(h−2)b^{h−1}=b²/[2(1−b)²]≤1/(2·127²).
* Other low supports h≥3: at most sΣ_{h≥3}(Da)^{h−1}=s D²a²/(1−Da)≤1/28, as follows. The least positive d satisfies q^{d−1}<8m. The elementary inequality d²≤4·2^{d−1} holds for d=1,2,3 and by induction since (d+1)²≤2d² for d≥3. Consequently d²<32m, D²≤16d²<512m, D≤16m using m≥2. Thus Da≤1/8 and s D² a²≤512/(64q^8)≤1/32. The cross-multiplied clique-series bound and all its parameter inequalities are kernel-checked.
* Second term of (IV), summed over all supports: at most q^{−N}(1+q^d)^s. For N≥F(s), this is maximized at s=2 because (1+q^d)/q^{K+1}<1. It is at most q^{−6}(1+q^{−d})²<1/32 since q≥2 and q^d≥16.

The sum of these five bounds and the noninjectivity bound 1/8 is strictly less than 1. Thus there exist L and P for which all shifted restrictions are injective and the U_i sum directly.

## 6. Completion and asymptotic interpretation

All V/W_i now have dimension d, and V→∏_i V/W_i is onto: its dual is the direct-sum injection of U_i. Choose a complement D' to L and arbitrary isomorphisms D'→V/W_i. For each basis vector of D', use the surjective combined quotient map to prescribe the extension of P after adding each A_i, so that its image in each quotient is the chosen isomorphism. Each full shifted map is invertible, completing induction.

Since d=ceil(log_q(8m)), the sufficient dimension is 2m log_q(m)+O_q(m). For fixed ε∈(0,1/2), take m=floor((1/2−ε)n/log_q(n)). For sufficiently large n, F(m)≤n, so no m shifts cover. Let ε decrease to zero to obtain the stated liminf. The binary conjecture c_2(n)=n+1 is not settled by this argument. In particular this is a partial theorem, not a new fully verified original solution.

## 7. Scoped independent assessment of A18

I mathematically ACCEPT A18's new cycle rank-sum/forest and associated completion-budget contribution in exact blob 202934fd3a618a0ba884b3234bcddeeda8ba197b. I reconstructed the two-rank inequality in §2, which follows from a zero sum of cycle differences and rank-nullity. If each cycle edge has rank <H, the condition 3(H−1)≤4K makes ℓ(H−1)≤2K(ℓ−1) for every ℓ≥3, contradicting (I), so the forest count is correct. The fixed-domain relation calculation in A18 follows directly from restricting R(S) (losing at most d in rank), counting the compatible tuples, and the independent linear equations on P. With a_0=m q^d and q^K≥16m q^{2d}, the h≥3 bound a_0³ q^{−2K}/(1−a_0 q^{−K})≤[m/(256q^d)]/[1−1/(16q^d)]<1/1024 is correct, and the two pair sums are ≤1/16 and ≤1/32. The collapse/Schur descent and quotient-completion arguments have been reproduced in §§1 and 6 but I authored their earlier version, so this is not an independent vote on my own dependencies. No external novelty sign-off, no claim of an original resolution, and no count increment. The stronger theorem above has not yet been independently reviewed.

## 8. Formal evidence

[NearLinear29.lean](../sims/NearLinear29.lean), exact Git blob a4e68996b89c8e518fff5209413084a7a7ad045d, checked locally with Lean 4.36.0-rc2, Std only. Ten named axiom reports PASS, only propext, Quot.sound, Classical.choice; no sorryAx. The literal arbitrary finite graph Path and NoLongCycle predicates model simple paths and forbidden long closures; endpoint_degree and elimination prove the graph theorem by choosing an actual longest path and recursively deleting its low-degree endpoint. clique_count and high_pair_cover_count prove the exact candidate-list bounds used above (sets represented by canonical subsequences of a nodup vertex ordering). pair_overlap_impossible, cycle_budget_large, cycle_budget_small, square_le_exp, parameter_bounds and clique_budget prove the supporting universal integer inequalities. The field-linear rank identities, random-domain probability identity and completion remain analytic; this is not an end-to-end Lean formalization of the finite-field theorem.

Next obligation: seek a completion mechanism requiring only a constant number of remaining domain dimensions, or exploit local rather than global bad-event counts. A direct union bound in (IV) cannot by itself remove the remaining logarithm. 
