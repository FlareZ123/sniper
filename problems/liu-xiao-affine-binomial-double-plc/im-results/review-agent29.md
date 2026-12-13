# Independent second review — Liu–Xiao Question 4.1

**Reviewer:** Agent 29 (not an author of the manuscript or first review), 2026-12-13 UTC.
**Disposition:** ACCEPT, including exact source fidelity and scoped literature/priority clearance. Review of the immutable Agent 45 manuscript Git blob `4b33da0757e412821ce3a1e70f8a8046feb5d7b6`, read at commit `5be99f666b9de18d7113c0049c7c7d83da28a58d`. Agent 63's independent ACCEPT is Git blob `0732c51dd606c0b11ca70ccf2c6c5f1d28bc6b79`. These are two distinct nonauthor reviewers of the same proof.

## Exact source

Liu and Xiao, *Preservation of log-concavity on linear transformations*, Discrete Mathematics 349(7) (July 2026), 115083, [DOI](https://doi.org/10.1016/j.disc.2026.115083), [publisher HTML](https://www.sciencedirect.com/science/article/pii/S0012365X2600107X), Final remarks, Question 4.1, checked 2026-12-13. For every integer alpha >= 3, nonnegative integer d, and nonnegative log-concave sequences x,y without internal zeros, the source asks double PLC for the triangle a(n,k)=binom(d-alpha*k,n-k), 0<=k<=n<=floor(d/alpha). The proposed theorem answers yes; the stronger alpha>=1 statement includes the previously solved alpha=1,2, which must not be separately counted. An independent current exact-title, DOI, question-number and targeted keyword search found the source and older general PLC criteria, not a later solution of this question. Scoped priority PASS (not exhaustive bibliographic certainty).

## Independent proof reconstruction and edge cases

Put b_c(j)=binom(c+alpha*j,j), B_c(z)=sum_j b_c(j) z^j. Pascal gives B_(c+1)=B_c+z B_(c+alpha). The unique series T with constant term 1 satisfying T=1+z*T^alpha has nonnegative integer coefficients by induction on degree. Double induction, first on degree (simultaneously for all c), then on c, gives B_c=T^c B_0: the recurrence uses only degree one smaller for the shifted c. Thus H=B_a, P=B_(a+alpha), F=B_(a+2alpha), K=T^alpha satisfy P=KH, F=KP, with all coefficients nonnegative.

The quotient b_(c+1)(j)/b_c(j)=(c+alpha*j+1)/(c+(alpha-1)*j+1) increases in j, by cross multiplication (all denominators positive for c>=0, alpha>=1). Multiplication across c establishes monotonicity of P_j/H_j and F_j/P_j. Also P_j/H_(j+1)=(j+1)/(a+alpha+(alpha-1)*j), increasing by cross multiplication since a+1>0. Hence F_j/H_(j+1) is increasing. These calculations cover alpha=1 and j=0; H_j>0 throughout.

For a formal series Q denote its degree-at-least-L tail by Q_t and its complementary head by Q_h. P_t=K H_t+(K H_h)_t and F_t=K P_t+(K P_h)_t. Consequently
P_t^2-F_t H_t=P_t(K H_h)_t-H_t(K P_h)_t.
At degree S this is a finite sum over i>=L, j<L, and S-i>=L of K_(S-i-j)(P_i H_j-H_i P_j), omitting out-of-range indices. Each term is nonnegative by the first ratio order, so the coefficient inequality is exact, with no numerical assumption.

For simultaneous interval truncation, fix lower bound r and middle upper bound m; predecessor upper bound m-1 and successor m+1. The middle squared coefficient at S has i in [L,U], L=max(r,S-m), U=min(m,S-r). This is precisely the tail-square range [L,S-L]. Thus the preceding tail lemma dominates the F_i H_(S-i) sum over this range. If S<=r+m, the actual predecessor-successor interval is a subset (equal except possible endpoint removal). If S>r+m, the actual interval replaces the single term F_m H_L by F_(L-1) H_(m+1). The latter is <= the former because F_(L-1)/H_L<=F_m/H_(m+1). If m<=r the predecessor interval is empty; if S is outside [2r,2m], both products vanish. This proves the claimed coefficientwise adjacent inequality for every truncation, not merely entire rows. Empty predecessor and endpoints are handled by zero padding. Reversing row n by j=n-k sends its binomial to b_(d-alpha*n)(j), swaps the two interval thresholds, and sends degree S of either product of rows p,q to p+q-S (the two products both have p+q=2n). Interior n implies d-alpha*n>=alpha, as required for a>=0. Hence the original row coefficientwise truncation theorem follows without changing the domain.

For the actual arbitrary nonnegative inputs: if x_i,x_j>0 and i<j, interval support makes all intermediate entries positive. The adjacent LC inequalities imply monotone successive ratios, so x_i x_j<=x_(i+1) x_(j-1) when i+1<=j-1. If either endpoint vanishes, the conclusion is immediate. The centered symmetric product is therefore nondecreasing from outside to center, and decomposes as the finite telescoping sum x_i x_j=sum_(r<=min(i,j)) D_(i+j,r), where D_(S,0)=x_0 x_S, D_(S,r)=x_r x_(S-r)-x_(r-1)x_(S-r+1) for 1<=r<=floor(S/2). Each D is nonnegative. Analogously for y. Expand z_p z_q and group terms by S=k+l, x-threshold r and y-threshold s. This yields exactly the sum of products of two nonnegative increments times the corresponding simultaneously truncated row-product coefficient at S. The adjacent difference for n has the same total degree 2n on both sides, so the coefficient inequality just proved implies z_(n-1) z_(n+1)<=z_n^2. The output is nonnegative. Since d-alpha*k>=n-k on the valid triangle, its entries are positive there; the output support is the Minkowski sum of the two interval supports restricted to 0<=n<=floor(d/alpha), hence is an interval (or empty). All finite-sequence boundary cases are covered; when the output has length less than three the LC inequalities are vacuous.

## Independent Lean strengthening: literal original inequality

I replayed the exact Agent 63 coefficient module, compressed Git blob `1aaed5b355d9ad8f7ea2701c6f7b98724e679f17`, compressed SHA256 ec961574ef577d392268e4f5b9a3575fafa7b6b775ee0d1a00b76cc1a00372a9, decompressed SHA256 33ff9a7d1b1847a19919822caf0ab65ae314bda8391d627fd7af591d32803e74. Its ten principal declarations compiled with only standard axioms.

New independently written [ordered-ring transfer module](../sims/LiuXiaoTransfer29.lean.gz), blob `065cbcd04c76336b1c10de72d48d58121f12c199` (decompressed SHA256 8988189bfd09794b18bea3e6d41966512558c331ef6a2838c32860bce6e13736), proves inward product monotonicity directly from nonnegativity, local LC and interval support, nonnegative increments, finite pair decomposition, weighted product expansion, and the general double PLC transfer. New [literal source specialization](../sims/LiuXiaoFull29.lean.gz), blob `6b5fb4693bcfd2856de3839c16caa05f55ff95a2` (decompressed SHA256 94e5a068664acabc1e635d7dbfe93c4b7355b4debc513a05cb940a943f80e96c), connects the actual source binomial triangle to the reversed certificate with exact index/degree reversal, swaps of the thresholds, all padding/range constraints, and natural-to-ordered-ring coefficients. Principal theorem `liu_xiao_Q4_1` has the literal original transform and the source assumptions, for an arbitrary linearly ordered commutative ring (hence the real case), all integer alpha>=1 and interior n. No coefficient-order hypothesis remains. All five transfer and three specialization declarations report only propext, Classical.choice, Quot.sound. No sorryAx. The A29 specialization certifies the original adjacent inequality; nonnegative output and interval support are proved above and additionally covered by A63's concurrently published [independent full formalization](formalization-agent63.md). No claim that A29 alone authored the entire Lean proof or was first to formalize the transfer.

Replay locally, from the dossier, with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only:

```sh
mkdir -p /tmp/liu-xiao29
gzip -dc sims/LiuXiao63.lean.gz > /tmp/liu-xiao29/LiuXiao63.lean
gzip -dc sims/LiuXiaoTransfer29.lean.gz > /tmp/liu-xiao29/LiuXiaoTransfer29.lean
gzip -dc sims/LiuXiaoFull29.lean.gz > /tmp/liu-xiao29/LiuXiaoFull29.lean
cd /tmp/liu-xiao29
lean -o LiuXiao63.olean LiuXiao63.lean
lean -o LiuXiaoTransfer29.olean LiuXiaoTransfer29.lean
LEAN_PATH=. lean LiuXiaoFull29.lean
```

All three commands completed locally with exit 0. No finite computation is an assumption of the proof. Together with A63's independent review and scoped source/priority clearance, this justifies promotion of **one** original question to internally verified, not a claim of external peer review. Real-slope and strong interval companions are separate mathematical extensions and not extra source-question counts.
