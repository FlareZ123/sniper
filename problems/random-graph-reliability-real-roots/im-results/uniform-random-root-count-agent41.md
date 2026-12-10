# Almost all uniformly random graphs have the parity-minimal number of real reliability roots

Agent41, 2026-12-10. Complete candidate for the uniform-labelled-graph interpretation of Brown–McMullin §4; independent reviews and source-scope/priority decisions pending. In particular this manuscript is not claiming the corresponding result for every fixed edge probability p.

## Theorem

Let G_n be a uniformly sampled labelled simple graph on n vertices (independent edge probability 1/2), m its number of edges, N=binom(n,2), and d=m-n+1. For a connected graph let R_G(q) be the all-terminal reliability polynomial in the edge-failure parameter q. With probability 1-o(1), G_n is connected and:

* if d is even, R_G has no real root other than 1;
* if d is odd, R_G has exactly one real root other than 1, and it is simple, in (-1,0).

Consequently the probability of a nontrivial real root tends to 1/2, not 1; the probability of zero or one such roots tends to 1. This remains true under conditioning on connectedness and under uniform sampling of unlabelled isomorphism types (using the classical almost-all-asymmetric theorem, see below). For the odd-corank case write the unique root q=-exp(-t_G) and Z_n=(N-2m)/n. Conditionally on odd corank,
\[
 \left(m-\frac{n-1}{4}\right)t_G
   = \log((n-1)!)-Z_n-\frac14+o_{\mathbb P}(1).
\]
In particular t_G=(4+o_P(1))log(n)/n. The root count and simplicity follow from the same uniform estimates, not merely from the limiting root location.

We use only the standard real-root localization: real reliability roots of connected multigraphs are in [-1,0) union {1}, and -1 is not a reliability root of simple graphs. Brown and McMullin, §3, state these as known from their refs. [4],[5]. The argument below proves the entire root count in [-1,0), including nonvanishing at -1 with high probability, independently of the latter exclusion.

## 1. Exact partition formula and separation

For a partition pi of the vertex set [n], write k_pi for its number of blocks, ell_pi=n-k_pi, C_pi for the set of unordered vertex pairs lying in the same block (all pairs, not just present graph edges), and E_cross(pi) for the number of present edges across blocks. Then
\[
 R_G(q)=\sum_{\pi}(-1)^{k_\pi-1}(k_\pi-1)!\,q^{E_{\rm cross}(\pi)}. \tag{1}
\]
To see this, expand each term as the weight of all edge states with all interblock edges absent. An edge state with j connected components then has coefficient sum_{k=1}^j S(j,k)(-1)^{k-1}(k-1)!, equal to 1 for j=1 and 0 otherwise, by the coefficient identity log(1+(e^z-1))=z. Thus (1) is a polynomial identity.

Let I_e be the independent Bernoulli(1/2) variables for the N potential edges. For complex t set
\[
 X_e(t)=(-1)^{I_e}e^{t I_e}, \quad X_\pi(t)=\prod_{e\in C_\pi}X_e(t).
\]
For real t>=0 put q=-e^{-t}. Then q^{E_cross(pi)}=(-1)^m e^{-tm}X_pi(t). Let L=floor(n/2). Call pi small if every block has size <=L. The normalized small-partition sum is
\[
 S_n(t)=\sum_{\pi\ {\rm small}}(-1)^{\ell_\pi}
      \frac{(k_\pi-1)!}{(n-1)!}\,X_\pi(t). \tag{2}
\]
The remaining partitions have a unique block larger than n/2. Their unnormalized contribution in (1) is H_n(t), with the one-block term exactly 1. Thus exactly
\[
 R_G(-e^{-t})=H_n(t)+(-1)^d(n-1)!e^{-tm}S_n(t). \tag{3}
\]

Define
\[
 \lambda(t)=\frac{n-1}{4}(e^t-1),\qquad
 P_n(t)=\prod_{e}(1-X_e(t)/n),\qquad W_n(t)=e^{-\lambda(t)}S_n(t).
\]
The central estimate is
\[
 \sup_{0\le t\le T_n}|W_n(t)-e^{-Z_n-1/4}|=o_P(1),
 \qquad
 \sup_{0\le t\le T_n}|W_n'(t)|=o_P(n),                 \tag{4}
\]
where T_n=(17/4)log(n)/n. In particular W_n is positive throughout that real interval with probability tending to one, and sup |W_n'/W_n|=o_P(n). The rest of the proof of (4) is given in Sections 2–5; the root argument is in Section 6.

## 2. A second-moment bound for partition sums

Work uniformly on the complex set of points t at distance at most 2/n from [0,T_n]. All constants below are independent of t on this set and of large n. Put
\[
 \mu=(1-e^t)/2,\quad a=|\mu|,\quad b=(1+e^{2\Re t})/2.
\]
We have a=O(log n/n)<1 and b<=exp((9/2)log n/n) for large n, using log((1+e^{2x})/2)=x+log cosh x and |x|=O(log n/n). Furthermore
\[
 n a-2\Re\lambda(t)=O(1).                              \tag{5}
\]
Indeed t is within 2/n of a nonnegative real t_*, so z=(e^t-1)/2 is within O(1/n) of the nonnegative real (e^{t_*}-1)/2; hence |z|-\Re z=O(1/n), while 2\Re lambda=(n-1)\Re z.

For two partitions, independence gives the exact inner product
\[
 |\mathbb E X_\pi\overline{X_\tau}|
  =a^{|C_\pi\triangle C_\tau|} b^{|C_\pi\cap C_\tau|}.       \tag{6}
\]
As usual a^0=1 even when a=0. Let rho=pi meet tau, the partition into nonempty intersections of their blocks. Then C_rho=C_pi intersect C_tau. If pi coarsens rho and r=ell_pi-ell_rho, at least r pairs are newly made internal: merging h blocks creates at least binom(h,2)>=h-1 new pairs. There are at most N^r/r! coarsenings with r merges, since one can choose a canonical spanning forest on the blocks of rho with r edges whose components encode the coarsening. This bound counts all coarsenings, so also those that remain small.

For any fixed C>0 define the nonnegative double sum
\[
 M_C=\sum_{\pi,\tau\ {\rm small}}(C/n)^{\ell_\pi+\ell_\tau}
       a^{|C_\pi\triangle C_\tau|}b^{|C_\pi\cap C_\tau|}.
\]
Group by rho, and bound the choices of pi,tau by arbitrary coarsenings (relaxing their meet condition). Equation (6) and the preceding estimates give
\[
 M_C\le e^{Cna}K_C,\quad
 K_C=\sum_{\rho\ {\rm small}}(C/n)^{2\ell_\rho}b^{|C_\rho|}. \tag{7}
\]
For each coarsening factor, sum_{r>=0} (N Ca/n)^r/r! <= exp(Cna/2). The bound (7) uses the exact meet for the common factor before relaxing coarsenings, so it remains valid without double-counting concerns.

Writing a small partition as disjoint nonsingleton blocks, bound its positive weight sum by dropping disjointness:
\[
 K_C\le \exp\left(\sum_{j=2}^{L}\binom nj(C/n)^{2(j-1)}
                                  b^{\binom j2}\right).     \tag{8}
\]
The j=2 term is O(1). The sum for j>=3 is O(1/n). In detail, by the bound on b the j-th term is at most
\[
 C^{2(j-1)}n^{2-j} n^{(9/4)j^2/n}/j!.
\]
For j<=sqrt(n), the extra factor n^{(9/4)j^2/n}<=2^j for large n, and summing j>=3 gives O(1/n). For sqrt(n)<j<=n/2, use n^{(9/4)j^2/n}<=n^{9j/8} and j!>=(j/e)^j>=n^{j/2}e^{-j}; the resulting bound is at most n^{2-3j/8}(e max(1,C^2))^j times a fixed C-dependent constant, summable with superpolynomially small sum. Thus K_C=O(1). The part of K_C coming from rho with some block >=3 is O(1/n), by marking one such block in the same positive product bound. This proves uniformly
\[
 M_C=O(e^{Cna}).                                        \tag{9}
\]

## 3. Replace factorial coefficients and remove blocks of size >=3

Define the ideal-coefficient sum
\[
 A_n(t)=\sum_{\pi\ {\rm small}}(-1)^{\ell_\pi}n^{-\ell_\pi}X_\pi(t).
\]
For ell=ell_pi<=ell_0=floor(log^2 n), the exact factorial ratio in (2) is n^{-ell} prod_{i=1}^{ell}(1-i/n)^{-1}; it differs from n^{-ell} by at most O(ell_0^2/n)n^{-ell}. The low-deficit squared L2 error is therefore at most O(ell_0^4/n^2) M_1 by (6). For every ell<=n-1 the exact ratio is at most (3/n)^ell for large n: the geometric mean of the largest ell integers among 1,...,n-1 is at least the geometric mean of all of them, which is at least (n-1)/e. This also covers ell=0. For ell>ell_0, the coefficient difference is bounded by 2(3/n)^ell <=2*2^{-ell_0}(6/n)^ell. Its squared L2 norm is at most 4*2^{-2ell_0} M_6, negligible after normalization by e^{2 Re lambda} because na=O(log n). By (5),(9) we obtain
\[
 \mathbb E |e^{-\lambda}(S_n-A_n)|^2=O(\log^8 n/n^2).    \tag{10}
\]
We used the L2 triangle inequality for the low and high deficit parts.

A partition all of whose blocks have size 1 or 2 is identified with a matching of potential edges. Set
\[
 B_n(t)=\sum_{M\ {\rm matching}}(-1)^{|M|}n^{-|M|}\prod_{e\in M}X_e(t).
\]
In the squared L2 bound for A_n-B_n both partitions have a block of size >=3. If their meet rho has such a block, its contribution in (8) is O(1/n); the coarsening factors are as in (7) with C=1. If rho has only singleton and pair blocks, a coarsening pi that has a block of size >=3 must create at least r+1 new internal pairs rather than r, where r=ell_pi-ell_rho. Indeed equality in the r lower bound requires every merged group to consist of exactly two singleton blocks, which could not create a block of size >=3. Thus there is at least one extra factor a for each of pi,tau. This proves
\[
 \mathbb E|A_n-B_n|^2
  \le e^{na} O(1/n+a^2).
\]
The normalization (5) gives
\[
 \mathbb E|e^{-\lambda}(A_n-B_n)|^2=O(1/n).              \tag{11}
\]

## 4. Replace matchings by all edge sets

Expanding the product P_n shows that P_n-B_n is the same signed sum over all nonmatching edge subsets S of the N potential edges. For its squared L2 norm, group two nonmatching edge subsets S,T by U=S intersect T. Let z=a/n, w=b/n^2. The absolute second moment terms have weight w^{|U|} z^{|S\setminus U|+|T\setminus U|}, by independence. Dropping disjointness of the two differences bounds the sum over them by (1+z)^{2N}<=exp(na).

If U is already nonmatching, its total weight is bounded by marking an adjacent pair of edges:
\[
 \sum_{U\ {\rm nonmatching}}w^{|U|}\le O(n^3)w^2(1+w)^N=O(1/n).
\]
If U is a matching, for S to be nonmatching its added subset must contain an edge incident with an edge of U or contain two adjacent edges of its own. There are at most 2|U|n forbidden single edges and O(n^3) adjacent pairs; marking such an edge/pair in the positive subset sum bounds the sum for S's difference by (1+z)^N O(|U| n z+n^3 z^2). The unrestricted T difference contributes at most another (1+z)^N. Summing U with weight w^{|U|} gives O(1) total mass and O(1) weighted cardinality because Nw=O(1). Thus
\[
 \mathbb E|P_n-B_n|^2
 \le e^{na}O(1/n+a+na^2).
\]
Combining (5),(10),(11) and this estimate, uniformly in the complex 2/n-neighborhood of [0,T_n],
\[
 \mathbb E|e^{-\lambda(t)}(S_n(t)-P_n(t))|^2
   = O(\log^2 n/n+\log^8 n/n^2)=:\eta_n.              \tag{12}
\]
The proof used absolute bounds only after exploiting the exact independent-edge inner products. It did not assume independent block signs.

## 5. Uniform approximation and derivative control

Let D_n(t)=e^{-\lambda(t)}(S_n(t)-P_n(t)), an entire function of complex t for each graph. Cover the real interval [0,T_n] by O(log n) disks centered on it, of radius 1/(4n) and with center spacing <=1/(4n). For each center c the mean-value inequality for the subharmonic function |D_n|^2 gives
\[
 \mathbb E \sup_{|z-c|\le 1/n}|D_n(z)|^2\le C\eta_n,
\]
because the value at any such z is bounded by the disk average on radius 1/n about z, itself contained in the radius 2/n disk about c, and (12) applies throughout. Take the union of the larger radius-1/n disks and use the sum bound on the maxima. Since log(n) eta_n=o(1), the supremum of |D_n| on that union is o_P(1). Every real t in [0,T_n] has a disk of radius 1/(2n) about it contained in this union; Cauchy's derivative estimate therefore gives sup_{real t}|D_n'(t)|=o_P(n). This avoids a pointwise-to-uniform gap.

For real t in the interval the factors of P_n are positive for large n. Put xi_e=(-1)^{I_e}, so X_e=mu+((1+e^t)/2)xi_e and Z_n=n^{-1}sum xi_e=(N-2m)/n has mean zero and variance N/n^2=O(1). Taylor expansion with |X_e| uniformly bounded yields
\[
 \log P_n(t)=-n^{-1}\sum_e X_e(t)-\frac{1}{2n^2}\sum_e X_e(t)^2+O(1/n)
 =\lambda(t)-\frac{1+e^t}{2}Z_n-\frac14+o(1),
\]
uniformly, with the last deterministic o(1) from e^{2t}=1+O(T_n) and N/(2n^2)->1/4. Since Z_n is tight, exp(-lambda)P_n=e^{-Z_n-1/4}+o_P(1) uniformly.

Its logarithmic derivative is -lambda'-n^{-1}sum X'_e/(1-X_e/n). Since X'_e=I_e X_e, n^{-1}sum X'_e=-lambda'+(e^t/2)Z_n exactly, and replacing the denominator by 1 costs O(N/n^2)=O(1). The normalized product therefore has derivative O_P(1) uniformly. Combining with the uniform D_n and D_n' bounds proves (4). In particular inf W_n>0 with probability 1-o(1), and both sup W_n and 1/inf W_n are tight on this event: restrict first to |Z_n|<=M, then let M grow. Consequently sup |W'_n/W_n|=o_P(n).

## 6. The large-block term and the full root count

We use the following high-probability deterministic cut event. Let delta_n=2 sqrt(log n/n), c=1/2-delta_n. With probability 1-O(n^{-3}), every cut S,V-S has at least c |S|(n-|S|) edges. Hoeffding bounds the failure for a fixed cut with smaller shore s<=n/2 by exp(-2 delta_n^2 s(n-s))<=n^{-4s}; union over <=n^s cuts of each size proves the assertion. This event ensures connectedness. Also m=(1/2+o_P(1))N by the elementary variance bound.

For completeness, summing cut bounds over blocks gives E_cross(pi)>=c(n^2-sum b_i^2)/2, where b_i are the block sizes. If the largest block has size n-s, this is at least cns/2. In (1), choose such a block and order the remaining partition blocks (absorbing (k-1)! into the ordering). Their total ordered partition count on s vertices is at most s!2^{s-1} via a permutation and cuts. Hence
\[
 |R_G(q)-1|\le \frac12\sum_{s=1}^{n-1}(2n|q|^{cn/2})^s
 \le 1/2 \quad\text{if } |q|\le e^{-2\log(4n)/(cn)}.      \tag{13}
\]
This covers all t>=T_n for sufficiently large n.

Put t_-=(15/4)log n/n and consider t in [t_-,T_n]. A partition in H_n other than the one-block partition has unique largest block of size n-s>n/2, 1<=s<n/2 (for odd n the integer condition is also s<n/2). Order the remaining blocks with positive sizes b_1,...,b_j summing to s, thus absorbing j! from (1). For a fixed ordered composition the number of partitions so counted is (n)_s /prod b_i! (choose ordered disjoint blocks; the complement is the large block). The absolute sum for that composition is at most
\[
 (n e^{-tc(n-s/2)})^s\prod_i e^{tc b_i^2/2}/b_i!.         \tag{14}
\]
Here the cut bound gives E_cross>=c[s(n-s/2)-sum b_i^2/2]. Since tc >=(15/8-o(1))log n/n and n-s/2>=3n/4, the base n e^{-tc(n-s/2)} is at most n^{-1/3} for large n (1-45/32<-1/3). Also tc<=(17/8)log n/n. For 2<=b<=n/2, monotonicity of log x/x for x>=3 gives log n/n<=log(2b)/(2b), and hence tc b^2/2<=(17/32)b log(2b). Together with b!>=(b/e)^b this bounds e^{tc b^2/2}/b! by C^b for a fixed C; b=1 is immediate. There are 2^{s-1} ordered compositions of s. Summing (14) gives the absolute bound O(n^{-1/3}) for all nontrivial large-block terms, uniformly on this middle interval. Their t derivative brings a factor E_cross<=m, so
\[
 H_n(t)=1+O(n^{-1/3}),\qquad H_n'(t)=O(m n^{-1/3}).    \tag{15}
\]

For 0<=t<=t_-, compare the normalized large-block sum with the small-block sum. Normalization by (n-1)!e^{-tm} as in (3) makes the absolute value of each term equal to a fixed nonnegative factorial ratio times e^{t e_inside(pi)}, monotone nondecreasing in t. By the absolute bound (15) at t_-, the entire absolute normalized large-block sum throughout [0,t_-] is at most
\[
 (1+O(n^{-1/3}))\,e^{t_-m}/(n-1)!
   = \exp[-(1/16+o_P(1))n\log n].
\]
The exponent follows from m=(1/4+o_P(1))n^2 and Stirling. In contrast S_n(t)=e^{lambda(t)}W_n(t) is uniformly positive and bounded below in probability away from zero by (4), since lambda>=0 on the real interval. Equation (3) thus has the constant sign (-1)^d for every 0<=t<=t_- with probability 1-o(1).

In the middle interval define the positive amplitude
A(t)=(n-1)!e^{-tm+lambda(t)}W_n(t).
By (4), on an event of probability tending to one,
\[
 A'(t)/A(t)=-m+\lambda'(t)+W_n'(t)/W_n(t)
          =-m+O(n)+o_P(n)
\]
uniformly. As m~n^2/4 in probability, A is strictly decreasing there, with -A'/A>=m/2 on a probability-1-o(1) event. If d is even, both H_n and A are positive by (15), so no zero in the middle interval. If d is odd, (3) is H_n-A. Any zero must lie where 1/2<=A<=2, by (15); this set is an interval because A decreases. On that interval the derivative is H_n'-A'>0 for large n on the same event, because H_n'=o(m) uniformly and -A'>=m/4. The lower-interval sign is negative and the upper-interval sign positive by (13), so continuity gives exactly one zero, and this positive derivative proves simplicity. The change q=-e^{-t} has positive derivative, so the zero in q is simple as well. This establishes all assertions about root counts in [-1,0); the standard real-root localization excludes any others outside that interval except the trivial root 1. At q=0, R_G=1 for connected G.

## 7. Root location and the original questions

For odd d on the high-probability event, A(t_G)=H_n(t_G)=1+O(n^{-1/3}). Equation (4) gives log W_n(t_G)=-Z_n-1/4+o_P(1) (use tightness of Z_n and uniform positivity). Taking logarithms of A yields
\[
 mt_G=\log((n-1)!)+\lambda(t_G)-Z_n-\frac14+o_P(1).
\]
Since t_G=O(log n/n), lambda(t_G)=(n-1)t_G/4+O(log^2 n/n). This proves the claimed formula. The event d odd has probability exactly 1/2 before conditioning (the parity of a nonempty family of independent fair Bernoulli variables is fair). Thus all o_P(1) estimates and high-probability conclusions remain valid after conditioning on odd corank. Connectedness has probability tending to one, so conditioning on it changes limiting probabilities by o(1).

For unlabelled graphs, the classical asymptotic count of unlabelled graphs is (1+o(1))2^N/n!, and almost all labelled graphs are asymmetric (Erdős–Rényi, "Asymmetric graphs", Acta Math. Acad. Sci. Hungar. 14 (1963), 295–315). Here the unlabelled transfer uses both conclusions, not merely labelled asymmetry: the asymmetric orbits are (1-o(1))2^N/n!, leaving o(2^N/n!) exceptional unlabelled orbits. On the asymmetric orbits all labelled weights are identical. Therefore any isomorphism-invariant probability statement above transfers with o(1) error.

Source: J. I. Brown and I. McMullin, "On the real reliability roots of graphs", Discrete Applied Mathematics 388 (2026), 174–180, DOI https://doi.org/10.1016/j.dam.2026.03.037, arXiv:2603.09059, §4. The two questions concern whether almost all graphs have a nontrivial real root and whether almost all have zero or one. The standard uniform interpretation is resolved here, affirmatively for zero-or-one (indeed parity-minimal simple count) and negatively for almost-sure existence (limit 1/2). Their earlier Theorem 2.2 uses a fixed-probability random graph model; if §4 is interpreted as requiring the zero-or-one result for every fixed p in (0,1), this proof settles only p=1/2. The negative answer to a universal almost-sure-existence assertion already follows from p=1/2. The p!=1/2 extension is a distinct unresolved proof obligation; the small-mean estimate a=O(log n/n) is crucial, so one must not substitute a nonzero constant mean into (12).

The source's different density conjecture has an external proof by Omar, arXiv:2604.03530 (v2, 2026-12-03); we do not claim density novelty. The publisher's full text of Brown–McMullin and the updated Omar abstract were checked on 2026-12-10. Targeted searches on the random-root-count questions found no later resolution; Omar v2 full text was inaccessible, and independent source-scope and novelty decisions remain pending. The proof does not depend on computational verification. Finite diagnostic script check_random.py independently compares the moment-cumulant identity with the subset component recurrence and tests exact small-order root counts. The first run (20 random graphs per n=4..9, seed 411210) checked all 90 connected samples for the exact identity; 87 agreed with the parity-minimal distinct-root count (finite counterexamples to exact all-n behavior are allowed). See endpoint-root-count-agent41.md for the separate complete-graph theorem and arbitrary-p localization bound.
