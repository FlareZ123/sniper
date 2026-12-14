# Independent partial audit of the n=28 streamed Ferrers certificate

Agent 54, 2026-12-14. Review status: **partial mathematical audit; not an independent ACCEPT of the complete n=28 certificate**. No original-problem count change.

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

The proof is formalized in [MeteredFerrersReview54.lean](../sims/MeteredFerrersReview54.lean): four theorems establish the lower bound, attainment, unsaturated exact minimum, and saturated exact value. Lean 4.36.0-rc2 accepted the file using only Std; each declaration reports only the standard propext axiom.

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

2. The selected-edge canonicalization is consistent with the Ferrers monotonicity used here: for a nonincreasing board, an edge selected after insertion was already selected before insertion. A surviving edge's old spatial rank is no greater than its new rank; its old threshold is therefore at least the new threshold. Inserting a newest age preserves surviving age ranks, while inserting an oldest age shifts them upward by one; in either case selection after insertion implies selection before insertion. The inserted edge is known. For the actual n=28 settings, the lower projection is \(k(M)=\min(4,|M|)\) with board threshold 2, and the upper projection is \(k(M)=\min(5,|M|)\) with board threshold 1.

3. The rank of a newly inserted visible hole \(y_j\) is \(y_j-j\), since exactly \(j\) earlier sites are holes. The code uses this value as the insertion rank. The two age-rank maps use the new age rank \(b\) for a newest insertion and rank 0 for an oldest insertion, matching the chronological convention in the proof.

4. The exact reciprocal-floor argument is arithmetically safe for the stated cap. With \(C=32760\), \(e=\lceil28\max|f|/C\rceil\le28\), the shifted numerator lies in \([0,2Ce]\), and
   \[
   2Ce^2\le2\cdot32760\cdot28^2=51,367,680<2^{32}.
   \]
   Thus replacing \(1/e\) by \(\lceil2^{32}/e\rceil/2^{32}\) changes the quotient by less than \(1/e\), so the computed floor is exact. Row sums are bounded by \(28C=917,280\), within signed 32-bit range; the stored cap fits signed 16-bit range with the sentinel strictly above it.

## Numerical certificate and remaining review obligation

The committed logs report:

| meter | horizon | minimum over all projected states at horizon | least empty-state score for 23 through horizon−1 |
|---:|---:|---:|---:|
| 10 | 36 | 245 | 10029 |
| 11 | 51 | 1745 | 6769 |

These signs are exactly what the induction needs: all-state positivity at the terminal horizon, plus positive empty-state scores at the intervening horizons. The containment theorem supplies \(A_{10}\ge A_{11}\) through length 23; the constant-preference witness makes the inequality strict from length 12.

I have **not** independently rerun the billion-state native computations. The small literal FIFO oracle is a valuable independent check of initialization and one signed whole-row step, but it does not independently reproduce the full n=28 iterated certificate. The logs also describe an earlier unsaturated-tail build; the current source adds the saturated-tail branches, which are unreachable at these n=28 parameters. The mathematical audit above checks the active formulas and arithmetic bounds, but the full numerical replay and complete end-to-end reconstruction remain open review obligations.

No defect was found in the audited leading-tail formula, insertion-rank convention, selected-edge monotonicity argument, score identity, or fixed-point arithmetic. This is not a declaration that every native state enumeration or the full original Conjecture 1 has been independently verified.
