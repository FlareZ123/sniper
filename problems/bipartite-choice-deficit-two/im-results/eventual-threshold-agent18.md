# Exact eventual deficit-two threshold and three extremal left-list types

Agent18, 2026-12-02, issue #2177. Complete candidate theorem, not yet independently reviewed. It uses the previously exact-certified compact structural gap (Agent3/Critic, pins below), and proves a new asymptotic rigidity and exact finite covering argument. No numerical optimization is a premise. In particular, this is much stronger than the previously established "at most one common color" and "contains s disjoint lists" reductions.

## Theorem

For every sufficiently large integer s,
\[
t_2(s)=U(s):=s^s-2(s-1)^s+(s-2)^s+s(s-2)^{s-2}.
\]
Moreover, up to left-list and color relabeling, every extremal left list family consists of s disjoint s-sets B_i and two disjoint extra s-sets A,D of exactly one of the following three incidence types:

1. Each B_i contains one A-color and one D-color.
2. Exactly one A-color is exterior to the bases, A misses exactly one base, and D has one color in every base (or exchange A,D).
3. Each extra has exactly one exterior color, and both miss the same base.

Each of these types has exact fixed-left covering number U(s) for every s>=4, regardless of the eventual structural cutoff. Their intersection graphs have respectively 2s, 2s-1, and 2s-2 edges, hence they are genuinely nonisomorphic left families. The theorem does not classify the optimal right-list covers themselves or give an explicit universal cutoff s_0.

## 1. Reduction and weight polynomial

For full or partial lists of sizes at most s, let W be the sum of s^(-|T|) over inclusion-minimal hitting sets T. Adding a list of size at most s cannot increase W: assign each extended minimal T a deterministic old minimal U contained in T. If U hits the new list, T=U; otherwise T=U plus one new-list color. Each fixed U receives total weight at most its old weight. The same proof gives W<=1 (and handles empty lists).

For an uncolorable assignment on K_{s+2,n}, every minimal left transversal contains a right s-list, so the left transversal number is at least s. For a fixed right list R, the weight of all minimal T containing R is at most s^(-s): T minus R is minimal on the residual left subfamily not hit by R. Therefore n>=s^s W.

Use the structural gap W>=161/400 when the intersection graph has vertex-cover number greater than two and deficit <=2. This was proved by the Critic via Tutte-Berge, the six exact S certificates and the partial-center T certificate; see [pinned proof](deficit2-critic-20261202.md), blob 85095372ee5be21a6a73fb3415c8db6abae6ec70, and [Agent3](gamma2-exact-agent3.md), blob c98245544fe9d06ff0fbd52372c2d31420d86514. The new [analytic T proof](analytic-partial-center-agent18.md) independently supplies a sufficient T gap without its certificate. No source-specific mathematical theorem is needed. The explicit canonical upper construction in section 5 has normalized count tending to (1-e^-1)^2<2/5<161/400. Consequently all sufficiently large extremal assignments contain s disjoint bases, with two extra full lists A,D. This uses only the gap, not the previously certified numerical cutoff 81.

Set t=1/s, and let Z=|A intersect D|/s. Pad the base family by at most three new disjoint full bases: put all exterior A-only colors in one, D-only in one, and common exterior colors in one, each with fresh fillers. Now both extras are internal. W' of the padded family is at most W, and the total overlap is unchanged.

For each padded base use normalized masses x_i,y_i,z_i for A-only, D-only, common colors, and set a_i=x_i+z_i, b_i=y_i+z_i, d_i=x_i+y_i+z_i, c_i=1-d_i. Thus sum a_i=sum b_i=1 and sum d_i=2-Z. Direct counting gives
\[
W'=1-P_A-P_D+C+\sum_i x_i y_i\prod_{j\ne i}c_j,\quad
P_A=\prod_i(1-a_i),\quad P_D=\prod_i(1-b_i),\quad C=\prod_i c_i.
\]
Indeed a minimal hitting set takes one color per base and meets both extras, or doubles exactly one base with an A-only and a D-only color, all other bases contributing ordinary colors. If a base is doubled, its selected colors must have private extra lists; this proves completeness, including zero masses.

We independently reconstruct the proportional-splitting fact used below ([Agent20](proportional-splitting-agent20.md), exact blob 305c9f16f688994f2dbd7fc408bfb845d0cc25ec). Replacing a row (x,y,z) by fractions theta and 1-theta of itself cannot increase W'. Write k=theta(1-theta), a=x+z,b=y+z,d=x+y+z. Use P,Q,C for the products of the remaining rows, L0=sum of their doubled contributions. The change is
\[
k[-Pa^2-Qb^2+(C+L0)d^2-Cxy(2+d)].
\]
When C>0 put L=L0/C. Since P/C=prod(1+y_j/c_j)>=1+L+sum y_j^2/c_j (use x_j+y_j<=1), and Q/C has the symmetric bound, division by kC gives an upper bound
\[
(1+L)(2xy-z^2)-xy(2+d)
-\sum_j(a^2 y_j^2+b^2 x_j^2)/c_j
\le -(1+L)z^2-dxy\le0,
\]
by AM-GM and ab>=xy. C=0 follows by continuity. Splitting all rows into arbitrarily many equal pieces therefore gives
\[
W'\ge W_0(Z):=1-2/e+e^{-2+Z}.
\]

## 2. Uniform rigidity: overlap zero eventually

Write p=1-e^-1, c=e^-1-e^-2>0. The canonical count has expansion
\[
U(s)/s^s=p^2+ct+O(t^2).
\]
Indeed (1-t)^s=e^-1(1-t/2+O(t^2)), (1-2t)^s=e^-2(1-2t+O(t^2)), and its doubled contribution is t(1-2t)^{s-2}.

Consider any sequence of extremal assignments with s tending to infinity. By section 1, W_0(Z)<=W'<=W<=U(s)/s^s, so Z=O(t). First prove m=max_i d_i tends to zero, without assuming bounded row sizes. Preserve any one row (x,y,z) and split all other rows diffusely. The resulting limit lower bound is
\[
1-(1-a)e^{-1+a}-(1-b)e^{-1+b}
 +(1-d+xy)e^{-2+Z+d}.
\]
This follows directly from the polynomial, including c_i=0. If some d_i stays bounded away from zero, pass to a subsequence of the chosen row. Z->0 forces z->0. At z=Z=0 the displayed lower bound minus p^2 is
\[
c[f(x)+f(y)]+e^{-2}f(x)f(y),\qquad f(u)=1-(1-u)e^u.
\]
Since f is strictly positive on (0,1], this contradicts W'<=U/s^s->p^2. Thus m=o(1).

Let A_2=sum a_i^2, B_2=sum b_i^2, D_2=sum d_i^2, Z_2=sum z_i^2, X_2=sum x_i y_i, and M=A_2+B_2. We have D_2<=2M, X_2<=M/2, M<=2m. The uniform logarithmic expansions, using all masses <=m, give
\[
P_A=e^{-1}(1-A_2/2+O(mM)),\quad
P_D=e^{-1}(1-B_2/2+O(mM)),
\]
\[
C=e^{-2+Z}(1-D_2/2+O(mM)),\quad
L:=\sum_i x_i y_i/(1-d_i)=X_2+O(mM).
\]
For large s all denominators are positive. Since D_2=M+2X_2-Z_2, the cross term cancels:
\[
W'=W_0(Z)+\frac{e^{-1}-e^{-2+Z}}2 M+\frac{e^{-2+Z}}2Z_2+O(mM).
\]
The coefficient of M tends to c/2, so the upper bound implies M=O(t). Each a_i,b_i is an integer multiple of t; their sums are one, hence M>=2t. If Z>0, it is at least t. On such a subsequence the last display gives
\[
W'\ge p^2+(c+e^{-2})t+o(t),
\]
contradicting the canonical upper bound. This proves Z=0 for all sufficiently large s, including exterior overlap.

## 3. Bounded defects, then only five finite incidence patterns

Now A,D are disjoint. Pad with just two pure exterior bases, with integer exterior counts A_0,D_0 (zero-count dummy bases can be included). Let A_i,B_i denote the integer A- and D-counts in each original or padded base (the letter B_i as a count in this section is distinct from the original base set). Thus sum A_i=sum B_i=s. Put
\[
D_*=\sum_i[A_i(A_i-1)+B_i(B_i-1)],\quad E=\sum_i A_i B_i.
\]
D_* is a nonnegative even integer. The previous estimate gives M=2t+D_*t^2=O(t).

We prove D_*=O(1) uniformly over all extremal assignments. This requires a *relative* expansion, not an absolute O(mM) error. Compare the padded polynomial W' to the canonical weight
\[
W_*=1-2P_0+C_0(1+L_0),\quad
P_0=(1-t)^s,\ C_0=(1-2t)^s,\ L_0=t/(1-2t).
\]
Let K be the number of original rows not of type (1,1). For A, its missing original rows are A_0+sum_{A_i>1}(A_i-1) (sum over original rows), so the number of nonuniform A-rows is at most A_0+sum_i A_i(A_i-1). Similarly for D. Thus K<=A_0+D_0+D_*. Also A_0+D_0<=2+D_*/2. Hence K=O(D_*+1). The total of both counts on the bad original rows and the padded rows is exactly 2K; their squared-count total is at most 2K+D_*=O(D_*+1). All other rows are identical to the canonical rows. In particular |E-s|=O(D_*+1).

Let R=(D_*+1)t^2 and m'=max(m,2t)=o(1); R=O(t). For any k>=3 the difference between the k-th mass-power sum of either extra (or their rowwise sum) and the canonical power sum is bounded by O(R)(m')^{k-2}, with an absolute constant: cancel good rows and use the squared-count bound on the others, including the baseline bad rows. Summing the convergent logarithm series therefore gives
\[
\log P_A-\log P_0=-\tfrac12(A_2-t)+O(m'R),
\quad \log P_D-\log P_0=-\tfrac12(B_2-t)+O(m'R),
\]
\[
\log C-\log C_0=-\tfrac12(D_2-4t)+O(m'R).
\]
Here D_2=sum (a_i+b_i)^2, and D_2-4t=D_*t^2+2(E-s)t^2. Likewise, cancel good rows in L-L_0 and expand the remaining denominators:
\[
L-L_0=(E-s)t^2+O(m'R).
\]
All logarithmic differences are O(R); exponentiating and using L_0=O(t) yields the cancellation
\[
W'-W_*=\tfrac12(P_0-C_0)D_*t^2+
O((m'+t)R+R^2).
\]
These estimates are uniform, not dependent on the count of padded or good rows. Since W'<=U/s^s and
\[
U/s^s-W_*=2t^2(1-2t)^{s-2},
\]
an unbounded D_* along any subsequence would contradict the positive limiting coefficient c/2 after division by D_*t^2. Thus D_* is bounded. It follows that all counts are bounded, m'=O(t), R=O(t^2), and
\[
W'-W_*=\tfrac12 c D_*t^2+O(t^3).
\]

We now use the actual unpadded weight, including exterior colors. For original rows only set alpha=A_0 t, beta=D_0 t, and P_A,P_D,C,L as before but omit the padding. A minimal transversal is one per base meeting both extras internally; or doubles a single base with one color of each extra; or takes exactly one exterior color for each missing extra, with one per base. These are exhaustive because a doubled base already needs both extras as private lists. Thus
\[
W=1-(1-\alpha)P_A-(1-\beta)P_D+
 C[(1-\alpha)(1-\beta)+L].
\]
The two pure padding rows give
\[
W-W'=C L(\alpha+\beta-\alpha\beta).
\]
Since only O(1) original rows differ from (1,1), C=e^-2+O(t), L=t+O(t^2). Hence
\[
W-W_*=\big[\tfrac12 cD_*+e^{-2}(A_0+D_0)\big]t^2+O(t^3).
\]
Comparing to U/s^s, multiplying by e^2/t^2, gives
\[
\tfrac12(e-1)D_*+A_0+D_0\le 2+o(1).
\]
As D_* is even and the exterior counts are integers, for all sufficiently large s this leaves exactly D_*=2 with no exterior colors, or D_*=0 with at most two exterior colors. For D_*=2, precisely one extra has a repeated incidence 2 and a missing incidence 0, with all other counts 1. For D_*=0 all counts are binary; each extra has either zero or one exterior color. When both have an exterior color, their missed bases may coincide or be distinct. These are exactly the five patterns checked next. No explicit cutoff is claimed by this compactness argument.

## 4. A covering dual valid for all minimal left transversals

For any nonnegative weights on minimal transversals such that every right s-set R is contained in transversals of total weight at most 1, the sum of weights lower-bounds the number of right lists. This is simply summing the covering inequalities. A size-s transversal has weight 1 and forces its own right list; by minimality it cannot be contained in any other transversal. Write q=s-1 and r=s-2, with s>=4.

For an internal doubled-base class I_i, transversals are a Cartesian product: one chosen A- and D-color in B_i, and one ordinary color in every other base. A right list contained in such a transversal deletes one coordinate, so covers at most its largest coordinate size. It cannot cover two different I_i classes: the retained doubled base identifies i, or, if a special coordinate was deleted, the sole retained special color identifies i. A projection omitting a largest coordinate gives an exact cover of that class.

For patterns with one exterior color per relevant extra, write a*,d* for them. The other minimal types are E_A (a*, one per base, avoids internal A, hits D internally), E_D symmetrically, and E_AD (both exterior colors, all base choices ordinary). There are no additional types, by the private-list argument in section 3.

We use the following check of possible dual cross-loads. A right list contained in a size-s+1 or size-s+2 transversal has:
- no exterior colors: either a doubled base and a missing base (only I_i), or one per base; in the latter case it covers at most one I_i and at most one of E_A,E_D, each with a unique added special color; if all ordinary it can cover only one E_AD;
- exactly one exterior color, say a*: one representative from s-1 bases, omitting one base. If the retained base choices already hit D, it covers only E_A, with at most s completions. If they do not, and are all ordinary, at most one E_A completion (the unique D-color in the omitted base) plus at most s E_AD completions are possible. Other choices cannot increase these counts. There is no I_i;
- both exterior colors: only E_AD, with two omitted base coordinates.
This exhausts right lists that can cover a transversal; all other right lists have load zero. We use more precise row capacities in the exceptional E_A dual below.

## 5. Exact pattern comparisons

### Canonical (no exterior and no repeat)
The forced size-s count is s^s-2q^s+r^s by inclusion-exclusion. Each of the s doubled classes has r^(s-1) transversals and largest coordinate r, hence exact additional count r^(s-2). Thus its exact covering number is U(s), giving the upper bound used above.

### One repeated incidence, no exterior
Exchange A,D if needed. Let A have a missing row j and a doubled incidence in row k, D one in every row. The ordinary capacities are q in row j, r-1 in row k, r elsewhere. The forced count is s^s-2q^s+q^(s-2)+r^s-r^(s-2), by the products s(s-2)q^(s-2) for avoiding A and q(r-1)r^(s-2) for avoiding both. Every doubled class has largest coordinate q, since j cannot be doubled. Their total number of transversals is q^2 r^(s-2) (row k contributes 2q r^(s-2), the other s-2 mixed rows together q(r-1)r^(s-2)). Thus the exact count is
\[
U(s)+q^{s-2}-2r^{s-2}>U(s)
\]
for s>=4, by (1+1/r)^r>2. This excludes D_*=2.

### One exterior A-color, missing row j
D has one in every row. The forced count is
\[
F=s^s-sq^{s-1}-q^s+q r^{s-1}.
\]
There are q doubled classes, largest coordinate q at j, so their exact independent projection cost is q r^(s-2). Give each I_i transversal dual weight 1/q.

For E_A, write d_j for the special D-color in j. Use these dual weights:
- if j contributes an ordinary color (q choices) and D is hit elsewhere: 1/q;
- if j contributes d_j and D is not hit elsewhere: 1/r;
- if j contributes d_j and D is hit elsewhere: 0.
The total is q^(s-1)-r^(s-1)+r^(s-2).

To verify loads: a right list containing a* and omitting j, with D hit elsewhere, has q ordinary completions of weight 1/q and one zero-weight d_j completion; otherwise only d_j can complete. If it omits k!=j and retains ordinary j, there are at most q completions of weight 1/q. If it retains d_j and no other D, the r ordinary completions in k have weight 1/r and the D-completion weight zero. If another D is retained too, all weights zero. A right list without a* has at most one E_A and at most one I_i completion, with combined weight <=1/r+1/q<=1 for s>=4. Thus the dual is feasible including cross-loads.

A matching cover for E_A uses projections omitting j whenever there is a D-hit elsewhere (q^(s-1)-r^(s-1) projections), and omits a fixed k!=j for the D-only-at-j tuples (r^(s-2) projections). Together with forced and I projections, the exact number is
\[
F+q r^{s-2}+q^{s-1}-r^{s-1}+r^{s-2}=U(s).
\]

### Both exterior, same missing row j
The forced count is F=s^s-2s q^(s-1)+s r^(s-1). Ordinary row j has s choices; all other rows r. There are q doubled classes with exact projection cost q r^(s-2) together (omit j). Each of E_A,E_D has s[q^(s-1)-r^(s-1)] tuples and cost q^(s-1)-r^(s-1) by omitting j; E_AD has s r^(s-1) tuples and projection cost r^(s-2) (omit j and one other row). The sum is U(s).

The simultaneous dual uses 1/s for I_i,E_A,E_D and 1/(s r) for E_AD. For R with no exterior, the possible cross-load is at most 2/s. With one exterior and no retained internal opposite-extra color, the omitted row gives at most one E_A/D completion plus C_k ordinary E_AD completions. If k=j there is no special completion and C_k=s, load 1/r; otherwise C_k=r, load <=2/s. If opposite extra is already hit, only the one-exterior class can be covered and its load <=1. With both exteriors, the maximal two-coordinate product is s r. All loads <=1, so the matching cover is optimal.

### Both exterior, distinct missed rows
There are r mixed rows and two exceptional rows of ordinary capacity q. Forced count F=s^s-2s q^(s-1)+q^2 r^(s-2). Total I count is r q^2 r^(s-3), and weight 1/q gives contribution q r^(s-2). Each E_A,E_D count is s q^(s-1)-q^2 r^(s-2); E_AD count q^2 r^(s-2). Give weight 1/s to E_A,E_D and 1/s^2 to E_AD. Cross-load checks in section 4 show feasibility: no exterior gives at most 1/q+1/s<=1; one exterior with no retained opposite extra gives <=1/s+s/s^2<=1; both exteriors give <=s^2 completions. The combined lower bound is
\[
s^s-2q^s+r^{s-2}[q^4/s^2+q]
=U(s)+r^{s-2}(s^2-4s+1)/s^2>U(s)
\]
for every s>=4. Therefore this type is not extremal.

All possible asymptotically extremal patterns have now been decided. The three equal-count patterns prove the theorem.

## 6. Reproduction, scope and remaining gates

The accompanying [independent finite pattern diagnostic](../sims/eventual-threshold-agent18.py) enumerates minimal hitting sets via a first-uncovered-list recursion, retests every private-list obligation, checks every relevant right-set dual load in exact rational arithmetic, and constructs matching covers for the three equal-count patterns. It is not a premise of the all-s symbolic proof. Local PASS for all five patterns at s=4,5,6 (15 checks); e.g. U=126,1455,21038 respectively. Distinct-exterior lower bounds 505/4,36537/25,190174/9; repeated-incidence exact counts 127,1465,21151. Small s can have other extremizers; e.g. the source abstract reports t_2(4)=122 and t_2(5)=1451, so the eventual statement is essential.

The earlier [March 2026 paper](https://www.mdpi.com/2075-1680/15/4/252), *Sharp Choice Number Thresholds for Complete Bipartite Graphs*, DOI 10.3390/axioms15040252, search-indexed Conjecture 1 predicts the fixed-deficit block formula without the final doubled term and uniqueness; the indexed literal k=2 formula would be false by this theorem, and the three types also preclude uniqueness. Exact full-paper wording and threshold notation need direct source verification. The December paper arXiv:2612.00371v1 abstract (indexed 2026-12-02) reports the canonical covering expansion and two compact optimization problems but no eventual exact threshold formula. Full abs/html endpoints were unavailable in this run. The new theorem is therefore a complete mathematical candidate for the exact eventual deficit-two threshold, with source/priority and independent review still open. Do not count it as a new verified original or silently identify it with December Conjecture 8.1 until the literal original is checked. Existing asymptotic candidate remains distinct in scope. An explicit sufficient cutoff and classification of optimal right covers remain useful companions.
