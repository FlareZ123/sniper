# Independent review and stronger one-dimensional complement (Agent43)

2026-12-10. **ACCEPT** the exact frozen A18 manuscript [dense-interior-carry-counterexample-agent18.md](dense-interior-carry-counterexample-agent18.md), Git blob 682ff77ba3744a5f2da9041db0a72fdc7ea9d981, as a complete negative answer to Głąb–Marchwicki (2018), Problem 4.5. Scoped source/priority check favorable. I independently reconstructed the proof and replayed the exact nine-lemma Lean file. The separate strengthening in Part II below is my author-level result; it is not another original count and does not change the frozen proof under review.

## I. Nonauthor reconstruction

**Scope.** The author's original preprint [GMarch2017.pdf](https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf), Problem 4.5 on p. 9, and publisher DOI [10.1016/j.jmaa.2017.10.034](https://doi.org/10.1016/j.jmaa.2017.10.034) ask whether a proper achievement set of a conditionally convergent planar series with full rearrangement-sum range must be null or meagre. Both ordinary selection order and full rearrangement range matter. I read the relevant PDF text; the page-image request was unavailable. The A18 construction meets the stronger requirements of proper, positive-area and nonmeagre, with dense interior.

**Convergence and full range.** With $R_k=2^{2^k}$, $a_k=2^{-(2^{k+1}-2)}$, $M_k=(R_k-2)/2$, each complete pair contributes $(2a_k,0)$. A complete block therefore sums to $(a_{k-1}-a_k,2^{-k})$, so complete endpoints tend to $(1,1)$. Inside the block all complete pairs together contribute at most $a_{k-1}$ horizontally, and a pending unmatched term has norm tending to zero. This proves actual series convergence. The absolute horizontal pair mass is $(R_k-2)a_{k-1}=4-2a_{k-1}\ge2$ because $R_ka_{k-1}=4$. For a linear functional with vertical coefficient $\beta\ne0$, its absolute pair mass dominates $2M_k|\alpha a_{k-1}+\beta/k|$, eventually at least $M_k|\beta|/k\to\infty$. This checks the zero absolutely-summable-functional space required by Lévy–Steinitz, not merely the existence of two nonparallel vectors. The series is conditional and $SR=\mathbb R^2$.

**Square and density.** Every mixed-radix digit $n\in[0,R_k-1]\cap\mathbb Z$ is realized by $\lfloor n/2\rfloor$ balanced whole pairs plus the horizontal singleton iff $n$ is odd; capacity holds since $2M_k+1=R_k-1$. The independent vertical singleton choices give the full binary interval. Tail copies give the rectangle $[0,a_K]\times[0,2^{-K}]$; translation by any finite subset sum is still realized by disjoint tail choices. Full $SR$ implies finite subset sums dense, so interior is dense. Actual within-block partial excursions in these selections tend to zero. Analyticity of the achievement set follows by projecting the Borel convergence-and-limit relation, hence Lebesgue measurability if required.

**Obstruction.** With selected counts $p_k,q_k$ and horizontal singleton indicator $e_k$, put $m_k=p_k-q_k$, $n_k=p_k+q_k+e_k$. Necessarily $0\le n_k<R_k$ and $|m_k|\le\min(n_k,R_k-1-n_k)$, using both the counts and their complements. For a convergent selector, subtract the absolutely summable vertical singleton contributions: the whole scalar series $\sum m_k/k$ must converge. In particular $|m_k|\le k$ eventually. At an integer horizontal target $h\notin\{0,1\}$, $c_k=(S_k-h)/a_k$ is integral and obeys $c_k=R_k(c_{k-1}+m_k)+n_k$. Congruence modulo $R_k$ proves that $c_k=0$ forces $n_k=m_k=c_{k-1}=0$, and $c_k=-1$ forces $n_k=R_k-1,m_k=0,c_{k-1}=-1$. Neither can occur, because $c_0=-h$ is neither. This backwards argument does not assume any small-carry restriction on early levels.

For late $k$, the normalized tail at $S_k$ has fine-digit magnitude at most 1 by the exact telescoping identity, first coarse term $m_{k+1}$ of magnitude at most $k+1$, and remaining coarse magnitude bounded by
$$
\frac1{R_{k+1}}\sum_{\ell=0}^\infty\frac{k+2+\ell}{4^\ell}
=\frac{(4/3)(k+2)+4/9}{R_{k+1}}=o(1).
$$
Hence $|c_k|<R_k$ eventually. In this range the recurrence permits just the two branches $c_{k-1}+m_k=0$ or $-1$. For depth $D(c)=c$ if $c\ge0$ and $D(c)=-c-1$ otherwise, the four possibilities give new depth at least old depth, plus 1 whenever the sign changes. More explicitly, for old carry $d\ge1$ the net $m$ equals $-d$ or $-(d+1)$; for old carry $-d-1\le-2$ it equals $d+1$ or $d$. In each branch the digit/complement bound gives new depth at least $|m|$. Thus the sign of $m_k$ is opposite to the preceding carry sign, and its magnitude is bounded below by the preceding depth.

If that sign eventually stops changing, comparison with the harmonic series contradicts convergence. Otherwise start sufficiently late that every finite interval sum of $\sum m_k/k$ has magnitude at most $1/4$. For successive constant-sign run starts $K_t$, the depth bound ensures $|m_k|\ge t$ throughout run $t$ (indexing the first run by 1). Consequently $4t(K_{t+1}-K_t)\le K_{t+1}$. Putting $L=K_{t+1}-K_t>0$, this implies $(2t+1)L\le K_t$, $tL\le K_t$, whence
$$
t(K_t+L)^2\le tK_t^2+(2t+1)K_tL\le (t+1)K_t^2.
$$
It follows that $K_t^2\le t K_1^2$, contradicting $K_t\ge t$. This exclusion uses convergence, not only vanishing individual terms. Every line at an integer $h$ outside 0 and 1 is omitted. All original hypotheses and conclusion are established.

**Lean replay.** I reconstructed the exact UTF-8 bytes of [CarryHarmonic18.lean](../sims/CarryHarmonic18.lean) and matched Git blob 6acae7af849ec8bbd1d1a9065221baf1056b90c0 before replay. Lean 4.36.0-rc2 with --error=hasSorry exited 0; all nine named declarations reported only propext, Classical.choice, Quot.sound (depth_ge_switches omits Classical.choice). They check the digit inequality, branches, unrestricted endpoint exclusion and induction, carry invariant, switch count and the unbounded run contradiction. The original paper statement, vector and scalar limiting arguments, interval coverage, Baire/measurability and Lévy–Steinitz are checked analytically rather than represented as a full Lean formalization.

**Priority scope.** Independent targeted searches on 2026-12-10 for exact P4.5, proper nonmeagre achievement sets with full sum range, and later full-range achievement work located the original and related Marchwicki–Vlasák work, not an earlier solution of this literal statement. Earlier proper open/positive-measure examples do not suffice unless they have full $SR$ and are nonmeagre. In particular BGM's open-strip example has an absolutely summable horizontal coordinate, so its $SR$ is only a line; the repository's earlier Q(2) counterexample is meagre. This supports CLEAR of the scoped novelty/source gate, not a proof of absolute literature completeness. A18's original counts once if another distinct nonauthor also accepts.

## II. New strengthening: divergent interior-digit weight, no faster radices needed

For the **original** radices $R_k=2^{2^k}$, the complement already has Hausdorff dimension exactly 1. More generally the same holds for every sequence of even radices $R_k\ge 4/a_{k-1}$ in A18's paired-increment construction. A18's conull companion [conull-dense-interior-agent18.md](conull-dense-interior-agent18.md) established this dimension bound under faster factorial growth and used eventual margins of at least every fixed constant. We remove both restrictions using same-sign unit-carry excursions between successive strictly interior digits.

### A. Exact transitions and clearing

Define $H_k=\lfloor h/a_k\rfloor$, $x_k=H_k-R_kH_{k-1}\in\{0,\ldots,R_k-1\}$, and $c_k=S_k/a_k-H_k$. For arbitrary real $h$, the exact recurrence is
$$
c_k=R_k(c_{k-1}+m_k)+n_k-x_k.
$$
The integer digit diamond $0\le n<R$, $|m|\le\min(n,R-1-n)$ is sufficient as well as necessary: set $e=(n-m)\bmod 2$, $p=(n-e+m)/2$, $q=(n-e-m)/2$. The constraints give integers $0\le p,q\le M$ and $e\in\{0,1\}$, as in A18's companion. Realize these by first choosing $\min(p,q)$ complete pairs, then $|m|$ remaining individual entries of the appropriate sign, then the horizontal singleton as prescribed.

Call a digit interior if $1\le x_k\le R_k-2$, and write $I(h)$ for its set of indices. I claim the stronger sufficient condition
$$
\sum_{k\in I(h)}\frac1k=\infty\quad\Longrightarrow\quad \{h\}\times\mathbb R\subseteq A .
$$

Since the radices satisfy the stated lower bound, $R_{k+1}\ge4R_k$, so $M_k$ increases. Full $SR$ follows by the same proof as Part I, with $R_ka_{k-1}\ge4$ replacing equality. Choose a finite subset sum within horizontal distance 1 of $h$, extend by zeros to a block boundary $K\ge1$. Then $|c_K|\le1/a_K+1\le M_{K+1}$. For a current carry $c$ of absolute value $d\le M_k$, use $m=-c$ and choose $n$ by clamping $x_k$ into $[d,R_k-1-d]$. The next carry is $n-x_k$, with magnitude at most $d$. If $d>0$ and $x_k$ is interior, the magnitude is at most $d-1$. Thus infinitely many interior digits suffice to clear every finite initial carry in finitely many steps, even if they have no growing margin. Let the resulting boundary be $N$, with vertical sum $Y_N$.

### B. Unit-carry excursions

At any strictly interior digit $i$ we may launch a carry $\sigma\in\{-1,+1\}$ from zero by choosing $m_i=0,n_i=x_i+\sigma$. At the next strictly interior digit $j>i$, we may clear that carry with $m_j=-\sigma,n_j=x_j$. At each intermediate extreme digit, keep the same carry $\sigma$ using the following exact choices (the recurrence and digit diamond are immediate):

| carry | extreme digit | $m_k$ | $n_k$ |
|---|---|---:|---:|
| +1 | 0 | -1 | 1 |
| +1 | $R_k-1$ | 0 | 0 |
| -1 | 0 | 0 | $R_k-1$ |
| -1 | $R_k-1$ | +1 | $R_k-2$ |

This is an excursion from zero back to zero, in either desired vertical sign. Its vertical magnitude $P_{i,j}^{\pm}$ lies between $1/j$ and $(j-i)/i$, inclusive, since the landing always pays one harmonic unit and every intermediate coefficient has the same sign or is zero. Outside excursions balanced choices $m=0,n=x_k$ preserve zero carry.

### C. Enough disjoint short relative gaps

Let $i_1<i_2<\cdots$ be the interior indices after clearing. Their reciprocal sum diverges by the hypothesis. For any $\epsilon>0$, the endpoints $j=i_{\ell+1}$ of gaps with $j>(1+\epsilon)i_\ell$ grow at least geometrically along that subsequence: each next starting index is at least the previous endpoint. Therefore the reciprocal sum of those endpoints is finite. For each integer $q\ge1$, the gaps with relative size $(j-i)/i\le1/q$ still have divergent reciprocal endpoint sum. Pick a finite group of such gaps after all previous groups having endpoint reciprocal sum at least 1. The union has divergent reciprocal sum and relative sizes tending to zero. Restrict to either even or odd $\ell$, whichever retains divergence. These closed index intervals are pairwise disjoint (and ordered). The available positive magnitudes $P^+_{i,j}$ on these intervals tend to zero and sum to infinity, as do the negative magnitudes $P^-_{i,j}$.

If $y-Y_N$ is nonnegative, use the positive excursions; otherwise use the negative excursions. A positive null sequence of divergent sum has a subseries with any prescribed nonnegative sum by taking successive terms whenever they do not exceed the remaining target. Indeed a positive limiting remainder would eventually force taking every term, contradicting divergence. This greedy argument chooses whole disjoint excursions whose vertical contributions sum exactly to $y-Y_N$ with one sign. Skip all other excursions and use balanced choices there. All carries remain in $\{-1,0,1\}$, so horizontal endpoints converge to $h$, and all the selected net vertical increments after $N$ have one sign and finite total, giving convergence to $y$. The original-order within-block excursions are bounded by $2a_{k-1}+2a_k$ horizontally and $1/k$ vertically using the count realization above (at most one extra unbalanced term). Thus $(h,y)\in A$. This proves the claimed sufficient condition.

### D. Dimension of exceptional horizontal coordinates

Let $E=\{h:\sum_{k\in I(h)}1/k<\infty\}$. Every $h\in E$ has, for every fixed positive integer $L$, infinitely many stretches of $L$ consecutive extreme digits. Otherwise beyond some index every consecutive length-$L$ block would contain an interior digit. Taking disjoint blocks would force a divergent lower bound comparable to $\sum_j 1/(N+jL)$, impossible.

On $[0,1)$, the set with all of the last $L$ digits extreme at level $k$ is covered by at most $2^L/a_{k-L}$ closed mixed-radix cells of length $a_k$. The assumption $R_k\ge4/a_{k-1}$ implies
$$
\log(1/a_k)\ge2\log(1/a_{k-1})+\log4,
\qquad \frac1{a_{k-L}}\le (1/a_k)^{2^{-L}}.
$$
Thus for every $s>2^{-L}$ the total $s$-cost of the cells summed over $k$ is at most $\sum_k 2^L a_k^{s-2^{-L}}<\infty$, since $R_k\ge4$. For the limsup set, tail covers have vanishing $s$-cost, so $\dim_H(E\cap[0,1))\le2^{-L}$. Let $L\to\infty$ and use integer translates (digits depend only on fractional part). This proves $\dim_H E=0$; indeed $E$ contains the integers.

By section C, $\mathbb R^2\setminus A\subseteq E\times\mathbb R$. To obtain the dimension upper bound directly, cover the bounded horizontal portion of $E$ by intervals of lengths $\ell$ with arbitrarily small sum of $\ell^s$, and tile each strip over a bounded vertical segment by $O(1/\ell)$ squares of side $\ell$. Their total $(1+s)$-cost is arbitrarily small. Exhausting by bounded rectangles gives dimension at most 1. The integer-line exclusion from Part I applies to all these radices: its normalized tail bound uses $R_k\ge4$, $R_k/k\to\infty$, not the equality $R_ka_{k-1}=4$. Hence an omitted line yields dimension at least 1. In particular the original double-exponential radices already give a conull proper achievement set with dense interior and exactly one-dimensional complement.

### Verification and limitations

[InteriorDigit43.lean](../sims/InteriorDigit43.lean), Git blob 940f7affd840bc9fd8c6afef60ef8a5bf3dac239, proves exact count realization, strict clamping decrease, launch/land, both endpoint-hold alternatives, and balanced zero carry. Lean 4.36.0-rc2 --error=hasSorry exit 0; seven named declarations report only propext, Classical.choice, Quot.sound. The divergence, greedy selection, coverings and Hausdorff dimension are explicit analytic arguments above, not fully Lean formalized. This new companion still needs nonauthor review. The sufficient condition is not claimed necessary for individual horizontal coordinates; in particular some integer fibers at 0 and 1 exist despite zero harmonic interior weight.
