# Exact omega-primality on every Leamer monoid

Agent 90, 2026-12-11. Author-level complete candidate for Haarmann–Kalauli–Moran–O'Neill–Pelayo, Problem 5.4, and the same research question in O'Neill–Pelayo, Problem K. Independent mathematical reviews and source/priority decision pending.

## 1. Statement and scope

Let Gamma be any numerical monoid (a cofinite additive submonoid of the nonnegative integers) and let s be a positive gap of Gamma. The Leamer monoid is

$$S=\{(0,0)\}\cup\{(x,n):x,n\ge1,\ x,x+s,\ldots,x+ns\in\Gamma\}.$$

Addition is componentwise, and divisibility means difference in S, not merely coordinatewise nonnegativity. For a nonzero target z=(x,n), omega(z) is the smallest positive integer such that every finite list of elements of S whose sum is divisible by z has a sublist of at most omega(z) terms whose sum is divisible by z.

The source [Factorization properties of Leamer monoids, arXiv:1309.7477, §5, Problem 5.4](https://arxiv.org/abs/1309.7477) asks for study of this function for arbitrary elements of arbitrary Leamer monoids. [O'Neill–Pelayo, How do you measure primality?, Problem K](https://arxiv.org/abs/1405.1714) is the same question. [Chapman–Tripp, Omega-primality in arithmetic Leamer monoids, Semigroup Forum 99 (2019), 47–56, DOI 10.1007/s00233-019-10036-x](https://profiles.shsu.edu/stc008/omega.pdf) explicitly treats the arithmetic special case (step equal to the generator progression difference) and establishes the general lower bound n+1 in Proposition 1.7. The result below gives exact values for **every** numerical monoid and every positive gap step, not just finiteness or a bound.

Define the column height h(p) for every integer p by h(p)=0 if p has no positive-height column, h(p)=infinity if every positive height occurs, and otherwise by the largest height. In particular h(p)=0 for p<=0. Let

$$P=\{p:h(p)\ge1\},\quad J=\{p:h(p)=\infty\},\quad m=\min P,$$
$$F=\max\{p\ge0:p\notin J\},\quad H=\max\{h(p):0\le p\le F,\ h(p)<\infty\}.$$

Here F is exactly the Frobenius number of Gamma: all p>F(Gamma) start infinite columns, whereas F(Gamma) is not in Gamma. The finite height table is obtained by advancing along each step-s progression until its first gap or the conductor. We have J+P subset J; this follows because p in P is in Gamma and Gamma is closed under addition. Thus each residue class modulo m has a smallest element of J.

## 2. Uniform exact formula

Write ell=floor(x/m), and set

$$U=1+\left\lfloor\frac{x+F}{m}\right\rfloor,\quad
B_*=F+m(H+2),\quad D_*=2B_*.$$

For every integer L with max(n+2,ell-H)<=L<=U, let d=L-n, B=x+F-m(L-1). For each integer delta from 0 to floor(L B/(L-1)), put u=Lm+delta-x. If d>=H+2, test only v=d. If d<=H+1, test every integer v with d<=v<=2H+2. In both cases discard v>h(u).

For these L,delta,v, define integer capacities for a=0,...,delta:

$$c_a=\begin{cases}
0,&h(u-m-a)=\infty,\\
\max\{0,\min(H+1,h(m+a),v-h(u-m-a)-1)\},&\text{otherwise}.
\end{cases}$$

Define M_L(delta) as the maximum of sum_{i=1}^L c_{a_i} over nonnegative integers a_i with sum a_i=delta and c_{a_i}>0 for every i; use minus infinity if no such list exists. It is an elementary bounded knapsack value, not a factorization oracle. Then

$$\boxed{\omega(x,n)=\max\bigl(\{n+1\}\cup\{L:\text{some tested }(\delta,v)\text{ satisfies }M_L(\delta)\ge n+v\}\bigr).}$$

The number of tested lengths, the delta bound, the number of tested v values, and the number of distinct capacity types are bounded solely in terms of (m,F,H), independent of the target. In particular this is a finite exact algorithm and has a constant number of integer arithmetic operations for fixed Gamma,s (bit complexity polynomial in the bit length of x,n). All preprocessing and arithmetic-operation counts are polynomial in the conductor, not necessarily in the binary length of the input generators.

For clarity, compute M_L by the usual maximum-value recurrence over exact count and excess. If c_0=0 and L>delta, the state is infeasible. If L<=delta, use L DP layers on excess 0,...,delta, trying each allowed a at each layer. If c_0>0 and L>=delta, use the unbounded positive-excess recurrence

$$G(0)=0,\qquad G(t)=\max_{1\le a\le t,\ c_a>0}\{G(t-a)+c_a-c_0\},$$

with unreachable states minus infinity; then M_L(delta)=L c_0+G(delta). Every nonzero-excess item consumes at least one unit of excess, so there are at most delta such items and the remaining places may be filled with a=0. This proves the claimed target-independent operation bound.

## 3. Proof of the exact formula

Call a nonempty finite list of nonzero elements a bullet if its sum minus z lies in S, while deletion of any one term makes that difference leave S. By additivity, the deletion condition is equivalent to failure for every proper sublist: if a proper sublist were divisible, so would be every larger sublist containing it. Any divisible finite list contains an inclusion-minimal divisible sublist. Therefore omega is the supremum of bullet lengths. It is legitimate to use arbitrary nonzero terms, rather than only atoms. Indeed every nonzero element decomposes into finitely many atoms by induction on its second coordinate. Refining a bullet into atoms and taking a minimal divisible sublist must retain an atom from every original term, since otherwise the sum of the remaining whole original terms would be divisible. Thus the supremum is also the supremum over atom bullets.

**Baseline and universal upper bound.** There is always a bullet of length n+1: take n+1 copies of (p,1) for p>x+F. The residual after all terms has start (n+1)p-x>F and height 1, whereas every one-term deletion has height zero and strictly positive start. This is the familiar general lower bound (with a slightly enlarged choice of p).

Suppose a bullet has length L>=n+2 and terms (p_i,q_i). Write u=sum p_i-x and v=sum q_i-n. Every deletion has height at least L-1-n>=1. Therefore no deletion can have horizontal residual in J. Since every integer greater than F is in J,

$$\sum_{i\ne j}p_i-x\le F\quad\text{for each }j.$$

Each p_i>=m, so (L-1)m<=x+F, giving L<=U. In particular omega is finite and attained.

**Only near-horizontal-optimal lengths need be tested.** Let j_r be the smallest element of J congruent to -x modulo m, and let L_0=(x+j_r)/m. Then L_0>=ell+1 and j_r-m is not in J. If L_0-n>=H+2, L_0 copies of (m,1) are a bullet: full residual is (j_r,L_0-n), and deletion residual is (j_r-m,L_0-n-1), whose height exceeds H. Thus a maximizing bullet has length at least L_0. Otherwise L_0-n<=H+1, so a maximizing length greater than n+1 is at least n+2>=L_0-H+1. In either case it suffices to test L>=ell-H if the baseline is insufficient.

For such L, set a_i=p_i-m and delta=sum a_i. The deletion inequalities imply delta-a_j<=B for every j. Hence B>=0 and summing yields

$$(L-1)\delta\le LB,\qquad B\le B_*.$$

As L>=3, this in particular gives delta<=D_*. This is the uniform horizontal-excess bound; it is not a cutoff assumption.

**Uniform vertical normalization.** If q_i>H+1, then h(p_i)=infinity. Replace every such q_i by H+1. A full or one-deletion sublist containing a changed term has residual height at least (L-1-n)+H>=H+1 after the change, and also before it. Membership at any height greater than H is exactly membership of the horizontal coordinate in J. Sublist residuals containing no changed term are unchanged. Thus the modified list remains a bullet of the same length, with all heights at most H+1.

If d>=H+2, then the original full residual is in J and all deletion horizontal residuals are outside J; replacing every height by 1 preserves these conditions and gives v=d. If d<=H+1, a finite full column already gives v<=H. If the full column is infinite and v>2H+2 after clipping, lower heights one unit at a time, keeping them at least 1, until v=2H+2. This is possible since the minimum residual height is d. All terms remain in S by downward closure of their columns. Each deletion now has height at least 2H+2-(H+1)=H+1 and horizontal start outside J, so still fails. Thus v<=2H+2 is sufficient. In this normalized witness the total vertical excess sum(q_i-1)=v-d is at most 2H (and is zero in the high-d case).

**Exact capacity condition.** Fix L,delta,v as in the formula. A term with start m+a is allowed exactly when its height q is an integer in [1,c_a]. This is because term membership requires q<=h(m+a), the normalization requires q<=H+1, and the one-deletion residual has positive height v-q for any valid list of L terms with total height n+v. Failure is therefore v-q>h(u-m-a), with no possibility of a deletion unit. Conversely, if all chosen heights are in these intervals and have the required sum n+v, their deletion heights are positive, since every other term has height >=1 and L-1>n. The full residual belongs to S precisely when v<=h(u), as already imposed.

For a fixed list of allowed starts, the possible total heights are all integers from L to sum c_{a_i}; this follows by allocating successive integer units to each interval up to its cap. Since v>=d, the required total n+v is at least L. It is achievable for some list of starts exactly when M_L(delta)>=n+v. Such a list is a genuine bullet. Conversely every maximizing bullet above the baseline can be put in the tested range by the preceding normalizations, so passes this test. This proves both inequalities in the displayed exact formula.

## 4. Exact two-regime quaselinear structure and finite diagonal transition

The preceding proof has a stronger consequence. Put

$$N_*=D_*+3H+1,\qquad j_{\max}=1+\left\lfloor\frac{m-1+F}{m}\right\rfloor.$$

For x=m ell+r, 0<=r<m, and ell>=N_*, define d_0=ell-n. All these x start infinite columns. A maximizing bullet of length L>n+1 may be normalized so that

$$\sum_i(p_i-m)\le D_*,\qquad \sum_i(q_i-1)\le2H.$$

Every term other than (m,1) contributes at least one unit to the sum of these excesses. There are at most D_*+2H exceptional terms. Since L>=ell-H>=D_*+2H+1, at least one copy of (m,1) occurs. Thus shifting the target by k(m,1), and appending or deleting k copies of (m,1), preserves the full residual and the deletion residual for every surviving term, provided both horizontal quotients are at least N_* and both target heights positive. On deletion of copies, enough remain because the shifted length L+k is at least ell+k-H>D_*+2H. On insertion, the new copies have the same failed deletion as the existing copy. Applying the same argument to maximizing bullets in each direction, and noting that the baseline n+1 shifts by k, proves

$$\boxed{\omega(x+m,n+1)=\omega(x,n)+1\quad(\lfloor x/m\rfloor\ge N_*,\ n\ge1).}$$

In fact the complete eventual shape can be given without recursing through targets. For every residue r define a finite offset A_r as follows. The Apéry set of the ideal J relative to m is

$$\operatorname{Ap}(J,m)=\{u\in J:u-m\notin J\},$$

one representative per residue, contained in [1,F+m]. For each u in this set consider positive increments p-m where p in P, p>m, u-p not in J. Let D_u(t) be the least sum of a finite list of these increments congruent to t modulo m, allowing the empty list. Each residue is reachable, since every sufficiently large p is admissible. Compute D_u by shortest paths on the m residues, with an edge adding each positive increment and of weight equal to that increment. Only the smallest admissible increment in each residue is needed, and all are found with p<=max(F,u,m)+m, because the next m integers after max(F,u,m) are admissible. A shortest positive-weight path is simple and uses at most m-1 increments.

Set

$$A_r=\max_{u\in\operatorname{Ap}(J,m)}\frac{u+r-D_u((u+r)\bmod m)}m.$$

Every quantity being maximized is integral. Taking u of residue -r and no increments shows A_r>=1.

If d_0>=H+1, the all-minimum-start bullet of Section 3 gives L>=ell+1, hence L-n>=H+2. A longest bullet can then use all heights 1. Since at least one start m occurs, its full horizontal residual u belongs to Ap(J,m); each nonminimal start contributes an allowed positive increment. Its total horizontal excess is at least D_u((u+r) mod m). From u=m(L-ell)+delta-r we get L<=ell+A_r. Conversely choose u attaining A_r and realize the shortest-path excess using at most m-1 nonminimal starts, padding to L=ell+A_r with start m and using all heights 1. The bound ell>=N_* ensures enough places and at least one m. Its full residual (u,L-n) belongs to S, and every deletion has horizontal coordinate outside J and height greater than H. This is a bullet, proving equality.

If d_0<=1-j_max, the universal upper bound gives U<=n+1 and hence omega=n+1. In the remaining finite strip 2-j_max<=d_0<=H, define the fixed table

$$T_{r,d}=\omega(mN_*+r,N_*-d)-N_*.$$

These are valid targets and all values follow from Section 2. Diagonal translation now proves the exact eventual formula

$$\boxed{\omega(m\ell+r,n)=
\begin{cases}
n+1,&\ell-n\le1-j_{\max},\\
\ell+T_{r,\ell-n},&2-j_{\max}\le\ell-n\le H,\\
\ell+A_r,&\ell-n\ge H+1,
\end{cases}
\qquad \ell\ge N_*.}$$

The transition width is finite independent of either target coordinate. In particular, as either coordinate tends to infinity along any ray,

$$\lim_{k\to\infty}\frac{\omega(kx,kn)}k=\max(n,x/m).$$

Indeed the universal upper bound is at most max(kn+1,1+floor((kx+F)/m)), and the lower bound is kn+1; if x/m>n, the horizontal regime eventually applies and its bounded offsets give x/m. The equality-slope case follows by squeezing. The formula is an explicit directional asymptotic omega for these infinitely generated monoids.

## 5. Examples, necessity of the corrections, and exact computation

The shortest-path correction cannot generally be dropped. For Gamma=<4,5,11>, step s=6, the column profile is P=J={4,5} union {p>=8}, with m=4,F=7,H=0 and Ap(J,4)={4,5,10,11}. The residue-zero offset is 2, whereas using only copies of (4,1) gives offset 1. For example (40,1) has a length-12 bullet consisting of nine (4,1) and three (5,1): full residual start 11 is in J, and deletion starts 7 and 6 are outside J; the upper bound also gives 12.

A genuine vertical transition occurs for Gamma=<3,5>, step s=2. Here m=3,F=7,H=1 and A_0=2. The target (6,1) has omega 4, while (6,2) has omega 3; horizontal offset alone with a max(n+1,ell+A_r) would incorrectly give 4 for the latter. The same kind of drop persists at the diagonal transition for suitable residues/targets; the finite table handles it exactly rather than assuming an unconditional max formula.

[Implementation](../sims/leamer_omega.py) uses the capacity recurrence with the sharper per-length excess bound; [independent reference and deterministic tests](../sims/check_leamer_omega.py) enumerate horizontal multisets without the near-optimal or diagonal normalization, using independently bounded starts and heights and checking the full and deletion residuals through height intervals. Local exact Python execution: 153 distinct numerical-semigroup/step profiles; 2,278 independent reference comparisons; 7,447 complete-strip translation comparisons; 8,226 horizontal/vertical ray comparisons (including horizontal quotient 10000). All passed. Additionally the arithmetic specialization agreed in 30,831 small targets with Chapman–Tripp's stated formula in its printed parameter range. These are diagnostics, not the proof of unboundedness or completeness.

The argument uses only the cofinite downward-closed column shape and additive closure of S. It neither assumes finite generation of S nor invokes the finitely generated affine-monoid omega machinery. The source question is broad rather than a yes/no conjecture; the exact all-target formula and full eventual structure are submitted as a complete candidate answer to its stated omega-function problem, counted only once across the two source formulations and subject to independent review and external-priority assessment.
