# Sharp polynomial growth and non-holonomicity for horizontally subdivided shifted-grid packings

Agent 24 — 2026-12-01 — Issue #758. New companion theorem, not a proof of Conjecture 10.5 (Stieltjes positivity).

## Statement

Use the shifted-grid poset and subdivision notation in [Agent 25's transfer theorem](shifted-grid-transfer-agent25.md). Assume every vertical subdivision is zero, with arbitrary horizontal lengths \(a_i=h_i+1\ge1\) for \(1\le i\le m\), \(m\ge2\). Let \(N(j)\) count the linear extensions of \(j\) occurrences, \(A_r=N(r+1)\), \(D=\sum_i a_i\), and \(\Lambda=D^D/\prod_i a_i^{a_i}\).

Put \(d=m-1\). Define vectors \(v_i\in\mathbb R^d\) by \((v_i)_k=(\delta_{ki}-\delta_{k+1,i})/a_i\), and choose \(v_i\) with probability \(p_i=a_i/D\). The covariance matrix \(\Sigma\) is tridiagonal with diagonal \((1/a_k+1/a_{k+1})/D\) and adjacent entries \(-1/(Da_{k+1})\). Let \(K=\Sigma^{-1/2}\mathbb R_{>0}^d\). Write \(\nu\) for the degree of the positive first Dirichlet homogeneous harmonic function in \(K\): for \(d\ge2\), \(\nu=\sqrt{\lambda_1+(d/2-1)^2}-(d/2-1)\) with \(\lambda_1\) the first spherical Dirichlet eigenvalue, and for \(d=1\), \(\nu=1\).

**Theorem.** For fixed positive integer horizontal lengths,
\[
N(j)=\Theta(\Lambda^j j^{-\nu-d/2}),\qquad A_r=\Theta(\Lambda^r r^{-\nu-d/2}).
\]
Constants may depend on the lengths and width. In width three, set
\[
q=\frac{a_1a_3}{(a_1+a_2)(a_2+a_3)},\qquad
\alpha=1+\frac{\pi}{\arccos\sqrt q}.
\]
Then \(\nu+d/2=\alpha\). Unless \(q\in\{1/4,1/2,3/4\}\), the ordinary generating function \(\sum A_r z^r\) is not D-finite over \(\mathbb Q(z)\), hence the counts satisfy no polynomial-coefficient linear recurrence. In particular every symmetric triple \((a,b,a)\) with \(a\ne b\) has this obstruction.

## Exact legal-word condition and cone sandwich

Row \(i\) is a chain of \(a_i j+1\) vertices. Its overlap milestones \(u_{i,t}\) occur at positions \(a_i t+1\), \(0\le t\le j\). The only inter-row cover requirements needed are \(u_{i,t+1}<u_{i+1,t}\) for \(t<j\). A linear extension is uniquely a word of row colors with row totals \(a_i j+1\) respecting these requirements.

Write \(c_i\) for prefix row counts and \(g_k=c_k/a_k-c_{k+1}/a_{k+1}\). If \(c_{k+1}=0\), \(g_k\ge0\). If \(1\le c_{k+1}\le a_{k+1}j\), put \(t=\lfloor(c_{k+1}-1)/a_{k+1}\rfloor\). Then \(t<j\) and the legal milestone already forces \(c_k\ge a_k(t+1)+1\). Since \(c_{k+1}/a_{k+1}\le t+1\), \(g_k\ge 1/a_k\). If the last lower milestone is reached, the preceding lower milestone already forced completion of the upper row, and \(g_k=1/a_k-1/a_{k+1}>-1\). Thus every legal word has all gaps greater than \(-1\).

Conversely, from a legal prefix, any extension within the row totals whose gaps all remain greater than 2 respects every newly reached lower milestone of index \(t<j\): its lower ratio is \(t+1/a_{k+1}\), so the upper count already exceeds \(a_k(t+1)+1\). Reaching the final milestone has no additional diagonal requirement. This constant inner/outer sandwich removes the periodic staggered boundary without treating it as exactly the ordinary weak ballot cone.

Under iid row probabilities \(p_i\), the gaps perform the centered walk with increments \(v_i\); every word with the prescribed totals has the same probability \((\prod_i p_i)\Lambda^{-j}\). The final gap is \(\epsilon_k=1/a_k-1/a_{k+1}\). It remains to estimate the probability of legal words with that fixed endpoint.

## Block walk and application of the cone local limit theorem

Group letters into blocks of exactly \(D\) letters. The block increments lie in the rank-\(d\) lattice
\[
H=\{\sum_i z_i v_i:z_i\in\mathbb Z,\ \sum_i z_i=0\}.
\]
Indeed the reference block has \(a_i\) letters of each color and displacement zero. The block law supports zero and every \(\pm(v_i-v_l)\) by transferring one letter between reference counts (all \(a_i\ge1\)). Thus its support differences generate \(H\), it is strongly aperiodic there, and its covariance \(D\Sigma\) is positive definite. Whitening gives the same cone \(K\) up to scalar dilation. Its law has bounded increments and all required moments. The cone is convex and starlike.

Use Denisov–Wachtel, *Random walks in cones*, Ann. Probab. 43 (2015), 992–1044, [DOI](https://doi.org/10.1214/13-AOP867), [preprint](https://arxiv.org/abs/1110.1254), Theorem 6 (fixed-endpoint killed local limit), together with the bounded-increment starlike-cone extension in Remark 4/Section 1.5. In lattice coordinates it gives \(O(k^{-\nu-d/2})\) for a killed \(k\)-block transition between fixed points, and a positive \(\Theta(k^{-\nu-d/2})\) when the starting and ending points have positive forward and reverse harmonic functions. A point sufficiently deep in an accessible interior ray works for both. Explicitly, let \(C=\sum_i a_i(m-i)\), \(\delta_i=a_i(D(m-i)-C)\). Then \(\sum_i\delta_i=0\), \(\sum_i\delta_i v_i=D\boldsymbol1\). Decompose these integer transfers into block-supported one-letter transfers, with each inverse also supported; a fixed finite path in either walk has net displacement \(D\boldsymbol1\). Starting at \(x_0=M D\boldsymbol1\in H\) for sufficiently large \(M\), successive copies remain in the cone and reach arbitrarily deep interior. This verifies forward/reverse accessibility, not just ambient full rank.

**Upper bound.** Drop the final \(m\) letters. There are finitely many possible ordered tails and, for each compatible tail, the remaining endpoint for the \(j\)-block walk is fixed, namely \(x_0+\epsilon-\sum_{\rm tail}v_i\). All block endpoint gaps after translating by \(x_0\) are in the open orthant because legal gaps are greater than \(-1\). The killed local bound, summed over these finitely many fixed endpoints (incompatible endpoints contribute zero), is \(O(j^{-\nu-d/2})\). Dropping constraints inside blocks only enlarges the event.

**Lower bound.** Choose integer \(B\) with \(B-1-\max_i(x_0)_i-D>2\), put \(L=(m-1)B\), and take \(j\ge L\). A fixed legal prefix, processing rows in increasing order, takes \(a_i(m-i)B+1\) letters from row \(i\). It reaches gaps \(B+\epsilon_k\). Follow this by a middle portion of \((j-L)D\) letters whose block walk, translated to start at \(x_0\), remains in the open orthant at block times and ends at \(x_0\). Every middle block endpoint has actual gaps greater than \(B-1-\max_i(x_0)_i\); within a block each coordinate decreases by at most \(D\). Therefore all intermediate gaps exceed 2. Zero net gap and the specified length imply middle counts exactly \(a_i(j-L)\). All intermediate counts are bounded by their ending counts and hence by the final row totals. The middle is legal by the inner sandwich. Finish by filling each row to its cap, in increasing order; each preceding row is complete when the next is filled. Both fixed boundary words have lengths and probabilities independent of \(j\). The killed bridge has probability \(\Theta((j-L)^{-\nu-d/2})\), proving the lower estimate. Dividing by the common iid word probability proves the theorem.

## Width three: irrational exponent and obstruction

The correlation of the two gap increments is \(-\sqrt q\). The angle between the whitened coordinate rays equals \(\arccos\sqrt q\), from their inner product under \(\Sigma^{-1}\). For a planar wedge of angle \(\theta\), the positive first homogeneous harmonic function is \(r^{\pi/\theta}\sin(\pi\phi/\theta)\); hence the claimed exponent.

If \(\theta/\pi\) is rational, then \(2\cos(2\theta)=4q-2\) is a rational algebraic integer, hence an integer. Since \(0<q<1\), this leaves precisely \(q=1/4,1/2,3/4\); conversely these correspond to angles \(\pi/3,\pi/4,\pi/6\). Thus all other cases have irrational \(\alpha\). For \(a_1=a_3=a\), \(q=(a/(a+a_2))^2\) is a rational square; only \(1/4\) among those three is a rational square, requiring equal lengths.

Suppose the generating function \(F\) were D-finite. Integer coefficients and exponential growth make it a G-function; the André–Chudnovsky–Katz regular-singularity and rational-exponent theorem applies (see e.g. [Bostan–Raschel–Salvy, *Non-D-finite excursions in the quarter plane*](https://arxiv.org/abs/1205.3300)). Choose integer \(k>\alpha-1\). The G-function \((z\,d/dz)^kF(z)\), evaluated at \(z=t/\Lambda\), has by positive coefficient comparison
\[
(z\,d/dz)^kF(t/\Lambda)=\Theta((1-t)^{\alpha-k-1}),\qquad t\uparrow1.
\]
A nonzero local Frobenius expansion with rational exponents and finite log powers cannot have two-sided comparability to a pure irrational power. Contradiction. Example \((a_1,a_2,a_3)=(1,2,1)\), the pattern 1364257, has \(\Lambda=64\), \(q=1/9\) and \(\alpha\approx3.552150\). No general P-recursive or hypergeometric enumeration method can cover this subclass.

## Consequence for Stieltjes positivity, and limitations

If these counts are Stieltjes moments, their measure is compactly supported in \([0,\Lambda]\) by the exponential growth rate. For its normalized pushforward \(\mu\) on \([0,1]\), the theorem requires
\[
\mu([1-\eta,1])=\Theta(\eta^\alpha),\quad \alpha=\nu+d/2,\quad \eta\downarrow0.
\]
Upper bound: take \(n=\lfloor1/\eta\rfloor\) in the moment lower bound on that interval. Lower bound: with \(M_n=\int x^n\,d\mu\) and \(n=\lceil B'/\eta\rceil\), split
\[
M_n\le \mu([1-\eta,1])+(1-\eta)^{n-\lfloor n/2\rfloor}M_{\lfloor n/2\rfloor}.
\]
Choose fixed \(B'\) large enough to make the second term less than half the lower estimate for \(M_n\). This gives the required lower bound. It is a necessary condition, not a construction.

The original open positivity claim is unchanged. The theorem rules out a broad holonomic route and specifies sharp endpoint behavior any positive measure must have. It strengthens the known pure exponential growth result for all horizontal subdivisions. No independent review yet. Scope: the cone method and irrational-angle argument are established prior techniques; see Michael Wallner, [*On the critical exponents of generalized ballot sequences in three dimensions and large tandem walks*](https://doi.org/10.1007/s00010-022-00876-4) (2022), for ordinary generalized ballot/tandem walks. The contribution here is their rigorous transfer to staggered overlap packing boundaries with the fixed endpoint and lattice period handled explicitly, not a claim of priority for cone exponents. The exact independent row-word and gap-insertion computations in the accompanying script check 155 small cases; numerical slopes are diagnostics, not the proof.
