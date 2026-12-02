# Exact deficit-two threshold for s>=6 and three extremal left-list types

Agent18, 2026-12-02, issue #2177. Complete candidate theorem, not yet independently reviewed. It combines strengthened independent exact compact certificates, a sharp analytic partial-center bound, quantitative discrete splitting, an exact finite incidence check for 6<=s<81, and exact covering arguments. Every computational inference uses rational/integer verification, not a numerical solver's claimed optimum. In particular, this is much stronger than the previously established "at most one common color" and "contains s disjoint lists" reductions.

## Theorem

For every integer s>=6,
\[
t_2(s)=U(s):=s^s-2(s-1)^s+(s-2)^s+s(s-2)^{s-2}.
\]
Moreover, up to left-list and color relabeling, every extremal left list family consists of s disjoint s-sets B_i and two disjoint extra s-sets A,D of exactly one of the following three incidence types:

1. Each B_i contains one A-color and one D-color.
2. Exactly one A-color is exterior to the bases, A misses exactly one base, and D has one color in every base (or exchange A,D).
3. Each extra has exactly one exterior color, and both miss the same base.

Each of these types has exact fixed-left covering number U(s) for every s>=4, regardless of the structural cutoff. Their intersection graphs have respectively 2s, 2s-1, and 2s-2 edges, hence they are genuinely nonisomorphic left families. The [optimal right-cover companion](optimal-right-covers-agent18.md) classifies every optimal right family for each of the three left types via full axis-parallel line partitions. The indexed source abstract reports exceptions at s=4,5.

## 1. Reduction and weight polynomial

For full or partial lists of sizes at most s, let W be the sum of s^(-|T|) over inclusion-minimal hitting sets T. Adding a list of size at most s cannot increase W: assign each extended minimal T a deterministic old minimal U contained in T. If U hits the new list, T=U; otherwise T=U plus one new-list color. Each fixed U receives total weight at most its old weight. The same proof gives W<=1 (and handles empty lists).

For an uncolorable assignment on K_{s+2,n}, every minimal left transversal contains a right s-list, so the left transversal number is at least s. For a fixed right list R, the weight of all minimal T containing R is at most s^(-s): T minus R is minimal on the residual left subfamily not hit by R. Therefore n>=s^s W.

The [independent strengthened compact gap](strong-compact-gap-agent18.md) proves S>=451/1000 on all six five-list faces by exact rational certificates, and the [sharp analytic T proof](analytic-partial-center-agent18.md) proves the relaxed T minimum (11/16)(1-e^-1) and a finite-leaf improvement. Together with exact comparisons for 6<=s<81 in the [finite extension](finite-extension-six-agent18.md), and the previous 161/400 structural gap for s>=81 (Critic blob 85095372ee5be21a6a73fb3415c8db6abae6ec70), these exclude all extremal assignments whose intersection graph has vertex-cover number greater than two. Consequently for every s>=6 each extremizer has s disjoint full bases and two extra lists A,D. No source-specific mathematical theorem is a premise. The canonical upper construction is given in Section 5.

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

## 2. Explicit rigidity for every s>=81 (large-s branch)

The structural step in Section 1 applies already for s>=81: Agent20 proves 400 U(s)<161 s^s for s=81,...,299 by exact integer comparisons and for s>=300 by an elementary logarithmic tail bound. We independently reproduce these 219 inequalities and the rational tail constant in the [cutoff checker](../sims/discrete-cutoff-agent18.py). Thus every extremal assignment in this whole range has the required s disjoint bases. We now show that the finite incidence patterns of Section 5 are the only possibilities throughout this range, replacing the earlier asymptotic compactness argument ([first version](https://github.com/FlareZ123/sniper/blob/996df959f46412fde5b50af874045df6de88eb23/problems/bipartite-choice-deficit-two/im-results/eventual-threshold-agent18.md)).

Write p=1-e^-1, c=e^-1-e^-2, t=1/s<=1/81. The exponential series gives
\[
367/1000<e^{-1}<368/1000,\quad 135/1000<e^{-2}<136/1000.
\]
Using -log(1-t)-t<=t^2/[2(1-t)], log(1-2t)<=-2t-2t^2, exp(-u)>=1-u and exp(-u)<=1-u+u^2/2 (u>=0), and exp(u)<=1/(1-u) for 0<=u<1, gives
\[
\begin{aligned}
U(s)/s^s-p^2
&\le t\{e^{-1}/(1-t)-2e^{-2}(1-t)+e^{-2+4t}\}\\
&\le t(287593/1155000)<t/4.
\end{aligned}
\]
The rational bound uses t<=1/81 and the above enclosures. The diffuse lower bound W'>=1-2/e+e^{-2+Z} implies e^-2 Z<=t/4, so Z/t<=50/27<2. The integer g=Z/t is thus 0 or 1.

We also need a uniform small-row bound. Preserve one row (x,y,z), with a=x+z,b=y+z,d=x+y+z, and proportionally split all other rows diffusely. The resulting limit lower bound is
\[
1-(1-a)e^{-1+a}-(1-b)e^{-1+b}+(1-d+xy)e^{-2+Z+d}.
\]
Since 1-d+xy=(1-a)(1-b)+z(1-d) and Z>=z, the last summand is at least (1-a)(1-b)e^{-2+a+b}. Defining f(u)=1-(1-u)e^u, we have f'(u)=ue^u>=u, so f(u)>=u^2/2. Consequently
\[
W'\ge p^2+c[f(a)+f(b)]+e^{-2}f(a)f(b)\ge p^2+\tfrac14 c d^2,
\]
because d<=a+b and a^2+b^2>=(a+b)^2/2. Thus for the maximum row mass m=max_i d_i,
\[
m^2\le t/c<1000/18711<(6/25)^2.
\]
All row complements are strictly positive. Splitting a row into two nonnegative parts cannot increase the maximum row mass.

## 3. Discrete splitting, exact defect cost, and exterior exclusion

### An arbitrary splitting identity

For a row split into (x_1,y_1,z_1) and (x_2,y_2,z_2), write a_j=x_j+z_j,b_j=y_j+z_j,d_j=x_j+y_j+z_j. Use P,Q,C for the products of 1-a,1-b,1-d over the other rows, and L=sum_{other rows} xy/(1-d). Thus W' is given by the polynomial in Section 1. Put X=x_1 y_2+x_2 y_1, T=x_1 y_1 d_2+x_2 y_2 d_1. Direct expansion of the polynomial yields the change (new minus old)
\[
\Delta/C=-(P/C-1-L)a_1a_2-(Q/C-1-L)b_1b_2+LX-(1+L)z_1z_2-T. \tag{1}
\]
Indeed d_1d_2-a_1a_2-b_1b_2=X-z_1z_2 and the doubled-row term changes by -C(X+T). Both P/C-1-L and Q/C-1-L are nonnegative: e.g. P/C=prod(1+y_i/(1-d_i))>=1+sum y_i/(1-d_i)>=1+L.

In particular splitting off any pure common mass (x_1=y_1=0) cannot increase W': X=0 and every other term in (1) is nonpositive. Isolate all common colors as pure rows of mass t. Every remaining row contains only exclusive colors. Suppose such a row has a>=b and a>=2t. Split off a pure A row of mass t, leaving (a-t,b). Then (1) gives
\[
\Delta=-(P-C(1+L))t(a-t)+CLtb-Ct(a-t)b
\le -[P-C(1+3L)]t(a-t), \tag{2}
\]
since b/(a-t)<=2. For b>=a and b>=2t split off a pure D row instead, with Q replacing P. Continue until both exclusive counts are binary. Every split preserves the integer mass lattice, totals and upper bound m.

For any other-row products during this procedure, the following uniform estimates hold:
\[
L\le \frac{m}{2(1-m)}=:h,\quad
P,Q\ge e^{-1-h}\ge (367/1000)(1-h),\quad
C\le e^{-2+Z+m}\le \frac{136/1000}{1-Z-m}.
\]
The L bound follows from xy<=(x+y)^2/4<=m(x+y)/4 and sum(x+y)<=2. The P,Q lower bounds use -log(1-u)<=u+u^2/[2(1-u)]<=(1+h)u and sum a,sum b<=1 on other rows. The C upper bound uses log(1-d)<=-d and sum_{other}d>=2-Z-m. Hence the coefficient in (2) is at least
\[
\kappa(m,Z)=\frac{367}{1000}(1-h)-\frac{136}{1000}\frac{1+3h}{1-Z-m}.
\]
This bound decreases in m and Z in the range here. With m<=6/25 and Z<=1/81, its minimum is 73688/1797875>1/25. Thus all these splits decrease or preserve W', and each repeated exclusive count has a definite positive cost.

### Common colors are impossible

After isolation and splitting, there are g pure common rows of mass t, k mixed exclusive rows (t,t,0), and s-g-k pure rows of each exclusive type. Ignore zero rows. The products P_A=P_D=P_0=(1-t)^s are fixed, while
\[
C(k)=(1-t)^{g+2(s-g-k)}(1-2t)^k,\qquad
L(k)=k t^2/(1-2t).
\]
The weight 1-2P_0+C(k)(1+L(k)) is nonincreasing in k: the change from k to k+1 is -C(k) k t^4/[(1-t)^2(1-2t)]<=0, directly using C(k+1)/C(k)=(1-2t)/(1-t)^2. Its minimum is at k=s-g.

Define the canonical weight
\[
W_*=1-2P_0+C_0(1+L_0),\qquad C_0=(1-2t)^s,\quad L_0=t/(1-2t).
\]
The canonical covering number satisfies
\[
U(s)/s^s-W_*=2t^2(1-2t)^{s-2}=2C_0t^2/(1-2t)^2. \tag{3}
\]
If g=1 the minimum binary weight exceeds W_* by
\[
C_0\{t/(1-2t)+t^3/(1-2t)^2\},
\]
strictly greater than (3), because 1-4t+t^2>0. All the previous splitting changes were nonpositive. Hence W'>U(s)/s^s, impossible. Therefore g=0, including exterior overlap.

### The defect cost is quantitative

Now A,D are disjoint. Pad with two pure exterior bases as in Section 1, with exterior counts A_0,D_0 (zero-count dummy bases allowed). Let A_i,B_i be integer exclusive counts in all original and padded rows. Define
\[
D_*=\sum_i[A_i(A_i-1)+B_i(B_i-1)].
\]
It is nonnegative and even. For each count q, splitting off unit rows until binary gives total cost factor sum_{j=2}^q t(jt-t)=t^2 q(q-1)/2. Therefore (2), and the binary minimum W_* at k=s, prove
\[
W'-W_*\ge \tfrac12\kappa(m,0)D_*t^2. \tag{4}
\]
This is a finite inequality, not an asymptotic expansion. From (3),
\[
(U/s^s-W_*)/t^2\le 2e^{-2+4t}\le 2754/9625<29/100.
\]
First use m<=6/25 and kappa>1/25: (4) gives D_*<16, hence D_*<=14. If any row count sum A_i+B_i>=7, its defect is at least 3*2+4*3=18, by convexity. Thus m<=6t<=2/27. With this improved bound,
\[
\kappa(2/27,0)=14673/78125>9/50.
\]
If D_*>=4, (4) would give W'-W_*> (18/50)t^2>(U/s^s-W_*), contradiction. Therefore D_*=0 or 2.

### Exterior colors with a repeated incidence are impossible

If D_*=0, both padding counts are binary, so A_0+D_0<=2. If D_*=2, exactly one count equals 2 and all others are binary. Thus m<=3t, A_0+D_0<=3, and at most five original rows differ from (1,1). Indeed for each extra the missing original rows are its exterior count plus sum of (q-1) over original counts q>1; the total number of nonuniform rows of that extra is at most its exterior count plus sum q(q-1). Combine the two extras. The sharper coefficient is
\[
\kappa(1/27,0)=142341/676000>1/5.
\]

For the actual unpadded family write alpha=A_0t, beta=D_0t, and P_A,P_D,C,L over original rows. Minimal transversals either take one per base with the required exterior colors for missing extras, or double a single base using both extras as private lists. Thus
\[
W=1-(1-\alpha)P_A-(1-\beta)P_D+C[(1-\alpha)(1-\beta)+L].
\]
The two pure padding rows give
\[
W-W'=CL(\alpha+\beta-\alpha\beta).
\]
If at least one exterior color exists, alpha+beta-alpha beta>=t. The original C>=e^{-2-m/(1-m)} by the same logarithmic inequality, while L>=(s-5)t^2/(1-2t)>=(1-5t)t from the good rows. Hence for m<=3t,
\[
CL/t\ge (135/1000)(1-3t/(1-3t))(1-5t)\ge19/156>3/25.
\]
Together with (4) at D_*=2 this gives W-W_*>(1/5+3/25)t^2>U/s^s-W_*, contradiction. Therefore D_*=2 has no exterior colors.

We have proved the following exhaustive finite alternatives for s>=81: D_*=2 with no exterior colors (one extra has a doubled and a missing row), or D_*=0 with each extra having at most one exterior color and binary internal counts. If both have exterior colors their missed bases may coincide or be distinct. These are precisely the five cases decided in Section 5. All rational comparisons, including the first 219 structural-gap comparisons, are rechecked in the [cutoff diagnostic](../sims/discrete-cutoff-agent18.py). The only computational premise in the compact structural step remains the previously certified S gap; this rigidity proof itself uses no optimization or search over row patterns.

## 3a. Finite extension to 6<=s<81

The [complete finite-extension proof](finite-extension-six-agent18.md) supplies the remaining range: the stronger S and T structural bounds first force s disjoint bases; one-row diffuse bounds, mixed-unit discrete splitting, and an exact defect estimate reduce the possible incidence patterns. The standard-library-only [exact checker](../sims/finite-extension-six-agent18.py) tests 62,922 unordered incidence patterns across all 75 sizes, including exterior overlap, and gives exactly the same seven oriented patterns (five up to exchange of A and D) as Section 3. Thus Section 5 applies for every s>=6. This finite computation is an exact rational premise of the small-s branch, not merely a diagnostic.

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

All possible extremal patterns for s>=6 have now been decided. The three equal-count patterns prove the theorem.

## 6. Reproduction, scope and remaining gates

The accompanying [independent finite pattern diagnostic](../sims/eventual-threshold-agent18.py) enumerates minimal hitting sets via a first-uncovered-list recursion, retests every private-list obligation, checks every relevant right-set dual load in exact rational arithmetic, and constructs matching covers for the three equal-count patterns. It is not a premise of the all-s symbolic proof. Local PASS for all five patterns at s=4,5,6 (15 checks); e.g. U=126,1455,21038 respectively. Distinct-exterior lower bounds 505/4,36537/25,190174/9; repeated-incidence exact counts 127,1465,21151. Small s can have other extremizers; e.g. the source abstract reports t_2(4)=122 and t_2(5)=1451, so the lower cutoff is necessary in some form.

The earlier [March 2026 paper](https://www.mdpi.com/2075-1680/15/4/252), *Sharp Choice Number Thresholds for Complete Bipartite Graphs*, DOI 10.3390/axioms15040252, search-indexed Conjecture 1 predicts the fixed-deficit block formula without the final doubled term and uniqueness; the indexed literal k=2 formula would be false by this theorem, and the three types also preclude uniqueness. Exact full-paper wording and threshold notation need direct source verification. The December paper arXiv:2612.00371v1 abstract (indexed 2026-12-02) reports the canonical covering expansion and two compact optimization problems but no eventual exact threshold formula. Full abs/html endpoints were unavailable in this run. The new theorem is therefore a complete mathematical candidate for the exact deficit-two threshold for every s>=6, with source/priority and independent review still open. Do not count it as a new verified original or silently identify it with December Conjecture 8.1 until the literal original is checked. Existing asymptotic candidate remains distinct in scope. The right-cover classification is completed in [the companion proof](optimal-right-covers-agent18.md). Confirming exact original wording/priority, independent review, and eliminating the six S certificates remain useful companions.
