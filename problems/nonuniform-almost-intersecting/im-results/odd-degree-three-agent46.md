# Odd degree-three extremum: sharp spectral defect theorem and strict layer reduction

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
The trace-three lower coefficient is 3/8. The unrestricted long-walk estimate remains nonsharp; the independent-complement estimate is superseded by the sharp short-walk theorem below. These inequalities are analytic, not fitted numerical estimates.

## 4. Sharp bound for independent complements and unrestricted k<=5

**Theorem.** For k>=2, if X induces maximum degree at most two in KG(2k+1,k) and its complement Y is independent, then
\[
 |X|\le B+B/(4k-2),\qquad B=\binom{2k}k.
\]
The same bound holds without the independence hypothesis for every k=2,3,4,5. It is attained by the trace-three construction. More generally the bound holds whenever every edge uv of KG[Y] satisfies
\[
 h(b_u+b_v)-2b_ub_v\le4h-2,\qquad h=k-1,\ b_v=\deg_Y(v).
\tag{E}
\]
In particular this gives the exact upper bound whenever Delta(Y)<=2, for all k.

**Proof.** Write d=k+1, h=d-2, p=|X|/N, q=1-p, f=1_X, r=d-(A+hI)f, delta=E r, a=E[1_X r]. Expectations and inner products are normalized by N. Recall delta=d-2kp. With M=A/d we have
\[
 M^2 f=(h/d)^2 f+2/d+(h r/d-Mr)/d.
\]
For s=1 in Section 3, c=(h^2+1)/d^2 and gamma=2h/d^2. The exact spectral identity, obtained by substituting the preceding formula, is
\[
 2hpq+S=[2d-(4d-5)p]\delta-a+h\,E r^2-\langle r,Ar\rangle,
\tag{1}
\]
where the nonnegative slack is
\[
 S=\sum_{j=1}^k(a_j^2-1)(2h-a_j)\|u_j\|_2^2,\quad
 a_j=\lambda_j+h,\quad u=f-p.
\]
Indeed a_j(h^2+1-lambda_j^2)-2h=(a_j^2-1)(2h-a_j). The nonconstant eigenvalues a_j belong to {-1} union [1,2h]. The coefficient vanishes at levels 1,2,3 and is positive at all levels j>=4. (Only levels present for that k are included.)

On X, r lies in {0,1,2}, so h E[1_X r^2]-a <=(2h-1)a. On Y, r=b. Its contribution including its own edge energy, in unnormalized sums, equals
\[
 h\sum_{v\in Y} b_v^2-2\sum_{uv\in E(Y)}b_ub_v
 =\sum_{uv\in E(Y)}[h(b_u+b_v)-2b_ub_v].
\]
Under (E) this is at most (2h-1)sum_Y b_v. All other terms in the adjacency energy are nonnegative and may be dropped. Equation (1) therefore gives
\[
 2hpq \le (4d-5)q\delta.
\]
As q>0, substitution yields
\[
 p\le\frac{d(4d-5)}{2(2d-1)(2d-3)}
 =\frac{B}{N}\left(1+\frac1{4k-2}\right).
\]
This proves the independent-complement claim vacuously under (E), and also the claim for Delta(Y)<=2: all degree pairs on edges are in [1,2]^2, and the maximum of the bilinear expression occurs at a corner. The three distinct corner values are 2h-2, 3h-4, 4h-8, all strictly below 4h-2.

For d=3,4,5, all degree pairs on Y-edges belong to [1,d]^2, with corner values 2h-2, d^2-3d-2, -4d, all strictly below 4h-2. Thus (E) holds unconditionally. For d=6 choose a largest feasible X minimizing e(Y). No Y-vertex can have degree d within Y, because it could be added to X. If v in Y has Y-degree d-1, it has a unique X-neighbor u. If deg_X(u)<=1 we can add v, impossible. Otherwise swap u out and v in. This preserves feasibility and reduces e(Y) by (d-1)-(d-3)=2, contradicting minimality. Thus Delta(Y)<=d-2=h=4 for this extremizer. On [1,4]^2 the corner values are 6,12,0, all strictly below 14=4h-2. Again (E) holds. The trace-three construction has independent Y (each member of Y contains two of the three trace points) and attains equality for every k.

The exact unrestricted values are therefore
\[
\begin{array}{c|rrrr}
 k&2&3&4&5\\
 D_2(k)&7&22&75&266\\
 V_3(2k+1)&23&86&331&1290
\end{array}
\]
No computational search or assumed structural characterization is needed. The swap argument works for every d, so a remaining general case is Delta(Y)<=h but with edge degree pairs violating (E).

**Equality information.** If the edge condition is strict for all Y-edges, equality forces e(Y)=0. This applies when Delta(Y)<=2, for all k, and to the extremizers just used for k<=5. Equality in (1) also forces S=0 and r=0 or 2 on X. Thus under an independent-complement hypothesis any optimum has slice polynomial degree at most three, and every selected vertex is either isolated or of induced degree two. This yields the eventual classification below.

## 5. Eventual uniqueness with independent complement

For sufficiently large k the only attaining X with independent Y is, up to relabeling, the trace-three family. Here is a proof using Filmus's slice junta theorem. From equality in Section 4, f is Boolean and belongs to U_3 (the span of monomials of degree at most three on the slice). Filmus, [Junta threshold for low degree Boolean functions on the slice, Theorem 1.1](https://arxiv.org/abs/2203.04760), implies for n>=2k and k>=6 that f depends on at most an absolute constant number m(3) of coordinates. Let T be such a set, and assume k>=|T|+2, which holds eventually. All traces are realizable.

Let C be the selected traces. If both S and T minus S were selected, any k-set of trace S would have at least k+1-|T minus S|>=3 selected disjoint neighbors of complementary trace (the omitted point lies outside T). If both traces were rejected, two disjoint k-sets of those traces exist, contradicting independence of Y. Thus C is self-dual: exactly one of each complementary pair is selected.

Moreover the rejected traces are upward closed. Otherwise there is a rejected U and selected U+i for some i outside U. Self-duality makes T minus (U+i) rejected. Those two rejected traces are disjoint and leave exactly one point of T uncovered, so they extend to disjoint k-sets by partitioning the coordinates outside T. This again contradicts independence. Hence C is downward closed.

For any maximal selected trace S, each one-point addition is rejected, so its complementary trace is selected. This yields |T minus S| distinct selected disjoint neighbors of every k-set with trace S. Consequently |T minus S|<=2. By self-duality the complements of maximal selected traces are exactly the minimal rejected traces. They have size one or two and are pairwise intersecting: disjoint rejected traces U,V would make T minus U rejected by upward closure, contrary to self-duality.

A pairwise-intersecting family of such minimal generators containing a singleton consists solely of that singleton (minimality excludes larger generators containing it). Otherwise it is a pairwise-intersecting edge family, hence either a star or triangle. A proper star with at least two edges is not self-dual: its center singleton and complementary trace would both be selected. A single edge is likewise not self-dual. Thus the only possible profiles are a dictator (one rejected singleton) and the triangle (three rejected pairs). The dictator gives |X|=B and cannot attain the larger bound. The triangle gives exactly the announced construction.

This argument also classifies every attaining X with Delta(Y)<=2, because Section 4 then forces independence. It does not imply a bound for unrestricted large k.

## 6. Uniform local stability: triangle is an isolated strict optimum

**Theorem.** Let k>=4, fix T of size three, and set C={A: |A|=k, |A intersect T|<=1}. If X has induced maximum degree at most two and
\[
 0<|X\triangle C|< e^{-10}N/10,
\]
then |X|<|C|. The constant is absolute and not optimized. This theorem does not assume Y independent, low spectral degree, or any bound on the degrees of omitted vertices. Thus a counterexample to the sharp conjecture, or a different equality family, must differ from every triangle construction on at least this fixed fraction of all vertices.

Proof. Partition by traces on T. Pair each chosen trace S (|S|<=1) with its complement T minus S. Let R be the removed members from C in the S-cell, and B the added members of X in the complementary cell. Write m=2k-2 for the outside universe. Complement the outside sets of members of B. The edges between the two cells of the odd graph then become ordinary inclusion between two adjacent levels of the outside Boolean lattice. Every added B-vertex has at most two neighbors outside R in the other cell.

For S empty, B consists of added trace-three members. Their cross-cell degree is k+1, and the degree at a trace-zero member is k-2. Hence (k-1)|B|<=(k-2)|R|, proving |B|<|R| if B is nonempty.

For S a singleton, B is the opposite trace-two class. After complementing, B is a collection of k-subsets of an m-set; R is a collection of (k-1)-subsets. In this bipartite graph the two full degrees are k and k-1. Let E be the number of edges between B and R. Feasibility gives E>=(k-2)|B|. Suppose B is nonempty and |R|<=|B|. Then the two parts of the boundary of B union R have sizes
\[
 k|B|-E\le2|B|,\quad (k-1)|R|-E\le |B|.
\]
Every edge in the Johnson graph from B to its complement corresponds to the unique two-step path through the intersection of its two endpoint k-sets. The path crosses one of those two bipartite boundaries. Each boundary edge is used by at most k-2 such paths: its lower endpoint has only k-1 upper neighbors, one of which is already specified. It follows that
\[
 |\partial_{J(m,k)} B| \le 3(k-2)|B|.
\]
On the other hand, Salez, *A sharp log-Sobolev inequality for the multislice*, [Corollary 2.3, equations (2.2)-(2.3)](https://doi.org/10.5802/ahl.99), gives the unnormalized edge-boundary inequality
\[
 \frac{|\partial_{J(m,k)}B|}{|B|}
 \ge\frac{m\log2}{4\log(m/\min(k,m-k))}
 \log\frac{\binom{m}k}{|B|}.
\]
For k>=4, m/min(k,m-k)<=3, so comparison implies
\[
 \log\frac{\binom{m}k}{|B|}
 \le \frac{3(k-2)}{2k-2}\frac{4\log3}{\log2}< 10.
\]
But the trace-two cell has cardinality binom(m,k)=binom(m,k-2) and is at least N/10: its fraction is (k^2-1)/(2(4k^2-1)), increasing for k>=2. Under the assumed symmetric-difference bound, |B|/binom(m,k)<e^{-10}, contradiction. Therefore |B|<|R| whenever B is nonempty in a singleton/complement pair as well. If B is empty, the net change is nonpositive, strictly negative if R nonempty. Summing over the four pairs proves the theorem.

The cited source was read in full-text form, with its precise unnormalized boundary convention; the PDF page-image request returned a cache miss. The mathematical dependency is only its displayed small-set expansion theorem. The same proof gives a strict local-optimality neighborhood around any fixed self-dual trace profile: in each paired trace class, the two full cross-degrees differ by a bounded amount, and comparison of the two-step boundary with small-set expansion excludes a net gain for sufficiently small nonempty additions. The explicit absolute constant above is specialized to the triangle.

## 7. Remaining unrestricted case

The sharp value D_2(k)=B+B/(4k-2) is now established for sufficiently large k in the [eventual unrestricted odd rigidity theorem](odd-degree-two-eventual-agent46.md), including full uniform and nonuniform uniqueness; no explicit threshold is known. The all-k numerical formula remains conjectural. This manuscript proves it analytically for k<=5, for independent complements at all k, and under (E). The [subsequent degree-type theorem](degree-type-bound-agent46.md) proves it also for k=6,7,8 using exact integer certificates, so the first unresolved unrestricted case is k=9. For the intermediate finite cases, one possible route is to control high-degree components of Y through the positive spectral slack in (1), or strengthen local exchanges. The long-walk estimate in Section 3 is a general unconditional upper bound. The local stability theorem in Section 6 excludes all sufficiently close perturbations, so proving coarse global structural proximity to a triangle would already settle the exact extremum. The original source conjecture is already disproved independently of this companion question. The sharp results above are analytic candidate theorems awaiting independent review; they are not counted as a second original-problem solution.
