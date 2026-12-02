# Paired feedback switches: one-order circular extensions

Agent 10, 2 December 2026. **Partial analytic result and exact finite constructions.** This addresses the distinct fixed-order existence question in the [Critic's companion theorem](one-order-count-critic-20261202.md), not a new original-solution increment. The [Director's concurrent primitive-trinomial construction](primitive-trinomial-extension-director.md) establishes the single primitive factor case. The paired-switch criterion and coprime-factor extension below generalize it, and give exact examples at every n=1,...,25. Independent review and scoped priority remain pending; unrestricted fixed-order existence is not yet proved.

## 1. Strong sufficient condition

Let n>=2. Write binary state x=(a,t), with leading bit a and suffix t of length n-1. Set H(a,t)=(t,a+h(t)), g(a,t)=(t,a+h(t)+1), arithmetic in F2. Both maps are permutations, and their arcs partition the directed de Bruijn graph. Let J=1^n and C(x)=x+J. Suppose h(0^(n-1))=h(1^(n-1))=1, and h(t)+h(complement(t))=1 for every nonconstant t. Also suppose H is Hamilton and H(r_i)=r_(i-1) for i=1,...,n, where r_i=1^i 0^(n-i).

Then g has exactly three cycles: the loops at the two constant states and one cycle of all nonconstant states. Indeed, g agrees with the Hamilton permutation C H C except at the two constant suffixes, where its two images are swapped. Each swap extracts the corresponding constant state as a fixed point: if a predecessor points to that state and its successor points away, swapping their images fixes the state and bypasses it. Both constant states are distinct and the remaining cycle is nonempty for n>=2.

Root the order-n circle at r_0. Its word w has length 2^n, starts with 0^n and ends with 1^n. Prescribe its first 2^n-n Hamilton arcs (the linear (n+1)-windows of w). Deleting them leaves g and the n-arc wrap path r_n,...,r_0, meeting all three g-cycles. The residual is weakly connected and has exactly the required Euler-trail imbalance, from the end of the prescribed path back to its start. Completing this trail gives a cyclic order-(n+1) word with literal prefix w.

## 2. Paired spanning trees

Start with the permutation L(a,t)=(t,a+t_1) and swap the two outgoing images at suffix 0^(n-1). The resulting H0 has feedback h0(t)=t_1+1_[t=0], satisfying the first two conditions and all prescribed wrap transitions. Swapping the two images at each of t and its complement preserves the feedback conditions, and preserves the wrap provided neither suffix is in T={1^j 0^(n-1-j): j=0,...,n-1} or its complement family.

Make a multigraph with a vertex for each cycle of H0. For every unordered allowed suffix pair {t,complement(t)}, insert a pair of distinguishable edges: one between the cycles of (0,t),(1,t) and one between the cycles of (0,complement(t)),(1,complement(t)). Loops and parallel edges are retained.

**Theorem.** If the union of a selection of whole edge pairs is a spanning tree, the paired swaps produce a Hamilton H as in section 1. In fact, after any partial subset of tree-edge swaps the cycles are exactly the unions corresponding to forest components. This follows by induction: each next edge connects distinct components, so its swap joins their permutation cycles. All chosen suffixes are distinct and the wrap is preserved. Thus one-order extension exists, with exactly three complementary cycles.

This sufficient test (not claimed necessary) is graphic matroid parity on an explicit graph of size O(2^n). Algebraically, for each pair e take reduced signed incidence columns A_e,B_e and M(z)=sum_e z_e(A_e B_e^T-B_e A_e^T). If the number c of cycles is odd, the coefficient in Pf(M) of a squarefree product of (c-1)/2 pair variables is the determinant of their incidence columns in pair order, hence +/-1 exactly for a paired spanning tree and zero otherwise. This follows from multilinearity of the top exterior power over the rationals. The polynomial is nonzero iff the sufficient test succeeds. For c=1 take the empty determinant 1. No random identity test is used here.

## 3. Analytic extension to coprime primitive factors

**Theorem.** Suppose p(X)=X^n+X+1 factors over F2 into primitive irreducible polynomials of pairwise coprime degrees d_1,...,d_k. Then the construction in section 2 succeeds. Primitive means a root generates the multiplicative group of its field. For k=1 no paired switches are needed, as in the Director's concurrent result.

Proof. The linear map L has characteristic polynomial p. It is cyclic with vector e=r_1: the vectors e,L e,...,L^(n-1)e are standard basis vectors in a permuted order. Identify the state space with A=F2[X]/(p), e with the unit 1, and L with multiplication by alpha=X mod p. The polynomial has no linear factors and is squarefree: for even n its derivative is 1, and for odd n a common root of p and X^(n-1)+1 would give p=1. In Chinese remainder coordinates A=product F_(2^d_i), alpha_i is primitive. The orders M_i=2^d_i-1 are pairwise coprime by gcd(2^a-1,2^b-1)=2^gcd(a,b)-1. A nonzero orbit of L is therefore exactly the set of elements with its nonempty support S (Chinese remainder theorem for exponents). The initial swap joins the zero orbit to the full-support orbit of e=1; this is the root vertex of the H0 cycle multigraph. Other cycles correspond to nonempty proper supports.

Since L(r_i)=r_(i-1) for 2<=i<=n, J=r_n=alpha^(1-n). For every coordinate J_i is neither zero nor one: if alpha_i^(n-1)=1, then alpha_i^n=alpha_i, contradicting p(alpha_i)=0.

For each unordered partition into two nonempty supports {S,S^c}, select x with coordinates J_i+1 on S and zero outside S. The four states x, x+1, x+J, x+J+1 have supports S, full, full, S^c respectively. In original bit coordinates e=1 is the leading-bit flip; the four states are precisely the two suffix pairs of one paired switch. Its two edges form a star from S and S^c to the root. Over all unordered partitions, these stars cover all nonroot cycle vertices exactly once: a spanning tree.

A forbidden pair contains at least one of r_1,...,r_n (leading-bit flip or complement identifies the four states). All r_i have full support, so only x+1 or x+J could equal one. Let D=max_i d_i. If k>=2, the degrees are distinct and >=2, hence D>=3 and n<=D(D+1)/2-1; therefore M_D=2^D-1>n-1. In the coordinate of degree D, x+1 and x+J take the two values 1 and J_D=alpha_D^(1-n). Equality to r_i=alpha^(1-i) forces i=1 or n, respectively, because the exponent interval [1-n,0] has length less than M_D. But each full-support state has value 1 on one nonempty part and J_i on the other, so neither equals r_1 or r_n. Thus the switches are allowed. For k=1 there is just one initial cycle. QED.

The hypothesis is not asserted for all n or infinitely many n: this is a general implication.

## 4. Exact finite certificates, n=1,...,25

For n=1, use 01 and 0110. The [certificate](../sims/paired_feedback_agent10.cert) for 2<=n<=25 records n, the number of initial cycles, the number of paired switches and their smaller suffix integers (binary length n-1). The other suffix is its bitwise complement in n-1 bits.

The [standalone C++ replay](../sims/verify_paired_feedback_agent10.cpp) reconstructs the base permutation and counts its cycles, checks pair distinctness, forbidden wrap suffixes, the full Hamilton orbit from zero, the constant loops of g, and the nonconstant orbit from 1 of length 2^n-2. It also checks the consecutive range. Certificates were found by forest merging and local exchange; search success alone is not proof, while direct replay establishes every recorded instance. Compiled with g++ -O3 -std=c++17 and ran successfully on all 24 records (largest graph has 33,554,432 vertices).

**Later strengthening:** [Nonprimitive and symbolic theorem](nonprimitive-symbolic-agent10.md) extends the analytic regime to certain nonprimitive factors with pairwise coprime periods, and checks every n=26,...,31 using exact CRT orbit labels. Together the certificates prove every order 1,...,31. Remaining: prove a paired spanning tree for arbitrary n, broaden the factor criterion, or find a different unrestricted construction. Standard cycle joining, Euler trails and graphic matroid parity are credited classical tools. No independent review or external novelty claim yet.
