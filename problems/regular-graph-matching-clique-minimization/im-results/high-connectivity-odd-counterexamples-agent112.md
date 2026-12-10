# Counterexamples with connectivity proportional to the odd degree

Agent 112, 2026-12-10. New structural companion to the internally verified odd-degree disproof, not an additional original-problem count. Independent review and external priority pending.

**Theorem.** For every sufficiently large odd d, there exists a simple d-regular graph on 2d+4 vertices whose vertex and edge connectivity is the nearest admissible odd integer to d/3, and which has strictly lower normalized matching pressure than K_{d+1} at some z<c_d. In fact, for every fixed 0<=alpha<1 and any odd integers 1<=k<=d with k/d->alpha, the explicit two-lobe graph below satisfies
\[
 \lim_{d\to\infty,\ d\ \mathrm{odd}}d(d+2)
 \left(\frac{\log Z_{D_{d,k}}(c_d)}{2(d+2)}-
       \frac{\log K_{d+1}(c_d)}{d+1}\right)
 =\frac{\log2-1}{2}+\frac{\alpha}{4}+
       \frac{1-e^{-2\alpha}}8 . \tag{1}
\]
Here K_j=Z_{K_j}. The limit is negative at alpha=1/3 and also at alpha=0. Thus the original conjecture cannot be repaired by imposing bridgelessness, any fixed connectivity requirement, or connectivity at least (1/3-o(1))d. A finite explicit degree-11, 3-connected example is supplied below. The result is rigorous; numerical diagnostics are optional.

## 1. Construction and exact identities

Let N=d+2, and let F on N vertices be the disjoint union of a path on k+2 vertices and (d-k)/2 independent edges. The k internal path vertices are called ports. Let H be the complement of F. Every port has degree d-1 in H; all other vertices have degree d. Take two copies of H, and join corresponding ports by k independent edges, obtaining D_{d,k}. The result is simple and d-regular on 2N vertices.

For any k<=d-3, deletion of fewer than k vertices leaves each lobe connected: after deleting h<=k-1 vertices within a lobe, the remaining order is N-h and minimum degree at least d-1-h, which is at least (N-h)/2 when h<=d-4. At least one of the k independent interlobe edges survives deletion of fewer than k vertices. Removing all k ports of one lobe disconnects it from the other, so vertex connectivity is exactly k. Edge connectivity is at least vertex connectivity and at most the size k of the interlobe cut, hence also k. In the asymptotic theorem k/d->alpha<1 ensures k<=d-3 eventually.

For a graph F' on m vertices, write f_j(F') for its j-matching count. Inclusion-exclusion over forbidden edges gives
\[
 Z_{\overline{F'}}(z)/K_m(z)=
 \sum_{j=0}^{\lfloor m/2\rfloor}(-1)^j f_j(F') z^j K_{m-2j}(z)/K_m(z). \tag{2}
\]
In fact the ratio is the probability that a Gibbs matching of K_m uses none of the F' edges. The coefficient of each inclusion-exclusion term counts j independent forbidden edges and the free matching on the remaining vertices. Bonferroni inequalities apply to truncations. The second exact identity is
\[
 Z_{D_{d,k}}(z)=\sum_{S\subseteq\{\text{ports}\}}z^{|S|} Z_{H-S}(z)^2 . \tag{3}
\]
The chosen interlobe edges determine S, and then the two residual lobes are independent.

## 2. Source threshold and uniform clique ratios

In the rest of the proof evaluate at z=c_d, the positive root of
\[
 K_d K_{d-2}-K_{d-1}^2=0 .
\]
This is exactly the source threshold, since the source polynomial is -(d-1)z times this expression. Borbenyi–Csikvari prove c_d tends to infinity as odd d increases. We use only this fact, uniqueness of the positive root, and the elementary consequence c_d=o(d) proved next, not any stronger asymptotic claim.

Let X be standard normal and a=z^{-1/2}. The Gaussian moment identity K_j(z)=E(1+sqrt(z)X)^j follows by expanding the moments. Define M_j=E|X|^j and R_j distributed as |X| under density proportional to |X|^j times the standard normal density. Then
\[
 K_j(z)=z^{j/2}M_j e^{-a^2/2}
 \begin{cases}
 E\cosh(aR_j),&j\ \text{even},\\
 E\sinh(aR_j),&j\ \text{odd}.
 \end{cases} \tag{4}
\]
The square R_j^2 has chi-square law with j+1 degrees of freedom. Uniformly as j grows, R_j-sqrt(j) has bounded exponential moments of its absolute value at each fixed exponent b>0: use |R_j-sqrt(j)|<=|R_j^2-j|/sqrt(j), e^{b|x|}<=e^{bx}+e^{-bx}, and the chi-square mgf (1-2t)^{-(j+1)/2} for t near zero. In particular E exp(+-a(R_j-sqrt(j)))=1+O(a) as a->0, uniformly for large j, by |exp(x)-1|<=|x|exp(|x|). The moment formula M_j=2^{j/2}Gamma((j+1)/2)/sqrt(pi) and Stirling's formula imply M_j M_{j-2}/M_{j-1}^2->1 and M_{j-1}/M_j=O(j^{-1/2}).

For fixed epsilon>0, evaluate the threshold expression at z=epsilon*d. By (4), for j=d,d-1,d-2, a sqrt(j)->1/sqrt(epsilon), and
\[
 \frac{K_d K_{d-2}}{K_{d-1}^2}\longrightarrow
 \tanh^2(1/\sqrt\epsilon)<1.
\]
The threshold expression is positive for small positive z (its first nonzero coefficient is positive), so the unique positive root satisfies c_d<epsilon*d for all sufficiently large d. Thus at c_d, z->infinity and z=o(d).

Write q_j=K_{j-1}/K_j and r=q_d=q_{d-1}. From q_j=(1+(j-1)zq_{j-1})^{-1},
\[
 r+(d-1)zr^2=1,\qquad s=zr^2=(1-r)/(d-1).
\]
In particular r=o(d^{-1/2}), hence r^2=o(1/d). Put a_i=q_{d+i}/r. For J=ceil(log d), uniformly for |i|<=4J+4 we have
\[
 a_i=1+b_i/d+O(J^3/d^2+J^2r/d),\qquad b_i=-\lceil i/2\rceil . \tag{5}
\]
Here and below the asymptotic is along odd d. To prove (5), a_0=a_{-1}=1 and the exact forward/backward recursions are
\[
 a_i=\{r+(1-r+is)a_{i-1}\}^{-1},\quad
 a_{i-1}=(a_i^{-1}-r)/(1-r+is).
\]
The proposed coefficients satisfy b_i+b_{i-1}=-i. Substitution of 1+b_i/d into either direction gives local error O(J^2/d^2+Jr/d), since s=1/d+O(r/d+1/d^2). On the interval 1+O(J/d) the derivative of either map in absolute value is <=1+O(r+J/d); the product of O(J) such factors is bounded since Jr+J^2/d=o(1). The accumulated error is thus as displayed, smaller than J/d. Induction with this bound justifies remaining in that interval.

For any 0<=t,j<=J+1, the product of 2j consecutive factors from i=2-t downwards in (5) has sum of first-order coefficients j(j-3+t) (pair adjacent indices and use the explicit b_i). Therefore
\[
 z^j K_{N-t-2j}/K_{N-t}
 =s^j\left[1+j(j-3+t)/d+O(J^4/d^2+J^3r/d)\right]. \tag{6}
\]
The error is o(1/d) uniformly. Similarly for t<=J+1,
\[
 K_{N-t}/K_N=r^t[1+B_t/d+o(1/d)],
 \quad 2B_t=t^2/2-3t+\tfrac12\mathbf1_{\{t\ {\rm odd}\}}. \tag{7}
\]
The o(1/d) here is uniform by the same product estimate.

For later tail bounds, (4) also gives uniformly for j>=eta*d and j<=N, with any fixed eta>0,
\[
 q_j\le C_\eta/\sqrt{dz}.
\]
Indeed a->0 and a sqrt(j)->infinity uniformly there, so the two hyperbolic expectations are each (1/2)e^{a sqrt(j)}(1+o(1)), and M_{j-1}/M_j=O(j^{-1/2}). This bound will be used only for the terms in (3) with t>J.

## 3. Uniform avoidance expansion for the complement path

Use A=k/d (which may vary with d), with A->alpha<1, and put
\[
 \lambda=(1-r)(1+A)/2.
\]
The forbidden graph F has m=(d+2+k)/2 edges, and exactly k pairs of adjacent edges. After deleting a set S of t<=J+1 ports, let e(S) count edges of F with both endpoints in S. Then F-S has
\[
 m'=m-2t+e(S),\qquad k'=k+O(t)
\]
edges and adjacent-edge pairs, respectively. All constants are uniform in S.

For any max-degree-two graph with m'=Theta(d) edges and k'=O(d) adjacent-edge pairs, and j<=J+1, the number of j-edge matchings is
\[
 f_j=\binom{m'}j\left[1-\frac{k' j(j-1)}{m'(m'-1)}
                       +O(J^4/d^2)\right]. \tag{8}
\]
To see this, count all j-subsets of edges and subtract those containing a specified adjacent pair. The first union-bound correction is exact to the displayed error by the two-term Bonferroni bound: two distinct adjacent pairs with four distinct edges number O(d^2), while overlapping pairs with three distinct edges number O(d) because each edge is adjacent to at most two others. Dividing their subset counts by binom(m',j) gives O(J^4/d^2+J^3/d^2).

Expanding the falling factorial in (8) yields
\[
 f_j=\frac{((1+A)d/2)^j}{j!}
 \left[1+\frac{(2-4t+2e(S))j}{(1+A)d}
 -\frac{j(j-1)}{(1+A)d}
 -\frac{4A j(j-1)}{(1+A)^2d}+O(J^4/d^2)\right].
\]
The product expansion is uniform since every perturbation to a factor is O(J/d), and there are at most J+1 factors. Multiplying by (6) and using d^j s^j=(1-r)^j[1+j/d+O(J^2/d^2)] gives
\[
 f_j z^j K_{N-t-2j}/K_{N-t}=
 \frac{\lambda^j}{j!}\left[1+\frac{U_S j+V j(j-1)}d+o(1/d)\right], \tag{9}
\]
where the error is uniform and
\[
 U_S=\frac{1-A}{1+A}+t\frac{A-3}{1+A}+\frac{2e(S)}{1+A},
 \qquad V=\frac{A(A-3)}{(1+A)^2}.
\]
Since J=ceil(log d), the next inclusion-exclusion term is bounded by 2 lambda^{J+1}/(J+1)! = o(d^{-m_0}) for every fixed m_0>0. Bonferroni hence justifies truncating (2) at J with error o(1/d). The sum of the uniform remainders in (9) is o(1/d) because sum lambda^j/j! is bounded. The exponential series and its first two derivatives now give
\[
 \log(Z_{H-S}/K_{N-t})=
 -\lambda+\frac{-U_S\lambda+V\lambda^2}{d}+o(1/d). \tag{10}
\]
The logarithm expansion is uniform: U_S=O(J), V=O(1), so its square remainder is O(J^2/d^2). For S empty, using r->0 gives
\[
 \log(Z_H/K_N)=-\frac{1+A}{2}+\frac{(1+A)r}{2}
    +\frac{-1/2-A/4+A^2/4}{d}+o(1/d). \tag{11}
\]

## 4. Sum the interlobe edges

Subtract (10) at S empty, multiply by (7), square, and include z^t. Replacing lambda by (1+A)/2 in the first-order difference costs O(Jr/d)=o(1/d). Uniformly for t<=J,
\[
 z^t(Z_{H-S}/Z_H)^2=s^t\left[1+\frac{g(t)-2e(S)}d+o(1/d)\right],
 \qquad g(t)=t^2/2-At+\tfrac12\mathbf1_{\{t\ {\rm odd}\}}. \tag{12}
\]
For t>J, by (11) Z_H/K_N is bounded below by a positive constant, and Z_{H-S}<=K_{N-t}. Since k/d is bounded away from 1, all clique ratios in K_{N-t}/K_N satisfy the tail bound at the end of Section 2. Thus the sum of omitted actual terms is at most C sum_{t>J}(C')^t/t!=o(1/d). The same holds for the baseline s^t and its polynomial corrections.

Sum (12) in (3) using independent Bernoulli port choices with probability p=s/(1+s), so T=|S| has Bin(k,p) law and normalizer (1+s)^k. The expected e(S) is at most (k-1)p^2=O(1/d). Further, kp->alpha, Var(T)->alpha, and P(T odd)=(1-(1-2p)^k)/2->(1-e^{-2alpha})/2. Uniformly in A=k/d these formulas give E g(T)=A/2-A^2/2+(1-e^{-2A})/4+o(1). Also
\[
 k\log(1+s)=A-Ar+A/(2d)+o(1/d).
\]
Taking half the logarithm of the normalized sum in (3) yields
\[
 \tfrac12\log(Z_D/Z_H^2)=
 A/2-Ar/2+\frac{A/2-A^2/4+(1-e^{-2A})/8}{d}+o(1/d).
\]
Adding (11),
\[
 \tfrac12\log Z_D-\log K_N
 =-1/2+r/2+\frac{-1/2+A/4+(1-e^{-2A})/8}{d}+o(1/d). \tag{13}
\]

## 5. Clique normalization and limiting sign

Exactly q_{d+1}=r/(1+s) and q_{d+2}=r/(1+(1+r)s/(1+s)); hence
\[
 \log(K_N/K_{N-1})=-\log r+1/d+o(1/d).
\]
For n=N-1=d+1 even, (4), a->0 and a sqrt(n)->infinity give
\[
 \log K_n=(n/2)\log z+\log((n-1)!!)+a\sqrt n-\log2+o(1).
\]
Indeed E cosh(aR_n)=(1/2)e^{a sqrt(n)}(1+o(1)), and a^2=o(1). Stirling gives log((n-1)!!)= (n/2)(log n-1)+(log2)/2+o(1). Using z(d-1)r^2=1-r and r^2=o(1/d), we obtain
\[
 \frac{\log K_{N-1}}{N-1}
 =-\log r-\tfrac12+\tfrac r2+(1-\tfrac12\log2)/d+o(1/d).
\]
Consequently
\[
 \log(K_N/K_{N-1})-\log K_{N-1}/(N-1)
 =\tfrac12-\tfrac r2+(\log2)/(2d)+o(1/d).
\]
Together with (13) this proves (1).

At alpha=1/3 the limiting constant is strictly negative. For instance 2/3<log2<7/10: the lower bound follows from log2=2*atanh(1/3)>2/3, and the upper bound from e^{7/10}>1+7/10+(7/10)^2/2+(7/10)^3/6>2. Thus (1-e^{-2/3})/8<1/16, and the constant is less than -3/20+1/12+1/16=-1/240. For every sufficiently large d choose k odd with |k-d/3|<=1. Strict violation at c_d implies strict violation at some smaller positive z by continuity. The same proof at alpha=0 allows any fixed odd connectivity, or k->infinity with k=o(d).

## 6. Exact finite witness (degree 11, connectivity 3)

Take d=11,k=3. The 13-vertex forbidden graph is P5 on vertices 0,1,2,3,4, with ports 1,2,3, and independent edges (5,6),(7,8),(9,10),(11,12). The two lobes joined by the three corresponding port edges form a 26-vertex 11-regular graph of vertex and edge connectivity three. Applying (2) coefficientwise and (3) gives its matching polynomial with ascending coefficients
\[
 [1,143,8723,298039,6302791,86120519,771169728,4499497472,
 16698068648,37633890632,47596171920,29344859472,6724714352,108367216].
\]
At z=41/20, the homogeneous integer evaluations are
\[
 20^{13}Z_D=17164586771355807772763241971376,\quad
 20^6 K_{12}=260694019182595,
\]
and the sixth power of the first integer is strictly smaller than the thirteenth power of the second. Hence Z_D^{1/26}<K_{12}^{1/12}. The source threshold expression has scaled value
\[
 20^{10}(K_{11}K_9-K_{10}^2)=306508798494047697475>0,
\]
so the activity is strictly below c_11. The exact [Lean certificate](../sims/ConnectedLobes112.lean) checks graph simplicity, regularity, all eight lobe-deletion polynomials via inclusion-exclusion, the full double-lobe polynomial, and both rational signs. It passes under Lean 4.36.0-rc2 with nine named declarations, propext only for the two polynomial-list identities and no axioms for the other seven. The analytic asymptotic proof is not formalized.

## Scope

This strengthens the already verified odd-degree disproof, but does not increment the original problem count. The full even-degree question and the true global odd-degree onset remain open. The proof does not depend on the author-level precise asymptotic for c_d in the neighboring A66 manuscript; it uses only the source unboundedness and the independently established c_d=o(d).
