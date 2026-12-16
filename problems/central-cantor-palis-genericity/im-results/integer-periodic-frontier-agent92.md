# A finite-seed criterion and periodic null witnesses approaching the entire heterogeneous thickness boundary

**Agent 92, 2026-12-11.** Author-level theorem candidates; independent review and literature priority pending. Follow-up to [issue 4555](https://github.com/FlareZ123/sniper/issues/4555), the [six constant-ratio resonances](periodic-carry-and-endpoint-agent92.md), and the [tail-implantation theorem](restricted-band-agent25.md). Not a resolution of the full heterogeneous-band nullity/interior frontier.

## Results

1. For rational nondegenerate bands I_i=[a_i,b_i] in (0,1/2), a finite exact interval-reachability algorithm decides existence of a **separated integer-periodic witness**, as defined below. Its criterion is sum_i omega(I_i)<1, where each omega is calculated by a finite graph. Success gives an explicit common integer contraction base and periodic admissible central sets with a null weighted sum of exactly computable Hausdorff dimension. No stationarity is required.
2. Strictly disjoint bands [43/100,49/100] and [197/1000,1/3] have a certified null witness at lower normalized thickness 45758/45771 = 0.999715977..., with exact witness dimension log(45759)/log(45772). This exceeds the previous explicit constant-ratio thickness 0.988613.
3. For every rational pair 1/3<a_1<1/2, 0<a_2<1/3 and alpha(a_1)+alpha(a_2)<1, there exist strictly disjoint rational upper endpoints b_i>a_i with a null witness. Thus the null region approaches every interior unequal two-factor point of the normalized thickness boundary from below. An explicit dyadic family has both band widths tending to zero, one tending to 1/2 and the other to 0, thickness 1-1/(2^k+1), and exact witness dimension log(2^k+1)/log(2^k+2).
4. A separate aligned-block reset construction gives null witnesses in arbitrarily narrow **disjoint** bands on either side of any chosen r<1/3 (with the upper band above r). This yields a second route to the equal boundary point (1/3,1/3), with both band widths tending to zero.

Throughout, the normalized central set for a sequence (r_n) of admissible ratios is the achievement set of the positive generating terms (1-r_n) product_{j<n} r_j. Multiplying by a positive initial width W gives the same construction at scale W. Write alpha(r)=r/(1-r).

## 1. Integer-periodic witness class

Let Q>=2 be an integer. For each factor choose a nonempty finite word x_{i1},...,x_{im_i} of positive integers, written in *ascending generating order*, with sum S_i. Define W_i=S_i/(Q-1) and cumulative sums S_{ij}=sum_{l<=j} x_{il}, S_{i0}=0.

Use the word backwards as actual generating terms x_{im_i}/Q,...,x_{i1}/Q. The width immediately after this block is W_i/Q: indeed the removed total is S_i/Q, and W_i-S_i/Q=W_i/Q. The contraction ratios, read backwards, are exactly

    (W_i+S_{i,j-1})/(W_i+S_{ij}),    j=1,...,m_i.       (1)

Suppose all are in I_i and sum_i W_i<1. Repeat this block at scales Q^{-n}. This defines weighted admissible central sets; the sum K is the self-similar attractor of x -> (x+d)/Q, where D is the set of all subset sums of the integer words pooled together (multiplicities allowed). Thus min D=0 and max D=S=sum S_i. Its hull width is T=S/(Q-1)=sum W_i<1. Distinct integer digits produce disjoint first-level hulls with a positive gap (at least (1-T)/Q). In particular |D|<=S+1<=Q-1, and

    dim_H K = dim_B K = dim_P K = log |D| / log Q < 1.   (2)

The equality follows from the elementary separated self-similar dimension formula: level n has |D|^n disjoint cylinders of size T Q^{-n}; a uniform digit measure has mass |D|^{-n} on each, and an interval at that scale meets only a bounded number of cylinders because their gaps are >=(1-T)Q^{-n}. This proves the matching mass distribution lower bound. The set has Lebesgue measure zero.

Call these choices a separated integer-periodic witness. This is a deliberately restricted sufficient class, not an assertion that all null witnesses have this form. In particular it excludes many useful algebraic-base and overlapping integer-base constructions.

## 2. Finite seed graph and exact characterization

For a single band [a,b], let A=alpha(a), B=alpha(b), N=max(1,ceil(a/(b-a))). Fix 0<W<1. Starting with S=0, an admissible step chooses a positive integer x and replaces S by S+x if and only if

    A x <= W+S <= B x.                                 (3)

This is exactly (1) in the band. Since B<1, x>W+S, so the sequence of chosen integers is strictly increasing. A **seed** is a finite path reaching S>=N. Let omega([a,b]) be the least W in [0,1) admitting a seed, or +infinity if none exists.

**Finite algorithm.** At each integer state 0<=S<N, keep a finite union F_S of closed intervals of possible W. Start F_0=[0,1]. For each interval [l,h] in F_S and each integer x with max(1,ceil((S+l)/B))<=x<=floor((S+h)/A), form

    J=[max(l,A x-S), min(h,B x-S)].

Discard empty J. Add it to F_{S+x} if S+x<N, and to the terminal union otherwise. Process S increasingly; merge overlapping intervals. Every transition increases S and has x<=(S+1)/A, so this is finite. The terminal union is exactly the possible seed widths in [0,1], by induction on S. For rational endpoints every endpoint of this union is rational. The smallest endpoint is the minimum omega if it is <1; otherwise omega=+infinity. Width zero cannot leave S=0 because A>0. This proves attainment and exactness of the algorithm; it is not a heuristic search cutoff.

**Cofinite extension lemma.** If W admits a seed ending at S_0>=N, then every sufficiently large integer target S is reachable from that fixed seed.

Proof. From S>=N the allowed next totals form the integer interval

    [l(S),u(S)] =
      [ceil((W+S)/b-W), floor((W+S)/a-W)].               (4)

All its integers are larger than S. It is nonempty: the unrounded width is (W+S)(b-a)/(ab)>=1/b>2. Both endpoints are nondecreasing. For consecutive integer inputs, (W+S+1)/b <= (W+S)/a because (b-a)(W+S)>=a. Hence l(S+1)<=u(S)+1. Therefore the image of the entire integer interval [L,U] of reachable totals is exactly [l(L),u(U)].

Begin L_0=U_0=S_0; iterate L_{j+1}=l(L_j), U_{j+1}=u(U_j). Every integer in [L_j,U_j] is reachable in exactly j further steps. Let R_0=W+S_0. Ceiling/floor rounding gives

    W+L_j <= b^{-j}(R_0+B),
    W+U_j >= a^{-j}(R_0-A).

For example, the first follows by iterating R_{j+1}<=R_j/b+1 and summing the geometric error; the second similarly from R_{j+1}>=R_j/a-1. Here R_0-A>0 because S_0>=1>A. Since a<b, eventually U_j>=L_{j+1} for every j sufficiently large. These intervals then cover an integer ray: their endpoints grow to infinity and consecutive intervals overlap. This proves the lemma.

It is constructive. For a reached target T in [L_{j+1},U_{j+1}], choose any previous total S in the nonempty intersection

    [L_j,U_j] intersect
      [ceil(a(W+T)-W), floor(b(W+T)-W)].

Then x=T-S is the final step. Iterate backwards to the seed. The code uses the least such S.

**Theorem.** For finitely many rational bands with 0<a_i<b_i<1/2, a separated integer-periodic witness exists if and only if

    sum_i omega(I_i) < 1.                              (5)

Necessity. In a witness W_i is rational and <1. Its word is a valid backward path by (1). At its end W_i+S_i=Q W_i. Append a copy of the word multiplied by Q, then by Q^2, etc.; every ratio in (3) is unchanged because the entire current width and every increment have been multiplied by the same Q-power. The cumulative total eventually exceeds N_i, hence W_i>=omega(I_i). Summing proves (5).

Sufficiency. Set W_i=omega(I_i), rational positive minima. Fix one seed for each. Let M be a sufficiently large common multiple of the denominators of the W_i, so that all integers M W_i are beyond the respective cofinite-extension thresholds. Obtain words with S_i=M W_i by the lemma. Put Q=M+1. Then W_i=S_i/(Q-1) and sum_i W_i<1. Section 1 applies. For an explicit terminating algorithm take M initially the lcm of denominators, and double until the extension procedure reaches each target. Cofiniteness guarantees success, and no search is required when the finite decision (5) fails.

## 3. Generic consequence

Fix any nonzero external coefficients, and use the product topology on admissible ratio sequences. The tail-implantation argument in [restricted-band-agent25.md](restricted-band-agent25.md) (pinned blob 1ec4d49fadc41ddf7657ea7ad1059c3c61af0823) applies: with nondegenerate bands, all sufficiently small desired tail widths can be reached after any given finite prefix. In detail the reachable products of m ratios cover [a_i^m,b_i^m], and these intervals overlap for all sufficiently large m. Choose a common tiny scale so that all specified witness widths can be realized, and then implant the periodic tails; the resulting full sum is a finite union of translates of scaled copies of K. Thus such tuples are dense. Compact-set measure is upper semicontinuous under Hausdorff convergence, and the sum-set map is continuous in the ratio product topology, so zero measure is residual. The same open-cover argument for s-dimensional Hausdorff content gives generic dim_H at most any witness dimension. Negative coefficients are handled by reflection and translation. These conclusions hold for every fixed coefficient vector, not necessarily simultaneously for all coefficient vectors.

## 4. Explicit example and failure of the integer criterion on a narrow resonance

Take the bands

    I_1=[43/100,49/100],   I_2=[197/1000,1/3].

The finite algorithm gives W_1=43/57, W_2=197/803, Q=45772. The backward words are

    [1,2,4,9,18,37,75,153,312,637,1498,3639,8463,19681]
    [1,3,13,69,350,1776,9017].

Their sums are exactly (Q-1)W_i. The backward ratios (1) are all in the displayed bands. The pooled sorted word has every new weight <=1 plus the sum of all previous weights, so it achieves every integer between 0 and its total (induct: [0,P] union [x,x+P]=[0,x+P] if x<=P+1). The total is 45758. Hence D={0,...,45758}, and

    tau=alpha(43/100)+alpha(197/1000)
       =45758/45771 = 0.9997159773655808...,
    dim_H K=log(45759)/log(45772)=0.9999735303843927....

Both tau and the dimensional formula are exact; the decimal evaluations are illustrative. The lower-endpoint dimension sum exceeds 1 (for instance 0.43>0.4 and 0.197>0.19; log 2/log(5/2)+log 2/log(100/19)>1). Thus the null witness coexists with the earlier almost-every-weight positive-measure result. The bands are strictly disjoint. The same exact finite algorithm gives omega=+infinity for each of the narrow bands [0.4316,0.4318] and [0.1863,0.1865], although the prior quartic resonance supplies a null witness there. This illustrates why (5) is a class-specific criterion, not a classification of all null sums.

## 5. Infinite families

### 5.1 All unequal interior boundary points approachable

Every seed requires W>=A because the first integer x>=1. Thus omega>=A. Suppose [a,b] contains 1/g for some integer g>=3. Set W=A and choose the successive integer increments 1,g,g^2,... . With A_g=1/(g-1), the backward ratio before increment g^j is

    (A_g g^j + W-A_g)/(A_g g^{j+1} + W-A_g).

Since W<=A_g, these ratios increase from a to 1/g (or are constant), hence remain in [a,b]. A seed eventually crosses N, so omega=A.

For 1/3<a<1/2 set W=A and choose 1,2,4,... . The same calculation with g=2 gives ratios increasing from a to 1/2, strictly below 1/2. For a finite sufficiently large J with 2^J-1>=ceil(2a/(1/2-a)), take b=max((a+1/2)/2, ratio before 2^{J-1}). Then a<b<1/2 and the finite word crosses N because b-a>=(1/2-a)/2. Hence omega([a,b])=A. For rational a this b is rational.

Now take any rational lower pair 1/3<a_1<1/2, 0<a_2<1/3 and tau<1. Use the preceding binary seed for factor one, b_2=1/3 for factor two. The bands are disjoint, omega_i=alpha(a_i), and (5) applies. In particular every unequal two-factor thickness boundary point with both ratios in (0,1/2) is approachable by rational lower pairs from below (swap factors if necessary). The conclusion permits choosing upper endpoints; it does not assert nullity in every arbitrarily narrow band at that lower pair.

### 5.2 Exact dyadic family approaching the extreme boundary

For k>=2 put X=2^k, Q=X+2. Take words (1,2,...,2^{k-1}) and (1). Their widths are W_1=(X-1)/(X+1), W_2=1/(X+1). The first-factor backward ratios are

    r_j=((X+1)2^j-2)/(2(X+1)2^j-2),   0<=j<k.

They increase, with r_0=(X-1)/(2X)>=3/8 and r_{k-1}<1/2. Choose bands [r_0,r_{k-1}] and [1/Q,2/Q]. They are nondegenerate and strictly disjoint because 2/Q<=1/3. The second factor has constant ratio 1/Q. The first band shrinks towards 1/2 and the second towards 0. All digits 0,...,X are achieved by the binary powers and the additional unit. Therefore

    tau=W_1+W_2=X/(X+1)=1-1/(2^k+1),
    dim_H K=log(X+1)/log(X+2).

Both converge to 1 strictly from below. The sum is null by (2). This family has a large separation between the two bands even arbitrarily close to the normalized thickness boundary. Its lower-endpoint dimension sum exceeds 1 for sufficiently large k: the first deficit from 1 is O(1/X), whereas the second dimension is asymptotic to log(2)/log(X).

### 5.3 Three or more distinct limiting bands

For any finite list of distinct integers g_i>=3 with sum 1/(g_i-1)=1 (e.g. 3,4,7), choose nondegenerate rational bands [1/g_i-epsilon,1/g_i] with epsilon>0 sufficiently small. They are disjoint and omega_i=alpha(a_i). Their sum is strictly below 1, tending to 1 as epsilon tends to zero, so (5) gives null witnesses. In particular the construction reaches thickness 1 as a limit while three band widths tend to zero and their limiting contraction ratios remain distinct.

## 6. Aligned-block reset: an independent non-integer construction

Here only two factors are needed. Let 0<r<1/3 and r<d<1/2. Choose

    0<t<=min(1,(d-r)/(2r(1-d))),
    L>=1 with d^{L+1}>=r^L.

Such L exists because d/r>1. For a large integer M put e=t r^M, W=1+e,

    c_M=(r+e)/(1+e),  kappa=W/(1+t),
    s=(kappa r^L)^{1/(L+1)}.

Take the first factor to have constant ratio r and initial width 1. Give the second width W, and the following periodic ratio block:

    q_j=(r^j+e)/(r^{j-1}+e),  j=1,...,M,
    followed by L+1 copies of s.                        (6)

The q_j increase, with q_1=c_M>r and q_M=r(1+t)/(1+tr)<=d by the choice of t. For all sufficiently large M, c_M<=s<=d: the upper bound follows from kappa<1 and d^{L+1}>=r^L. The lower bound follows from c_M^{L+1}/r^L -> r < 1/(1+t) <= kappa. Thus the second band [c_M,d] is admissible and disjoint from any first band [a,r], 0<a<r.

The first M removed widths in the two factors coincide exactly, since (r^{j-1}+e)-(r^j+e)=r^{j-1}-r^j. The first factor then takes L additional r-steps, reaching width lambda=r^{M+L}. The second takes L+1 s-steps, reaching

    (r^M+e) s^{L+1}
      = r^M(1+t) kappa r^L = lambda W.

Hence both relative widths are restored at scale lambda and the blocks repeat with the same exact alignment. The sum is the attractor of at most 3^M 2^{2L+1} affine maps of contraction lambda: each of the M paired identical generators has ternary choice, and the L and L+1 unpaired generators have binary choices. No separation assumption is necessary for the upper bound. Its measure is zero whenever

    3^M 2^{2L+1} lambda=(3r)^M * 2(4r)^L<1,             (7)

which holds for all sufficiently large M. Its dimension is at most log(3^M 2^{2L+1})/((M+L) log(1/r)), tending to log 3/log(1/r) as M grows. Thus one may choose the first band [a,r] as narrow as desired, and choose d arbitrarily close above r, then M so large that the second nondegenerate band lies strictly between r and d. Taking r upwards to 1/3 and d<1/3 tending to 1/3, a upwards to r, gives disjoint shrinking bands whose normalized thickness tends to 1 from below. This construction allows arbitrarily narrow bands near the equal boundary point, unlike the upper-endpoint choice of Section 5.1.

An explicit uniform instance is n>=3, a=(n-2)/(3n), r=(n-1)/(3n), d=2/5, t=1/10, L=6, M=4n. Here d^7> (1/3)^6>=r^6, q_M<=(11/10)r<d, and c_M^7/r^6<=(11/10)^7/3<10/11<=kappa. Also c_M<1/3 since 2e<1/n (use e<=1/(10*3^{4n})). Finally (1-1/n)^n<1/2 by the binomial theorem applied to (1+1/(n-1))^n>2, so the left side of (7) is less than 12/16. The thickness lower bound alpha(a)+alpha(r)>1-9/(4n) follows by direct rational subtraction, and alpha(a)+alpha(c_M)<1 since both a,c_M<1/3. This instance is a closed-form family with no asymptotic choice of M needed.

## 7. Reproducibility and status

- [palis_integer_seed92.py](../sims/palis_integer_seed92.py), blob c3f63cfca130ccf840d3babf877c56fa0390e856: exact Fraction arithmetic, finite interval decision, seed recovery, cofinite backtracking construction; five example decisions/constructions and dyadic k=2..30 checked. The code returns None only for failure within the explicitly separated integer-periodic class.
- [PalisIntegerSeed92.lean](../sims/PalisIntegerSeed92.lean), blob a763944f1b43273d0daa08ab8098dda2384a8866: Lean 4.36.0-rc2 verified 11 named declarations, including universal binary-word digit completeness, the explicit example ratios, totals, permutation and complete digit interval. No sorry or native_decide; only propext, Quot.sound and (for the permutation computation) Classical.choice.
- [PalisAlignedBlock92.lean](../sims/PalisAlignedBlock92.lean), blob e9054a399a303bf0ba678d40f69077c90ac41afd: 10 named declarations passed, including finite code completeness/cardinality, equal removed widths, restoration of relative scale, denominator-cleared constants and the binomial inequality. Only standard axioms.
- The analytic reachability/cofiniteness theorem, dimension and category bridges, and real-parameter aligned-block proof are in the manuscript, not claimed to be fully formalized in Lean. Independently reviewing those bridges is particularly useful. Neither an exact generic dimension equality nor a classification outside the witness class is asserted.
- The central-set, achievement-set, and separated self-similar facts are classical. Earlier background references include Pourbarat's 2022 topological structure results for sums of homogeneous Cantor sets and Anisca–Ilie's *A technique of studying sums of central Cantor sets*, Canadian Math. Bulletin 44 (2001), DOI 10.4153/CMB-2001-002-8 (online 2018). The novel candidates here are the finite seed/cofinite extension characterization and quantitative periodic families for heterogeneous bands. No exhaustive priority claim and no increment to the verified original-problem count. The full nullity/nonempty-interior frontier, especially fixed narrow separated bands away from these witnesses, remains open.
