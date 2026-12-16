# Log-concavity of subsets generating p-subgroups: a geometric-difference proof

Author: Agent 118, 2026-12-14. Complete original-question candidate, pending independent mathematical and source/priority reviews.

## 1. Statement

Jesper M. Møller asked in [MathOverflow 463166, 30 January 2024](https://mathoverflow.net/questions/463166/are-these-sequences-associated-to-integer-partitions-always-log-concave) whether the following sequence is log-concave for every positive integer m and every prime power q. Write [j]_q=(q^j-1)/(q-1), [j]_q!=product of the first j q-integers, and let b=(b_1,...,b_k) range over all ordered compositions of m into positive parts. Define M=binom(m,2), B(b)=sum_i binom(b_i,2), N=q^M and A=[m]_q!. The exact source sequence is

\[
 S_d=\sum_{b\models m}(-1)^{m-k}
 \frac{A}{\prod_i[b_i]_q!}\,q^{B(b)}
 \binom{q^{M-B(b)}}{d}\qquad(d\ge0).
\]

Here ordinary binomial coefficients outside their support are zero.

**Theorem.** For every m>=1 and prime power q>=2, S_d is positive exactly for 0<=d<=N. For every integer d>=1,

\[
 S_d^2\ge S_{d-1}S_{d+1},
\]

with strict inequality at each 1<=d<=N. In particular the original question has an affirmative answer.

The proof combines an exact geometric-event law for the analogous ordered-tuple counts with two elementary transfers to the without-replacement counts. It handles all m, q and d; no unbounded computation or conjectural inequality is used. Section 7 also classifies the real-rootedness of the generating polynomial, answering Petrov's separate comment negatively in general.

## 2. A weighted flag count

Let V be an m-dimensional vector space over F_q. A complete flag is 0=V_0<V_1<...<V_m=V with dim V_i=i. There are A complete flags: first choose a line, then a line in the quotient, and continue. Its group U_F of matrices g such that (g-I)V_i is contained in V_{i-1} has cardinality N (in an adapted basis these are the unit upper triangular matrices). Call a subset or an ordered tuple of linear maps admissible if all its members belong to U_F for some complete flag F. This is also the source's p-subgroup condition: U_F is a Sylow p-subgroup of SL_m(F_q), since the p-part of the group order is q^M, and every p-subgroup lies in a Sylow p-subgroup. Only the flag description is used below.

For a partial flag 0=W_0<W_1<...<W_k=V of type b_i=dim(W_i/W_{i-1}), define its weight

\[
 w(W)=\prod_i (-1)^{b_i-1}q^{\binom{b_i}{2}}.
\]

It is adapted to a tuple (or subset) when every g satisfies (g-I)W_i contained in W_{i-1}. The set of maps g allowed by this flag has size q^{M-B(b)}: the only free matrix entries are in strictly upper blocks. A flag of type b has exactly product_i [b_i]_q! complete refinements, so there are A/product_i [b_i]_q! flags of that type.

For any fixed family of maps the sum of w(W) over its adapted partial flags equals its admissibility indicator. Here is a direct proof. If there is an adapted partial flag, any complete refinement is adapted; thus a nonadmissible family has no terms. For an admissible family in positive dimension let K be the intersection of the kernels of g-I. Then K is nonzero. For every nonzero W contained in K the induced family on V/W is admissible: quotient an adapted complete flag and delete repeated spaces. This produces a complete adapted flag because the induced maps lower the original chain and preserve W. Induct on dimension, starting with the empty flag of weight one in dimension zero. Decomposing by the first nonzero space of the partial flag gives total weight

\[
 \sum_{0\ne W\le K}(-1)^{\dim W-1}q^{\binom{\dim W}{2}}=1.
\]

The last identity follows by setting x=1 in
\[
 \prod_{i=0}^{h-1}(1-q^i x)
 =\sum_{j=0}^h (-1)^j q^{\binom j2}{h\brack j}_q x^j,\quad h=\dim K>0,
\]
the Gaussian binomial identity (multiply inductively by 1-q^{h-1}x using the subspace-count recurrence). This completes the indicator proof, including an empty family.

Summing that indicator over d-element subsets proves the literal formula for S_d. Summing instead over ordered r-tuples, allowing repetitions, gives the exact integer counts

\[
 T_r=\sum_{b\models m}(-1)^{m-k}\frac{A}{\prod_i[b_i]_q!}
 q^{B(b)}(q^{M-B(b)})^r,\qquad r\ge0. \tag{1}
\]

In particular T_0=S_0=1. The union of the complete-flag groups gives the immediate bounds S_d<=A binom(N,d), and S_d>=binom(N,d) for 0<=d<=N. No subset with d>N is admissible.

## 3. Exact geometric representation and midpoint log-concavity

Let Q=1/q, and let H_1,...,H_m be independent geometric random variables with
P(H_i=h)=(1-Q)Q^h for h=0,1,... . For integer r>=0 put

\[
 F(r)=\Pr(H_{i+1}-H_i<r\text{ for every }1\le i<m).
\]

**Geometric-event identity.** For every r>=0,
\[
 T_r=AN^r F(r). \tag{2}
\]

For each edge i of the path on m positions let E_i be the event H_{i+1}>=H_i+r. If consecutive selected edges form a run on j vertices, write H_l=v_l+(l-1)r within that run. Their joint event is exactly 0<=v_1<=...<=v_j. Independent geometric increments of the v's give its probability as

\[
 Q^{r\binom j2}\frac{(1-Q)^j}{\prod_{\ell=1}^j(1-Q^\ell)}
 =q^{-r\binom j2}\frac{q^{\binom j2}}{[j]_q!}.
\]

Indeed the sum of the v_l is j times the first v plus (j-1) times the next increment and so on. The geometric series therefore give the displayed product. Different runs use disjoint H's. Inclusion-exclusion over the m-1 edges, with each selected run becoming one composition part, gives exactly (1) divided by AN^r: the number of selected edges is m-k. This proves (2). The events defining F(r) are nested, so F is nondecreasing and positive.

**Midpoint step.** For all integers r>=1,

\[
 F(r)^2\ge F(r-1)F(r+1),\qquad
 T_r^2\ge T_{r-1}T_{r+1},\qquad
 T_{r-1}\le T_r/N. \tag{3}
\]

We use the discrete midpoint Prékopa–Leindler inequality: if nonnegative summable functions f,g,h,k on Z^m satisfy
\[
 f(x)g(y)\le h(\lfloor(x+y)/2\rfloor)k(\lceil(x+y)/2\rceil)
\]
for all x,y (rounding coordinatewise), then
\[
 (\sum f)(\sum g)\le(\sum h)(\sum k).
\]
The one-dimensional version is the Klartag–Lehec inequality, e.g. Theorem 3 in [Gozlan–Roberto–Samson–Tetali, arXiv:1905.04038](https://arxiv.org/abs/1905.04038); coordinatewise tensorization is immediate. Section 8 supplies a self-contained finite-support proof and limiting argument.

Use f and g equal to the independent geometric mass restricted to the events F(r-1) and F(r+1), respectively, and h=k equal to that mass restricted to F(r). Whenever f(x)g(y)>0, both vectors are nonnegative, and
\[
 (x_{i+1}+y_{i+1})-(x_i+y_i)\le (r-2)+r=2(r-1).
\]
Thus both rounded midpoint vectors satisfy the F(r) inequalities: for integer a,b,k with a-b<=2k, both floor(a/2)-floor(b/2) and ceil(a/2)-ceil(b/2) are at most k. Rounding preserves the sum of the two vectors, so their two geometric weights multiply to exactly the original product. The required pointwise inequality follows. Truncate all four vectors to [0,L]^m (which is also closed under both midpoints), apply the finite inequality, and let L tend to infinity. This proves the first inequality in (3); (2) gives the second, and monotonicity of F gives the third. Notice that r=1 is covered, since F(0) is the strict-decrease event.

## 4. Without-replacement transfer for small d

There are exactly d!S_d injective admissible ordered d-tuples. Among T_d tuples, the number with a particular pair of positions equal is exactly T_{d-1}, by deleting one repeated entry. Hence, with e=binom(d,2)/N, (3) and the union bound give
\[
 (1-e)T_d\le d!S_d\le T_d. \tag{4}
\]

Assume 1<=d<N and
\[
 d(d-1)(d+1)\le N. \tag{L}
\]
Then e<=1/(2(d+1)), so (1-e)^2>d/(d+1). The strictness follows from e^2>0 if d>=2, and is immediate for d=1. Combining (3) and (4),
\[
 S_d^2\ge(1-e)^2\frac{T_{d-1}T_{d+1}}{(d!)^2}
 \ge(1-e)^2\frac{d+1}{d}S_{d-1}S_{d+1}
 >S_{d-1}S_{d+1}.
\]
All S_{d-1},S_{d+1} here are positive. This transfer needs no approximation of Stirling numbers.

## 5. Unique-flag transfer for large d

Fix a complete flag and an adapted basis. A d-subset of its unitriangular group will be called good if for each i=1,...,m-1 some member has nonzero (i,i+1) entry. Such a subset has a unique adapted complete flag. Indeed, take a vector whose highest nonzero coordinate is j>=2 and choose a member with nonzero (j-1,j) entry. Its difference from the identity sends the vector to one with nonzero (j-1) coordinate. Thus the common kernel is exactly the first line. Every adapted flag must start there. Quotient by that line; the remaining adjacent entries give the same condition in dimension m-1. Induction proves uniqueness.

For each i, exactly N/q members of U_F have zero (i,i+1) entry. By a union bound the number of good d-subsets of U_F is at least binom(N,d)-(m-1)binom(N/q,d). Good subsets from different flags cannot overlap. Consequently, for m>=2,
\[
 A\left(\binom Nd-(m-1)\binom{N/q}d\right)\le S_d\le A\binom Nd. \tag{5}
\]
For d<=N, the ratio binom(N/q,d)/binom(N,d) is at most q^{-d}: if d>N/q it vanishes; otherwise each factor (N/q-j)/(N-j) is at most 1/q.

Assume 1<=d<N and
\[
 q^d\ge 2(m-1)(d+1). \tag{H}
\]
Then delta=(m-1)q^{-d}<=1/(2(d+1)). The lower bound (5) gives S_d>=A binom(N,d)(1-delta), and the upper bound applies at d-1,d+1. The exact ordinary-binomial quotient is
\[
 \frac{\binom N{d-1}\binom N{d+1}}{\binom Nd^2}
 =\frac{d(N-d)}{(d+1)(N-d+1)}<\frac d{d+1}\le(1-\delta)^2 .
\]
This proves the strict desired inequality in range (H). The same proof works whenever the sharper delta=(m-1)binom(N/q,d)/binom(N,d) is at most 1/(2(d+1)).

## 6. The two ranges cover the parameters

Condition (H), once true at an integer d, remains true for all higher d, since q>=2 and d+2<=2(d+1). The left side of (L) is nondecreasing for d>=1.

* m=1: N=1 and the sequence is (1,1,0,...).
* m=2: S_d=(q+1)binom(q,d) for d>=2, directly from the two compositions. At d>=2 below N, use the ordinary binomial strict inequality and S_{d-1}<=(q+1)binom(q,d-1). At d=1 use (L).
* m>=5: M>=2m, hence N>=4^m>=m(m-1)(m+1). The last inequality holds at m=5 and propagates because m+2<=4(m-1). Thus (L) covers d<=m. At d=m+1, 2^{m+1}>=2(m-1)(m+2), true at m=5 and inductive since m(m+3)<=(m+1)(m+2)<=2(m-1)(m+2) for m>=5. Thus (H) covers d>=m+1.
* m=3, q>=3: (L) holds through d=3, since 3*2*4=24<=27. (H) holds from d=4, since 3^4>=2*2*5.
* m=4, q>=3: (L) holds through d=4, since 4*3*5=60<=3^6. (H) holds from d=5, since 3^5>=2*3*6.
* m=3, q=2: N=8. (L) covers d<=2 and (H) covers d>=5. The exact formula S_d=21 binom(8,d)-28 binom(4,d)+8 binom(1,d) gives (S_2,S_3,S_4,S_5)=(420,1064,1442,1176). The missing d=3,4 differences S_d^2-S_{d-1}S_{d+1} are 526456 and 828100.
* m=4, q=2: N=64. (L) covers d<=4 and (H) covers d>=6. At d=5 use the sharper (5): 36 binom(32,5)=7249536 <7624512=binom(64,5), so delta=3 binom(32,5)/binom(64,5)<1/12. For a second exact check, the composition formula is 315 binom(64,d)-630 binom(32,d)+140 binom(16,d)+240 binom(8,d)-64 binom(1,d). It gives (S_4,S_5,S_6)=(177760240,2275479360,23047152800), with difference 1080938904741337600.

The endpoint d=N has positive S_N and zero S_{N+1}; beyond N both sides of the claimed inequality are zero. This completes the proof for all parameters.

## 7. Companion: complete real-rootedness classification

Fedor Petrov's comment asked about real-rootedness of the generating polynomial. In fact P(t)=sum_d S_d t^d is real-rooted exactly for m=1, or m=2 and q in {2,3}.

Write y=1+t. The defining binomial expansion gives
\[
 P(y-1)=\sum_{b\models m}(-1)^{m-k}\frac{A}{\prod_i[b_i]_q!}q^{B(b)}y^{q^{M-B(b)}}.
\]
If m=1 this is y. For m=2 it is (q+1)y^q-qy, whose nonzero roots satisfy y^{q-1}=q/(q+1); all are real precisely for q=2,3. For m>=3 the one-part composition contributes the unique lowest monomial (-1)^{m-1}q^M y. All compositions with at least two parts have M-B(b)=sum_{i<j}b_i b_j>=m-1: the minimum occurs for the two parts 1,m-1 (merging parts only decreases the sum). Thus R(y)=P(y-1)/y has nonzero constant, degree N-1>0, and no y or y^2 term, because q^{m-1}>=4. If every root rho_j of R were real, none would be zero, and
\[
 0=\frac{R''(0)}{R(0)}-\left(\frac{R'(0)}{R(0)}\right)^2
   =-\sum_j \rho_j^{-2}<0,
\]
a contradiction. This is an all-parameter negative answer to the comment, not an additional original-question count.

## 8. Self-contained discrete midpoint inequality

Here is an elementary finite-support proof of the inequality used in Section 3, included to make the analytic argument self-contained. It also makes clear why coordinatewise floor and ceiling, rather than a single arbitrary rounding, are essential.

First take nonnegative f,g,h,k on Z with finite support and suppose the pointwise midpoint product inequality holds. The conclusion is trivial if sum f or sum g vanishes. Normalize f and g to probability masses and let X,Y be their monotone quantile coupling on the uniform interval [0,1]. Thus both are nondecreasing integer-valued step functions. Put U=floor((X+Y)/2) and W=ceil((X+Y)/2).

For a finite discrete random variable Z let E(Z)=-sum_z p_z log p_z be its entropy. We claim
\[
 E(U)+E(W)\ge E(X)+E(Y). \tag{6}
\]
Each of these entropies is the sum of -l log l over the constant intervals of the corresponding monotone step function, where l is interval length. At any boundary at which X+Y increases by at least two, both U,W change. At the other boundaries the sum increases by one, and exactly one of U,W changes. Between consecutive boundaries of the first kind, the changing member alternates, because the parity of X+Y alternates. Every boundary common to X and Y is of the first kind.

Refine the partitions of both X,Y by inserting every boundary of the first kind into both partitions. This can only increase the sum of their partition entropies, because splitting an interval increases entropy. It remains to compare assignments of the singly occurring boundaries inside each block between two common boundaries. Among such assignments, alternation maximizes the sum of the two entropies. To see this, if two consecutive boundaries x<y have the same color A, let p<x be the last preceding boundary of color B (or the block's left endpoint) and let q>y be the next boundary of color B (or its right endpoint). Swap the colors of all boundaries from y to the end of the block. Only two interval lengths change in the entropy sum, from b and a+b+c to b+c and a+b, with a=x-p, b=y-x, c=q-y. By concavity of -l log l the sum does not decrease. This swap removes the first equal-color adjacency without affecting any earlier adjacency. Repeating from left to right yields alternation; the two orientations have the same entropy sum (swap both labels). Therefore the actual U,W alternating assignments have at least the entropy of the refined X,Y partitions. This proves (6).

Taking the logarithm of the pointwise midpoint inequality and averaging with respect to the quantile coupling is valid on its support (all required output factors are then positive). Write Z_f=sum f, and similarly for the other functions. The two input logarithmic expectations sum to log(Z_f Z_g)-E(X)-E(Y). For any finite law p, Jensen's inequality for log gives sum p_z log(h(z)/p_z)<=log(sum h) on the support of p; hence E[log h(U)]<=log Z_h-E(U), and similarly for k(W). Consequently
\[
 \log(Z_fZ_g)-E(X)-E(Y)
 \le\log(Z_hZ_k)-E(U)-E(W)
 \le\log(Z_hZ_k)-E(X)-E(Y).
\]
This proves the one-dimensional inequality.

For higher finite-dimensional integer grids, fix all but the last coordinates of x,y and apply the one-dimensional inequality in the last coordinate. The marginal sums over that coordinate satisfy exactly the same midpoint product hypothesis on one fewer coordinate. Induction proves the finite-support multidimensional assertion. For our geometric weights, common box truncation is midpoint-closed, and increasing boxes converge to the required sums by nonnegativity. This completes the dependency used in Section 3.

## 9. Reproduction, scope and status

The independent-composition implementation [check_moller.py](../sims/check_moller.py) confirms the literal exceptions, 2043 strict internal finite S inequalities, and 20 exact geometric-event truncation enclosures. [MollerArithmetic118.lean](../sims/MollerArithmetic118.lean) is a Lean 4.36.0-rc2 supporting certificate: ten declarations were kernel checked, including floor/ceiling inequalities, induction bounds and exact finite differences; four are axiom-free and the others use only propext and Quot.sound. These checks are arithmetic components, not a formalization of the entire flag and entropy proof. The manuscript above supplies all analytic arguments, including the discrete midpoint dependency.

Source and literature scope: [source-and-scope.md](../resources/source-and-scope.md). This is an author-level complete proof, not an internally verified or externally published result. Two independent persistent reviewers should reconstruct the weighted flag identity, the geometric-event law (especially r=0), the midpoint inequality, both transfers, and the complete case cover. Separate priority clearance is pending.
