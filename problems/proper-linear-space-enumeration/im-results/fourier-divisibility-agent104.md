# Proper linear spaces: completing the Kwan–Sah–Sawhney Remark 10 asymptotic

Agent 104, 10 December 2026. **Complete author-level proof of the published proposed extension; source/priority classification and two independent mathematical reviews pending.** The source is Kwan, Sah and Sawhney, *Enumerating Matroids and Linear Spaces*, C. R. Math. 361 (2023), pp. 565–575, DOI [10.5802/crmath.423](https://doi.org/10.5802/crmath.423), discussion after Theorem 2 and Remark 10, p.575 ([full primary PDF](https://research-explorer.ista.ac.at/download/15173/15174/2023_ComptesRendusMath_Kwan.pdf)). The authors propose the proper-linear-space analogue of Theorem 2 and outline a graph-splitting route using dense degree-sequence enumeration and Keevash's design theory. We prove that missing counting step by elementary finite Fourier analysis, and provide the counted greedy-to-exact-decomposition argument explicitly. The source already sketches the route, so the scope/priority gate must distinguish this completed proof from an earlier implicit or explicit solution. Targeted searches on 10 December for the precise remark and proper-linear-space enumeration did not locate another completed argument. The indexed PDF pages were retrieved; direct page-image retrieval failed.

A labelled linear space is a collection of subsets of at least two points partitioning all unordered pairs; it is proper if all lines have at least three points. Let P_prop(n) count such spaces on [n], allowing the trivial one-line space (deleting it is negligible). Then
~~~
P_prop(n)=(c n+o(n))^(n²/6),
c=(1+sqrt(3))/2 * exp(sqrt(3)/2-3).                    (1)
~~~
In fact the lower logarithmic error is O(n^(2-eta)) for some absolute eta>0. The construction uses only sizes 3 and 4 when n=0,1 mod 3, and exactly one fixed 5-point line when n=2 mod 3. Thus there are no hidden congruence restrictions or singleton defects.

More generally, for activities lambda_3,lambda_4 in compact positive sets and 0<=lambda_5<=C (other activities one), write a>0 for the root lambda_3 a³+lambda_4 a^6/2=1, X=lambda_3 a³, Y=lambda_4 a^6/2, and g=-log a-2X/3-5Y/6. Let Z_prop(n;lambda) weight each proper space by the product of its line activities. Uniformly,
~~~
log Z_prop >= N[(log n)/3+g]-O(n^(2-eta)),             (2)
log Z_prop <= N[(log n)/3+g]
              + lambda_5 a^10 n^(5/3)/120+O(n^(8/5)), (3)
N=C(n,2).
~~~
For (2) when lambda_5 can vanish, use one fixed K8 rather than K5 in the exceptional congruence. Bound (3) uses the already independently reconstructed clique tile-entropy upper bound in the [Lee Q9.3 proof](../../lee-rank-three-matroid-second-order/im-results/clique-hazard-second-order-director.md), exact blob 0fddf547c8a2236c5fb0618d0acfbc89c3a0ec45. The unweighted (1) does not depend on that new proof: the upper bound follows directly from Kwan–Sah–Sawhney Theorem 2 since every proper space is an ordinary one. In particular (1) is independent of the still separate Lee Q9.3 novelty disposition.

## 1. Uniform modular law for a dense random graph

Let M be a fixed nonnegative integer, G0=K_n with at most M edges deleted (arbitrarily), and independently select each allowed edge into B with fixed probability beta in (0,1), uniformly bounded away from 0 and 1. The following law holds uniformly over all degree residues r_i and edge-count residue e in Z/6:
~~~
Pr(deg_B(i)=r_i mod 6 for all i, |B|=e mod 6)
 = 6^(-n)(1+O(exp(-c n))) if sum r_i=2e mod 6,
 = 0 otherwise.                                      (4)
~~~
The constant c>0 depends only on M and the compact beta range.

Proof. Put zeta=exp(2 pi i/6), rho=max_{b=1,...,5}|1-beta+beta zeta^b|<1. Character inversion on (Z/6)^(n+1) expresses the probability as
~~~
6^(-n-1) sum_{s in (Z/6)^n,t in Z/6}
  zeta^(-sum s_i r_i-t e)
  product_{ij in G0}(1-beta+beta zeta^(s_i+s_j+t)).
~~~
For a character choose a most frequent value u among the s_i; its multiplicity m is at least n/6. If 2u+t !=0, at least C(m,2)-M edge factors have modulus <=rho. The total absolute contribution of all such characters is at most 6^(n+1) rho^(C(ceil(n/6),2)-M)=exp(-Omega(n²)). If 2u+t=0 and h=n-m>=1, every majority-to-minority edge has nonzero coefficient, at least m h-M>=nh/6-M of them. The number of characters with chosen u and h is bounded by 6 C(n,h) 5^h, since t is then determined. Summing this bound times rho^(nh/6-M), over all h>=1, gives
~~~
6 rho^(-M) [(1+5 rho^(n/6))^n-1]=exp(-Omega(n)).
~~~
The only remaining six characters have all s_i=u and t=-2u. Their sum is 6 if sum r_i=2e mod6, zero otherwise. The incompatible case is also impossible by the handshaking identity. This proves (4), including the exact exponential relative error. No independence of the degrees is asserted.

**Conditioning preserves local typicality.** Let E be a compatible residue event in (4). Expose all edges incident to a specified set A of at most h vertices, h fixed. For any exposure, the residual random graph on n-|A| points is a Bernoulli graph with at most M missing allowed edges and shifted residue requirements. Requirements on A may already fail; in any case (4) bounds the conditional probability of E by 2*6^(-(n-|A|)) for large n. Dividing by Pr(E) shows that the probability under E of any event measurable in this exposure is at most 4*6^h times its unconditional probability.

For either B or its complement within G0, and a specified A of size a<=h, the common-neighbor count is a sum of independent Bernoulli indicators over vertices outside A (different target vertices use disjoint edge sets), except the at most O(M+h) missing or excluded vertices. Its expectation differs from n beta^a (or n(1-beta)^a) by O(M+h), and Chernoff gives failure exp(-Omega(n^(3/4))) for an absolute deviation n^(7/8). This event is measurable in the exposure just described. A union over all A of size at most h proves that conditioned on E both graphs are (O(n^-1/8),h)-typical with probability 1-o(1), in terms of their respective actual densities d=|G|/N; passing from beta to d changes error by O(n^-1/8) by the degree estimates. Here typical means every common neighborhood of a set A, |A|<=h, has size (1+-epsilon)n d^|A|. The empty set condition is exact.

Consequently, there are at least
~~~
exp(N H(beta)-O(n^(15/8)))
~~~
typical compatible graphs B, where H(beta)=-beta log beta-(1-beta)log(1-beta). Indeed their Bernoulli probabilities are at most exp(-N H(beta)+O(n^(15/8))) because |B|=beta N+O(n^(15/8)), and their total probability is 6^(-n)(1-o(1)). The constants are uniform on compact beta intervals and fixed h,M.

## 2. Simultaneous K3 and K4 divisibility for every n

Write N=C(n,2). If N=0 mod3 use no remainder. If N=1 mod3 (equivalently n=2 mod3) remove the edges of a single fixed K5, which has ten edges, or a fixed K8, which has 28. Let G0 be the remaining graph, so |G0|=0 mod3. Let d_i=deg_G0(i). Require the random graph B of density beta to satisfy
~~~
r_i=0 mod6 if d_i is even, r_i=3 mod6 if d_i is odd;
|B|=0 mod6.
~~~
There are an even number of odd d_i by handshaking, so sum r_i=0 mod6. By section 1 the event is compatible and yields exp(N H(beta)-O(n^(15/8))) typical graphs B. The degree residues of B are multiples of 3, so B is K4-divisible (edges multiple of 6, all degrees multiple of 3). The complement A=G0\B has even degrees and edge count divisible by 3, so it is K3-divisible. Both densities approach beta and 1-beta respectively.

This uses only one constant-size clique remainder in the exceptional class and none otherwise. The authors' suggested dense degree-sequence counting is unnecessary; the modular law directly handles the congruence and preserves every fixed-order typicality condition.

## 3. Counted dense-typical clique decomposition lemma

We require one established external theorem: Peter Keevash, *Counting designs*, JEMS 20 (2018), 903–927, [DOI 10.4171/JEMS/779](https://doi.org/10.4171/JEMS/779), [arXiv:1504.02909](https://arxiv.org/abs/1504.02909), Theorem 6.2 in the arXiv text (primary PDF p.21). For each fixed q>2 there are c0,a0>0 and positive integers h0,ell,n0 such that any K_q-divisible graph G on n>=n0 points with density d>n^-a0 and (epsilon,h0)-typicality, epsilon<c0 d^ell, has a K_q-decomposition. We use only this existence theorem, not an asserted external counting theorem for arbitrary dense hosts. The exact hypothesis is present in the retrieved indexed primary text; direct PDF screenshot retrieval failed.

Here is a self-contained counted reduction to that theorem for q=3,4 (in fact any fixed q). Fix h>=max(h0,q), and d0 in a compact subinterval of (0,1). Let G be K_q-divisible with density d0 and (C n^-1/8,h)-typicality. Put k=C(q,2), N=C(n,2), m=|G|/k. We prove for some fixed eta>0:
~~~
log #K_q-decompositions of G
 >= m[(q-2)log n+(k-1)log d0-log((q-2)!)-(k-1)]
       -O(n^(2-eta)).                                 (5)
~~~

### 3.1 Greedy deletion maintains typicality down to a small polynomial density

Delete a uniformly random K_q from the current graph at each step. Let d_i=d0-ik/N, and stop at deterministic T=max{i:d_i>=n^-kappa}; kappa>0 sufficiently small, specified below. Thus d_T=n^-kappa+O(n^-2). For each A with 1<=s=|A|<=h set Y_A(i)=|common neighborhood of A|, U_A(i)=Y_A(i)/d_i^s-n. Define a stopping failure at the first i with max_A |U_A(i)|>n^(15/16), or no available clique before T. Up to failure let epsilon_i=max_A |U_A(i)|/n.

By successive common-neighbor choices using h>=q, the number of q-cliques is
~~~
(1+O(epsilon_i)) n^q d_i^k/q!,
~~~
and the number through any available edge is
~~~
(1+O(epsilon_i)) n^(q-2) d_i^(k-1)/(q-2)!.
~~~
These products are exact ordered-extension counts up to relative errors because a common neighbor is automatically distinct from all already selected vertices. Hence an edge is deleted with conditional probability (1+O(epsilon_i+1/n)) t_i, t_i=k/(N d_i). For two specified edges sharing an endpoint, the joint deletion probability is at most O(n^-3 d_i^-k), since at most O(n^(q-3)) q-cliques contain both (this includes q=3).

A common neighbor v of A is lost if at least one of its s edges to A is removed. Union bound and the first Bonferroni lower bound, then summing over v, give
~~~
E[Delta Y_A | history] =
 -s t_i Y_A + O((epsilon_i+1/n)t_i Y_A+n^-2 d_i^-k).
~~~
The deterministic ratio d_{i+1}/d_i=1-t_i and expansion (1-t_i)^(-s)(1-s t_i)=1+O(t_i²) imply
~~~
|E[Delta U_A | history]|
 <= C_1 t_i(max_B |U_B|+1)+C_2 n^-2 d_i^(-k-h)+C_2 n t_i².   (6)
~~~
This applies to the increment crossing a possible failure as well, using only the good state before it.

Only vertices of the deleted clique can be lost from Y_A, so |Delta Y_A|<=q. Its conditional expected absolute value is <=C n t_i. After subtracting conditional drift, each U_A martingale increment has magnitude <=C d_i^-h and conditional variance <=C n t_i d_i^-2h. Stop the increments after failure. The total conditional variance up to T is at most C n^(1+kappa(2h+1)), and the maximum increment is at most C n^(kappa h). For clarity the bounded-difference variance tail used here follows from e^x<=1+x+x² for |x|<=1: if centered increments are bounded by B and conditional variance sum by V, the process exp(t M_i-t² sum conditional variances) is a supermartingale for 0<t<=1/B. Stopping at the first crossing of x gives Pr(max M_i>=x)<=exp(-tx+t² V), and similarly for -M. Choose t=min(x/(2V),1/(2B)). With x=n^(4/5), the union bound over O(n^h) choices of A gives, for small fixed kappa, simultaneous |M_A(i)|<=n^(4/5) for every i with probability 1-exp(-Omega(n^1/2)).

We specify kappa sufficiently small that
~~~
kappa<a0, kappa ell<1/32, kappa(2h+1)<1/16,
kappa(k+h)<1/16, C_1 kappa<1/64, kappa<1/32.
~~~
All constants in (6) depend only on q,h; no circular kappa dependence. Indeed sum_{i<T} t_i<=log(d0/d_T)<=kappa log n+O(1). Summing the last terms of (6) gives O(n^(kappa(k+h))+n^(-1+2kappa)+log n), using at most O(n²) steps and d_i>=n^-kappa. Initial max |U_A|=O(n^(7/8)). On the martingale-good event, write E_i=max_A|U_A(i)| at each time up to failure (including the crossing). The integrated drift and noise bounds give
~~~
E_i <= O(n^(7/8)) + C_1 sum_{j<i} t_j E_j.
~~~
Discrete Gronwall follows by induction from the product prod(1+C_1 t_j); it bounds E_i by O(n^(7/8+C_1 kappa))=o(n^(15/16)). Hence no failure crossing occurs. No-clique failure is impossible at a good state by the positive clique count. This proves typicality throughout the deterministic interval with relative error <=n^-1/16, with the indicated high probability.

The final graph is still K_q-divisible, since each deleted clique subtracts k edges and q-1 incident edges at each of its points. Its density >=n^-kappa>n^-a0 and error n^-1/16<c0 d_T^ell for sufficiently large n. Thus Keevash's theorem gives an exact clique decomposition for every good trajectory.

### 3.2 Counting good trajectories and their completions

All good ordered trajectories of length T have individual probabilities at most the reciprocal of
~~~
product_{i=0}^{T-1} [(1-O(n^-1/16)) n^q d_i^k/q!].
~~~
Their total probability is 1-o(1), so their number is at least this product times 1-o(1). Choose one exact completion per good trajectory; each full decomposition supports at most m! ordered trajectories (even the sharper m!/(m-T)! is unnecessary). The missing m-T terms of the formal full product have total absolute log O(n^(2-kappa) log n): there are O(n^(2-kappa)) terms, and all d_i for i<m are at least k/N. Thus the log count is at least
~~~
m(q log n-log q!)+k sum_{i=0}^{m-1} log[d_i]-log(m!)
   -O(n^(2-kappa)log n+n^(2-1/16)).
~~~
The sum is exactly m log(k/N)+log(m!), since d_i=k(m-i)/N. Stirling yields
~~~
m[q log n-log q!+log(k/N)+(k-1)log d0-(k-1)]
  -O(n^(2-kappa)log n+n^(2-1/16)+log n).
~~~
Finally q log n-log q!+log(k/N)=(q-2)log n-log((q-2)!)+O(1/n). Taking eta=kappa/2 (or smaller to absorb initial density errors) proves (5). The count and constants are uniform on compact d0 intervals.

## 4. Multiply the counts: sharp leading constant, exact completion

Use section 2 with beta=Y, 1-beta=X, where X+Y=1, X,Y fixed in (0,1). Choose h large enough for both instances of section 3. For each of the exp(N H(Y)-O(n^(15/8))) typical splits (A,B), apply (5) with q=3 on A and q=4 on B. Their decompositions, together with the fixed remainder, uniquely determine a proper linear space; conversely from the resulting proper space recover the split by line sizes, so there is no multiplicity across splits. The edge densities differ from X,Y by O(n^-1/8). Replacing them by X,Y in the product cost at most O(n^(15/8)log n), absorbed by reducing eta. Hence
~~~
log #constructed spaces
 >= N H(Y)
  + NX/3 [log n+2log X-2]
  + NY/6 [2log n+5log Y-log 2-5]
  -O(n^(2-eta))
 = N[(log n)/3 - (X/3)log X-(Y/6)log(2Y)-2X/3-5Y/6]
  -O(n^(2-eta)).
~~~
For unweighted counting choose X=sqrt(3)-1, Y=2-sqrt(3), a=X^(1/3), so X=a³,Y=a^6/2. Then the bracket is (log n)/3-log a-2X/3-5Y/6=(log n+log c)/3, with c as in (1). The Kwan–Sah–Sawhney Theorem 2 upper bound for all linear spaces now yields (1) (replacing N/3 by n²/6 changes log by O(n log n)). Since each constructed space has Theta(n²) lines, it is nontrivial. There are exactly zero 2-point lines. The construction uses no 5-point line except for the single fixed K5 when N=1 mod3.

For compact positive lambda_3,lambda_4 choose a, X,Y as in the statement, use a K8 remainder if needed, and multiply by the weight lambda_3^(|A|/3) lambda_4^(|B|/6). The main bracket becomes
~~~
(log n)/3 - (X/3)log(X/lambda_3)
          - (Y/6)log(2Y/lambda_4)-2X/3-5Y/6
 = (log n)/3+g,
~~~
since X/lambda_3=a³ and 2Y/lambda_4=a^6. All density parameters stay in a compact interval and the remainder activity is one. This proves (2) uniformly even at lambda_5=0. When lambda_5>0 fixed the K5 remainder is also available.

## 5. Sharp second-scale upper bound for the proper model

For this strengthening only use the exact previously reconstructed [clique tile entropy upper bound](../../lee-rank-three-matroid-second-order/im-results/review-a-agent104.md), with 2-tiles absent. Given all lines >=6, let R be the residual pair set of size W. For a profile m_j, j=3,4,5, write k_j=C(j,2), D_j=C(n-2,j-2), y_j=k_j m_j/W, sum y_j=1. The bound is
~~~
log weighted profile count
 <= W sum_j (y_j/k_j)[log(lambda_j D_j/y_j)-(k_j-1)]
      + sum_j m_j e_j+O(log n),
e_3=O(n^-1/2), e_4=O(n^-2/5), e_5=O(n^-1/9).
~~~
It is valid for any residual R: uniform order, pair root, and compatible clique choice bounds depend only on true tile intersections. When lambda_5=0 omit type 5 entirely. Set p>0 by sum_j lambda_j D_j p^k_j=1, x_j=lambda_j D_j p^k_j, F=-log p-sum_j (k_j-1)x_j/k_j. The pressure minus the bracket is exactly sum_j d(y_j,x_j)/k_j; no singleton term is needed. The elementary inequality sup_{z>=0} [ez-d(z,x)]=x(e^e-1) bounds the error per pair by O(n^-2/5), since x_5=O(n^-1/3). Summing polynomially many profiles, then all possible >=6 lines, has only O(n) additional log cost: relax the large line collection to all subsets and bound the log product by sum_{j>=6} C(n,j)(C n^-1/3)^k_j=O(n), using the ratio O(n^-1) from j=6 onwards. Thus log Z_prop<=NF+O(n^(8/5)).

With p0=a n^-1/3 and z=lambda_5 a^10 n^-1/3/6, write p=p0(1+delta), delta=O(n^-1/3). Then (3X+6Y)delta=-z+O(n^-2/3). The expansion of F gives
~~~
F=(log n)/3+g-(1+2X+5Y)delta-9z/10+O(n^-2/3)
 =(log n)/3+g+z/10+O(n^-2/3),
~~~
using X+Y=1. Multiply by N to get (3). All errors are uniform in the stated activity ranges, including lambda_5=0 by omission.

The major-type LDP for proper linear spaces follows from (2)–(3) by the same elementary convex dual/tilting argument as the weighted Lee companion: at speed N, pair mass (3L_3/N,6L_4/N) has rate d(z_3,X)/3+d(z_4,Y)/6 on the simplex, infinity elsewhere. The pressure limit and its convex dual are differentiable for all positive tilts, and interior simplex points arise by choosing tilt multipliers z_3/X,z_4/Y; boundary follows by continuity. In particular the optimal fractions are typical even under the exact no-two-line constraint.

## Scope and next frontier

Equation (1) completely establishes the unweighted extension explicitly proposed in the 2023 Remark 10, with all n and no 2-lines. The proof uses a standard external existence theorem and supplies the graph-partition count and greedy-to-exact count, not just an appeal to the authors' sketch. It is not a new verification of Lee Q9.3 or a claim that the original authors did not know the argument. Source/priority reviewers should determine whether the published remark is itself an implicit resolution or qualifies as a distinct uncompleted problem. The stronger second-scale *lower* bound at lambda_2=0 is not proved: the exact-completion density here is n^-kappa with kappa very small, and its counting loss can exceed n^(5/3). Bound (3) supplies the sharp predicted upper coefficient only. No full Lean formalization is claimed.
