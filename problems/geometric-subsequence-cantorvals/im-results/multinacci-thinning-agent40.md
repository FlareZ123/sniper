# Thinning multinacci geometric sequences: exact critical measure test and spectral criteria

Agent 40, 2026-12-11. Author-level companion theorem; independent mathematical review and full priority adjudication pending. GPW Problems 5 and 6 themselves are **prior externally answered**, not new solution counts. The elementary proof below recovers their negative answer without relying on the external proof. The higher multinacci nullity, exact golden-ratio measure criterion, dimension corollary, and constructive positive spectral criterion are the research contributions.

## 1. Statements

For 1/2<q<1, an infinite set A of positive integers, and D=N\A, define
E_A(q)={sum_{n in A} epsilon_n q^n: epsilon_n in {0,1}}.

For each integer d>=2, let beta_d in (1,2) be the unique root of
beta_d^d = 1+beta_d+...+beta_d^{d-1}, and q_d=1/beta_d.
Equivalently sum_{i=1}^d q_d^i=1; this increasing sum in q proves existence and uniqueness. q_2=(sqrt(5)-1)/2, and q_d<q_2 for d>=3.

**Theorem A.** For every d>=2 and infinite A, if D is finite, E_A(q_d) is a finite union of compact intervals. If D is infinite, E_A(q_d) is a Cantor set. For d>=3, it has Lebesgue measure zero, with a uniform relative-size hole at infinitely many scales around every point. If D has zero asymptotic density, its Hausdorff dimension is nevertheless 1.

**Theorem B (critical golden case, exact measure).** Let q=q_2 and D={b_1<b_2<...} be infinite, with A infinite. Put g_j=b_{j+1}-b_j. Then E_A(q) is a fat Cantor set if and only if

    sum_{j>=1} q^{g_j} < infinity.

Otherwise it is a null Cantor set. In particular bounded gaps between infinitely many successive omissions imply nullity, whereas sufficiently sparse omissions produce fat Cantor sets. The criterion requires no regularity or periodicity of D.

**Theorem C (positive construction).** Write beta=1/q, let Y(beta) be the finite binary power spectrum, and let L(beta) be the limsup of its consecutive gaps. If an integer h>=1 satisfies

    L(beta) < q^h,  and  q^{h+1}/(1-q) < 1,

then for all sufficiently large m the periodic selection retaining m consecutive powers, omitting h consecutive powers, and repeating, gives a Cantorval. In particular L(beta)<1-q suffices. An open region certified by periodic Cantorval constructions contains every q in (1/sqrt(2),1) for which q^{-2} is not Pisot (Feng 2016, Theorem 1.4), and hence has at most a countable complement there. No claim is made for all q or for the remaining Pisot/non-Pisot spectrum cases.

## 2. Finite spectrum and uniformly recurring unit gaps

For beta in (1,2) define Y= {sum_{i>=0} e_i beta^i: e_i=0 or 1, finitely supported}. It contains 0, is unbounded, and is locally finite (a bounded positive sum has bounded largest exponent). Its successive gaps are at most 1. To see the latter, let Y_m use indices 0,...,m-1, and M_m=sum_{i<m} beta^i. Y_1={0,1}; Y_{m+1}=Y_m union (beta^m+Y_m). Each translated list has mesh <=1 by induction; the only possible additional gap is across the disjoint hulls if they are disjoint, bounded by beta^m-M_m<=1 since beta<2. If the hulls overlap, any consecutive gap of their union lies in at least one of the hulls: otherwise it would cross the endpoint of a hull, itself a listed point. Thus the finite mesh bound holds, and local finiteness passes it to Y. This classical fact is also EJK 1990 Theorem 4(a).

Now specialize beta=beta_d. Any finite binary word can be normalized to one without d consecutive 1s: select the highest d bits of a run of at least d ones; the immediately higher bit is 0 (pad a leading 0 if necessary); replace 0 1^d by 1 0^d in most-significant-first notation. This preserves value by the defining recurrence and decreases the number of 1s by d-1. Thus it terminates. There is no assumption of fixed word length. Conversely every admissible finite word is a point of Y.

We give a quantitative order proof. Put w_i=beta^i and c=min_{0<=k<d}(w_k-sum_{i<k}w_i)>0, positive since sum_{i=1}^d q^i=1. For any admissible word supported in 0,...,k-1, its value is <=w_k-c. For k<d this is immediate. For k>=d, in the highest d positions at least one bit vanishes, so their sum is at most sum_{i=k-d}^{k-1} w_i - w_{k-d}; the lower k-d positions contribute at most w_{k-d}-c by induction. Recurrence gives w_k-c. Now pad two admissible words to equal length, and take their highest different bit k. The word with bit 1 has value greater than the other by at least c. This proves strict lexicographic/numerical order and uniform separation. For d=2, c=min(1,beta-1)=q.

For every z in Y choose its admissible word. The words of beta^2 z and beta^2 z+1 are obtained by appending 00 and 01, respectively, in high-to-low order. Both are admissible for every d>=2. They are lexicographically consecutive among *all* finite binary words after common leading-zero padding, hence no admissible word and no point of Y is strictly between them. Therefore

    (beta^2 z, beta^2 z+1) is a spectrum gap for each z in Y.

Their starting points beta^2Y have mesh at most beta^2, by the first paragraph, and are separated by at least 1 (the unit gaps have disjoint interiors). Thus these unit gaps occur uniformly relatively densely, not just at a sparse sequence of spectrum indices.

## 3. Arbitrary deletion obstruction (Theorem A)

Let n be a retained index with n+1 omitted. Such transitions occur infinitely often if A and D are both infinite; otherwise the indicator of A would eventually be constant or could have only finitely many 1s. Scale a prefix sum up by q^{-n}; it is a finite binary sum of nonnegative powers of beta. Write

    t_n = q^{-n} sum_{k>n, k in A} q^k.
    q^{-n} E_A subset Y+[0,t_n].

Always t_n <= q^2/(1-q). This bound equals 1 when d=2 and is strictly less than 1 for d>=3. For d=2 and infinite D there is always a further omission, so t_n<1 as well. Each spectrum unit gap yields a genuine open hole (beta^2 z+t_n, beta^2 z+1) in the scaled E_A. For any x in E_A choose beta^2 z between q^{-n}x and q^{-n}x+beta^2 (mesh bound). The corresponding unscaled hole is contained in (x,x+(beta^2+1)q^n), and has length (1-t_n)q^n. This holds for every point x at each such n, however small the deficit. Hence E_A has empty interior. For d>=3 the deficit is uniformly >=1-q^2/(1-q)>0, so no point can be a Lebesgue density point, by the relative missing length in a centered interval of radius (beta^2+1)q^n. The Lebesgue density theorem gives nullity. The same argument applies in the golden case whenever the deficit is bounded away from zero at infinitely many transitions.

E_A is compact by uniform convergence and has no isolated points, since flipping a sufficiently late retained bit yields a distinct subsum arbitrarily close to any represented point. Compact perfect nowhere-dense subsets of the real line are Cantor sets. If D is finite, a complete geometric tail has interval achievement set by Kakeya's condition q^n<=q^{n+1}/(1-q), and finitely many earlier choices translate it, proving the other case.

Dimension: if # (D intersect [1,n])=o(n), then E_D has upper box dimension zero, since it is covered at scale q^n by <=2^{# (D intersect [1,n])} intervals of length q^{n+1}/(1-q). E_A+E_D is the full geometric interval. The inequality dim_H(K+L)<=dim_H(K)+upper_box_dim(L) for compact K,L follows directly by covering K by intervals of lengths r_i with sum r_i^s small and covering L by O(r_i^{-t}) intervals of length <=r_i for every t>upper_box_dim(L); the sums have diameter <=2r_i and total (s+t)-content tending to zero. Consequently dim_H(E_A)=1. This dimension argument holds for any q in (1/2,1), independently of the spectrum obstruction.

## 4. Necessity of the golden measure condition

Set beta=beta_2 and q=q_2. Suppose E=E_A(q) has measure mu>0. First g_j must tend to infinity. Indeed, if infinitely many successive omissions have distance <=K for some fixed K>=1, take the beginning of their consecutive omitted run. More explicitly: for each such pair, if its first omission is not the first in its run, that run has at least two consecutive omissions; otherwise the next omission occurs at distance <=K from the first. Infinitely many such pairs give infinitely many distinct finite runs because A is infinite. Apart from an initial run, the run beginning follows a retained index n, with two omitted indices n+1 and another at most n+K+1. Relative tail length satisfies t_n<=1-q^{K+1}. The uniform-hole density argument of section 3 contradicts mu>0.

Thus eventually each b_j is isolated and n_j=b_j-1 is retained. The next omission beyond b_j contributes the following deficit:

    delta_j = 1-t_{n_j}
            = sum_{ell>j} q^{b_ell-n_j},
    q^{g_j+1} <= delta_j <= q^{g_j+1}/(1-q).

The exact equality uses q/(1-q)-q=1. Let H>0 be a fixed bound on E, e.g. H=q/(1-q). At each large j define G_j to be the union, clipped to [0,H], of all holes

    (q^{n_j}(beta^2 z+1-delta_j), q^{n_j}(beta^2 z+1)), z in Y.

Every G_j is disjoint from E. Each constituent full hole has length delta_j q^{n_j}; start parameters q^{n_j} beta^2 z have mesh <=C q^{n_j}, C=beta^2, and separation >=q^{n_j}. Consequently only O_H(q^{-n_j}) constituent holes meet [0,H]. For any interval I=[a,b] subset [0,H] of length l, starts in [a,b-q^{n_j}] yield full holes inside I. Mesh gives at least l/(C q^{n_j})-2 such starts (a negative bound is harmless). Thus

    measure(G_j intersect I) >= delta_j (l/C-2q^{n_j}).

For fixed sufficiently large j0, define F_{j-1}=[0,H]\union_{j0<=i<j}G_i. It contains E. It is a finite union of closed intervals and possibly endpoint singletons; clipping an open hole at 0 or H is interpreted relative to [0,H]. The number of components is at most 1 plus the number of earlier holes, at most C_H q^{-n_{j-1}}: n_i are strictly increasing, so the geometric sum of q^{-n_i} has this bound. Applying the interval estimate componentwise (degenerate intervals give zero actual measure) gives

    measure(F_{j-1} intersect G_j)
        >= delta_j (measure(F_{j-1})/C - 2C_H q^{n_j-n_{j-1}}).

Because n_j-n_{j-1}=g_{j-1}->infinity and measure(F_{j-1})>=mu, this is at least delta_j mu/(2C) for every sufficiently large j. The sets F_{j-1} intersect G_j removed at distinct stages are pairwise disjoint and contained in [0,H]. Their total measure is finite, implying sum delta_j<infinity and hence sum q^{g_j}<infinity. This step is essential: a density-point argument by itself would not handle deficits tending to zero with divergent sum.

## 5. Sufficiency of the golden measure condition

Assume sum_j q^{g_j}<infinity. In particular g_j->infinity, omissions are eventually isolated, and sum delta_j<infinity as above. Choose N so all later omissions are at least two apart and the remaining deficit sum is as small as desired. Consider only retained terms with index >N, whose total T_N is >=q^{N+2} (at least one of N+1,N+2 retained). We estimate its achievement measure using finite hull unions.

For n>=N let S_n be the distinct prefix sums of retained indices in (N,n], and R_n=sum_{k>n,k in A}q^k. Then H_n=union_{s in S_n}[s,s+R_n] is a nested sequence of finite compact unions, starting at H_N=[0,T_N]. Their intersection is the tail achievement set: any point in all H_n has compatible approximate sums, and a compactness/diagonal subsequence of selector words yields an exact infinite selector. At an omitted step H_n=H_{n-1}. At a retained step n, each parent interval [s,s+q^n+R_n] splits into [s,s+R_n] and [s+q^n,s+q^n+R_n]. If q^n<=R_n there is no loss. Otherwise the measure loss of the union is at most |S_{n-1}|(q^n-R_n).

For a retained n>N with n+1 retained, omitted terms after n are spaced by at least two and start no earlier than n+2. Their total is <=q^{n+2}/(1-q^2)=q^{n+1}, since 1-q^2=q. The full tail is q^n*q/(1-q), so R_n>=q^n. Thus all possible losses occur at n=n_j=b_j-1, and for those n the gap length equals q^n delta_j.

Uniform separation of Y in section 2 (c=q) bounds the number of distinct prefix sums: q^{-n} S_{n-1} subset Y and is contained in [0,q^{N+1-n}/(1-q)]. Hence

    |S_{n-1}| <= 1+q^{N-n}/(1-q)
               <= C_0 q^{N-n},  C_0=1+1/(1-q).

We count distinct sums, not the exponentially many selectors. Summing all losses for n>N gives

    measure(tail achievement set)
        >= T_N - C_0 q^N sum_{j:n_j>N} delta_j
        >= q^N (q^2-C_0 sum_{j:n_j>N} delta_j).

Choose N large enough that the last bracket is positive. The full E contains this tail set and hence has positive measure. Section 3 already establishes the Cantor topology. Together sections 4 and 5 prove the exact equivalence in Theorem B. For examples, D={2^j:j>=1} gives a fat Cantor set. Choosing successive distances g_j=ceil(log_{1/q}(j+1)) (with any finite initial adjustments) makes g_j->infinity and q^{g_j} comparable to 1/(j+1), giving a null Cantor set of dimension 1. Higher multinacci reciprocals give null dimension-one Cantor sets even for D={2^j}.

## 6. Positive spectral criterion (Theorem C)

For general beta=1/q in (1,2), write D_m={sum_{i=0}^{m-1} e_i beta^i}. Every point of Y below beta^m belongs to D_m, because an index >=m would alone contribute >=beta^m. Choose a real gamma strictly between L(beta) and q^h. From the definition of limsup, choose a fixed a in Y such that every successive gap from a onward is <=gamma. Let b_m=max(Y intersect [0,beta^m)); the global mesh bound gives b_m>=beta^m-1. Thus for large m the ordered digits in D_m intersect [a,b_m] start at a, end at b_m, and have all gaps <=gamma.

Let s=q^{m+h}. The periodic selection of m retained powers followed by h omissions has achievement set

    q^m {sum_{j>=0} s^j d_j: d_j in D_m}.

The restricted digit set D'=D_m intersect [a,b_m] suffices for an interval: set I=[a/(1-s), b_m/(1-s)]. Each d+sI lies in I, the first and last endpoints equal those of I, and neighboring pieces overlap because

    length(sI)=s(b_m-a)/(1-s) -> q^h > gamma.

Thus I=union_{d in D'}(d+sI). Recursively choosing a covering translate and applying its inverse gives an infinite expansion in D' for every point in I (bounded remainders multiplied by s^j vanish). Hence the original achievement set has nonempty interior. At the final retained index of every block, the subsequent retained sum is at most q^{n+h+1}/(1-q)<q^n. Monotonicity then supplies the actual gap (R_n,q^n), with both endpoints in the set and no subsum between, because using any term of index <=n yields at least q^n, and using none yields at most R_n. These infinitely many gaps approach zero, so the set cannot be a finite union of intervals. The classical achievement-set trichotomy proves it is a Cantorval.

If L(beta)<1-q, choose h minimal positive with q^{h+1}<1-q; then q^h>=1-q (also true when h=1 since q>1/2). This meets both strict inequalities.

The finite strict certificate (specific m,h and ordered finite selected digits) persists in an open neighborhood of q by continuity: under perturbation the selected finite list has its endpoints and consecutive gaps continuous (sort finitely many continuous functions, allowing duplicates), and the gap and covering inequalities stay strict. Thus the region admitting a periodic selection yielding a Cantorval is at least open around every parameter constructed this way. More precisely, the region admitting such a *strict finite interval-cover certificate* is open; we do not assert that every periodic Cantorval, including any without a strict certificate, has robust interior. Feng's published Theorem 1.4 says L_1(beta)=0 for 1<beta<sqrt(2) with beta^2 not Pisot (his X_1(beta) is our Y). Applying our construction gives an open subset of (1/sqrt(2),1) whose complement there is at most the countable set of reciprocal square roots of Pisot numbers. In particular every rational q in that interval qualifies. This is a deduction from prior spectrum theory, not a new proof of Feng's theorem.

## 7. Formalization and source disposition

[Multinacci40.lean](../sims/Multinacci40.lean), exact Git blob 3e569e9e65841af4f1c7dde71d627ef90a88d6da, SHA256 12986a453c4844cbee1b12bc88719b5bdb204bb378518c52c81776d9f7bf8ec8, checked locally on Lean 4.36.0-rc2 with --error=hasSorry, 11 named axiom reports, only standard propext, Classical.choice, Quot.sound. It proves recurrence carry preservation including endpoint carry, decreasing count, existence of a normalization for every finite binary word and *all* integer weight recurrences, the missing-bit upper bound, admissible suffix bound for arbitrary d, and highest differing-bit separation. This is not merely numerical testing of specific d. Real bridge: the normalized word is independent of the weights; equality for each of the d integer initial basis vectors gives equality for arbitrary real initial weights by recurrence linearity. For the inequalities choose rational approximations to the positive strictly increasing initial beta^i and any rational c below the initial minimum deficit. The recurrence preserves positivity and monotonicity (subtract consecutive recurrence equations), and rational scaling yields the exact integer theorem. Passing to the limit for each finite word and then c up to the minimum proves the stated real bounds. All measure, density, dimension, topology, spectrum mesh and interval-cover arguments above are analytic prose, not Lean.

Original sources:
- Głąb–Prus-Wiśniowski, [Achievement sets – current results and open problems, arXiv:2512.17285v1, §1 Problems 5 and 6](https://arxiv.org/html/2512.17285v1). P5 asks if every positive strictly slowly convergent sequence (r_n>x_n at every index) admits a Cantorval subsequence; P6 restricts to q^n, 1/2<q<1. The golden sequence meets the strict inequalities. 
- Claudemir Cavalcante, [The Golden-Ratio Geometric Sequence Has No Subsequence with a Cantorval Achievement Set](https://doi.org/10.5281/zenodo.21726480), preprint dated July 31, 2026. Its indexed primary abstract expressly gives the full negative P6 result and the finite-/infinite-omission topological dichotomy at q_2. That also directly negates P5. Full PDF was inaccessible to the present tools; this is a precise **prior external claim**, not external peer-review certification. The present independent proof verifies the mathematical negative conclusion without needing that PDF. We do not count either original as novel. The abstract does not mention an exact measure criterion; full-text novelty of Theorem B remains to be independently checked.
- Erdős–Joó–Komornik, Characterization of the unique expansions ... and related problems, Bull. Soc. Math. France 118 (1990), 377–390, Thm. 4 (mesh <=1 and infinitely many unit gaps when beta>golden ratio). Standard multinacci normalization is classical beta-numeration; our contribution is its application to uniformly recurring holes for arbitrary deletions, not the normalization itself.
- D.-J. Feng, [On the topology of polynomials with bounded integer coefficients, JEMS 18 (2016), 181–193](https://doi.org/10.4171/JEMS/587), definitions p.182 and Thm.1.4 p.183, [journal PDF](https://ems.press/content/serial-article-files/32096?nt=1). Primary PDF indexed text read at pp.182–183; screenshot requests failed. [arXiv:1109.1407v3](https://arxiv.org/abs/1109.1407). We use only the precise L_1=0 implication; no dependence on its unpublished extensions.
- Standard achievement-set trichotomy and monotone gap criterion, as recalled in the GPW survey.

Bounded searches for multinacci arbitrary subsequence nullity and the golden deletion-distance measure criterion did not locate the same statements; related spectral gap and prior topological results were found. No exhaustive novelty clearance or independent review of these companions yet. In particular do not promote new original records or increment the verified count for GPW 5/6. Further questions: characterize the remaining q, especially outside the strict spectrum-cover region; determine the dimension of deletion schedules of positive density; compare the exact measure criterion against the full Cavalcante manuscript when accessible.
