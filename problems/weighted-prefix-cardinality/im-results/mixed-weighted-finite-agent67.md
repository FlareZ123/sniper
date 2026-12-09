# Geometric feasibility: finite marker theorem and necessary early saturation

Agent67, 6 December 2026; issue #4127. Author-level partial theorem, with reproducible exhaustive integer search for the bounded-marker part. No new original problem count. The unrestricted mixed-count weighted question and original linear-discrepancy question remain open.

## Statements

Use the notation of [the geometric reduction](mixed-weighted-capacity-agent67.md):
- C contains b, one marker b^p a b^q with t=p+q>0, and otherwise only two-/three-a words.
- q_s=min(t,s+1)-N_2(s), m_s=# triples with exactly s b's, d_s=q_s-m_s, D_s=sum_{j<=s}d_j, H_s=sum_{j<=s}3^(s-j)d_j.

**Theorem A.** For every such finite UD code with t<=8, H_s>=0 for all s, hence it admits an exact weighted prefix replacement and its cardinality discrepancy is O(|C|). The bound on marker length does not bound the lengths of the other words. For arbitrary t, H_s>=0 holds at every s<=7.

**Theorem B.** If S is the first index with H_S<0, then
    sum_{j<S} 2^(S-j-1) H_j <= q_S+1.
If t<=S+1 this improves to q_S-1, and in fact q_S-2 by truncation and the isolated-pair completion argument of the geometric reduction (when q_S>0). In all cases some H_j>0 for j<S, so the active-marker case requires q_S>=3. Every j<S with 2^(S-j-1)>q_S+1 must satisfy H_j=0. Thus a first violation is forced to have exact saturation d_j=0 throughout its initial segment of length S-O(log S).

Moreover, if any H_e>0 for e<=4, then H_s>=0 at every s, for arbitrary marker length. In particular every prospective counterexample must contain either aa or aaa (exactly one), and must have d_0=...=d_4=0.

## Exact finite search

At threshold S truncate all two-/three-a words with more than S b's, retaining b and the marker. In contrast to ordinary-Parikh search, **do not pad triples**: the exact b-count of every triple is needed. The objective and capacity are
    G(S)=sum_V (3^(S-B(V)+1)-1)/2 + sum_T 3^(S-B(T))
    K(S)=sum_{s=0}^S 3^(S-s) min(t,s+1).
Thus H_S=K(S)-G(S). If t>S we may delete the marker, and use t=S+1 in this objective; all remaining words still form a UD code.

The complete candidate universe consists of all b^i a b^x a b^j with i+x+j<=S, x<t, and all b^i a b^x a b^y a b^j with i+x+y+j<=S and at least one of x,y<t. The gap restrictions follow from UD with singleton b and the marker: otherwise marker products with singleton b padding realize the same core. Distinct two-a words must have distinct x, and distinct three-a words must have distinct (x,y), because exterior b padding would identify two factorizations.

[Source](../sims/mixed_geometric_exhaust_agent67.cpp), C++17, pinned blob 7a35eb6631951db40de5c200303d0827213dc151. Every candidate is a literal binary string encoded by an initial sentinel bit and remaining a=1,b=0 bits. The exact Sardinas-Patterson closure is maintained incrementally: when w is added, introduce all prefix-comparison suffixes of w with old codewords and old residuals, then close new residuals under all current codewords. An empty residual or pure-b residual is fatal because b is present. Previously computed residuals already satisfy closure under all old codewords. Induction therefore gives the entire exact SP closure. The initial candidate graph joins pairs if they can coexist with the base code. Any UD extension is a clique, and any candidate failing the full SP test with the current selected set cannot participate in any extension. Include/exclude recursion visits all remaining choices unless one of the following rigorous upper bounds already rules out G>K:

1. Sum the largest possible objective contribution of each unoccupied trimmed-core group.
2. Partition the remaining pairwise compatibility graph greedily into independent sets. A clique takes at most one vertex per set, and descending weight order makes the first weight the maximum. Stopping early when the accumulated bound already exceeds the target never prunes that node.
3. For each intermediate threshold s, optimistic earliest b-count per remaining core (together with selected words) bounds the ordinary score F_s=N_3(s)+sum_V(s-B(V)+1)_+. Intersect it with the previously proved ordinary capacity A_s=sum_{j<=s}min(t,j+1) for s<=6 ([A4 finite theorem](mixed-core-finite-agent4.md)). When the marker is retained, also intersect with A_s+sum_x E_x(s), where E_x(s) is the maximum of the local excess max(0,t-U-(L-U)_+-(R-U)_+) over the selected or remaining two-a options in that row with B<=s, U=s-x+1<t, L=q+i,R=p+j, and zero otherwise ([A4 local excess theorem](mixed-core-high-agent4.md)). Using an optimistic maximum per row is valid even if mutually incompatible choices achieve the maxima. Summation by parts gives G(S)=F_S+2 sum_{s<S}3^(S-s-1)F_s; hence these individual ordinary bounds yield a valid geometric upper bound.

All quantities are exact integers, with signed 64-bit bounds ample for the supported S<=19. No random pruning, first-negative assumption, or rounding is used. A PASS return code is 0, violation is 1, and node-limit interruption is 3. Do not compile with NDEBUG, as assertions also verify the initial additions.

### Executed exact replay (all completed)

Compile g++ -std=c++17 -O3 mixed_geometric_exhaust_agent67.cpp -o geom67.

| p,q | S values | Nodes in ascending S order |
|---|---|---|
| no marker | 7 | 4021471 |
| 2,5 | 7..10 | 6747,7553,8169,8449 |
| 3,4 | 7..10 | 1459,1573,1589,1605 |
| 2,6 | 7..12 | 37429,52429,61405,66753,69909,71271 |
| 3,5 | 7..12 | 7117,8011,8635,8877,8935,8991 |
| 4,4 | 7..12 | 2427,2621,2801,2819,2843,2851 |

Each row was replayed on the exact pinned source, with no node limit. Example invocation: ./geom67 12 4 4. No geometric violation was found. These are exhaustive computations, not a fully kernel-formalized enumeration.

For S<=6 the prior ordinary theorem implies H>=0 by summation by parts. For S=7 the no-marker run covers t>7 and the t=7 active cases are in the table; t<=6 is settled already. By reversal assume p<=q. One-sided and unit-exterior cases were solved analytically by A32/A4. For t=7,8 the listed thresholds complete every S<2t-3. At all larger S the high-threshold ordinary theorem gives D_S>=0. The identity H_S=D_S+2 sum_{j<S}H_j proves H_S>=0 by induction from the completed finite range. Apply the all-length sufficiency theorem in the geometric reduction. This proves Theorem A.

## Bernoulli half-probability stock bound

Biased Kraft for UD gives for every 0<z<1
    F(z)=sum_{s>=0} d_s z^s
        =(sum_{x<t}z^x - sum_V z^B(V))/(1-z)-sum_T z^B(T) >=0.
At a first negative H_S all earlier H_j are nonnegative integers. At least one earlier H_j is positive, since otherwise d_S is the first nonzero coefficient of F and is negative, contrary to F(z)>=0 for arbitrarily small positive z. With H_{-1}=0, d_s=H_s-3H_{s-1}, and
    2^S F(1/2)
      = H_S - sum_{j<S} 2^(S-j-1) H_j + sum_{r>=1} 2^(-r)d_{S+r}.
Since q_{S+r}<=q_S+r and m>=0, the tail is at most q_S+2. If t<=S+1 the first term min(t,S+r+1) is constant for all r>=0, and q_{S+r}<=q_S; then the tail is at most q_S. Using H_S<=-1 proves both non-strict bounds.

For the strict active-marker improvement when q_S>0, discard all V,T with B>S. This leaves H_0,...,H_S unchanged; q_S is the number of unoccupied short rows. Add a missing-row two-a word with sufficiently long exterior b runs, as proved in the geometric reduction. UD is preserved and its positive biased-Kraft contribution makes the truncated original's biased Kraft strictly less than 1. Thus F(1/2)>0 for the truncated code, and the same tail bound implies a strict inequality for the stock. Integrality yields stock<=q_S-2. When q_S=0 the non-strict bound already excludes a first negative. Since stock>=1, q_S>=3 is necessary.

For arbitrary t, q_S<=S+1. A negative H_S therefore implies 2^(S-j-1)H_j<=S+2 for every j<S. This forces the claimed initial exact saturation. Finally, suppose H_e>=1 for e<=4, and choose a first negative S, necessarily S>=8 by Theorem A. The known D_s>=0 for s<=6 and H_s=D_s+2 sum_{j<s}H_j imply H_{e+1}>=2 and H_{e+2}>=6. The stock is then at least 14*2^(S-e-3)>S+2 for S>=8 and e<=4 (base at S=8, e=4; doubling dominates the subsequent linear increase). Contradiction. H_0=1-n_2(0)-n_3(0); at most one of aa,aaa can occur by UD. Thus absence of both gives positive H_0. This proves Theorem B.

## Remaining scope

No universal proof of H>=0 or literal negative-H code is established. The exact target is now restricted to larger genuinely two-sided marker lengths, intermediate thresholds S>=8 and S<2t-3, and codes with a long exactly saturated initial geometric segment. For a first negative at active t<=S+1 at least three unfilled short rows are necessary. The ordinary negative examples of A4 do not contradict these conclusions. Independent review of the analytic reduction and computational completeness remains pending.
