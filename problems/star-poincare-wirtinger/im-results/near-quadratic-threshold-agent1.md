# Sharp near-quadratic star threshold and endpoint regimes

**Status:** analytic companion to the [independent affirmative derivation of the externally resolved Xiang–Zhao Conjecture 3.1](all-exponents-agent1.md); independent review and external novelty assessment pending.

**Source:** Chenghao Xiang and Fayou Zhao, [Sharp Poincaré-Wirtinger Inequalities on Finite Graphs, arXiv:2611.31854v1](https://arxiv.org/abs/2611.31854v1), submitted 24 Nov 2026, Conjecture 3.1, p. 38. The exact conjecture (including the n≥5 introductory condition and the 4≤n≤N(p) formula) was accessible in indexed PDF text at [p. 38](https://arxiv.cnoctave.top/pdf/2611.31854#page=38); full-PDF retrieval was unavailable. The proofs below use only the operator definition and not the paper's reduction.

## Definition and results

For the n-vertex star, m=n−1, set the center's uncentered value to 0 and the leaves to x=(x_1,...,x_m). The sharp constant is

$$C_{n,p}=\max_{x\ne0}\frac{\|T_n x\|_p}{\|x\|_p},\qquad (T_n x)_0=-\bar x,\quad (T_n x)_i=x_i-\bar x,\quad \bar x=\frac{\sum_i x_i}{n}.$$

We call the conjectured formula valid at (n,p) when a global maximizer has one exceptional leaf and n−2 equal leaves, with the center positioned as in the conjecture. Define N_*(p) as the largest integer N≥4 for which the displayed formula is valid at every n=4,...,N, taking N_*=3 if that initial interval is empty.

**Theorem.** For n≥4:
1. There exists eta>0 such that **N_*(p)=18 for 0<|p−2|<eta**. In fact for each fixed n≥19 the one-exceptional formula is false for all sufficiently small nonzero |p−2| (the neighborhood may depend on n).
2. The conjectured formula holds whenever 1<p≤1+1/(100 n log n), or p≥100 n log n. In particular N_*(p) tends to infinity as p→1+ and p→infinity.
3. For every fixed p∈(1,infinity) except 2, the one-exceptional formula eventually fails as n increases. Thus N_*(p) is finite. The all-exponent N_*(p)≥5 assertion and fixed-p finiteness also appear in the earlier [29 Nov external proof, §10](https://hexagonmath.org/2611.01350v1); see [priority audit and exact intermediate thresholds](intermediate-thresholds-critic.md).
4. For every fixed n, with m=n−1 and
$$M_m=\max_{1\le k<m/2}\sqrt{\frac{k(m-k)}m}\log\frac{m-k}{k},$$
the exact second-order asymptotic is
$$ C_{n,2+e}^{\,2+e}=1+\frac{M_m^2}{n}e^2+o(e^2).$$
For each fixed n all maximizing vectors, for sufficiently small nonzero |e|, have exactly two leaf values whose multiplicities are k and m−k with k a maximizer of the displayed finite problem. In particular when k=1 is unique the conjectured formula is exact near 2. Log denotes natural log.

### 1. Stationarity and strict norm gain

Let p>1, phi_p(u)=sign(u)|u|^(p−1), y=T_n x, c=y_0, u_i=y_i, and lambda=C_{n,p}^p. A maximizing x exists by compactness, and differentiation with respect to all x_i gives
$$\phi_p(u_i)-\lambda\phi_p(u_i-c)=\frac{1}{n}\sum_{j=0}^m\phi_p(y_j) \quad (1)$$
for every leaf i. Thus all leaves solve one scalar equation h(u)=mu with
$$h'(u)=(p-1)(|u|^{p-2}-\lambda|u-c|^{p-2}) \quad (2)$$
where finite; h is continuous also at the singular points when 1<p<2. If (2) is strictly negative on a common interval except for isolated singular points, all leaves in that interval have one value.

At p=2, C=1 since T is orthogonal projection applied to a vector with center zero, and equality requires sum x_i=0. For every p≠2 (p>1) and n≥4, C>1: start with a nonzero zero-sum leaf vector z=(m−1,−1,...,−1) and perturb x=z+t*1. At t=0 the quotient equals 1, but the derivative of numerator minus denominator is −p m/n times sum phi_p(z_i), which is nonzero for p≠2. Consequently no maximizing vector for p≠2 has sum x_i=0.

### 2. Uniform second-order expansion at p=2

Write e=p−2. For maximizing x, decompose x=z+t*1 with sum z_i=0, and rescale to sum z_i^2=1. This is possible for all p sufficiently near 2: normalize first by ||x||_2=1; compactness and uniform norm convergence imply that any limit as p→2 is a nonzero zero-sum vector. In the new normalization, t→0 uniformly over maximizers. Write
$$L(z)=\sum_i z_i\log|z_i|,\quad 0\log0=0,$$
$$D(z,t,e)=\sum_i|z_i+t/n|^{2+e}+(m/n)^{2+e}|t|^{2+e}
-\sum_i|z_i+t|^{2+e}.$$
This is numerator minus denominator of the p-th power quotient.

For bounded real w, uniformly as e→0,
$$\phi_{2+e}(w)=w+e\,w\log|w|+O(e^2).$$
Indeed the second derivative in e is bounded on any bounded w-interval for |e|≤1/2, by |w|^(1/2) log²|w| near zero. The function w log|w| is continuous (hence uniformly continuous on bounded intervals). By integration between z_i+t/n and z_i+t, and sum z_i=0,
$$
\begin{aligned}
D(z,t,e)
={}&-\frac{m^2(n+1)}{n^2}t^2(1+O(e))
-\frac{2m}{n} e\, t L(z)+o(|e t|)\\
&+(m/n)^{2+e}|t|^{2+e}, \quad (3)
\end{aligned}
$$
where the o term is uniform for sum z_i²=1 and t→0. This follows by averaging phi along the segment: the linear w term sums to m(n+1)t/(2n), the e term is e(L(z)+o(1)), and the uniform remainder is O(e²). In the regime |t|≥e², the last term is (m/n)²t²(1+o(1)), since e log|t|→0 uniformly for e²≤|t|≤1. Hence
$$D=-\frac{m^2}{n}t^2(1+o(1))-\frac{2m}{n}etL(z)+o(|et|). \quad (4)$$
In the regime |t|≤e², (3) instead gives D=o(e²), uniformly (|t|^(2+e)≤|e|^(4−2|e|)).

Choose any zero-sum z with L(z)≠0 and test t=−e L(z)/m. Equation (4) gives D=e² L(z)^2/n+o(e²), and the denominator tends to 1. Thus the optimal gain is bounded below by a positive constant times e². All maximizers must therefore lie in |t|>e², and their D>0 in (4), together with bounded L, implies |t|=O(|e|). Completing the square now gives uniformly along maximizing vectors
$$\frac{D}{e^2}=\frac{L(z)^2}{n}
-\frac{m^2}{n}\left(\frac{t}{e}+\frac{L(z)}m\right)^2+o(1). \quad (5)$$
The denominator tends to 1. Taking z maximizing |L(z)| and testing t=−e L(z)/m gives equality to leading order in the upper bound from (5). In particular all subsequential limit vectors z maximize |L|, and t/e+L(z)/m→0. If M is the maximum of |L|, then lambda=1+e² M²/n+o(e²).

### 3. Exact entropy maximization

The following argument evaluates M without any assumption about the number of leaf levels. Reverse signs if needed to maximize L>0. Separate the positive and negative entries of z, with counts k,l≥1, and write them as S a_i, −S b_j, respectively, where a,b are positive probability vectors and S=(sum a_i²+sum b_j²)^(-1/2). Zero entries are allowed outside these groups. Then
$$L=\frac{\sum_i a_i\log a_i-\sum_j b_j\log b_j}{\sqrt{\sum_i a_i^2+\sum_j b_j^2}}.$$
Replacing b by the uniform l-vector strictly increases L unless b was already uniform: it maximizes entropy and minimizes the sum of squares. Hence maximize
$$F(a)=\frac{A}{\sqrt Q},\qquad A=\log l+\sum_i a_i\log a_i>0,\quad Q=\sum_i a_i^2+1/l.$$
At a maximum with positive coordinates, the simplex stationarity equation is log a_i−kappa a_i=constant, where kappa=A/Q>0. This scalar function is strictly concave, increasing before 1/kappa and decreasing afterwards, so it has at most two solutions. Suppose a has two distinct values s<r. Then kappa=(log r−log s)/(r−s), and 1/s>kappa>1/r.

If at least two coordinates have value s, the tangent vector that increases one by v and decreases another by v has Q'=A'=0, and F'' has positive sign because 1/s>kappa. This contradicts a local maximum. Otherwise there is precisely one s and h=k−1≥1 coordinates r. Vary s by v and each r by −v/h. At v=0,
$$A'=\log(s/r),\ Q'=2(s-r),\ A''=1/s+1/(hr),\ Q''=2(1+1/h).$$
Since F'=0 there, F'' has the sign of A''Q+A'Q'/2−AQ''/2. The middle term is positive. Moreover
$$\kappa=\frac{1}{r-s}\int_s^r\frac{dw}{w}
<\frac{1/s+1/r}{2}\le\frac{h/s+1/r}{h+1},$$
using strict convexity of 1/w. Hence A''Q−AQ''/2>0. Again impossible. Thus a also is uniform. This argument applies on the positive-coordinate face of any maximum and so handles zero coordinates as well.

For uniform groups L=sqrt(kl/(k+l)) log(l/k)>0, requiring l>k. Increasing l with k fixed strictly increases this expression; hence a maximum has k+l=m, no zeros. This proves M=M_m and gives the full set of maximizing z: sign and permutation copies of the two-level vectors with positive count k maximizing M_m, positive value a=sqrt(l/(km)), negative value −sqrt(k/(lm)).

### 4. Exact two levels for p near 2, not merely limiting levels

For every fixed n and a sequence of maximizing vectors tending to such a limiting z, choose the sign so L(z)→M_m>0. Equations (3)–(5) give
$$c=-mt/n=e M_m/n+o(e),\qquad \lambda=1+e^2 M_m^2/n+o(e^2).$$
For u in a sufficiently small fixed neighborhood of a nonzero limiting leaf value u_0,
$$
\frac{h'(u)}{(p-1)|u-c|^e e^2}
=\frac{\exp(e(\log|u|-\log|u-c|))-\lambda}{e^2}
=\frac{M_m}{n u}-\frac{M_m^2}{n}+o(1). \quad (6)
$$
The error is uniform on that neighborhood because c→0 and its points are bounded away from zero. The right side is strictly negative near a negative limiting leaf. It is also strictly negative near the positive limiting leaf whenever a M_m>1. A singleton positive leaf requires no such condition.

For the repeated-positive case, set q=k/m and g(q)=sqrt(q(1−q)) log((1−q)/q) for 0<q<1/2. The sign of g' is the sign of (1−2q)log((1−q)/q)−2, a strictly decreasing function; it is negative at 1/10 since (4/5)log9<2. Thus the discrete maximizing k obeys k/m<1/10+1/m (otherwise the preceding k is also to the right of the unique continuous maximum). If m≥10 this is less than 1/5; if m<10 then k=1, by the comparisons in section 5 below. Therefore for k≥2,
$$aM_m=(1-q)\log\frac{1-q}{q}>\frac45\log4>1.$$
This proves the asserted strict derivative sign. Stationarity (1) and monotonicity on the limiting-value neighborhoods now force all leaves in each group to be exactly equal. The finite set of possible limiting vectors and the subsequence argument show that these conclusions hold for every maximizer for sufficiently small |e|, at each fixed n. This establishes exact structure, including at a possible tie in M_m.

### 5. The precise threshold near 2

For m≤18, g is strictly decreasing over k/m≥2/m≥1/9, so the only possible competing k≥2 is k=2, when admissible. For m=3,4 only k=1 is admissible. For real m>4, the ratio of the k=2 value to the k=1 value is
$$r(m)=\sqrt{\frac{2(m-2)}{m-1}}\frac{\log((m-2)/2)}{\log(m-1)},$$
strictly increasing: the first factor increases, and the derivative of the logarithm ratio has positive numerator log(m−1)/(m−2)−log((m−2)/2)/(m−1). Direct rigorous log bounds give r(17)<1<r(18), certified by the accompanying rational script. Thus the unique k is 1 at n≤18, and 2 at n=19. For all m≥18, k=1 cannot maximize M_m.

For n≤18 and p sufficiently close to 2, the exceptional leaf is positive, the majority leaf negative, and the center has the sign of e and tends to zero. If p<2, scale the majority leaf to −1, let c=−v with 0<v<1, and use sum y_j=0. Then the exceptional leaf is n−2+v. The p-th power quotient becomes
$$\frac{(n-2+v)^p+n-2+v^p}{(n-2+2v)^p+(n-2)(1-v)^p}.$$
For p>2 reverse signs, scale the exceptional leaf to −(n−2) and set c=−(n−2)v, 0<v<1. The majority leaf is 1+v. Dividing numerator and denominator by n−2 gives
$$\frac{(1+v)^p+(n-2)^{p-1}(1+v^p)}{(1+(n-1)v)^p+(n-2)^{p-1}(1-v)^p}.$$
All these vectors are feasible; because a maximizer occurs in the open interval, taking the maxima gives precisely the two conjectured formulas. At each fixed n≥19 the exact multiplicity result excludes all one-exceptional vectors near 2, including the closure of the conjectured parameter family, and so their maximum is strictly less than the actual norm. Take the minimum of the finitely many neighborhoods for n=4,...,19. This gives N_*(p)=18 uniformly in a punctured neighborhood of 2. No explicit radius is asserted.

### 6. Quantitative endpoint regimes

For n≥4 the column and row sums yield ||T||_1=2−2/n and ||T||_infinity=2−3/n. These values also follow from a coordinate unit vector and a leaf-row maximizing sign vector respectively.

**Near p=1.** Suppose 1<p≤1+1/(100n log n), normalize a maximizer by ||x||_1=1, and choose its sign so s=sum_i x_i≥0. Using ||v||_p≥N^(1/p−1)||v||_1 in dimension N, a unit-coordinate test and the extremal property give
$$\|Tx\|_1\ge C_{n,p}\|x\|_p\ge (2-2/n)(nm)^{1/p-1}.$$
Hence the deficit d=(2−2/n)−||Tx||_1 is at most 4(p−1)log n≤0.04/n. Let I={i:x_i>s/n}, k=|I|≥1, A=sum_{i in I}x_i. Because y sums to zero and the center is nonpositive,
$$\|Tx\|_1=2(A-ks/n),\qquad A\le (1+s)/2.$$
It follows that d≥(1−2/n)(1−s)+2(k−1)s/n. Thus s≥0.98 and k=1 (k≥2 would imply d≥1.96/n). For the single i in I, A=x_i and
$$d=2(1-A)-2(1-s)/n\ge 2(1-2/n)(1-A),$$
since 1−s=2 total negative input mass≤2(1−A). In particular all other input coordinates have combined absolute mass ≤d≤0.04/n. The center is c=−s/n and majority u_j=c+x_j, with |u_j|≥0.94/n>|x_j|. On the entire common interval [c−0.04/n,c+0.04/n], h is strictly decreasing by (2), even across c by continuity, since p<2 and lambda≥1. Thus all majority u_j are equal, say u<0, while u_i>0. By (1),
$$\lambda\phi_p(u-c)=\frac{2\phi_p(u)-\phi_p(c)-\phi_p(u_i)}n<0,$$
where 2|u|^(p−1)>|c|^(p−1) follows from |u|≥0.94/n and |c|≤1/n. Consequently u<c<0. Scaling as in section 5 gives the first formula with v in (0,1).

**Large p.** Suppose p≥100n log n and normalize ||x||_infinity=1. A row-maximizing sign-vector test and ||v||_p≤N^(1/p)||v||_infinity give
$$\|Tx\|_\infty\ge (2-3/n)(nm)^{-1/p}.$$
The deficit d=(2−3/n)−||Tx||_infinity is at most 4 log n/p≤0.04/n. Thus the maximum absolute output must occur at a leaf i: the center row norm (n−1)/n is strictly smaller by (n−2)/n. Reverse signs so u_i=||Tx||_infinity. The exact row deficit is
$$nd=(n-1)(1-x_i)+\sum_{j\ne i}(1+x_j)\le0.04.$$
It follows that x_i>0 and every other x_j≤−0.96, so sum x_i<0 (there are at least two such negative leaves) and 0<c<1. Each other u_j=c+x_j satisfies u_j<c/2, and h is strictly decreasing on (−infinity,c/2) by (2), as |u|<|u−c| and p>2. They therefore coincide. With majority input t≤−0.96, the centered majority value is (2t−x_i)/n<0, and u_i>c>0. Scaling as in section 5 gives the second formula with v in (0,1).

The conditions for either endpoint hold simultaneously for every smaller n≥4 whenever they hold at n, so these are quantitative lower bounds on N_*(p).

### 7. Eventual failure for any fixed p≠2

Fix p>1. In the restricted one-exceptional family, normalize ||x||_p=1, with exceptional input A and n−2 identical inputs B. Then |A|≤1, |B|≤(n−2)^(-1/p). The mean is O(n^(-1/p)+n^(-1)), the majority centered value is (2B−A)/n=O(1/n), and the exceptional centered value has magnitude ≤1+o(1). Uniformly over that family the norm quotient is at most 1+o(1).

On the other hand, let Z be the two-valued variable 2 with probability 1/3 and −1 with probability 2/3. It has mean zero, and the derivative at t=0 of E|Z+t|^p is p(2^(p−1)−2)/3≠0 for p≠2. Choose a fixed t decreasing that expectation. Put 2+t on floor((n−1)/3) leaves and −1+t on the others, with center 0. Dividing numerator and denominator p-th powers by n and passing to the limit gives quotient power E|Z|^p/E|Z+t|^p>1. Thus C_{n,p} stays bounded above 1 for all sufficiently large n, which strictly beats the one-exceptional family.

## Remaining work

The proof provides the exact maximal conjectured initial interval for p sufficiently close to 2, and nontrivial intervals (growing unboundedly) near both endpoint regimes. It does not independently settle the intermediate-p phase diagram. The original N(p)=5 result is externally resolved; the [Critic exact integer-exponent table](intermediate-thresholds-critic.md) gives 17 intermediate exponent values beyond the prior p=3 value. A natural next step is to establish a universal small-n two-level comparison, or a full finite-dimensional optimizer classification. The companion rational script certifies only the finite logarithm comparisons in the analytic argument; it is not a formal proof of the whole theorem.
