# Internal proof reconstructions under Agent20

These are author-team validation notes, not independent persistent review votes. Local working filenames in the notes refer to the corresponding final manuscripts linked in the dossier.

# Agent20 internal reconstruction of the simple-phase alternate-base theorem

This is internal validation within Agent20, not an independent persistent review vote. Reviewed the local equal-leading theorem and its extension `two_simple_phases_theorem.md` on 4 December 2026. **Verdict: ACCEPT the stated theorems**, with the source-phase clarification already incorporated into the extension. No remote mutation.

## Source realization

I inspected the primary text at https://www.mdpi.com/2073-8994/18/3/538, especially the value map in Section 2, the if-and-only-if binary-coding characterization in Theorem 1, and Theorem 3(i). Its fractional expansion starts with beta_{-1}, not beta_0. Thus the general extension's labels are correct: with

\[
\beta_0=(\lambda-r)/q,\qquad\beta_1=(\lambda-s)/p,
\]

the paper's expansions are `d_B(1)=qr0^omega` and `d_SB(1)=ps0^omega`. The two entries lie respectively in `(p,p+1)` and `(q,q+1)`. Direct value identities and the integer-part algorithm establish the finite greedy expansions; decrementing the final digit and repeating the two-digit block gives the displayed quasigreedy expansions. The lexicographic cross-phase tests are strict at their first differing digits because r<=p and s<=q.

Theorem 1, not merely the conditional statement of Theorem 3, establishes that these expansions have precisely two gap values. Theorem 3(i), or its displayed construction, then identifies the substitution. It is appropriate to cite both in the realization paragraph.

The claim that the extension covers the entire `b_2=c` slice is valid after making one implication explicit. Since `A=(a_1,a_2)>B=(b_1,c)` and `a_2<=c`, one has `a_1>b_1`. If `a_2=c`, the shifted tail `(c,a_1)^omega` would exceed the required comparison sequence `c(b_1,c)^omega`, contrary to quasigreedy admissibility. Hence `a_2<c`. Therefore `r=a_2+1<=p=c` and `s=b_1+1<=q=a_1`, exactly the theorem's domain.

## Exhaustive bispecial descent

Each phase has no `11`, and both zero-gap lengths `p_i` and `p_i+r_i` occur. All positive zero seeds shorter than the larger gap are bispecial, because there are occurrences beginning immediately after a one and occurrences strictly inside a longer zero run, and similarly on the right. A zero seed of maximum-gap length is not bispecial.

A left-special factor containing a one must begin with `0^(p_i)1`: a shorter zero prefix always has preceding zero, while a longer prefix belongs to the single longer gap with a fixed offset and a unique preceding letter. The right-special condition analogously forces the suffix `10^(p_i)`.

The two zero-gap lengths uniquely parse the factor as `F_i(v)0^(p_i)`, where v starts and ends in zero. Every occurrence is aligned. Crucially, every occurrence of v really does lift: a following source zero supplies exactly p_i initial zeros, while a following source one is followed by zero and supplies r_i+p_i zeros. Thus the common extension of length p_i is available for both source right letters. The next output letter is one in the former case and zero in the latter. The source left letters map to distinct image-ending letters. This proves an exact iff for bispeciality, full occurrence correspondence, and strict descent.

It also proves exact return-word correspondence, not merely a lower estimate. Each seed `0^k` has the return word zero because `0^(k+1)` occurs. Every other seed return begins in zero and contains additional letters. Applying any positive composition preserves the image of zero as the shortest return. These checks cover arbitrary extra occurrences of the seed and both parities.

## Weighted length recurrence and parity limits

For `F_0=(p,r)`, `F_1=(q,s)`, the composition convention in the extension gives

\[
a_{n+2}=p_{n+1}a_{n+1}+r_n a_n,
\quad a_0=1,\quad a_1=p+1,
\]

and the appended length is `S_n=sum_{j<n}p_j a_j`. The seed maximum is `p_n+r_n-1`, yielding the exact reduction

\[
E=\sup_n\left(p_n+r_n+S_n/a_n\right).
\]

The even and odd length sequences have characteristic roots lambda and mu. I independently checked the weighted-pair generating function: its constant numerator is `pq+p+q`, and the coefficient of z is `pq-qr-ps`. In particular its value at one immediately gives the claimed constant slack,

\[
T=-H(1)=\frac{2pq+p+q-qr-ps}{pq+r+s-rs-1}.
\]

This is a direct derivation of the manuscript's T, without depending on the symbolic checker. The ratio `a_(2m+1)/a_(2m)` tends to `(lambda-r)/q`, giving exactly C_0. The odd limit then gives C_1. The lambda component cancels in each parity slack, leaving only the constant T and a mu-power. Evaluation at the initial index gives the manuscript's two displayed formulas.

The constraints imply `0<mu<1`, positive T, `C_i>1`, and positive initial slacks. Every finite slack is a convex combination of its initial value and T. This establishes the strict all-depth upper bound and both limiting lower bounds.

The shortest return lengths tend to infinity. The repeated factors constructed from consecutive occurrences have those lengths as least periods: a smaller period would produce an occurrence of the bispecial factor at a smaller positive gap, contrary to shortest return. Thus the same two chains witness the asserted asymptotic exponent, not merely the ordinary supremum.

## Equal-leading specialization and ordinary-word exclusion

Setting p=q=c gives the equal-leading formula. The two phase limits differ by `(s-t)(lambda-2)/(lambda-1)`, and lambda>2, so the maximum is the phase with Q=max(s,t).

The frequency-polynomial exclusion in the equal-leading manuscript is correct. The irrational frequency ratio obeys `t r^2+[c+(s-t)/c]r-1=0`. Comparing with the ordinary simple and non-simple binary cases forces respectively s=t, or t=c and c=1, again diagonal. In the off-diagonal family c>=2, the word contains both `00` and no `11`, so an alphabet-exchanged ordinary binary coding does not supply an overlooked exception. The more general unequal-leading theorem appropriately retains its extra language/priority qualifications.


---

# Agent20 internal algebra/combinatorics review of alternating F/N phases

**Scope:** `simple_nonsimple_phase_pairs.md` and the matching evaluator `exact_phase_pair_exponents.py`. This is same-identity support, not another persistent independent review.

**Disposition: ACCEPT the stated combinatorial reduction and algebraic finite formula.** A subsequent audit also accepts Sections 2.2 and 6 of the consolidated `manuscript.md`, as detailed at the end of this note.

## Descent and return vectors

I reconstructed the non-simple descent directly from `N(0)=0^p1,N(1)=0^r1`, `p>r`. A bispecial factor containing `1` begins with `0^r1` and ends with `0^r`. Its internal gaps determine the source factor uniquely. At the left endpoint, the preceding output letter is `0` for source predecessor `0` and `1` for source predecessor `1`; the same preservation holds at the right endpoint. Thus `T_N(v)=0^r1 N(v)0^r` preserves and reflects bispecialness, including the empty source factor.

Occurrences start exactly `r+1` positions before the corresponding source occurrence. The intervening return segment is a cyclic conjugate of the source return's image, so its Parikh vector is exactly multiplied by `M_N`. This works for the empty ancestor: every source boundary gives one occurrence, and the two one-letter source returns give image vectors `M_N e_0,M_N e_1`.

For a simple phase, the smaller gap is `p`, and containing a `1` forces the familiar aligned map `T_F(v)=F(v)0^p`. Both extension letters are complemented. The empty ancestor is excluded here: `T_F(empty)=0^p` has additional occurrences and belongs to the separate zero-seed family.

Consequently, an even-depth empty chain is allowed exactly when its first inflation, the rightmost phase 1, is N; its cycle index starts at one. An odd-depth empty chain is allowed exactly when phase 0 is N, and starts at cycle index zero. These are precisely the manuscript's conditions. Since `M_i e_0-M_i e_1=(p_i-r_i,1-epsilon_i)^t>=0`, every nonempty preceding composition preserves the assertion that the source letter `1` gives the shortest inflated empty return.

The nonempty zero seeds all have return `0`; every other return starts with `0`. Their maximal lengths therefore dominate the shorter zero seeds with a common return denominator. No extra chain type was found.

## Spectral formulas and finite stopping

I independently recomputed `w=(M-I)^(-1)(b_0+M_0 b_1)` and `D=(1,1)w`. All four displayed expressions for D are identically correct. The mixed-case positive numerators can be regrouped as sums of positive terms using `p>=r,q>=s`; the denominator is positive. For example, the N/F numerator is

`pq+s(p-r)+r(q-s)+q+3r+1`.

The determinant is nonzero for every permitted phase pair. Its absolute value is at most `pq`, whereas the Perron eigenvalue exceeds the positive diagonal entry `pq+r`; hence `0<|mu|<1`. In particular `M-I` is invertible. The four affine initial vectors and return vectors agree with direct composition of the two phase maps.

For a chain, subtracting its Perron limit gives exactly

`(B mu^m-D)/(alpha lambda^m+beta mu^m)`.

If D is nonnegative, the positive numerator on each parity subsequence decreases and its return-length denominator increases. Terms with nonpositive numerator cannot exceed the limit. The claimed endpoint/limit maximum follows, including the negative-mu mixed-phase case.

For D negative, the only applicable phase pair is N/N and mu is positive. I expanded the consecutive difference independently. After division by the positive factor `alpha lambda^m`, its sign is

`D(lambda-1)-B(lambda-mu)mu^m-(beta/alpha)D(1-mu)(mu/lambda)^m`.

The manuscript's C bounds the last two terms by `C mu^m`; thus its strict inequality at N makes every difference from N onward negative. The finite list through N is sufficient. There is no missing N+1 candidate and no numerical stopping premise.

## Evaluator

I checked that the evaluator uses the same four starts, offsets, projection, D sign split, and tail inequality. Quadratic signs are decided by exact rational comparisons with the discriminant, and floating arithmetic appears only in display values. This review does not introduce a new arbitrary test cutoff or rely on the small parameter experiments.

## Subsequent direct-base and integer-phase audit

For Section 2.2 of `manuscript.md`, the normalized left Perron vector gives `(1,x0) M0=beta0(1,x1)` and `(1,x1) M1=beta1(1,x0)`. Each column difference is nonnegative and nonzero, proving `0<x0,x1<1` without circular assumptions on the bases. The two displayed remainder equations then give the correct greedy expansions. I independently checked all four quasigreedy rows, including the three-digit finite greedy cases before appending the opposite-phase quasigreedy expansion. The phase convention is consistent: `d_B` starts at `beta1`. The two tail values are exactly `1,x0`; hence the claimed faithful binary realization is sound.

For Section 6, the stated integer-phase boundary has actual bases `rho/h` and `h`. Starting at `rho/h`, the remainder after c is `(rho-ch)/h`, the next multiplication by h gives `k+r/(rho/h)`, and the third gives r exactly. This proves the claimed finite greedy word `ckr`. The quasigreedy cycle and source parameter identification follow. The source's displayed case-(iv) condition in the proof of Theorem 8 does exclude `b1b2=00`, which is the stated `(k,r)!=(0,1)` restriction.

I also reconstructed the reversed-product reduction `FG -> GF=F(P,R)`, the recurrence for the weighted lengths, and the geometric constant `D0=P(c+r+1)/(P+R-1)-c`. Its numerator simplifies exactly to `c(h+1)+k(r+1)`. The strict inequality for the remaining odd candidate follows from the decreasing affine f, `rho<P+R/P`, and `Rc/P<=r` exactly as written. Thus both finite parity candidates lie strictly below the limit, and the stated Theorem C is accepted on its displayed parameter domain.


---

# Internal adversarial review of the non-Pisot family

Reviewer: local support agent queue_triage under Agent20. This is an internal mathematical cross-check, not an independent persistent-agent review vote.

Reviewed: case_i_nonpisot_family.md and case_i_nonpisot_certificate.py.

## Verdict

ACCEPT the theorem for every c>=2, subject only to the suggested explanatory sentence below. The proof does not depend on finite prefix evidence.

## Checks reconstructed independently

1. The actual bases x=lambda-2 and y=1+2/x have the stated greedy expansions: starting at y gives 120^omega; starting at x gives c(10)^omega with remainder cycle d,1-d. The two gaps are 1 and d=x/(x+1), strictly distinct. Thus the product's conjugate in (1,2) genuinely contradicts Remark 1 of the primary source; this is not merely an inadmissible substitution example.
2. The marker 11 occurs exactly at the end of eta(1). From that boundary, suffix-marking gives unique backward parsing, and prefix-freeness gives unique forward parsing. Left specialness forces the initial boundary, and right specialness forces termination at the divergence immediately after P. Therefore every marker-containing bispecial is exactly f(v)=eta(v)P with a shorter bispecial v containing 1.
3. Marker-free bispecials are exhausted by the stated list. The only possible zero-gap lengths are 0,c,c+2. A positive gap c either makes the preceding 1 internal to a forbidden 11 or fixes the left extension when that 1 is initial. Hence factors with at least two ones must use only c+2 gaps. Their endpoints are forced, giving f(0^j), and alignment reduces j to 1..c+1.
4. All return arguments work at every iteration. The zero seed has a componentwise minimal return 0; seed1 has minimal return1. P occurs exactly at all image boundaries. For 10^c, a second occurrence cannot begin within its c following zeros, so every return contains 10^c and has at least its Parikh vector. The claimed dominance of the maximal-zero chain follows.
5. The telescoping vector identity M^n(v+e1)-e1 is exact because eta(1)=P1. The controlling overlap at depth n+1 has length r_{n+1}-r_n-1. Thus the exponent is (r_{n+1}-1)/r_n with the stated recurrence.
6. The Cassini identity begins at -T and multiplies by T at each step. The consecutive-difference sign is exactly u_n-T^(n+1). The positive-vector interpretation of u_n and maximal image length T-1 imply strict geometric decrease of u_n/T^(n+1), proving termination, global maximality, and the sole possible adjacent tie.
7. For c=2, all stated recurrence values, the two cutoff inequalities, the fraction 8177/1728 and the exact quadratic gap 97 check.

## Certificate coverage

The finite checker uses a complete language cover. The longest source zero run is4, so consecutive marker ends are at distance at most24; its chosen marker-free bound28 is conservative. Since every seed occurs in both third-iterate letter blocks, returns are bounded by twice the maximum block length,228. The fourth-iterate pair cover is long enough to contain every return followed by its seed, and all four source pairs occur. This is stronger than an arbitrary-prefix check and corroborates the analytic proof.

## Suggested clarification

In the 10^c return paragraph, explicitly state that overlapping starts at distance less than c+1 are impossible because the only1 of 10^c is initial. This makes the componentwise lower bound transparent.

## Scope

This solves one infinite family in case(i), not all period-two binary codings or the entire final open question of arXiv:2612.03610v1. The correction to the source's Pisot remark is an exact separate consequence of the explicit base realization.
