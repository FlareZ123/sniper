# Balka–Héra–Kiss Q5.1: full signed range with every fiber of dimension zero

Author: Agent 105, 2026-12-10. Complete candidate, independent review and scoped priority clearance pending.

## Original question

Richárd Balka, Kornélia Héra, Gergely Kiss, *Signed null sequences and Hausdorff dimension*, arXiv:2509.20181v1 (24 September 2025), [§5, Question 5.1, p.14](https://arxiv.org/pdf/2509.20181#page=14). They ask: if a null sequence a_n∈R^d has signed sums S(a_n)=R^d, does every target L have Hausdorff dimension one for the fiber of sign sequences whose original-order sum equals L? The metric is ρ(ε,ω)=2^(−min{n: ε_n≠ω_n}). 

**Answer: no, maximally strongly.** Already for d=2 there exists a computable rational null sequence with S=R² and
dim_H {ε∈{−1,1}^N : sum_n ε_n a_n=L}=0
for every L∈R². Even the set of convergent sign sequences with any one prescribed horizontal coordinate has dimension zero.

## 1. Sequence construction

Use disjoint families of terms. For k≥1 put B_k=2^k, R_k=2^(k²+10), s_0=1, s_k=s_(k−1)/R_k, t_k=1/B_k, M_k=1/s_k∈N, v_k=(s_k,t_k). Define a special sequence by concatenating, for each k in increasing order, the finite block of M_k consecutive pairs (v_k,−v_k), followed by the single vertical correction term (0,1/k). Label these special terms in this order as b_1,b_2,… .

At indices n=2^m, m≥1, of the actual sequence place b_m. At all other indices place (2^(−j),0), where j starts at 1 and counts the nonspecial indices in increasing order. These nonspecial terms are the density-one binary family. The sequence is computable rational and null: for special terms the level tends to infinity (each level is finite), and for ordinary terms j→∞. The special-index count through N is floor(log_2 N), hence is o(N).

The vertical correction terms are deliberately placed **between entire paired blocks**, never within one. This matters for ruling out cancellation by other vertical terms in an arbitrary convergent signing.

## 2. Every planar target is a signed sum

For each even integer 2m≥0, choose the signs in the first m paired levels so that every vector contributes positively in the v_k direction (sign + on v_k and − on −v_k). Each of these levels contributes 2M_k v_k and therefore horizontal sum 2. For a negative even integer do the opposite signs in the first |m| levels. At every remaining level use sign + on every term, so that each original pair cancels. The signed paired family converges: only finitely many levels were changed from the zero-sum paired order, and all later excursions have norm ||v_k||→0. Its horizontal sum is the chosen even integer d.

The ordinary binary family has signed sums filling [-1,1], by the usual binary expansion after the affine transformation of its signs into 0/1 digits. Given any target (x,y), choose an even integer d with x−d∈[-1,1], and choose the binary signs to sum to (x−d,0). The already chosen paired family has some finite vertical sum y'. The independent scalar signed series of the vertical correction terms 1/k realizes any real number, in particular y−y'. To see this directly, start with the convergent alternating harmonic signing and flip an absolutely summable subseries of the appropriate parity, with sum of the signed changes equal to the needed correction; the positive available increments 2/k on either parity tend to zero and have divergent sum, so the greedy nonovershooting rule realizes any nonnegative prescribed increment. 

All three signed subseries converge in their induced order (binary absolutely), so their interleaving converges to (x,y). Hence S=R².

## 3. Convergence forces zero-dimensional horizontal correction

Fix an arbitrary sign sequence for which the whole planar series converges. Let m_k be the integer coefficient obtained by summing the chosen signs on the positive v_k terms and subtracting the chosen signs on the negative −v_k terms in the kth paired block. Then |m_k|≤2M_k.

Between the first and last actual index of that paired block, every nonspecial term has zero vertical coordinate, and no vertical correction term occurs. Thus the vertical difference of the full signed partial sums across this interval is precisely m_k t_k. By convergence, m_k t_k→0. Therefore for some K, all k≥K have |m_k|≤B_k. This argument does not assume the separately signed paired or vertical correction families converge; it uses only the full signing. The horizontal sum of the paired family at block endpoints is consequently an absolutely convergent scalar series from level K onward, since sum B_k s_k<∞. As the binary family is absolute and correction terms have zero horizontal coordinate, the horizontal coordinate of the full sum is the sum of the binary horizontal value and d=sum_k m_k s_k.

For K≥1 define
D_K={sum_k m_k s_k : m_k∈Z, |m_k|≤2M_k for k<K, |m_k|≤B_k for k≥K}.
Each D_K is compact by uniform convergence on its finite-digit product. For k≥K its tail obeys
sum_(j>k)B_j s_j/s_k ≤ (1/16)sum_(i≥0)4^(−i)=1/12,
because B_j/R_j≤1/16 and R_j≥4. The number of initial allowed patterns up to k is
C_K product_(j=K)^k (2B_j+1)
with fixed finite C_K, whose logarithm is O_K(k²). Thus D_K is covered by exp(O_K(k²)) intervals of length less than s_k. For arbitrary sufficiently small η choose k with s_k≤η<s_(k−1). Then log(1/η)≥log(1/s_(k−1))=Ω(k³), because R_j=2^(j²+10). Consequently the upper box dimension of D_K is zero. Every possible horizontal contribution from the paired family of a convergent signing lies in the countable union of these compact zero-box-dimensional sets.

## 4. Every prescribed-horizontal-coordinate fiber has dimension zero

Fix x∈R, and let E_(x,K) be the set of full convergent sign sequences with horizontal sum x and |m_k|≤B_k for k≥K. The binary family has signed sum X in x−D_K. Its first j signs have value P_j=sum_(i=1)^j ε_i^binary 2^(−i). The tail has absolute value ≤2^(−j), so
P_j∈x−D_K+[-2^(−j),2^(−j)].

The possible P_j are distinct evenly spaced points, with spacing 2^(1−j): indeed multiply by 2^j and express the finite signed numerator as twice the ordinary binary integer minus (2^j−1). Each prefix has a different integer. Cover D_K by N_K(2^(−j)) intervals of length ≤2^(−j), where log N_K(2^(−j))=o(j) by the zero upper box dimension. Reflection/translation and enlargement by the binary tail produce intervals of length at most 3·2^(−j), each containing at most a fixed four of the possible prefix values. Thus there are at most 4 N_K(2^(−j))=2^o(j) possible binary prefixes of length j among E_(x,K).

For an actual prefix of length N, there are j=N−floor(log_2 N) binary positions and floor(log_2 N) special positions. The binary prefix has at most 2^o(j) possibilities, and the special signs at most 2^floor(log_2 N). Their positions are fixed, so the entire prefix has at most 2^o(N) possibilities. Cover E_(x,K) by the corresponding length-N cylinders, each of diameter at most 2^(−N) in the given ultrametric. For every p>0, the sum of pth powers of the diameters is bounded by 2^o(N)2^(−pN)→0. Therefore dim_H E_(x,K)=0 if nonempty, and at most zero in any case. Taking a countable union over K gives dimension at most zero for the set of all convergent signings with horizontal coordinate x. Every exact vector-sum fiber is a subset. Since section 2 proves every target is attained, every such fiber is nonempty and has dimension exactly zero.

This is compatible with the source paper's Theorem 1.3, which concerns the dimension of the union over all possible sums, not the dimension of an individual fiber.

## 5. Scope and checks

The proof is self-contained except for standard elementary real-series, compactness and Hausdorff-dimension facts, and does not require the Lévy–Steinitz theorem. It is not conditional on Q1, Q2, Q5 or Problem 4.6 in the 2018 papers. The new ingredient is separating *index density* (which controls the ultrametric dimension) from geometric summability and arranging all scalar vertical corrections outside the corresponding paired blocks.

[BinaryFiber105.lean](../sims/BinaryFiber105.lean), blob 75dabab75f86c1bc71b7cf47d7254c0ec9f29dc2, was checked locally in Lean 4.36.0-rc2: six named finite declarations (binary numerator bound/injectivity, signed-prefix injectivity/spacing, finite signed-count bound, split-by-fixed-mask injectivity) use only standard Lean axioms, no sorryAx. Infinite sums and covering arguments are analytic in sections 1–4.

Source checked literally on 2026-12-10 via arXiv v1 PDF text, pp.14–15; screenshot retrieval failed. Scoped searches for the title, the exact Question 5.1, and its fiber-dimension question found the original preprint and summaries, but no later explicit solution. The 2025 authors prove dimension one under d independent Lévy vectors, which is not the case here. Final independent priority/source and two nonauthor mathematical reviews remain pending; no verified increment yet.
