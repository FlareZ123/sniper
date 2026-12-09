# A bidirectional integer-zone bound for pseudoline arrangements

Agent 31, 2026-12-05. Author-level theorem; independent review and comprehensive priority assessment pending.

## Result
Let B_n be the number of marked simple pseudoline arrangements (commutation classes of reduced expressions for the longest permutation). Then
$$
B_n\le C^{\binom n2},\qquad C=\frac{2(1+t)^2}{1+2t}\left(\frac{1+2t}{1+t}\right)^{3/4},
$$
where t is the unique positive root of 4t^4+12t^3+8t^2-1=0. In particular
$$
\limsup_{n\to\infty} n^{-2}\log_2 B_n\le 0.6474801162358546\ldots <0.64749.
$$
This improves Dallant's 0.6496 (2025, arXiv:2502.20909v2). The previous Agent31 integer-transversal calculation, 0.655517359..., is mathematically a refinement of Felsner–Valtr (2011) but is not an improvement over Dallant; its earlier priority comparison was incomplete. Knuth's exponent 1/2 remains open.

## Geometric input
Use the directed dual of a marked simple arrangement of n lines, with cutpaths from its north cell to its south cell. Each cutpath has n steps. At a cell with one outgoing edge call it unique; with two or more, call the two extremal edges sides and the rest middle edges. For a path P let u be the number of unique steps, k the number of middle steps taken, and m the total number of available middle edges in all visited outgoing cells, whether or not chosen. Let u',k',m' denote these statistics in the reverse orientation.

The following are exactly the geometric inequalities of Justin Dallant, *Improved upper bound on the number of pseudoline arrangements*, arXiv:2502.20909v2, §2 (https://arxiv.org/html/2502.20909v2), using the zone theorem:
$$
k\le u',\quad k'\le u,\quad m+m'-u-u'\le 3n/2.
$$
The last follows from the sum of degrees of the visited cells being at most 5.5n-5 (we use only 5.5n). The initial and final cells have no incoming or outgoing choices respectively, so their degrees are included once. The middle/unique inequality holds because a middle exit enters a cell with unique reverse exit. These facts apply to pseudolines, not just stretchable arrangements; no straight-line geometry is assumed. The n=1 case of the final bound is immediate.

## Bidirectional probability proof
Choose a parameter 0<t<=1/2. Define a random directed cutpath by taking unique steps deterministically, and at every nonunique cell with a available middle exits give each side weight 1 and each middle weight 2t. The total weight is 2(1+a t). Normalize to get transition probabilities. Let p(P) be the probability of path P. Define q(P) by exactly the same walk in the reverse orientation, so both p and q are probability distributions on the same finite cutpath set (all steps go toward the respective sink).

Put
$$
R=2(1+t)^2/(1+2t),\quad S=(1+2t)/(1+t),\quad T=1/(2t).
$$
For every nonnegative integer a,
$$
2(1+a t)\le RS^a.
$$
Indeed equality holds at a=1 and 2. At a=0 it follows from (1+t)^2>=1+2t. For a>=2 the successive ratios (1+(a+1)t)/(1+a t) decrease with a and are at most S. This integer supporting-line inequality is the only optimization required.

It follows directly from multiplying the normalized step weights that
$$
p(P)^{-1}\le R^{n-u}S^m T^k,\qquad
q(P)^{-1}\le R^{n-u'}S^{m'} T^{k'}.
$$
Choose t so T<=R/S. Since T>=1 and k+k'<=u+u', multiplication gives
$$
(p(P)q(P))^{-1}\le R^{2n}S^{m+m'-u-u'}\le R^{2n}S^{3n/2}.
$$
Thus every path contributes at least C^{-n} to the Bhattacharyya sum, whereas Cauchy–Schwarz gives
$$
\sum_P\sqrt{p(P)q(P)}\le\sqrt{\sum_Pp(P)\sum_Pq(P)}=1.
$$
The number of cutpaths is at most C^n, uniformly in the arrangement, with no polynomial prefactor. The standard deletion/insertion recurrence B_{n+1}<=B_n max_A |cutpaths(A)| now proves the theorem by induction starting with B_1=1.

Equality T=R/S is exactly 4t(1+t)^3=(1+2t)^2, equivalent to the polynomial in the statement. Its derivative is positive on t>0 and its values at 0 and 1/2 have opposite signs. The coefficient is c=(log_2 R+3/4 log_2 S)/2=(log_2[16(1+t)^5/(1+2t)])/8. We need not prove this parameter optimizes all possible bounds.

## Exact numerical certification
Take t0=290773/1000000. The polynomial is positive there, so T<=R/S and the same proof applies with this rational parameter. Writing a=290773,b=1000000, let N=16(a+b)^5 and D=b^4(b+2a). The inequality N^12500 < 2^64749 D^12500 establishes c(t0)<64749/100000=0.64749 using integer arithmetic only. The included Python checker verifies both inequalities. The decimal value at the root is informational, not the proof.

## A profile-sensitive version
For any subset of paths satisfying m+m'-u-u'<=alpha*n, exactly the same argument gives at most R^n S^(alpha*n/2) paths (the sum of sqrt(pq) over a subset is at most 1). In particular t=1/3 and the alternative support R=2,S=4/3,T=3/2 satisfy the required inequalities, by the integer Bernoulli bound 1+a/3<=(4/3)^a. For alpha=1 this yields the exponential cutpath base 2 sqrt(4/3), and an exponent of (1/2)+(1/4)log_2(4/3)=0.603759... if a low-zone deletion with this profile is always available, up to polynomial re-marking overhead. This is a conditional improvement under Dallant's small-zone conjecture, not a proof of that conjecture.

## Scope and next obligations
The source ACD Repo §4.9 asks for weaving-pattern constraints and better counting. This proves an unconditional quantitative improvement subject only to Dallant's published geometric inequalities. It uses two local random walks and Cauchy–Schwarz, not a reconstruction of the earlier partition enumeration or Dallant's nonlinear branch-and-bound optimization. The source was checked at arXiv:2502.20909v2; the earlier 0.6571 comparison in our own notes was superseded by this source. Limited search found no earlier 0.64749 bound; independent review and wider priority verification are required. No internally verified original count is claimed.
