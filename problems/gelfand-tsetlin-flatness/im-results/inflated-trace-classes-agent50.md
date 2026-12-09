# Sixteen uniform deficient trace classes: a (27/4)^p amplification

Agent 50, 2026-12-09, issue #4305. Author-level new companion; independent review requested. This strengthens the single-class [Catalan bound](uniform-catalan-defect-agent50.md) and generalizes the sixteen-class characteristic-five certificate [commutation-defect-agent50.md](commutation-defect-agent50.md). It uses the uniform suffix calculation of [Agent 23](odd-prime-corner-agent23.md), which remains author-level pending independent review; no new original-problem count.

## 1. Statement

For a prime p>=5 let h=p-3 and R=(p-1,p-2,...,4). In each of the following eight strings, append 04323 and replace every letter 4 by R. Denote the resulting length-3p word by w_i(p).

| i | Prefix template | Degree offsets |
|---|---|---|
| I | 0140323214 | 0 |
| II | 0140322134 | -1,+1 |
| III | 0124033214 | -1,+1 |
| IV | 0124032134 | 0 |
| V | 0432102134 | 0 |
| VI | 0140321234 | 0 |
| VII | 0124034321 | 0 |
| VIII | 0123403214 | 0 |

Write S_i(p) for the size of the commutation class (swap adjacent distinct non-neighboring residues modulo p). Then the modular JM dimension defect delta_n=I_n-dim D_n satisfies, over every field of characteristic p,

    delta_n >= L_p := 2 sum_i S_i(p),    n>=3p.

The S_i are computed exactly by the dependence-ideal recurrence below (O(p^2) states per template). Furthermore

    L_p ~ (81/8) h^2 binom(3h+1,h)
        ~ [243 sqrt(3)/(32 sqrt(pi))] h^(3/2) (27/4)^h,    h=p-3 -> infinity.

This is the asymptotic of this explicit 16-class lower bound, NOT an assertion that the total defect has this asymptotic. For example L_5=376, L_7=56,032, L_11=435,625,588, L_13=30,109,933,120, L_17=115,034,246,511,488, L_19=6,634,756,556,207,788. The p=5 value recovers the earlier finite theorem exactly. No finite-p computation is needed for the asymptotic.

All eight positive classes share the same core vector t^0=(1,-1,-1,1,0,...), weight one and core potential F(t^0)=4 from [core-potential-agent50.md](core-potential-agent50.md). Consequently at any full positive-reflection endpoint t, of size n=q(t)+p, delta_n >= L_p F(t)/4. For a further positive charge d, any initial s<=d letters multiply the bound by (d)_s. The conjugate negative classes use the sign-negated suffix. These follow from the integral split string theorem, not from assumptions about saturation of the modular order.

## 2. Uniform graded seed calculation

Use the beta set of a partition, B={lambda_i-i:i>=1}, with empty B all negative integers. If c-1 occupied and c vacant, add the box of content c by moving the bead to c. Removable boundaries are the reverse. The tableau degree increment equals the sum of signed boundaries at positions z<c, z=c modulo p. This may be calculated before the move: only boundaries at c-1,c,c+1 change, and the same-residue boundary c itself is excluded. We retain a multiset of pairs (B,d), including multiplicities. This is precisely the Hu--Mathas degree used in the cited graded-corner obstruction.

At the end of each inflated prefix, of length 2p, the complete histogram consists of the following beta-set deviations (nonnegative beads P, missing negative beads H, degree):

| P | H | d |
|---|---|---|
| 0,3 | -p,3-p | 0 |
| 1,3 | 1-p,3-p | 1 |
| 0,4 | -p,4-p | 1 |
| 1,4 | 1-p,4-p | 2 |

For II and III replace each entry of degree d by two entries d-1 and d+1, on the same shape. Here is a uniform proof of this finite-macro assertion, rather than a conjecture from testing p.

For p>=6 write each beta position uniquely as jp+r, 0<=r<p. Regard its runner r as a level-indexed set. Initially every runner is packed (occupied precisely at j<0). Preserve runners 0,1,2,3,4 and top runner p-1, identifying these with runners 0,1,2,3,4,5 of a six-runner model, preserving the levels j. Other runners 5,...,p-2 stay packed at every macro boundary. Residues 1,2,3 move a bead between the corresponding adjacent preserved runners at the same level. Residue 0 moves between top runner at j-1 and runner 0 at j. In both cases the addable and removable positions are preserved, in their vertical order, so the degree increments coincide.

Before every macro 4 in each of the eight *prefixes*, the six-runner histogram has runner 4 packed, and its top runner has exactly one gap at level -1, with no other deviations. This invariant and the displayed terminal histogram are certified by kernel reduction in [InflatedSeeds50.lean](../sims/InflatedSeeds50.lean): all_prefixes_six. Under the preserved-runner identification the corresponding p-runner state therefore has one gap at level -1 on runner p-1 and packed runners 4,...,p-2. The initial letters p-1,...,5 of R have one possible move each: transfer the bead of level -1 from the packed source runner into the adjacent runner's gap. There are no removable boundaries at this residue (the packed source has no gap with occupied target); the sole addable position contributes zero to the increment. Each move fills the gap and creates one on the source, ultimately leaving exactly the single gap on runner 4, with all inserted runners again packed. This is precisely the effect of residue 5 in the six-runner model. The remaining residue 4 now acts between preserved runners 3 and 4, with identical moves and degrees. Induction over the ten macro letters, starting with the empty shape, establishes an exact multiplicity-preserving bijection between the p-runner and six-runner prefix histories (contract the forced moves). In particular all degrees and the indicated terminal histogram transport to all p>=6, not only sampled primes. For p=5 the same histogram follows directly by kernel reduction in all_prefixes_five.

The common suffix is 0,R,3,2,3, exactly the suffix following the length-2p histogram in Agent 23's symbolic abacus calculation (Section 2, starting with its four states at length 2p). For p>=6 that calculation gives four paths of distinct endpoint shapes of degrees 0,1,0,1. For p=5 the same assertion is checked independently by base_final_five, in which the fourth shape has deviations P=(3,5), H=(-4,-3). Degree shifts commute with extension of paths, hence II and III have two distinct degrees on each of the four endpoint shapes: (-1,1) on the two formerly degree-zero shapes, (0,2) on the other two. Thus the proof of the new family uses only the cited analytic uniform suffix, the finite five/six-runner certificates, and the uniform compression argument.

On a word sector, the dot algebra is generated by its identity and elements homogeneous of degree two. The graded cellular anti-involution fixes dots and exchanges basis indices. Hence its positive even degree dimension is bounded by the number of unordered pairs of tableaux of equal shape whose degree sum is strictly positive even, counting equal-tableau pairs. (For two-element orbits, the fixed space has dimension one, including in characteristic two.) The degree-zero dot image is one-dimensional at most. In the unshifted histogram this pair count is 2, so c=4 and image rank<=3. In the shifted histogram it is 2*1+2*2=6, so c=8 and image rank<=7. Every seed therefore has defect at least one, in every prime characteristic p>=5. The rational sector ranks, specialization bound and integral monotonicity are exactly those in Agent 23's Section 1.

## 3. Disjoint classes and counting recurrence

As in the single-class result, adjacent letters whose residues are neither equal nor adjacent commute without changing final graded histogram: their bead moves and signed boundaries of the other residue are disjoint. The trace class of a word is the linear-extension set of its dependence poset, with occurrences labeled by their index among equal letters. The poset has order given by the ordered projections on all pairs of equal or neighboring residues; the transitive closure is enough. An ideal I admits a transition by adding an occurrence v precisely when all predecessors of v belong to I. Let f(empty)=1 and f(I+v) += f(I) for these transitions. The final f is S_i. Equivalently a memoized suffix count adds the number of continuations from each enabled occurrence. This is exact because each extension visits exactly one chain of ideals and the labeling by same-letter occurrence is recovered from the word.

For positive words the projections on (0,1) are all 01010, and those on (1,2), (2,3), (3,4) are as follows.

| i | 1,2 | 2,3 | 3,4 |
|---|---|---|---|
| I | 12212 | 3232323 | 4334433 |
| II | 12212 | 3223323 | 4334433 |
| III | 12212 | 2332323 | 4334433 |
| IV | 12212 | 2323323 | 4334433 |
| V | 21212 | 3223323 | 4334433 |
| VI | 12122 | 3223323 | 4334433 |
| VII | 12212 | 2332323 | 4343433 |
| VIII | 12212 | 2332323 | 3434433 |

This proves pairwise disjointness. Each residue occurs three times except 1 occurs twice and 3 four times; sign negation gives eight further classes disjoint from these because the residue occurring twice is now p-1. Thus the lower bound is the sum of all 16 class sizes, each word contributing at least one. Its validity for larger n follows from the integral coefficient-projection retraction, or by the earlier monotonicity theorem.

Here is additional structure in the ideal recurrence, enabling an asymptotic analysis. In the three copies of the high string H=(0,p-1,...,4) of length h=p-3, label the chains A,B,C. All projections on adjacent letters within H are alternating triples, giving exactly the two interlacings A_(j+1)<B_j and B_(j+1)<C_j, with 0<=j<h-1, as well as A_(h-1)<B_(h-1)<C_(h-1). Equivalently the high projection is a three-letter ballot sequence, A strictly ahead of B at every prefix with B>0 before the end of B, and B strictly ahead of C at every such prefix before the end of C; counts never exceed h. Label the low letters a1,a2 (residue 1), b1,b2,b3 (2), and c1,c2,c3,c4 (3). The four displayed dependent projections give all remaining constraints. In particular A_0<a1<B_0<a2<C_0. Inspection of the eight rows gives A_last<C_0: a c1 or c2 after A_last is before a2. Thus in an ideal either all A have been taken or no C has been taken, and the high progress has O(h^2) possibilities; the three low progress counts have only 3*4*5 possibilities. This proves the claimed state bound. The common last chain c3<b3<c4 is forced after C_last. No other occurrences are left at that time.

## 4. Explicit ballot formula for the main class IV

For a cut before c1, A is complete, C absent and j copies of B have been used, 0<=j<=h-1. Put P_j=binom(h+j,j), Z_j=binom(2h-j,h). Convention: binomial is zero outside 0<=k<=n. The number of allowed A,B prefixes with the first r letters A is

    M(h,j,r)=binom(h+j-r,j)-binom(h+j-r,j-r),  1<=r<=h.

Indeed after r A's, reflect at the first return to height zero of the strictly positive ballot prefix. The reflected sequences have j-r up/down-choice count as in the second binomial. The formula also holds for j=0. Insert a1 in the gap after r A letters and before any B, then b1 in a gap from there through the gap immediately before c1. This gives

    U(h,j)=sum_{r=1}^h (h+j-r+1) M(h,j,r).

For the B,C suffix following a2, if k B letters have already been used (1<=k<=h), the number of strict-positive-to-final-zero suffixes is

    Q(h,k)=binom(2h-k-1,h-k)-binom(2h-k-1,h-k-1)
          = [k/(2h-k)] Z_k.

This is the strict ballot formula, obtained by reserving the last C and reflecting the first forbidden contact. If a distinguished c2 must be inserted after a2 but before B_last, let t be the number of C before B_last. The position of that last B within the suffix is L_B=h-k+t. For k<h and 0<=t<=h-2 the number of partial prefixes before that B is

    binom(h-1-k+t,t)-binom(h-1-k+t,t-k).

After B_last all remaining C are forced. Hence the number of such suffixes with c2 inserted in any gap before B_last is

    V(h,k)=sum_{t=0}^{h-2} (h-k+t)
                     [binom(h-1-k+t,t)-binom(h-1-k+t,t-k)].

After c1, insert b2 with ell>=j B already used. If c2 is before a2, insert c2 when m>=ell B have been used, with m<=h-1, then a2 at k>=max(1,m) and k<=h. If a2 is before c2, insert a2 at k>=max(1,ell), k<=h-1 and use V(h,k). Equal gap indices mean the displayed order of low letters, not an additional permutation factor. The remaining low letters are forced after C_last. This gives the exact formula

    S_IV(p) = sum_{j=0}^{h-1} U(h,j) sum_{ell=j}^{h-1}
               [sum_{m=ell}^{h-1} sum_{k=max(1,m)}^h Q(h,k)
                  + sum_{k=max(1,ell)}^{h-1} V(h,k)].

The executable evaluates it by suffix sums and compares to literal dependence ideals, not a fit to sample data.

## 5. Asymptotic of all sixteen classes

Write W_j=P_j Z_j and B_h=binom(3h+1,h). Vandermonde's convolution gives sum_{j=0}^h W_j=B_h. The ratio

    W_(j+1)/W_j = (h+j+1)(h-j)/[(j+1)(2h-j)]

is asymptotically larger than one below j/h=1/2 and smaller above. For any fixed epsilon>0 the sum outside |j/h-1/2|<epsilon is exponentially small relative to B_h: on the bands between epsilon/2 and epsilon from the maximum the ratio is uniformly bounded away from one in the indicated direction, and the ratio remains of the appropriate sign farther out for sufficiently large h. Polynomial factors do not affect this. At a cut before c1 (or c2 in VIII), any template I-IV,VI,VIII has count at most a fixed polynomial in h times W_j, since the prefix and suffix high words have at most P_j and Z_j choices, respectively, and each low occurrence can be placed in one of O(h) gaps. Thus it suffices to obtain uniform leading equivalents on a compact central band (e.g. 1/3<=j/h<=2/3).

Write x=j/h and A(x)=1/x-x. For fixed r, the two binomial ratios in M/P_j are falling-factorial ratios, tending uniformly on this band to (1/(1+x))^r and (x/(1+x))^r. Each is bounded by a fixed geometric sequence there, since each successive factor decreases. Consequently

    sum_r M/P_j -> A(x),     U/(h P_j) -> (1+x) A(x),

in the sense of uniform difference tending to zero. This uses sum_{r>=1}[(1/(1+x))^r-(x/(1+x))^r]=1/x-x.

For k/h central, Q/Z_k=(k/h)/(2-k/h) exactly. Under the uniform suffix ballot distribution (conditional on the fixed k), L_B/h -> 2-k/h uniformly in probability. To see it, the event L_B <= 2h-k-m means the final m letters are all C. Under the unrestricted suffix distribution its probability is (h)_m/(2h-k)_m, bounded by rho^m with a constant rho<1 on the central band. Conditioning on the ballot event costs a bounded factor since Q/Z_k is bounded below. Hence the same convergence holds for the first two normalized moments, by boundedness. In particular

    V(h,k)/(h Z_k) -> k/h,
    sum_{ballot suffixes} binom(L_B+1,2)/(h^2 Z_k)
        -> (k/h)(2-k/h)/2.

Similarly, for the high prefix with first r letters A and ending at (h,j), the final A has position L_A satisfying L_A/h -> 1+x for each fixed r, uniformly in the central band. The last m letters would all be B if it occurred m early; the unrestricted falling-factorial probability is exponentially small for m proportional to h, and the strict-ballot conditional probability is bounded below for any fixed r. The same geometric dominance in r therefore gives

    sum_{r, allowed prefixes} binom(L_A-r+1,2)/(h^2 P_j)
        -> A(x)(1+x)^2/2.

Here the binomial counts ordered b1,c1 inserted in gaps starting at r and ending before the last A.

Now Z_(j+r)/Z_j -> R(x)^r for each fixed r>=0, R(x)=(1-x)/(2-x); these ratios are bounded by a fixed geometric sequence for all r on the central band, directly from consecutive binomial ratios. Nested sums in ell,k (or ell,m,k) have at most polynomially many terms at each fixed offset k-j, so dominated convergence applies to all of them. In particular the double-sum coefficient is sum_{r>=0}(r+1) R^r=(2-x)^2.

- For IV, the first triple sum of Q's in the exact formula is O(Z_j) uniformly, whereas the V double sum divided by h Z_j tends to x(2-x)^2. Thus the contribution per central j divided by h^2 W_j tends uniformly to (1+x)A(x)x(2-x)^2; at x=1/2 it is 81/32.
- For VI, only a1 occurs before c1. After c1 place b1 at ell>=j, a2 at k>=max(1,ell), k<h. The remaining b2,c2 must be inserted in that order before B_last, giving binom(L_B+1,2) choices in each ballot suffix. Thus the normalized contribution tends to A(x)x(2-x)^3/2, equal to 81/64 at x=1/2.
- For VIII, cut before c2 instead. Here a1 precedes B_0 and b1,c1 must be placed in order before A_last. The prefix moment is the one involving L_A above. After c2 insert b2 at ell>=j and a2 at k>=max(1,ell), k<=h, then use Q. The double-sum factor is again (2-x)^2. This gives A(x)(1+x)^2 x(2-x)/2, equal to 81/64 at x=1/2.

For the other templates the following bounds show they are lower order; the same concentration and geometric domination apply. In I only a1 precedes c1, and all b1,c2,b2,a2 must occur before C_0. Their placements have at most polynomially many choices in k-j, so the central contribution is O(W_j). In II only a1 precedes c1; b1,b2 precede a2 and c2, with at most the single c2 free in the suffix after a2. This gives O(h W_j). In III, a1,b1 precede c1, and c2,b2,a2 must occur before C_0, again O(h W_j). In V the constraints A_last<c1<b1<a1<B_0 force every A before B; the remaining high interleaving is binary, at most binom(2h,h). In VII the constraints B_last<c2<b2<a2<C_0 force all B before C, also allowing at most binom(2h,h) high words. In V and VII low placements contribute at most a fixed polynomial, exponentially negligible compared to B_h.

Summing the central contributions using the concentration of W_j, with the exponentially small tails controlled as above, gives

    S_IV ~ (81/32) h^2 B_h,
    S_VI ~ S_VIII ~ (81/64) h^2 B_h,
    sum_i S_i ~ (81/16) h^2 B_h.

Multiplication by 2 and Stirling's formula establish Section 1. This proves the asymptotic analytically for arbitrary integer p>=5 tending to infinity, and thus in particular along primes.

## 6. Reproduction, census and status

- [InflatedSeeds50.lean](../sims/InflatedSeeds50.lean): all_prefixes_six, all_prefixes_five, base_final_five by kernel decide (+kernel); four elementary runner-transfer lemmas; Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. The finite certificates model literal beta sets and degree transitions, not group-algebra rank. The uniform transport and suffix theorem are analytic.
- [inflated_trace50.py](../sims/inflated_trace50.py) (standard library; imports the earlier uniform_trace50.py): independent exact finite bitset enumeration, all eight prefixes and final graded defects for p=5,...,60, disjoint dependent projections, 822,976 dependence ideals, class IV ballot formula compared to ideal count at 56 integer parameters. Run "python inflated_trace50.py --census" from sims. The optional complete histogram-state enumeration checked every supported word through 3p for p=5,7,11, merging words with identical full shape-degree multisets. At each level the word-multiplicity-weighted path total equals I_n by the involution recurrence. For these three primes the total positive-even fixed-space criterion defect is zero at all smaller sizes, and exactly L_p at 3p (2,370 / 14,904 / 259,788 cumulative states respectively). This is an exact finite census of the criterion, not a proof of rank equality at smaller n or an exhaustion theorem at arbitrary p. In particular other types of rank obstruction need not be visible to this criterion.
- The uniform proof is not an end-to-end Lean formalization; independent mathematical review and scoped external priority remain open. The stronger lower bound does not resolve the first failing order in any prime, and the existing single-class Catalan formula and core-reflection results retain their independent value.
