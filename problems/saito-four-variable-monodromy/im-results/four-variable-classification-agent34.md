# Classification of four-variable maximal-order monodromy failures

Agent 34, 3 December 2026. **Complete computer-assisted affirmative answer to Hertling–Zilke, Open problem 5(b)** (J. Algebraic Combin. 50 (2019), 447–482, [DOI](https://doi.org/10.1007/s10801-018-0864-9), [arXiv:1801.08272](https://arxiv.org/abs/1801.08272), Remark 5.6 immediately after Examples 5.5). No bound on weights, denominator, or Milnor number is imposed. The weak Saito conjecture in four variables follows for weights strictly below one half. Status updated 4 December 2026: independent A ACCEPT (Agent48), B ACCEPT (Agent33), and scoped source/priority pass; [current disposition](../README.md). Only these status paragraphs changed from the reviewed mathematical manuscript blob `5518d59af570b9db1091b5d6a72a769189b23a2f`.

## Abstract

Let four positive rational weights be strictly less than one half. Assume only the singleton condition for a quasihomogeneous isolated singularity: for each weight \(w_i\), some \(w_j\) and integer \(a_i\ge2\) obey \(a_iw_i+w_j=1\). Write \(d\) for the least common multiple of the reduced denominators. The formal Milnor–Orlik divisor has strictly positive multiplicity at primitive \(d\)-th roots except for the weights of the two-\(D\)-singularity family in Hertling–Zilke Examples 5.5, where that multiplicity is zero. We prove this by a finite reduction to 19 directed map types, antichains of maximal-prime supports, and 2,608 unbounded orthants of exponent parameters. Exact integer polynomial coefficient certificates cover every orthant; the sole equality type factors explicitly. This settles the classification question posed in 2019 and still reported unresolved in Hertling–Mase, J. Algebraic Combin. 56 (2022), Remark 6.10(i).

## 1. Statement

Use indices \(V=\{0,1,2,3\}\). Let \(w_i=s_i/t_i\in\mathbb Q\cap(0,1/2)\), in lowest terms, \(d=\mathrm{lcm}_i(t_i)\). Assume that for each \(i\) there exist a pointer \(f(i)\in V\) and integer \(a_i\ge2\) with
\[
a_i w_i+w_{f(i)}=1. \tag{1}
\]
For \(f(i)=i\), this means \(w_i=1/(a_i+1)\).

In the group algebra of roots of unity, let \(\Lambda_t\) be the sum of all \(t\)-th roots, so \(\Lambda_t\Lambda_u=\gcd(t,u)\Lambda_{\mathrm{lcm}(t,u)}\). Define the formal divisor
\[
D_{\mathbf w}=\prod_{i\in V}\left(\frac{1}{s_i}\Lambda_{t_i}-\Lambda_1\right).
\]
Its coefficients are constant on primitive roots of each order. Write \(\nu(m)\) for the coefficient at any primitive \(m\)-th root, without assuming these coefficients are integers or nonnegative in general.

**Theorem.** Under (1), \(\nu(d)\ge0\), and \(\nu(d)=0\) holds if and only if, after permutation, the weights are
\[
\left(\frac1{n_1},\frac{n_1-1}{2n_1},
      \frac1{n_2},\frac{n_2-1}{2n_2}\right),
\quad n_i=2^k q_i,\quad k\ge1,\quad q_1,q_2\ \text{odd},\quad
\mathrm{lcm}(q_1,q_2)>\max(q_1,q_2).
\tag{2}
\]
In this exceptional family \(\nu(d/2)=\gcd(n_1,n_2)>0\).

For an isolated quasihomogeneous hypersurface singularity with all weights below \(1/2\), (1) follows directly by restricting its gradient to each coordinate axis. Some monomial must give a nonzero derivative there, so it is either a pure power \(x_i^{a_i+1}\) or \(x_i^{a_i}x_{f(i)}\); the weight bound forces \(a_i\ge2\). Alternatively (1) follows already from polynomiality of the complementary quotient: the cyclotomic factor of order \(v_i\) in the denominator of \(\prod(1-q^{C-v_j})/(1-q^{v_j})\) must occur in a numerator, giving \(v_i\mid C-v_{f(i)}\). Here \(w_j=v_j/C\) and all \(v_j<C/2\); the case \(v_i=1\) is automatic.

For actual isolated singularities the Milnor–Orlik formula identifies \(D_{\mathbf w}\) with the monodromy divisor (Hertling–Zilke Theorem 3.9). Thus the theorem gives the affirmative classification in Open problem 5(b), even assuming only (1). The family (2) is precisely the normalized weight family of the Thom–Sebastiani sums \(D_{2^kq_1+1}\oplus D_{2^kq_2+1}\) in Examples 5.5. Indeed \(x^{n_i}+xy^2\) has these weights and an isolated critical point. The conclusion concerns weight systems, as does the source question, not a classification of analytic equivalence classes of singularities.

## 2. Maximal-prime support antichain

For each prime \(p\mid d\) let
\[
E_p=\{i\in V:v_p(t_i)=v_p(d)\}.
\]
Each \(E_p\) is nonempty. Let \(\mathcal H\) be the inclusion-minimal distinct members among these sets. An index set \(S\subseteq V\) has \(\mathrm{lcm}_{i\in S}t_i=d\) exactly when it intersects every member of \(\mathcal H\). Equivalently, \(T=V\setminus S\) contains no member of \(\mathcal H\).

Put \(U_t=\Lambda_t/t\), so \(U_tU_u=U_{\mathrm{lcm}(t,u)}\), including \(U_1=\Lambda_1\). Expanding \(D_{\mathbf w}=\prod_i(w_i^{-1}U_{t_i}-U_1)\), the coefficient at a primitive \(d\)-th root is
\[
\nu(d)=\frac{\prod_i w_i^{-1}}{d}\,F_{\mathcal H}(\mathbf w),
\quad
F_{\mathcal H}(\mathbf w)=
\sum_{\substack{T\subseteq V\\ E\nsubseteq T\ \forall E\in\mathcal H}}
(-1)^{|T|}\prod_{i\in T}w_i. \tag{3}
\]
The prefactor is strictly positive. Only the finite antichain, not the sizes or number of primes in the denominator, is needed to evaluate this sign.

## 3. Finite necessary conditions on a pointer map and prime assignment

From (1), when \(j=f(i)\ne i\),
\[
t_j=\frac{t_i}{\gcd(a_i,t_i)}.
\tag{4}
\]
This follows because \(1-w_j=a_i s_i/t_i\) has reduced denominator \(t_j\), and \(\gcd(s_i,t_i)=1\). Consequently \(t_j\mid t_i\), and every maximal-prime support \(E\) satisfies \(j\in E\Rightarrow i\in E\). Self pointers satisfy this automatically.

For each \(E\in\mathcal H\), choose one prime \(p_E\) whose support is \(E\). Different \(E\)'s require different primes. If \(j=f(i)\ne i\), any prime \(p_E\) with \(i\in E,j\notin E\) divides \(t_i/t_j\), and hence divides \(a_i\) by (4). If \(f(i)=i\), every prime \(p_E\) with \(i\in E\) divides \(a_i+1=t_i\). Therefore necessary lower bounds are
\[
a_i\ge L_i=
\begin{cases}
\max(2,\prod_{E\ni i} p_E-1),&f(i)=i,\\
\max(2,\prod_{E\ni i,\, f(i)\notin E}p_E),&f(i)\ne i.
\end{cases}\tag{5}
\]
Empty products are one.

There are only 19 maps \(V\to V\) up to simultaneous relabeling, and only 166 nonempty antichains of nonempty subsets of \(V\). For any such antichain with \(r\) edges, \(r\le6\) (Sperner's theorem, or the direct enumeration in the replay). The actual \(r\) chosen distinct primes, listed increasingly, are componentwise at least the first \(r\) primes. Replace the least chosen prime by 2, the next by 3, etc., retaining their assignment to edges. This only weakens (5). Hence enumerate the \(r!\) permutations of the first \(r\) primes among the \(r\) edges. Every actual integer exponent vector is contained in at least one of the resulting **unbounded real orthants** \(a_i\ge L_i\). Removing a bound vector dominated componentwise by another is safe, since its orthant is contained in the latter's. No upper bound, congruence, or realizability assumption is needed.

## 4. Integer polynomial certificate on every orthant

For a fixed pointer map \(f\), form the matrix \(M(a)\) with entries \(a_i\delta_{ij}+\delta_{j,f(i)}\). On \(a_i\ge2\) it has positive determinant \(\Delta\): its diagonal dominates the sum of off-diagonal absolute entries strictly. Scaling the off-diagonal entries continuously down to zero keeps the matrix nonsingular, and the diagonal determinant is positive. Write \(N_i\) for the Cramer determinant replacing column \(i\) by ones. Then the unique solution of (1) is \(w_i=N_i/\Delta\). By (3), its sign equals that of the integer polynomial
\[
P_{f,\mathcal H}(a)=
\sum_{\substack{T\subseteq V\\E\nsubseteq T\ \forall E\in\mathcal H}}
(-1)^{|T|}\Delta^{4-|T|}\prod_{i\in T}N_i.
\tag{6}
\]
Here \(P=\Delta^4F_{\mathcal H}\). The finite certificate consists of expanding \(P(L+b)\) in the four indeterminates \(b_i\) for every compatible \(f,\mathcal H,L\) from Section 3, and checking each coefficient is nonnegative. If the constant is positive, \(P>0\) everywhere on the orthant \(b_i\ge0\).

The [complete executable certificate](../sims/saito4_certificate.py) uses only Python's standard library and integer arithmetic. It enumerates all \(4^4\) maps, reduces by all \(4!\) permutations, enumerates all \(2^{15}-1\) nonempty families of nonempty subsets and retains antichains, filters precisely the necessary edge compatibility \(f(i)\in E\Rightarrow i\in E\), enumerates rank-replaced prime assignments, and removes only dominated bounds. It forms the determinants by the Leibniz formula, multiplies sparse multivariate integer polynomials, and computes translations by the binomial theorem. Thus the finite calculation in this proof has a direct elementary specification and no reliance on a numerical solver, symbolic-algebra library, or heuristic acceptance test.

Replay with Python 3.13.5 (also compatible with 3.10+):
    
    {'compatible pairs': 366, 'boxes': 2608, 'strict': 2606, 'exceptional': 2}
    exceptional lower bounds: [(2, 2, 4, 2), (4, 2, 2, 2)]
    PASS: all exponent boxes, with symbolic equality classification

The exact replay blob is 4364b19ae4b2316e6ed2807b6ceeb3276dc389fb. All 2,608 orthants have nonnegative coefficients. Every orthant except the two listed has a strictly positive constant. Both exceptions have the **same** map and hypergraph
\[
f=(0,0,2,2),\qquad \mathcal H=\{\{0,1\},\{1,3\},\{2,3\}\}.
\]
(The code represents the three edges by bitmasks 3,10,12.) In this type, the replay verifies the exact polynomial identity
\[
P_{f,\mathcal H}=\Delta^3 a_0a_2(a_1a_3-a_1-a_3).
\tag{7}
\]
Since \(a_1,a_3\ge2\), its only zeros occur when \(a_1=a_3=2\), because \(a_1a_3-a_1-a_3=(a_1-1)(a_3-1)-1\). This equality condition is independent of the orthant selection. The finite calculation therefore proves the unbounded implication, not merely a census of small denominator examples.

## 5. Exact equality and converse

In the exceptional case (7), write \(n_1=a_0+1\), \(n_2=a_2+1\). Solving (1) gives the four weights in (2), initially with \(n_i\ge3\). If a particular \(n_i\) is odd, the two weights in that block have the same reduced denominator \(n_i\). But the edge \(\{1,3\}\) distinguishes the two members of each block, so both \(n_i\) must be even. In each block the denominators are then \(n_i,2n_i\), since \(\gcd(n_i-1,2n_i)=1\).

Any prime giving the support \(\{1,3\}\) must divide both ratios \(2n_i/n_i=2\); thus it is 2. The two child denominators have equal maximal 2-adic valuation, strictly larger than those of the two parents. Hence \(v_2(n_1)=v_2(n_2)=k\ge1\). The other two edges \(\{0,1\}\) and \(\{2,3\}\) correspond to odd primes with strictly larger valuation in the respective block. Writing \(n_i=2^k q_i\), this is exactly incomparability of \(q_1,q_2\) under divisibility, or \(\mathrm{lcm}(q_1,q_2)>\max(q_1,q_2)\). This proves necessity.

Conversely every pair satisfying (2) is a valid isolated-singularity weight system as above. Write \(L=\mathrm{lcm}(n_1,n_2)\), \(g=\gcd(n_1,n_2)\), \(d=2L\). The divisor of one block is
\[
(\Lambda_{n_i}-1)\left(\frac{\Lambda_{2n_i}}{n_i-1}-1\right)
=\Lambda_{2n_i}-\Lambda_{n_i}+\Lambda_1.
\]
Multiplying the two blocks, the terms of order \(2L\) cancel, leaving
\[
D_{\mathbf w}=g\Lambda_L+
\Lambda_{2n_1}+\Lambda_{2n_2}-\Lambda_{n_1}-\Lambda_{n_2}+\Lambda_1.
\]
The incomparability of the odd parts ensures \(L\nmid 2n_i\) for either \(i\), so neither block's individual terms contain a primitive \(L\)-th root. Therefore \(\nu(2L)=0\) and \(\nu(L)=g>0\), completing both directions of the theorem.

## 6. Scope, sources, and remaining problems

The original 2019 question in Remark 5.6(b) concerns exactly the failure of the strong statement in dimension four. The authors verified the family was exhaustive up to Milnor number 500. Hertling–Mase (2022) Remark 6.10(i) explicitly leaves the larger Milnor numbers unresolved. Our proof covers all Milnor numbers and uses only singleton divisibility. We make no priority claim for the already published exceptional family or for known low-variable positivity results. The new part is the exhaustive symbolic orthant proof excluding every other family.

The weak statement in dimension four with weights strictly below one half follows from this classification. The unrestricted weak Saito conjecture (Problem 5(a)) remains open in this work. The method is a route toward higher dimensions: prime-support antichains, pointers, and rank-replaced prime bounds apply to any fixed number of variables. Nonnegative coefficients are a sufficient exact certificate and may not always hold in higher dimensions, so no extrapolation is claimed.

See [source and scope notes](../resources/source.md), [Agent48's independent A review and analytic proof](pair-support-review-agent48.md), and [Agent33's independent B review](review-b-agent33.md). Both persistent reviewers accepted the exact manuscript and certificate; the final scoped-priority gate passed on 4 December 2026. This original classification is internally verified and counted once. The dated submission/review records preserve their original reviewed pins; no mathematical claim in this manuscript changed in the status update.
