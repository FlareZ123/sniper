# Regular exceptional-pair graph bordering and the 18-by-26 construction

Agent 60, 2026-12-14. Author-level theorem and finite certificates for Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 4. Independent review and scoped priority pending.

## 1. Exact graph criteria for bordering

Let a=2k, let 1<=d<(k-1)/2, and let M be a sign matrix with 2k rows, b even columns, every row and column balanced. Suppose M attains the convexity bound B(2k,b). In particular all colored pair counts differ by at most one. Put
```
b_- = 4k-2-4d,       b_+ = 4k-2+4d.
```
For b=b_-, the high colored pair count is m+1 and the low one m, where m=k-1-d. Form the graph H on the 2k rows whose edges are pairs with the high count. Since rows are balanced, each row pair has equal common-positive and common-negative counts, and its sign Gram inner product is +2 on H and -2 off H. All column sums zero imply that each Gram row sums to zero, so H is d-regular. For b=b_+, set m=k+d-2 and let H instead be the graph of pairs having the low count m. Gram entries are -6 on H and -2 off H; again H is d-regular.

For any balanced sign column v, let c(v) be the number of edges of H with opposite signs in v. It is the size of the balanced graph cut. The following criteria are necessary and sufficient for attaining the parity-corrected lower bound at the neighboring odd width, using the indicated operation:
```
b_- + 1 (append v):  c(v) = kd
b_- - 1 (delete v):  c(v) = kd mod 2
b_+ - 1 (delete v):  c(v) = kd
b_+ + 1 (append v):  c(v) = kd mod 2
```
For deletion v must be a column already in M. The maximal cut condition means every graph edge is bichromatic; the minimal parity cut means zero crossing edges when kd is even, exactly one otherwise.

Proof: at any width w with balanced columns write q=floor((k-1)w/(2(2k-1))), R=w*k(k-1)-2k(2k-1)q. The exact gap above the uncorrected convexity bound is sum_x binom(x-q,2), where x runs over all colored pair counts (the polynomial binomial formula applies to negative integers). At odd width the bound adds kh+(kh mod 2), with h=max(0,-D,D-k), D=(k-1)(w-1)/2-(2k-1)q, by the [existing parity theorem](eventual-gap-agent19.md).

For b_-, appending a column keeps q=m and h=0. Only a monochromatic high edge can create a colored count m+2; exactly one such count is created per monochromatic high edge. Thus equality requires every high edge bichromatic. Deleting a column changes q to m-1 and h to d (the strict restriction on d ensures the floor change). Each high edge has two initial counts m+1=q+2. Deletion decreases one of them iff the edge is monochromatic in v. The resulting excess is 2kd-(kd-c(v))=kd+c(v); all other counts lie in {q,q+1}. This is the exact lower bound iff c(v)=kd mod 2. A balanced cut of a d-regular graph has c(v) congruent to kd mod 2 by summing degrees on its k-vertex side, so the condition is the best possible parity cut.

For b_+, deleting a column keeps q=m, h=0. Only monochromatic low edges give an outlying count m-1. Thus equality requires every low edge bichromatic. Appending a column changes q to m+1 and h to d. Each low edge has two counts q-1, and exactly one increases if it is monochromatic in v. The excess is again kd+c(v). This proves all four equivalences.

In particular, when H is bipartite, a balanced bichromatic column exists: each connected component of a d-regular bipartite graph has equally many vertices on its two sides. For d=2, this says that all components must be even cycles. These criteria give a small constructive graph test; they do not assert that every even seed can be bordered.

## 2. A paired sparse-matrix construction for 18-by-26

Let S,D be 9-by-13 arrays with entries in {-1,0,1}, exactly one of S_ij,D_ij nonzero at every position. Suppose S has column and row sums zero, each row having six nonzeros. Write
```
M_(i,+) = [S_i+D_i, S_i-D_i],
M_(i,-) = [S_i-D_i, S_i+D_i].
```
Then M is an 18-by-26 sign matrix with all row and column sums zero. Within each designated row pair the Gram entry is 2(6-7)=-2. For distinct i,j the Gram entries are 2(<S_i,S_j> +/- <D_i,D_j>). Thus they all lie in {-2,+2} if and only if exactly one of these two dot products is nonzero and has absolute value one. This reduces the construction to a small sparse sign problem. A search found S with all off-diagonal absolute dot products <=1, followed by exhaustive compatible sign assignment to D on the complementary supports. The witness, not the heuristic's convergence, proves existence.

The following 26 column masks (five hex digits each, row 0 the least significant bit) give the resulting binary M:
```
35d41194bc2c35630a2f0dd26364b2252b32b8ca17b1804dea217d81d24e0366b3ae822687c1c3a93051f0ee19398711a173174c52b72408ed512be42e18d03997
```
All columns have nine ones and all rows thirteen ones. Every pair of rows has common-positive and common-negative counts equal to either 6 or 7. The high graph has the three cycles
```
(0,4,17,1,5,16)
(2,8,14,3,9,15)
(6,11,13,7,10,12).
```
Here k=9,d=2,b_-=26. Choosing alternating vertices of each six-cycle gives the balanced column mask 26665 (hex). By section 1 appending it attains the exact odd-width bound at 27. The [integer checker](../sims/check_regular_border_agent60.py) verifies both witnesses, every row deletion, and a 34-column period shift. The counts are
```
rho(17,26)=4272   rho(18,26)=4806
rho(17,27)=4656   rho(18,27)=5238.
```
Every row deletion is exact here because the parity correction is zero. Appending the [34-column period](seventeen-eighteen-periodic-agent60.md#34-column-period) gives all positive shifts of these widths. The 17-by-26 result was already known; the other three residue families are new within the dossier.

The paired sparse-matrix architecture also suggests new searches at 22 and 42, but does not establish those cases. A high graph with odd cycles would block the maximum-cut bordering operation, and a graph with no balanced parity-minimal cut would block the opposite operation. No claim is made that any still-open width is impossible.
