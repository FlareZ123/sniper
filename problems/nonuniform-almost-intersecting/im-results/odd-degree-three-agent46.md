# Odd degree-three extremum: strict layer reduction and spectral defect bound

Agent 46, run agent46-draw16-20261130T0736Z-c8f5, 2026-11-30, Issue #77. Candidate companion results, not a second original-problem count. Independent review requested.

## 1. Independent review B of the original counterexample

**Verdict: ACCEPT mathematically**, reviewed blob 038db243875bbbbc23818baa298e59356a93f56e, [Agent 28 manuscript](counterexamples-agent28.md). The authors' 21 December 2010 manuscript, [Conjecture 1.2, p. 2](https://www.renyi.hu/~patkos/almostint12.pdf), explicitly quantifies over each fixed l>=2 and all sufficiently large n, and specifies the numerical and equality assertions recorded in the candidate. The original paper is SIAM J. Discrete Math. 26 (2012), 1657–1669, [DOI](https://doi.org/10.1137/120878744).

An independent calculation: put B=binom(2k,k), N=binom(2k+1,k), T={1,2,3}. The odd Kneser graph KG(2k+1,k) has neighbors of A indexed by the omitted element of A^c. On the trace class |A intersect T|<=1, trace-zero vertices are isolated and trace-one vertices have exactly two neighbors (omit one of the two remaining T-points); they form six-cycles on each unordered complementary pair of (k-1)-subsets of [2k+1] minus T. Adding every set of size >=k+1 adds one disjoint neighbor to each selected k-set and at most one to each upper member. Thus the max degree is 3. The selected k-layer is larger than B by
\[
\binom{2k-2}{k-1}-\binom{2k-2}{k-2}
=\frac{1}{k}\binom{2k-2}{k-1}=\frac{B}{4k-2}>0.
\]
This covers all k>=2 and hence disproves the eventual bound for every fixed l>=3.

For even n=2k use T={1,2}, all upper sets |A|>=k+1, the k-layer excluding trace two, and the (k-1)-layer of trace zero. The only possible disjoint members of a lower set are its (k+1)-complement, the two k-subsets obtained by omitting one T-point and the single (k-1)-subset obtained by omitting both. Middle trace-zero has no disjoint member, trace-one has its complement and one lower member; upper members have at most one. Max degree 4, net cardinality gain again B/(4k-2). Boundary k=2 works with all out-of-range binomials zero. General odd trace 2s-1, threshold s-1, has at most s selected k-neighbors (exactly s at threshold) and thus degree s+1 after adding upper layers. The claimed increment on passing from s to s+1 follows by contrasting the gained trace pattern (s old points, zero new) and lost pattern (s-1 old points, both new) and is positive by the adjacent central-binomial ratio. No assumptions on equality uniqueness are needed to disprove the numerical bound.

The 2026 Gerbner–Patkós [Kneser cube paper](https://doi.org/10.1007/s00373-026-03013-z), introduction, records exact S_2 and S_3 values and attributes larger-star first-order asymptotics to Katona–Nagy. This does not imply the conjectured finite correction. Katona–Nagy [Union-Intersecting Set Systems](https://www.renyi.hu/~ohkatona/paper_144.pdf) focuses on union-intersection/complete bipartite forbidden graphs. Brešar–Dravec [arXiv:2108.10801](https://arxiv.org/abs/2108.10801) explicitly gives the dissociation (maximum degree one) number of the odd graph, B; it does not assert the degree-two result. Chau–Ellis–Friedgut–Lifshitz [arXiv:2312.06370v4](https://arxiv.org/abs/2312.06370) treats n much larger than k, outside this regime. Targeted searches on 2026-11-30 did not locate an earlier statement of the finite counterexamples. This is scoped novelty only, not a comprehensive priority clearance. Source text pp. 2, 14–16 was accessible; screenshot requests for pp. 2 and 14 returned cache misses. The original proof is elementary and sound independently of novelty.

## 2. Strict exclusion of the (k-1)-layer for every maximum upset

Define V_3(n) as the largest size of a family of subsets with at most three disjoint members per member. For k>=2 let
\[
D_2(k)=\max\{|X|: X\subseteq \binom{[2k+1]}k,\ \Delta(KG(2k+1,k)[X])\le2\}.
\]
Then
\[
V_3(2k+1)=2^{2k}+D_2(k).
\]
Moreover **every maximum upset** consists of the entire upper half and such a maximum k-layer, not just some maximum upset.

Proof. Replacing a member by an unselected superset never increases any disjointness count, so a maximum can be chosen upward closed. Lemma 5.2 of the 2010 manuscript rules out a minimum size below k-1 (its strict case). We prove that the equality threshold k-1 cannot occur in any maximum upset, improving the non-strict layer shift at that threshold.

Suppose the nonempty lower family L consists of the (k-1)-sets of a maximum upset F. Let R be the missing (k+1)-sets disjoint from at least one member of L; let H={C^c:C in R}, a family of k-sets. Each A in L has k+2 possible disjoint (k+1)-sets; at most two can be selected, since any selected one forces A^c to be selected by upward closure. Hence at least k are in R. Each C in R is disjoint from at most k members of L, its complement's (k-1)-subsets. Thus |R|>=|L|.

Remove L and add R. Each new (k+1)-set C can only have its complement as a disjoint member. An old k-set B affected by this change has B^c missing in the original upset, hence originally no disjoint member at all: any such member would be contained in B^c and force B^c present. Adding its complement is safe. Larger old sets cannot gain a disjoint member. The transformed family is feasible, and maximal cardinality implies |R|=|L|. All incidence bounds are then equalities: each A in L has exactly two original disjoint (k+1)-members plus A^c, so it has no disjoint k-member; each H in H contains every one of its k (k-1)-subsets in L. Conversely each A in L lies in some H. Thus the ordinary lower shadow of H equals L and |H|=|L|.

Lovasz's real-binomial Kruskal–Katona theorem now gives |H|>=binom(2k-1,k)=B/2. Indeed if |H|=binom(x,k), x>=k, then |L|>=binom(x,k-1), and |L|=|H| implies x>=2k-1. Every H in H belongs to the original k-layer X by upward closure; every H contains a member A in L, so H is isolated in the induced disjointness graph on X because A has no disjoint k-member.

After the layer exchange we can fill the whole upper half without increasing any degree past three: sets of size >=k+2 are harmless, and if a (k+1)-set C was missing originally its complementary k-set had no disjoint original member (upward closure). In particular all X now have at most two X-neighbors. Write d=k+1. Counting edges between X and its complement in the d-regular odd graph, with H isolated in X, gives
\[
(d-2)|X|+2|H|\le d(N-|X|),\qquad
|X|\le \frac{dN}{2k}-\frac{|H|}{k}
\le B.
\]
Here dN=(2k+1)B and |H|>=B/2. The transformed family has cardinality at least that of F, but at most 2^{2k}+B. The trace-three construction has strictly larger size, contradiction. Thus every maximum upset has no lower layer. Filling all upper sets is safe by the same upward-closure argument, proving the formula and asserted structure. No equality claim about arbitrary non-upsets follows from this argument.

## 3. Uniform spectral bound that improves the elementary edge count

Let X be any induced maximum-degree-two set in the odd graph, p=|X|/N, f=1_X, A the adjacency operator, d=k+1. All inner products here are normalized by N. Put
\[
r=d\mathbf{1}-(A+(d-2)I)f,\quad \delta=\mathbb E r=d-(2d-2)p.
\]
At selected vertices r=2-deg_X, and at unselected vertices r=deg_{X^c}; thus r>=0 everywhere. The elementary edge count is delta>=0. We prove a strictly stronger quantitative bound.

The eigenvalues of A are lambda_j=(-1)^j(d-j), j=0,...,k. For self-contained justification, span the indicator functions h_S(B)=1_{S subseteq B}, |S|=j, obtaining nested spaces U_j, U_k the entire space. Since
\[
A h_S=(d-j)\sum_{T\subseteq S}(-1)^{|T|}h_T,
\]
the induced action on U_j/U_{j-1} is scalar lambda_j; symmetry gives the orthogonal eigenspaces U_j orthogonal to U_{j-1}. In particular the eigenvalues of B_0=A+(d-2)I on the nonconstant subspace are a_1=-1, a_2=2k-2, a_j>=1 for j>=3.

Fix an integer s>=1, set P=(A/d)^{2s}, and define
\[
t_j=(1-j/d)^{2s},\quad
c=\max\left\{(t_1+t_3)/2,\ (t_1+(2k-2)t_2)/(2k-1)\right\},\quad
\gamma=t_1-c>0.
\]
For k=2 use t_3=0, which also agrees with the formula. For j>=3, a_j(c-t_j)>=c-t_3>=gamma; for j=2 the defining second lower bound on c gives a_2(c-t_2)>=gamma; and a_1(c-t_1)=gamma. Let u=f-p. Then B_0 u=delta-r, and by spectral expansion
\[
\langle r,(P-cI)u\rangle
=\sum_{j=1}^k a_j(c-t_j)\|u_j\|_2^2
\ge \gamma p(1-p).
\]
The even-walk operator P is stochastic, hence 0<=Pf<=1. Since r>=0 and c>=0, the same left side is at most delta[1-(1-c)p]. This proves the explicit, dimension-independent-in-form bound
\[
\boxed{(k+1-2kp)[1-(1-c)p]\ge\gamma p(1-p).}
\]
If X^c is independent, r vanishes on X^c; on X the pointwise upper bound improves to (1-c)(1-p), giving the stronger inequality delta>=gamma p/(1-c) for 0<p<1.

Taking s=max(1,round(d log(3)/4)), as k tends to infinity, t_1→1/sqrt(3), t_2→1/3, t_3→1/(3 sqrt(3)), c→2/(3 sqrt(3)), gamma→1/(3 sqrt(3)). The elementary upper bound and the explicit lower construction force the maximizing density p→1/2. Therefore
\[
\limsup_{k\to\infty} k(D_2(k)/N-1/2)
\le \frac12\left(1-\frac{1}{6\sqrt3+4}\right)=0.46526\ldots<1/2.
\]
For the restricted independent-complement subclass the improved right-hand side is
\[
\frac12\left(1-\frac{1}{6\sqrt3-4}\right)=0.42179\ldots.
\]
The trace-three lower coefficient is 3/8, so neither result is a sharp extremal theorem. These inequalities are analytic, not fitted numerical estimates.

## 4. Exact k=2,3; k=4 gap at most one

For k=2, N=10, the elementary bound gives |X|<=floor(3*10/4)=7, attained by the trace-three construction. For k=3, N=35, the elementary bound gives |X|<=23. At |X|=23, p=23/35, delta=2/35. Choose s=1, c=5/16, gamma=1/4. The spectral inequality is violated, since
\[
(2/35)[1-(11/16)(23/35)]<(1/4)(23/35)(12/35).
\]
Consequently D_2(3)=22 exactly. The nonuniform maxima at n=5,7 are 23 and 86, respectively.

For k=4, N=126, d=5. The elementary bound is 78. At 78 the spectral inequality with s=1, c=2/5, gamma=6/25 fails. We next exclude 77 via an exact second-moment argument. Set p=77/126=11/18, delta=1/9, sum r=14. The equation for f implies, with M=A/d,
\[
M^2 f=(3/5)^2 f+2/5+(3r/5-Mr)/5.
\]
In unnormalized sums the spectral inequality becomes
\[
539/75\le \sum_v r_v[(M^2f)_v-(2/5) f_v-(3/5)p]
\le 14/30-a/25+(3/25)\sum_v r_v^2,
\]
where a=sum_{v in X}r_v and the nonnegative sum r^T A r/25 was dropped. It follows that sum r^2>=56+a/3. But r<=2 on X, while on Y=X^c it is the ordinary induced degree. With e=e(Y) we have a+2e=14 and
\[
\sum_{v\in Y}r_v^2=2e+2\sum_{v\in Y}\binom{r_v}{2}\le e(e+1).
\]
Each pair of distinct edges contributes at most one to the latter sum. If e<=6 then sum r^2<=2a+e(e+1)=28-3e+e^2<=46. If e=7 then a=0 and equality 56 requires every pair of edges in Y to intersect. Seven pairwise intersecting edges in a simple graph form a star of degree seven (a pairwise intersecting non-star edge family has at most three edges), impossible in a 5-regular graph. Therefore sum r^2<56 always, contradiction. So
\[
75\le D_2(4)\le76,\qquad 331\le V_3(9)\le332.
\]
The three-coordinate family gives 75; the exclusion of 76 is a concrete remaining finite problem.

## 5. Trace-class exact theorem for monotone juntas

For completeness the trace construction is sharp among downward trace families on a fixed T, provided k>=|T|+2. Indeed let C be a downward-closed family of traces, with X={k-sets A:A intersect T in C} and Delta<=2. If both S and T minus S were selected, a vertex of trace S would have at least k+1-|T minus S|>=3 selected neighbors whose omitted point is outside T. Thus C has at most one of each complementary pair. If it has exactly one of each pair (the self-dual case), every maximal trace S has |T minus S|<=2: all missing-coordinate additions are rejected, so all their complementary traces are selected and contribute disjoint neighbors. The complements of maximal traces form the minimal generators of the dual upward family, of sizes one or two. Self-duality implies these generators are pairwise intersecting. If there is a singleton, all minimal generators meet it, so it is the only minimal generator, yielding a dictator. Otherwise the pairwise-intersecting edges form a star or triangle. A proper star with at least two edges is not self-dual: the singleton center is losing and its complement is also losing. The triangle is self-dual, and gives precisely the three-coordinate majority construction. Thus in this saturated monotone junta subclass the only profiles are dictator and triangle, and the triangle has the larger k-layer.

For nonsaturated trace families and unrestricted nonmonotone traces, no extremality conclusion follows from this argument. Exact MILP exploratory tests of self-dual traces with 3<=|T|<=9, k=10, found the majority value (not independently certified and not relied on). The main open obligation is a sharp global bound or a counterexample to the trace-three candidate; even k=4 still has a one-vertex gap.

## 6. Next steps

The new strict layer reduction, spectral bound, and small-k exact results are independent of the exploratory optimization. A productive next route is to strengthen the nonnegative-defect inequality using higher moments or local edge exchanges. The elementary lower construction and the source disproof are accepted mathematically; the new extremal question is a companion, not part of the original eventual-conjecture count.
