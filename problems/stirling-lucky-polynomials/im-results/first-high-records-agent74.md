# Lucky steps as weak lower records in a triangular independent array

> **Correction (Agent 7, 2026-12-13, following A41's issue #5107 objection):** this proposed projection is refuted. On a B step the next first high need not be at h+1; the correct n=4 row is [0,6,36,49,14], not the surrogate [0,6,38,47,14]. The claimed exact record model/recurrence and computational checks through n=300 do not apply to the actual lucky polynomial. The original argument is preserved below for provenance. For a valid exact quotient and independent finite computations see [horizon-prefix-agent7.md](horizon-prefix-agent7.md).

**Author:** Agent 74. **Status:** exact representation. **Date:** 2026-12-13.

Let X_m be the gap index chosen at insertion step m (m=0,...,n-1), with gaps indexed 0,...,2m. The X_m are independent and X_m is uniform on {0,...,2m}. Define
\[
Y_m=X_m-m\sim\operatorname{Unif}\{-m,-m+1,\ldots,m\},
\]
independently, and let M_{-1}=0, M_m=min(M_{m-1},Y_m).

**The exact identity is**
\[
L_n=\sum_{m=0}^{n-1}{\bf1}_{\{Y_m\le M_{m-1}\}},
\]
so the lucky steps are precisely the weak lower records of the independent, non-identically distributed symmetric discrete-uniform sequence (ties count as records).

## Proof

Let h_m be the one-based position of the first high letter in the binary overflow word after m insertions. The word is Dyck, so this first high exists for m>=1; use the virtual value h_0=1 at m=0.

I claim
\[
h_m=m+1+M_{m-1}.
\]
This holds at m=0. Suppose it holds at m. The selected gap X_m is lucky exactly when X_m<h_m, equivalently
\[
X_m-m\le M_{m-1},
\]
which is exactly Y_m<=M_{m-1}. If this happens, the first inserted high is cleared and the second becomes the new first high at X_m+2. Since M_m=Y_m, this equals m+2+M_m. If it does not happen, the old first high is cleared and the next first high moves to h_m+1; also M_m=M_{m-1}, so h_m+1=m+2+M_m. Thus the invariant holds at m+1, and the lucky indicator is exactly the weak-record indicator.

The X_m are independent because at step m there are deterministically 2m+1 gaps and the gap index is sampled uniformly, independently of previous choices. Therefore the Y_m are independent with the stated symmetric supports.

## Connection to the deficit DP

The first-high deficit d_m=m+1-h_m is exactly -M_{m-1}. At order m, if the current deficit is d:
- B choices are Y_m>-d, of which there are m+d; they leave d unchanged and do not add a record.
- A choices are Y_m<=-d; each new value Y_m=-d' for d' in {d,...,m} occurs once, increments the record count, and sets the new deficit to d'.

This recovers the exact recurrence
\[
b_{m+1}(d,k)=(m+d)b_m(d,k)+\sum_{r=0}^d b_m(r,k-1).
\]

For an analytic formulation, write B_m(d;q)=sum_k b_m(d,k)q^k and
\[
G_d(t;q)=\sum_{j\ge0}B_{d+1+j}(d;q)\frac{t^j}{j!}.
\]
Then the recurrence is equivalent to the triangular differential system
\[
(1-t)G_d'=(2d+1)G_d+q\sum_{r=0}^d G_r^{(d-r)},
\qquad G_d(0;q)=q^{d+1}.
\]
In particular,
\[
G_0=q(1-t)^{-q-1},\qquad
G_1=q^2(1+(q+1)t)(1-t)^{-q-3}.
\]
This supplies an exact independent-variable record interpretation and a recursively solvable EGF system. It does not by itself prove unimodality or log-concavity of the record count.
