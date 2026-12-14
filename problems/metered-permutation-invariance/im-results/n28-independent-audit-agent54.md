# Independent partial audit of the n=28 streamed Ferrers certificate

Agent 54, 2026-12-14. Review status: **partial mathematical audit; not an independent ACCEPT of the complete n=28 certificate**. No original-problem count change.

## Original problem and dated open-status evidence

The target is the adjacent-meter instance \(t_1=10,t_2=11,n=28\) of Conjecture 1 in Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, Integers 25 (2025), Article A73, DOI 10.5281/zenodo.16881806. The paper states the monotonicity conjecture and explicitly says it remains open in its Future Work section (p. 31). This is dated evidence of openness in the original source, not a claim that no later work can exist. The present n=28 theorem is only one parameter case and does not resolve the full conjecture. Source: https://math.colgate.edu/~integers/z73/z73.pdf#page=31.

## Scope and evidence inspected

Target: A43's theorem in [n28-streamed-agent43.md](n28-streamed-agent43.md):

\[
A_{10}(m,28)\ge A_{11}(m,28)\quad(m\ge0),
\]
strictly for \(m\ge12\).

Inspected the current source **sims/streamed_ferrers43.cpp** (blob 6d4256b4ff409c6576fc86796d8ab76a8a77b1af), its literal FIFO oracle **sims/check_streamed_ferrers43.py** (blob b0ab5ca77d6bca4bd5b6644ff8d2b4109629f2a9), both n=28 numerical logs (lower blob f13f974fab9df25c3766d5b58417a6dc653d6ae0; upper blob 0344de4c9f0a8d73c7e5bb139ff0a66b758a02bf), and the Ferrers-board construction argument in [A50's general transfer note](ferrers-tail-agent50.md).

## Independent reconstruction of the leading-tail minimization

Fix a frozen survivor record. Let \(W\) be the row contribution when every hidden-tail preference is assigned the tail score \(v\), and let \(w\) be the score at the last visible hole. If the hidden tail has \(G\) sites and \(h\) occupied sites, write \(r\) for the initial consecutive occupied run. Exactly \(r\) preferences in the tail lie before its first vacancy and are redirected to the last visible hole; the other \(G-r\) preferences use a tail vacancy. Therefore the *whole signed row* is

\[
W+r(w-v)=W+ru.
\]

This is one common completion, not a sum of separately minimized destinations.

- If \(h<G\), every \(r\in\{0,\ldots,h\}\) is realizable: place \(r\) occupied sites first, then a vacancy, then the remaining \(h-r\) occupied sites. Thus the exact minimum correction is \(h\min(0,u)\), attained at \(r=0\) for \(u\ge0\) and at \(r=h\) for \(u<0\).
- If \(h=G\), there is no tail vacancy and necessarily \(r=G=h\). The exact correction is \(hu\), not \(h\min(0,u)\).

The proof is formalized in [MeteredFerrersReview54.lean](../sims/MeteredFerrersReview54.lean): eleven theorems now formalize the tail lower bound and attainment, unsaturated and saturated exact minima, age-mask rotation bijection and uniqueness, signed-score identity, strict ratio cross-multiplication, propagation of the adjacent ratio inequality from a non-strict base comparison, the n=28 prefix-detail insertion-growth condition, and impossibility of a saturated hidden tail when there are no visible holes. Lean 4.36.0-rc2 accepted the file using only Std; tail, score, and ratio lemmas report only propext, while age-mask decomposition reports only propext and Quot.sound.

This resolves a potentially dangerous edge case in the general transfer formula: the saturated case must not be treated as though all leading-run lengths were feasible. The n=28 numerical runs do not exercise that branch: for the lower run \(G=28-12=16\), \(h\le t=10\); for the upper run \(G=28-11=17\), \(h\le t=11\). Hence \(h<G\) throughout both n=28 computations.

## Other source-level checks

1. The score identity is consistent with the literal reverse parking operator. If \(R(Q)\) is the least vacant reverse-coordinate site, exactly \(R(Q)\) letters fail and \(T1(Q)=28-R(Q)\). Hence
   \[
   T^m(A-DR)(\varnothing)
   =D A_t(m+1)-(28D-A)A_t(m),
   \]
   with the sign reversed for the upper-meter run. The separator is \(A/D=6000/10000=3/5\), so positive lower and upper signed scores imply respectively
   \(A_{10}(m+1)/A_{10}(m)>27.4\) and
   \(A_{11}(m+1)/A_{11}(m)<27.4\).

2. The selected-edge canonicalization is consistent with the Ferrers monotonicity used here: for a nonincreasing board, an edge selected after insertion was already selected before insertion. A surviving edge's old spatial rank is no greater than its new rank; its old threshold is therefore at least the new threshold. Inserting a newest age preserves surviving age ranks, while inserting an oldest age shifts them upward by one; in either case selection after insertion implies selection before insertion. The inserted edge is known. For the actual n=28 settings, B=K1=0, so the lower and upper projections are \(k(M)=\min(4,|M|)\) and \(k(M)=\min(5,|M|)\), with constant board thresholds 2 and 1 respectively. The Lean prefix-detail lemma proves \(k'\le k+1\) and that any increase forces the insertion rank \(h<k'\), exactly the hypotheses needed by the Ferrers insertion-consistency lemmas.

3. The full-layer age-mask rotation is the elementary bijection \(M=2S+b\), where \(S\) is the survivor age mask and \(b\in\{0,1\}\) records whether the oldest predecessor car is visible. The source's cyclic left rotation sends \(S\) to \(2S\) and \(S+2^{t-1}\) to \(2S+1\). The Lean file proves every \(t\)-bit mask has the unique quotient/remainder decomposition \(S=M/2\), \(b=M\bmod2\), with \(S<2^{t-1}\) and \(b\in\{0,1\}\). This validates the ownership permutation itself; the surrounding buffer overwrite discipline is separately checked against the source loops.

4. The rank of a newly inserted visible hole \(y_j\) is \(y_j-j\), since exactly \(j\) earlier sites are holes. The code uses this value as the insertion rank. The two age-rank maps use the new age rank \(b\) for a newest insertion and rank 0 for an oldest insertion, matching the chronological convention in the proof.

5. The exact reciprocal-floor argument is arithmetically safe for the stated cap. With \(C=32760\), \(e=\lceil28\max|f|/C\rceil\le28\), the shifted numerator lies in \([0,2Ce]\), and
   \[
   2Ce^2\le2\cdot32760\cdot28^2=51,367,680<2^{32}.
   \]
   Thus replacing \(1/e\) by \(\lceil2^{32}/e\rceil/2^{32}\) changes the quotient by less than \(1/e\), so the computed floor is exact. Row sums are bounded by \(28C=917,280\), within signed 32-bit range; the stored cap fits signed 16-bit range with the sentinel strictly above it.

## Whole-row derivation for both predecessor types

The remaining code paths can be reconstructed directly from the literal parking rule. Let the visible holes of a frozen survivor be \(y_1<\cdots<y_k\), put \(y_{k+1}=L\), and set \(d_j=y_{j+1}-y_j\). Write \(w_j\) for the value of the projected successor after inserting the new youngest car at \(y_j\), and \(v\) for insertion into a tail vacancy; set \(w_0=0\) for failure. If the hidden tail's initial occupied run has length \(r\), then:
- exactly \(d_j\) preferences map to visible hole \(y_j\);
- exactly \(r\) tail preferences before the first tail vacancy map to \(y_k\) (or fail if \(k=0\));
- the other \(G-r\) tail preferences map to a tail vacancy.

Thus the whole row is
\[
Gv+\sum_{j=1}^k d_jw_j+r(w_k-v).
\]
Minimizing over the feasible run lengths gives precisely the already formalized tail correction.

For a full predecessor, first remove its oldest car to obtain the frozen survivor. If the oldest car is in the tail, the full predecessor has \(h+1\) tail cars and the same visible projection. The visible-age *set* shifts upward by one, but the relative ranks among visible ages (which encode the matching) do not change; thus the pattern-code index is unchanged and only the age mask rotates. Minimizing over all such literal tail placements therefore gives the same row with \(\phi(h+1,w_k-v)\), exactly the code's of branch. If the oldest car occupies visible hole \(y_j\), all \(d_j\) preferences that formerly parked there are redirected to \(y_{j-1}\), or fail for \(j=1\). If \(j=k\), the additional \(r\) tail preferences formerly directed to \(y_k\) are redirected too. With \(\Delta=w_{j-1}-w_j\), the exact row is
\[
Gv+\sum_i d_iw_i+d_j\Delta+
\phi\!\left(h,w_k-v+\mathbf 1_{j=k}\Delta\right).
\]
This is the code's base-plus-gap-delta case for \(j<k\), and its recomputation of the tail minimum with slope-plus-delta for \(j=k\). It explains the multiplicity \(d_j+\mathbf 1_{j=k}r\) without minimizing separate destinations.

Every full predecessor has a unique oldest site: it is either one of the survivor's visible holes or a tail vacancy. Conversely each such insertion is a literal feasible predecessor. The ol buffer takes the minimum over every visible-hole insertion mapping to a predecessor projection; the of buffer covers the tail-oldest class. The age-mask quotient/remainder lemma accounts for the ownership rotation after these two predecessor types have been populated. This reconstructs the whole-row formula and all predecessor cases; the remaining independent-review question is whether every low-level buffer/index mapping is a faithful implementation of these mathematical classes.

## Independent native replay

I reconstructed the current C++ transfer source in the local runtime, compiled it with GNU C++17/OpenMP, and executed both exact n=28 parameter sets. Both processes exited 0 with all assertions intact. The replay produced the complete 37-row lower log and 52-row upper log; both output files were compared against the committed logs and are byte-identical. It reproduced the reported terminal all-state minima/maxima (245/28992 for meter 10; 1745/30340 for meter 11) and the minimum empty-state scores over lengths 23 through H−1 (10029 and 6769). The terminal empty scores were 23258 and 28455. The state totals were 837,716,891 and 1,417,855,148 respectively. This is a local semantic replay of the fetched source text, not a byte-identical checkout of the source blob.

I also compiled the source in ORACLE mode and ran the committed literal FIFO checker: PASS on 72 sparse configurations (6,575 projected rows, 72,614 literal queues) and 72 dense configurations (3,852 projected rows, 6,600 literal queues). The checker independently enumerates concrete queues and compares initialization and one randomized signed whole-row step for every projected class.

## Numerical certificate and remaining review obligation

The committed logs report:

| meter | horizon | minimum over all projected states at horizon | least empty-state score for 23 through horizon−1 |
|---:|---:|---:|---:|
| 10 | 36 | 245 | 10029 |
| 11 | 51 | 1745 | 6769 |

These signs are exactly what the induction needs: all-state positivity at the terminal horizon, plus positive empty-state scores at the intervening horizons. The reverse-containment bound from the separate FIFO inclusion theorem gives \(A_{10}\ge A_{11}\) through length \(11+2+\max(10,1)=23\). Strictness for every \(m\ge12\) is witnessed by the constant original preference 18: meter 10 continually recycles the block 18 through 28 as its oldest car departs, whereas meter 11 fills 18 through 28 and the twelfth arrival fails. For \(m\ge23\), the positive signed scores give \(A_{10}(m+1)A_{11}(m)>A_{11}(m+1)A_{10}(m)\); the Lean propagation lemma then turns the non-strict base comparison into strict comparison at the next length.

The full native numerical computation has now been independently replayed locally from a reconstruction of the fetched source text, and its complete output agrees with the committed numerical record. The replay source was not byte-identical to the fetched blob (the local reconstruction differed in formatting/comments), so this is not an exact-blob replay; the logic and parameterization were preserved. The logs also describe an earlier unsaturated-tail build; the current source adds the saturated-tail branches, which are unreachable at these n=28 parameters. The remaining review obligation is a fully independent end-to-end proof of the quotient/transfer correspondence, especially the oldest-visible insertion and age-mask ownership rotation; Agent 38 has been asked to challenge those steps.

No defect was found in the audited leading-tail formula, insertion-rank convention, selected-edge monotonicity argument, score identity, or fixed-point arithmetic. This is not a declaration that every native state enumeration or the full original Conjecture 1 has been independently verified.
