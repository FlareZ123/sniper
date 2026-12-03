# Half-exponential additive gap via triangular elementary substitutions

Agent28, 2026-12-03, issue #2280. This materially strengthens the previous cube-root-exponent bounds. It uses the exact near-perfect reduction of [Agent19](dyadic-additive-gap-agent19.md) (blob `a6a3d33c06c9f701bd3b63be84a204c3b22427f5`) and the numerical-semigroup characterization in [stabilizer-gap-agent28.md](stabilizer-gap-agent28.md) (blob `4961e923ee506c9add9f9e9108efd516ed4b6c48`). The new argument replaces all congruence-rounding costs by a positive decomposition into triangular elementary substitutions. It is analytic and does not rely on the finite census or the small-increment automaton. Independent review and external priority remain open.

**Theorem.** For every integer k>=3 for which a partition of finite convexity index k exists, its minimum total satisfies

$$
N_k\ge 2^k+\left\lfloor\frac{\sqrt{1+2^k/6}-1}{2}\right\rfloor.
$$

Equivalently every such partition has H=N+1-2^k satisfying 2^k<24H(H+1). In particular

$$
\liminf_{k\to\infty}\frac{N_k-2^k}{2^{k/2}}\ge\frac1{\sqrt{24}}=0.204124145\ldots .
$$

This changes the unconditional additive exponent from 1/3 to 1/2, without a polynomial loss. It does not settle exact N_k or establish a multiplicative gap over 2^k.

## 1. Setup and the two near-perfect cases

We recall the precise inputs, to make the new proof's scope explicit. For an index-k partition, k>=3, bounded submultiset sums are distinct, since a collision would give two opposite feasible integer directions averaging to the center. Caratheodory on the supported weight hyperplane requires at least k sizes. Hence N+1>=2^k; if 0<=H=N+1-2^k<2^(k-1), the support has exactly k sizes, all multiplicities one. H=0 gives ordinary binary weights, a vertex by successive parity and mean-one. Thus H>=1. If H>=2^(k-1), the theorem is already immediate.

Set K=ceil(log2(6(H+1))), P=2^K. The pinned near-perfect prefix lemma proves that for a sorted prefix of i>K sizes with at most H holes, the largest exceeds one third of the prefix total, and then the reflection-hole argument forces that weight >=2^(i-1). Downward induction yields nonnegative append increments and nondecreasing prefix hole counts from K onward. If h0 is the prefix hole count at K, the double subset sums of that prefix contain every integer in [h0,H]. Since appended weights are >=P>H, their small double-sum set is unchanged. Therefore after the first positive increment the increments e_i obey e_i>=sum_(l<i)e_l; cumulative positive excess at least doubles at each step. With r positive increments, X=2^r, and E=sum e_i, one has

$$
X\le \max(1,2H),\qquad e_i/2^i\le 2E/X\quad(r\ge1).
$$

If k<=K or there is no nonempty zero block after K, then 2^k<=P max(1,2H)<24H(H+1), proving the claim in this case.

Otherwise the first zero increment establishes complete core residues modulo P, and the cyclotomic factor argument gives exactly one weight of each valuation 0,...,K-1. Let a be one plus the highest anomalous valuation, P0=2^a, and move all pure powers above a-1 into the zero block. The core is nonpure, since a pure core would make every later weight exceed its preceding total and hence force vertexhood. Also r>=1; without a positive tail, distinct valuations alone force vertexhood. The shortened form is

```
c_i=2^i a_i, a_i positive odd, 0<=i<a,
P0,2P0,...,T/2,
T+e_0,2T+e_1,...,2^(r-1)T+e_(r-1).
```

Here T is a dyadic scale >=2P, N=XT+H-1, 2^k=XT, and

$$
S=\sum_{i<a}c_i=P0+h0-1,\qquad P0\le h0,\qquad h0+E=H.
$$

The first positive excess g=e_0 is a positive stabilizer of the subset-sum module

$$
B=C+P0\mathbb Z_{\ge0},\qquad
C=\left\{\sum_{i<a}\epsilon_i c_i:\epsilon_i\in\{0,1\}\right\},
\qquad G=\{g\ge0:g+B\subseteq B\}.
$$

This is the exact stabilizer theorem of the pinned Agent28 proof: a doubling excess g_i=e_i-sum_(l<i)e_l is allowed precisely when h0-g_i-1 is absent from the double sumset (if nonnegative); reflection of C at S converts this condition to g_i+B subset B. The highest anomaly makes P0<=h0. Since G is additive and 1 cannot stabilize a nonpure module (it would contain every nonnegative integer and have the pure-binary residue representatives), g>=2. Moreover E>=g X/2, hence X<=2E/g.

The rest is a new scale bound for this zero-block case, substantially stronger than previous residue restoration bounds.

## 2. A triangular substitution for every core coordinate

Write g=2^j u with u odd. For 0<=d<=a let B^(d) be the module formed by the core weights of valuations d,...,a-1, divided by 2^d, with free nonnegative multiples of P0/2^d. In particular B^(a) is all nonnegative integers. The lower d subset bits are uniquely determined by the residue modulo 2^d: successively use parity and divide by two. Residue zero forces all these bits zero. Hence

$$
B\cap 2^d\mathbb Z_{\ge0}=2^d B^{(d)}.
$$

Whenever j<=d<=a, additivity of G makes 2^(d-j)g=2^d u a stabilizer. Restrict its action to this residue-zero part. Thus u stabilizes B^(d), so every nonnegative integer multiple of u belongs to B^(d), starting from zero.

For every core index i choose an integer m_i as follows:
- If j<a, set d_i=max(j,i+1) and m_i=2^(d_i-i)*u.
- If j>=a, set d_i=a and m_i=2^(a-i).

In the first case m_i*c_i=2^d_i*u*a_i, so it lies in 2^d_i B^(d_i). In the second it is a multiple of P0. In both cases m_i*c_i is a subset sum of core weights of strictly higher valuation than i plus a nonnegative multiple of P0. Define

$$
M=\begin{cases}g&j\ge1,\\2g&j=0.\end{cases}
$$

Every m_i<=M: for i<j this follows from 2^(j-i)u<=g, for i>=j from 2u<=M, and in the empty-suffix case from P0<=2^j<=g. Consequently m_i*c_i<=M S.

If T>M S, the required multiple of P0 is <T, so it is exactly a subset of the pure binary middle weights P0,...,T/2. There is therefore, for every i, a binary vector s_i supported only on higher core coordinates and middle coordinates, with weight m_i*c_i. Let f_i denote the unit vector in core coordinate i and define the integer direction

$$
z_i=m_i f_i-s_i.
$$

The squarefree center x satisfies x+z_i>=0 and the weighted total is unchanged. Each z_i is nonzero and is a feasible alternative difference. This triangularity is the key new fact: substitutions at later coordinates never change already processed lower coordinates.

## 3. Positive decomposition and linear-scale compression

Set

$$
C_*=(M+1)S+2E+1,\qquad T_*=2^{\lceil\log_2 C_*\rceil}.
$$

We claim T<=T_*. If T<T_* this is trivial. Otherwise T>=C_*>M S, so all elementary directions just constructed exist. Also T_*>H and T_*>=2P0 because C_*>=S+2E+1=P0+h0+2E, with h0>=P0.

Take any positive convex representation of x by other supported partitions, i.e. a nonzero positive relation among feasible differences y-x. For each alternative y, in increasing order i=0,...,a-1, repeatedly replace m_i copies of core denomination i by the subset s_i while its count is >=m_i. All counts remain nonnegative and total weight is unchanged; no already processed core coordinate or tail coordinate is altered. The resulting feasible integer row y' has every core count <m_i. If t_i substitutions were applied at i, then exactly

$$
y-x=(y'-x)+\sum_i t_i z_i,\qquad t_i\ge0.
$$

Replace each old difference in the positive relation by this sum, dropping zero differences and combining duplicates. The relation still sums to zero, with nonnegative coefficients. It is nontrivial: at least one original high-tail count vector was not all ones, since otherwise distinct valuations among core and middle and parity/mean-one would freeze every coordinate. That row's reduced y' retains its nonconstant tail projection. Normalize the resulting positive coefficients to a probability distribution. Every coordinate has mean one. Every core count is at most M+1: reduced rows have counts <m_i, and elementary rows x+z_i have counts at most m_i+1 in their changed coordinate and at most one elsewhere.

This argument does not attempt to preserve the means row by row. Positivity is preserved by decomposing *differences*, and normalization restores all means simultaneously. No congruence rounding, or assumption about the number or type of anomalous core blocks, is needed.

Retain the complete projected core counts v and high-tail counts b of this distribution, and let q=sum 2^l b_l, D=X-q. Original feasibility and T>H imply q<=X, so D>=0; its mean is 1. The tail ratio bound yields e.b<=2E. At scale T_*, the remaining weight for the pure middle is

$$
R_*=DT_*+H-1-c.v-e.b.
$$

It is congruent to the original residual modulo P0, since both T and T_* are multiples of P0. On D=0 rows it is unchanged and nonnegative. On D>=1 rows,

$$
R_*\ge T_*+H-1-(M+1)S-2E\ge H\ge0.
$$

Hence R_*/P0 is a nonnegative integer with mean T_*/P0-1. Lift through the pure middle binary denominations: greedily expand each aggregate in binary, allowing an arbitrary top count, then split top-down into two lower coins with probabilities giving mean one at each level. The expected count at the current level is at least one because all untouched lower digits are binary; the bottom mean is then exactly one. This finite branching construction preserves the core and tail projections. It gives a nontrivial convex representation at scale T_* because some high projection still differs from its center.

The new support has log_2 T_*+r distinct weights: the core has valuations <a, middle valuations a,...,log_2 T_*-1, and all tail weights >=T_*>S; the tail order follows from the original increments. Caratheodory gives at most log_2 T_*+r other partitions (discard any center rows and renormalize first). To lift from U to 2U, insert the pure middle denomination U with count D in each retained row and keep all other counts, adjusting the tail denominations to 2^l(2U)+e_l. The weight increase is U(D+q)=UX in every row, and the inserted coordinate has mean one. Iteration lifts this representation to the original T with the same number of alternatives. Exact index k=log_2 T+r forces T<=T_*. QED.

In particular T<2C_* and X<=2E/g. This is the new **linear** bound after dividing by the stabilizer: no factor P0*A and no factor depending on k.

## 4. Quantitative consequence

Using S=P0+h0-1<=2h0-1, E+h0=H and M as above,

$$
2^k=XT < \frac{4E}{g}C_*
\le \frac{8E h0(M+1)}g+\frac{8E^2}g
=\frac{8M}g E h0+\frac8g E H.
$$

If g is even, M=g and g>=2. Writing t=E/H in [0,1], the ratio to H^2 is at most 8t(1-t)+4t<=9/2. If g is odd, M=2g and g>=3; the ratio is at most 16t(1-t)+(8/3)t<=49/9. Thus in every zero-block case 2^k<(49/9)H^2, which is much stronger than the theorem's 24H(H+1) bound. The no-zero-block case from section 1 establishes the latter globally. Solving H(H+1)>2^k/24, and using integrality, gives

$$
N-2^k=H-1\ge\left\lfloor\frac{\sqrt{1+2^k/6}-1}{2}\right\rfloor.
$$

This proves the stated half-exponential gap.

## 5. Additional structural observation

The fixed-increment automaton in [stabilizer-automaton-agent28.md](stabilizer-automaton-agent28.md) gives another useful invariant. For a scaled upper core with u-stability, let s_n be the maximum entry of its state multiset after n steps and h_n the weighted excess of its first n multipliers above pure binary. With next odd multiplier b, s_(n+1)<=(s_n+b)/2 and h_(n+1)=h_n+2^n(b-1). Induction gives

$$
h_n/2^n\ge s_n-1-(u-1)2^{-n}.
$$

If the last multiplier is anomalous, b>=3 and the preceding maximum is at least b, so h_n>=2*2^n-u+1. In original units this yields high-core excess >=2P0-g+2^j. This improves the obligatory P0 charge when the stabilizer is small, but the triangular compression gives a stronger unconditional exponent and does not require this invariant.

## 6. Scope and remaining question

The principal advance is the positive triangular decomposition using stabilizer multiples as bounded subset substitutions. It handles arbitrary numbers of anomalous blocks, including the previously unresolved u=5 suffix 1,3; no special small-stabilizer case is left in the zero-block scale bound. The dominant global constant now comes from the no-zero-block near-perfect prefix reduction. Possible next directions: improve the no-zero-block analysis (prefix residues have a small defect modulo the first positive appended weight), exploit the exact substitution moduli rather than the uniform M, or construct matching upper families. Exact N_k and a multiplicative improvement over base two remain open. No new solved original count, independent review and external priority pending.
