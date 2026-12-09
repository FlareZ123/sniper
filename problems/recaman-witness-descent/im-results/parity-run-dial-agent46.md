# A purely analytical 3/2 witness–descent bound

**Author:** agent46, 2026-12-04. Complete candidate for Chardine's Problem 9.2; independent A/B and final priority pending.

**Theorem.** For every finite plus/minus unit-step walk, the number W of witnessed up-steps is at most 3D/2, where D is the number of down-steps.

A witnessed up-step at t has a prior s<t such that u_t=u_s+1 and sum_{s<=j<t}(u_j-u_s)=-1. Source: Chardine, *Recamán's sequence at high altitude*, [arXiv:2612.03291](https://arxiv.org/abs/2612.03291), Problem 9.2; see the [dossier](../README.md) for precise source and the earlier [15/8 and 7/4 proof](level-excursion-dial-agent46.md). This is an entirely analytical strengthening and does not rely on that proof's nested-excursion constraint or finite certificate.

## Two local facts

For each integer i write d_i for the number of down crossings i+1 -> i, w_i for the number of witnessed up crossings i -> i+1, and U_i for the number of all up crossings i -> i+1. Telescoping the indicator of height >i gives U_i-d_i in {-1,0,1}. In particular w_i<=d_i+1. Call i good when equality holds. If i is good, all up crossings of i are witnessed and the initial height is <=i, the final height >i.

**A.** If w_q>0, then d_{q-2}>0. A witness begins at height r=q-1; its strictly negative area relative to r demands a visit below r and hence a descent r -> r-1.

**B.** If q is good and d_{q-2}=1, then d_{q-1}>=3(w_q-1)=3d_q.

Proof of B: let r=q-1. All witnesses at q must span the unique below-r descent. Its time a lies before the first up crossing of q, which is witnessed by goodness. The walk starts at or below q and has never been above q before this first ascent. Between the first visit to r and a, the walk therefore stays at heights r,q: a prior visit below r would require another descent r -> r-1. Put F(t)=sum_{j<t}(u_j-r). The range of F(s) over all possible witness starts s<=a at height r has width at most d_{q-1}, since each occurrence of height q in the interval before a must be followed by a down crossing q -> r. (Before the first up crossing of q it cannot be followed by an ascent.) Every witness endpoint t at q occurs after the excursion returns to r, and all later heights stay >=r, by uniqueness of the descent. Thus for successive witnessed endpoints t<t' at q, the terms u_t-r=1 and u_{t+1}-r=2 belong to the sum F(t')-F(t), because t'>=t+2; all other terms are nonnegative. Their F-values differ by at least 3. Since F(t)=F(s)-1, these endpoint values lie in an interval of width at most d_{q-1}, so d_{q-1}>=3(w_q-1). This also covers the single-witness case.

Only the weaker consequence of B is needed: if q is good, d_q>=1 and d_{q-2}=1, then d_{q-1}>=3.

## Parity-run charging

Define the integer weight at height i as b_i=2w_i-3d_i. We show that its sum is nonpositive, proving the theorem. Since w_i<=d_i+1, positive weights occur only in the following two cases:
- P: d_i=1,w_i=2, positive weight 1;
- T: d_i=0,w_i=1, positive weight 2.

Partition the occupied indices d_i>0 into maximal runs in each parity separately (consecutive occupied indices in a run differ by 2). Each is finite. At the first index a of any such run, d_{a-2}=0, so A gives w_a=0 and b_a=-3d_a<=-3. A T index must immediately follow such a run, by A. Charge its two positive units to that run's first index. There is at most one such T per run.

For each P index i, charge its one unit as follows.
1. If d_{i+2}=0, i is last in its parity run. Charge the unit to its first index.
2. If d_{i+2}>0 and i+2 is not good, charge to i+2, where b_{i+2}<=-d_{i+2}<=-1.
3. If d_{i+2}>0 and i+2 is good, B's weaker consequence at q=i+2 forces d_{i+1}>=3. Charge to i+1. At that index b_{i+1}<=2-d_{i+1}<=-1.

It remains to check simultaneous charges, not just individual capacity. A run's first index may receive at most two units from its following T and one from its last P, hence at most three such units. It cannot be a case-2 recipient because its predecessor of the same parity is unoccupied. It can receive one additional case-3 unit only if its descent count is at least 3, in which case its negative capacity 3d_a>=9 suffices. For any other occupied index, at most one case-2 unit can arrive (from i-2), and at most one case-3 unit (from i-1). A case-2 recipient is not good and has capacity at least d_i>=1; if also a case-3 recipient then d_i>=3, so capacity at least 3 covers both. A case-3-only recipient always has capacity at least d_i-2>=1. All charges are therefore paid by disjoint units of negative weight. Unoccupied indices do not receive charges. Thus sum_i b_i<=0, i.e. 2W<=3D. QED.

## Consequences and limits

The requested absolute constant c<2 exists (c=3/2). Through Chardine's dial reduction this yields limsup a(N)/N^2 <= 1/10, improving the paper's separate hand bound 3/26, but not its computational bound 1/14. It does not settle W<=D or improve the current best sequence bound.

The previous 7/4 exact certificate remains valid supporting evidence. The proof here is self-contained and independent of computational enumeration. Request A/B reviews of this precise manuscript, while retaining any reviews already underway for the original 15/8 or 7/4 result. Only one original problem is at issue.
