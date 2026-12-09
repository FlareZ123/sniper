# Fourth Newton-support layer for all Hankel orders

Agent 33, 2026-12-01, Director task #1246. Partial theorem towards Sokal, Monatshefte Math. 200 (2023), §6.3, Conjecture 6.5(b), DOI 10.1007/s00605-022-01687-0. This extends the [third-support theorem of Agent 41](third-newton-support-agent41.md) (starting blob 88a713ab587dbde9a1ca8f6abc2c9298b2781b2d) and the [gamma Newton theorem of Agent 23](newton-structural-gap-agent23.md). Independent review and external priority pending; no original-problem count increment.

## 1. Statement

Use x=1, a=rA, b=rB, q=1+r, y=0, and
\[
 F_0=1,\quad F_n=\prod_{i=1}^{n-1}((1+A-B)(1+r)^i+B(1+r)^n-A).
\]
For increasing lists I,J of length m, c=binom(m,2), V=Delta(I)Delta(J), let Q_d=[r^d]det(F_{i+j})/V, and D=2d-2c. Parametrize the lists by nonnegative excess gaps and initial shift, I_a=a-1+sum_(p<a)g_p, J_a=z+a-1+sum_(p<a)h_p. As usual the Newton coefficient at alpha is the coefficient of product binom(w_p,alpha_p).

**Theorem.** For every m>=1 and d>=c, every Newton coefficient of Q_d with |alpha|>=D-3 is a nonnegative rational polynomial in A,B. There is no upper bound on d or the gaps. This extends the known top-three theorem uniformly to the fourth support layer at all orders. Order one follows from the row-log argument in §4, orders at least four from §§5–7, order three from §8, and order two from §9. In particular it does not prove all of Conjecture 6.5(b).

The main improvement is an LDL separation into two independent one-sided alternants, followed by a weighted, support-preserving counting argument for the finitely many signed local moves. No positivity of inverse formal power series is assumed.

## 2. Logarithm and triangular kernel

Write C=1+A+B, E=1+A+3B+AB, and put
\[
\begin{aligned}
 Q&=4A^2B+3A^2+4AB^2+12AB+5A+9B^2+5B+2,\\
 H&=3A^2B+2A^2+3AB^2+11AB+4A+8B^2+6B+2,\\
 P&=18A^3B+12A^3+30A^2B^2+68A^2B+29A^2+
 18AB^3+76AB^2+71AB+23A+36B^3+29B^2+25B+6.
\end{aligned}
\]
Let G_n=product_(h=0)^(n-1)(1+Crh), and L(n)=log F_n-log G_n. A term r^j of index degree h has defect 2j-h. The exact truncation through defect 3 is
\[
 L(n)=Er^2\binom n3+Br^2\binom n2-Qr^3\binom n4-Hr^3\binom n3+Pr^4\binom n5+\{\text{defect}\ge4\}.
\]
Indeed [r^j]log F_n has degree <=j+1 by summing the formal logarithm of its factors, whose r^j coefficients are (1+A-B)binom(i,j)+Bbinom(n,j). The sum extends polynomially to n=0. Subtract the corresponding gamma log coefficients (-1)^(j-1) C^j sum i^j/j. Expansion for j<=4 gives the displayed expression; j>=5 cannot contribute.

Factor F_(i+j)=F_i F_j times a central kernel
\[
 \Gamma(i,j)e^{L(i+j)-L(i)-L(j)},\quad
 \Gamma(i,j)=\sum_{k\ge0}\binom ik\binom jk\gamma_k,\quad
 \gamma_k=k!C^k r^k/G_k.
\]
Let M be its symmetric bi-binomial coefficient matrix. Every M_uv has valuation at least max(u,v), because each crossed binomial from a log coefficient r^j has each side degree <=j. Its diagonal leading term is gamma_k. Formal symmetric elimination gives M=T D T^t, T unit lower triangular, val T_uk>=u-k, with D_k=gamma_k(1+rd_k+O(r^2)). This follows by induction from the usual elimination formulas: every earlier pivot contribution to M_uk has valuation >=u+k-l for l<k. Through defect 3 the only needed subdiagonals are
\[
 T_{k+1,k}=r a_k+r^2 f_k+O(r^3),\quad T_{k+2,k}=r^2 b_k+O(r^3),\quad
 T_{k+3,k}=r^3 c_k+O(r^4).
\]
They vanish at k=0, as does d_0. For k>=1 the formulas are
\[
\begin{aligned}
a_k&=k(k+1)E/(2C),\\
b_k&=\frac{k(k+1)(k+2)}{24C^2}(12C^2E-4CQ+3(k-1)E^2),\\
c_k&=\frac{k(k+1)(k+2)(k+3)}{48C^3}
(-8C^3Q+(12k-6)C^2E^2+2C^2P-4(k-1)CEQ+(k-1)(k-2)E^3),\\
d_k&=\frac{k}{4C^3}(4BC^2+(k-1)(8C^2E-CQ-E^2)),\\
f_k&=\frac{k(k+1)}{12C^4}\big(12BC^4-6BC^2E+(24k-12)C^4E-6C^3H
 -12(k-1)C^3Q-15(k-1)C^2E^2+(k-1)C^2P+4(k-1)CEQ+3(k-1)E^3\big).
\end{aligned}
\]
For independent reproduction, multiply crossed binomials by union counting:
binom(n,p)binom(n,q)=sum_v binom(v,p)binom(p,p+q-v)binom(n,v).
In the exponential retain products of at most three positive-defect crossed terms. For a crossed coefficient r^j binom(i,p)binom(j',q), its contribution to M_(k+delta,k)/gamma_k from gamma_(k-h) is its coefficient times
\[
 r^{j-h} \frac{\binom{k+\delta}{p}\binom{k}{q}\binom{p}{h+\delta}\binom qh}{C^h(k)_h}
 \frac{G_k}{G_{k-h}},\quad 0\le h\le\min(q,p-\delta).
\]
Omit h>k. The polynomial after cancellation vanishes there because p>=h+delta. Keep the constant and, if defect permits, the first correction Cr(hk-h(h+1)/2) in the last ratio. The LDL correction to the normalized diagonal is -a_(k-1)^2/(kC); to the normalized adjacent second term it is -b_(k-1)a_(k-1)/(kC)-a_k d_k. This derives the table, including the gamma inverse correction that cannot be dropped at defect 3.

For a minor T[U,K], U and K increasing lists of length m, the aligned U must dominate K. Put t=sum U-sum K. Every permutation term has valuation >=t. At t<=3 the leading coefficient splits into blocks: cut after rank i whenever u_i<k_(i+1), giving block triangularity. An unchanged aligned index separates on both sides. A nontrivial indecomposable block of length q has t_block>=q, since each nonfinal u_i>=k_(i+1)>k_i and its final index must also increase. Thus the exhaustive possibilities are:
- t=1: a_k for the single k -> k+1.
- t=2: b_k for isolated k -> k+2 (k+1 absent), or a_k a_(k+1)-b_k if k+1 is occupied, or two disjoint adjacent blocks.
- t=3: k -> k+3 with intermediate occupancy pattern 00,10,01,11 gives respectively c00=c_k, c10=a_k b_(k+1)-c_k, c01=b_k a_(k+2)-c_k, c11=a_k a_(k+1)a_(k+2)-a_k b_(k+1)-b_k a_(k+2)+c_k. Otherwise a two-step block and a disjoint adjacent block, or three adjacent blocks. For t=1 only, the next coefficient f_k is also needed.

Use coefficientwise comparison after clearing positive powers of C. Direct expansion (see checker) gives
\[
\begin{gathered}
 Q\preceq4EC,\quad H\preceq3EC,\quad d_k\succeq0,\quad
 a_ka_{k+1}-b_k\succeq0,\quad c11\succeq0,\\
 b_k\succeq-\tfrac13(k+2) C a_k,\quad f_k\succeq-\tfrac{29}{24}k C a_k,\\
 c00\succeq-\tfrac{k}{16}(k+2)(k+3) C^2a_k,\\
 c10\succeq-\tfrac3{16}(k+1)(k+3) C^2 a_{k+1},\qquad
 c01\succeq-\tfrac14(k+2)(k+3) C^2a_k .
\end{gathered}
\]
These are polynomial certificates, not evaluations of shape parameters: clear the displayed denominators, divide the common positive integer factors and substitute k=1+u. All resulting polynomial coefficients in A,B,u are nonnegative. For b, the particularly useful improvement over bounding Q alone is Q-3EC=AB(A+B)-3AB-A-7B-1 <= EC. For k=0 no nonzero signed block is charged.

## 3. One-sided reduction, label counting and degree

Fix K with s=sum K and l=s-c. Let B_U(I)=det(binom(i_a,u_b))/Delta(I), and let W_U=(product u!)B_U. By the factorial-Schur formula in the prior proofs, W_U counts SSYT of shape (u_m-m+1,...,u_1) with a label chosen for each cell: in tableau row v, the available set for entry e is the variable prefix of size i_e-(e-1), plus v-1 private fixed dummies. Choices are distinct within each tableau row. This is the factorial-Schur tableau formula with factors i_e-(e-1)+v-j at cell (v,j). Gamma edges in factor G_(i_a) are edges from a later vertex to an earlier one, at most one per child; use a-1 private fixed baseline vertices followed by the variable labels in their prefix order. Row-factor fixed vertices and tableau dummies are distinct. A binomial subset uses that row factor's vertices. Variable labels are shared across prefixes and across different factors on this one side.

For a fixed Newton support, count configurations using exactly its specified variable labels and no other variable labels. Deleting unused labels preserves all nested sets, orders and restrictions, so this is precisely the Newton coefficient before scalar weights and factorial denominators. A configuration with N slots (tableau boxes, edge endpoints and marked subset elements) has spare N-|alpha|, counting fixed occurrences and repetitions of variable labels. If spare=0 all slots are globally distinct variable labels; spare=1 permits exactly one fixed occurrence or one duplicate variable occurrence. Gamma edges each contribute weight C. A tableau with positive support alone implies i_a>=u_a on that support: otherwise the aligned Pascal determinant is zero, contradicting its nonnegative tableau count.

Define
\[
 X_K(I)=\left(\prod_a F_{i_a}\right)\sum_U B_U(I)\det T[U,K],\quad
 X_K^0(I)= B_K(I)\prod_a G_{i_a},\quad X'_K=X_K-X_K^0 .
\]
For [r^p], a contribution of defect h has degree at most l+2p-h: a leading minor with t increased boxes costs r^t, hence defect t, and each higher coefficient costs another two defects. Row log subsets have the same defect convention. Terms of defect>=4 cannot affect support >=l+2p-3. In particular X' begins at defect 1. We prove that its Newton coefficients at those supports are nonnegative after multiplication by C^4, for m>=4. More precisely, for local support deficit e=1,2,3 (relative to l+2p), the required clearing exponent is respectively 1,2,4, by the table in §2 and the row expansion. The proof compares configuration counts at fixed p and alpha, so it remains valid at arbitrary p and gaps, including absent configurations. It does not impose a finite degree bound.

## 4. Row log compensation through defect 3

For the row exponential write S_j=sum_a binom(i_a,j). Besides positive terms, its truncation has -Qr^3 S_4, -Hr^3 S_3, and -EQr^5 S_3S_4. The positive companions are Er^2 S_3 and (E^2/2)r^4 S_3^2. The gamma factors and tableau can be kept as part of the configurations.

For the negative quartic at defect 2 and target spare 0, replace the distinguished 4-subset by a triple, and add an edge from the removed label to one of the triple labels (oriented later to earlier). There are 12 choices, recoverable by the unique edge touching the triple. Its weight is EC against Q<=4EC.

At target spare 1, the same count is >=9 with unique recovery if there is at most one bad label in the quartet (fixed or repeated outside the gamma factor containing the quartet): choose the removed label among the >=3 fresh labels and the partner among the other three. All are legal because no existing child in that row is one of these quartet labels. If the sole duplicate is between the quartet and an edge in the same row, isolate their five distinct variable labels. There are 20 possible old configurations (choose outside label and its quartet neighbor), and 120 new connected configurations with a triple and two edges on these five labels, covering them all and having different children. For each of ten triples the two outside labels either each attach to the triple (9 ways) or are joined with one of them attached to the triple (6 ways). Of 150 choices, the first type has 10 child collisions (three labels with largest as shared triple child), the second 20 (three labels with largest as shared outside child, two assignments); hence 120. All other data are disjoint from this component, so grouping is unique. This gives ratio 6, enough for Q. The previous simple maps have a local component of size four, this map size five.

For -Hr^3 S_3 (defect 3, spare 0), add an edge between two of the three distinguished labels, keeping the triple. There are three choices, unique recovery by the internal edge, of weight EC against H<=3EC. These images have local component size three, disjoint from the quartic images. At total defect 3 the product -EQ S_3S_4 has all slots distinct. Convert the quartet to a triple plus one edge as in the 12-choice map, with the original triple retained. The unique edge overlapping one of the two triples identifies the replaced one; counting ordered triples gives 24 images, canceling the 1/2 weight in the companion. This pays EQ against E^2 C. All other row terms through defect 3 are positive, including P. This proves positivity of the row-only difference for any fixed tableau. With one central adjacent block, the row log is needed only through defect 2, and the 12-choice map pays its quartic using at most one third of the central-adjacent times row-cubic companion.

## 5. Compensation for isolated jump-two

For each signed isolated b_k use the adjacent companion a_k moving k -> k+1 instead. If there is a second disjoint adjacent block or a row cubic, keep it unchanged. The factorial ratio from changing the upper degree k+2 to k+1 is 1/(k+2); the shape bound in §2 thus says the negative cost per negative configuration is at most 1/3 times the positive configuration weight, with one additional gamma edge in the companion. Remove the last box of the increased tableau row, preserving semistandardness. Denote the removed label by L. Let b be the first variable prefix containing L when it is a variable label. For a group with remaining data and L fixed there are at most m-b+1 forgotten entry choices. Define H_b=sum_(a=b)^m(a-1), so H_b/(m-b+1)=(m+b-2)/2 >=(m-1)/2.

For spare 0, L is a unique variable label. Add an edge joining L to any fixed vertex of a row a>=b. It is legal (L is the later, unused child). There are H_b images per group, and unique recovery by its fixed endpoint, since no other fixed slots occur. Thus N_negative <=2 N_companion/(m-1).

At spare 1, partition into four cases:
1. L is still unique variable: same map, at most two edges with fixed endpoint can be possible recovery choices (positive spare two). Thus ratio N_negative/N_companion<=4/(m-1).
2. L is a fixed tableau dummy: all remaining slots distinct variable; add any edge between two fixed baseline vertices of any row. There are binom(m,3) choices, unique recovery by the edge with two fixed endpoints, and at most (v-1)(m-v+1) forgotten (entry,dummy) possibilities, where v is the tableau row of the removed cell: its entry is at least v by column strictness. This is at most floor(m^2/4). Ratio <=floor(m^2/4)/binom(m,3)<=1 for m>=4.
3. L repeats another tableau label: after removal all remaining slots distinct. Add edge L to a fixed vertex as before, unique recovery (the only fixed endpoint), ratio <=2/(m-1).
4. L repeats a gamma-edge endpoint: after removal all remaining slots distinct. Add the same fixed-endpoint edge in any row a>=b, except if L is already the child of the unique existing edge at that row, instead use that edge's other endpoint as child of the new fixed-endpoint edge. That endpoint has no other occurrence, so is an unused child, and the number of fixed choices is unchanged. From the unique fixed-endpoint edge and the unique old edge sharing its variable endpoint, at most two possibilities for L recover the group. Ratio <=4/(m-1).
The only other possible kind of repeated slot, a row-cubic mark, is absent here: if a row cubic is present the combined negative defect is already 3 and spare zero. For the isolated adjacent companion without row marks, partition its configurations at support deficit 3 (spare two) into **internal** and **external**. Internal means there is an edge with both endpoints fixed baseline vertices or variable labels used by the remaining tableau. Each such endpoint consumes one spare slot, so this edge is unique. Cases 2 and 3 map into disjoint internal subclasses: the unique internal edge is fixed-fixed or fixed-tableau respectively. Their charged fraction on the internal class is at most max(1/3,2/[3(m-1)])<=1/3. Cases 1 and 4 map into disjoint external subclasses: in case 1 the added fixed-endpoint edge has a unique variable endpoint and the only other spare is separate; in case 4 the unique fixed-endpoint edge has a variable endpoint repeated in another gamma edge. No internal edge occurs in either image. Thus their combined charged fraction on the external class is at most 4/[3(m-1)]. This partition is the key to avoiding the previous sum of all four worst-case bounds.

When a disjoint adjacent block is retained, the target defect is 3 with spare zero, and each two-disjoint-adjacent companion has at most two negative sources (extend either of its adjacent shifts). The total charged fraction is <=4/[3(m-1)]. When a row cubic is retained, the target also has spare zero, and the charged fraction of its adjacent-plus-cubic companion is <=2/[3(m-1)], in addition to the one-third row quartic charge of §4. In all these cases the budget is less than one for m>=4.

## 6. Jump-three and adjacent second correction

For c00, use adjacent companion at k -> k+1. For c10, K has local degrees k,k+1, the negative list has k+1,k+3, and the companion k,k+2 (adjacent at k+1). For c01, K has k,k+2, the negative list has k+2,k+3, and the companion k+1,k+2 (adjacent at k). Removing two rightmost boxes (one in each affected row in the singly occupied cases) leaves the smaller valid tableau. All negative slots are distinct variables, since these terms have defect 3. The factorial ratios, from negative to companion denominator, are 1/[(k+2)(k+3)], 1/[(k+1)(k+3)], 1/[(k+2)(k+3)], respectively. The shape inequalities therefore bound negative cost per configuration relative to its companion by k/16,3/16,1/4, with two extra gamma edges in the companion.

For the singly occupied cases, connect each removed label L_i to any fixed vertex of any row containing it. These edges have distinct new children. Group by remaining data and ordered removed labels, forgetting only the two entries; if the labels first occur in prefixes b_i, the number of preimages in a group is <=N_1 N_2 with N_i=m-b_i+1. There are H_(b1) H_(b2) images; from the two fixed endpoints at most two assignments of the removed labels to the boxes recover the groups. Consequently N_companion/N_negative >=(m-1)^2/8, and the respective c10 and c01 charged fractions are <=(3/2)/(m-1)^2 and <=2/(m-1)^2. All images are external since each new edge has one fresh removed variable endpoint.

For c00 we also use the existing labels in the shorter tableau row, all distinct variables. If the changed degree has aligned rank a, their number R is k-a+2 >= k-m+2. Either added edge can use a fixed endpoint as above or connect its removed label to any of these R tableau labels in the largest row factor. All endpoints are unused by old edges, and if both choose tableau parents, require different parents (so the two new edges have distinct children regardless of orientation). There are at least (H_(b1)+(R-1)_+)(H_(b2)+(R-1)_+) choices. Recovery identifies the two added edges by their fixed or repeated-tableau endpoints; assignment to the two removed positions has at most two possibilities. Thus
\[
 \frac{N_{\rm comp}}{N_{\rm neg}}\ge\frac12\left(\frac{m-1}{2}+\frac{(k-m+1)_+}{m}\right)^2
 \ge \eta_m k,\qquad \eta_m=(m-1)(m-2)/m^2.
\]
For k>=m-1 the last inequality is the arithmetic-geometric mean inequality applied to k/m and (m-1)(m-2)/(2m); for k<m-1 it follows from m^2>=8(m-2). The c00 charged fraction is therefore <=1/(16 eta_m). Its images are external as well: both added edges have one fresh variable endpoint. Each adjacent companion can receive at most one c00 source, at most one c01 source (these two are mutually exclusive because k+2 must be absent or present respectively), and at most one c10 source starting at the previous degree. Thus the total external charge including the isolated b case of §5 is bounded by 4/[3(m-1)]+max(1/(16 eta_m),2/(m-1)^2)+(3/2)/(m-1)^2, at most 5/6 at m=4 and nonincreasing thereafter.

For f_k keep the same tableau and add one edge joining any two existing tableau-variable or fixed-baseline vertices in a row factor. None were used by gamma edges (all slots distinct variables before adding). The tableau support alone implies that there are at least u_a such vertices in row factor a, where U is the adjacent companion degree list. Thus there are at least sum_a binom(u_a,2) choices, unique recovery by the internal edge consuming both spare slots. Since U includes k+1 and excludes k, the sum is at least
\[
 S_{m,k}=\begin{cases}
 \binom{m+1}{3}-\binom{k}{2},& k<m-1,\\
 \binom{k+1}{2}+\binom{m-1}{3},&k\ge m-1.
 \end{cases}
\]
Indeed minimize over all increasing nonnegative lists containing k+1 and excluding k. This bound is nondecreasing in m for fixed k. At m=4, k=1,2 give ratios k/S respectively 1/10,2/9; k>=3 gives k/(binom(k+1,2)+1)<=3/7. With the refined f bound from §2 the internal charge is at most (29/24)(3/7)=29/56. Together with §5 its total is <=1/3+29/56=143/168<1.

Thus internal and external charges are each strictly below one, uniformly for m>=4. These are coefficientwise shape comparisons after common denominator clearing, not numerical comparisons of A and B. Other central types are positive. At support deficits 1 and 2, only the leading adjacent and spare-zero isolated-jump compensation are needed, along with the row terms. This exhausts the one-sided truncation.


## 7. Putting the two sides together

Double Cauchy–Binet and the LDL factorization give the divided determinant as
\[
 \sum_K \left(\prod_{k\in K} k! C^k r^k\right)
 \left(\prod_{k\in K}G_k^{-1}\right)
 \left(1+r\sum_{k\in K}d_k+O(r^2)\right) X_K(I)X_K(J).
\]
Every sum at fixed r-degree is finite by valuations. Let X=X^0+X'. In X^0_I X^0_J, absorb the gamma denominator entirely into one side using Agent 23's gamma Newton argument. More explicitly, on each Newton support of B_K, the aligned indices are >=k_a; factor G_(i_a)/G_(k_a) with that support as a fixed base, and count edges whose child index is >=k_a. This gives Newton positivity in remaining gap increments, then use binom(w,alpha)binom(w-alpha,beta)=binom(alpha+beta,alpha)binom(w,alpha+beta). In X'_I X^0_J absorb the entire denominator on the pure gamma J side, and conversely. This is why the one-sided compensation had no denominator cutoff. In X'_I X'_J, each perturbation costs at least one defect; any nonconstant gamma inverse term has at least two additional defects, hence is discarded at total defect<=3. The diagonal correction d_k is positive and has defect 2, so the same reasoning applies to it, and higher corrections are discarded. The I,J gap variables are disjoint; Newton coefficients of their products preserve these bounds. The clearing exponents of §3 imply that for combined support deficit at most 3 the two X factors need at most C^4 in total: deficits 1+2 require only C^3. If the diagonal correction contributes, its C^3 denominator is accompanied by deficit at most 1, requiring at most one additional C. Thus s>=c>=6 for m>=4 suffices to clear all denominators, leaving nonnegative polynomials, not just a rational cone. For m=1, translate the first index to 0; the sole row factor F_z is handled directly by the gamma baseline and §4, with no central corrections. For each d the maximum index degree is 2d-2c, and terms discarded have degree <=D-4. This proves the theorem.

## 8. The order-three refinement

The preceding proof has a separate order-three extension. Throughout take m=3. Row compensation is unchanged; the isolated jump-two at spare zero costs at most 1/3 of an adjacent companion, so at most 2/3 if it retains another adjacent block, or at most 1/3 in addition to the 1/3 row charge if it retains a row cubic. It remains to handle the plain adjacent companion at support deficit 3. Use exactly the internal/external partition of §5.

**Internal configurations.** The b cases 2 and 3 still have disjoint images. The respective bounds are (v-1)(4-v)/3<=2/3 and 1/3; the first is absent for tableau row v=1. The f charge is at most (29/24)k/S_(3,k), and one can replace S by the actual sum of binom(u_a,2).

If b exists and the changed degree is not the highest, the companion contains k+1 and a higher degree >=k+3. Then S>=k²+3k+3 and k/S<=2/13: 2(k²+3k+3)-13k=(k-2)(2k-3)>=0 for integral k>=1. The internal sum is at most 2/3+29/156=133/156. If the changed degree is the highest, v=1, so only the 1/3 b charge can occur. For k>=3 the f charge is <=29/48; for k=1 it is <=29/96. For k=2 the only possible companion with changed degree highest is U=(0,1,3), and its shape is one cell in the first tableau row. The jump-two shape has two cells in that same row, whose labels must be distinct; neither internal b case exists. The f charge alone is <=29/36. If b does not exist, f alone costs <=29/36 in every case. This gives a strict internal budget.

**External configurations.** As before, b cases 1 and 4 have disjoint images, giving charge at most 2/3 on the external class if b exists. The two-box compensation can now use finer counts. Let N_i be the number of possible forgotten entries for removed label L_i. If its first available prefix is b_i and its tableau row is v_i, then
\[
 N_i\le 4-\max(b_i,v_i),\quad H_{b_i}=\sum_{a=b_i}^3(a-1),\quad
 H_{b_i}/N_i\ge1.
\]
If v_i>=2, the last lower bound improves to 3/2. All old tableau labels are distinct and available in the largest row factor; they can be used as parents in addition to the fixed baseline vertices. Require distinct parents for the two added edges. If R is the total number of remaining tableau cells, there are at least (H_(b1)+(R-1)_+)(H_(b2)+(R-1)_+) choices. Recovery identifies both new edges by their fixed or repeated-tableau endpoints, and each has a fresh removed variable endpoint. The images are external.

For c00, the two deleted cells are in the same row. Group by remaining configuration and the *unordered* pair of deleted labels. Given the two entries, weak increase fixes their order except when equal. Even after ignoring all other tableau restrictions the number of old configurations is at most N_1N_2+min(N_1,N_2). Each choice of two new edges is recoverable as this unordered group. With N_i<=3 and H_i/N_i>=1, the ratio of images to preimages is at least (3/4)(1+t)^2, where t=(k-2)_+/3 and R>=k-1. To justify the factor 3/4, if both first-prefix/row bounds are 3, min(N)/product=1/3; if a bound is smaller, H/N>=3/2 for that label, so even the denominator factor 2 gives at least 3/4 after dividing, including the additive tableau-parent choices. More explicitly, for N_i<=2, (H_i+T)/N_i >=(3+T)/2 when H_i=3, and >=2+T when H_i=2; for N_i=3 it equals (3+T)/3, with T=(R-1)_+. Thus a smaller N_i gives at least a factor 3/2 relative to (3+T)/3, while the denominator factor is at most 2. Hence the stated ratio is valid for every pair. The charge is at most k/[12(1+t)^2].

For c10, the two deleted cells are in different consecutive tableau rows, one at row >=2. Use the same choices of fixed or tableau parent, with at most two assignments of the removed labels to their cells upon recovery. For the adjacent companion at degree k, the source starts at k-1. The remaining shape has R>=k-1, and the ratio of images to preimages is >=(1/2)(1+t)(3/2+t). The charge is therefore <=3/[8(1+t)(3/2+t)]. For c01 the analogous row restriction and even just the fixed vertices give a ratio >=3/4 and charge <=1/3.

A c01 source requires k+2 to be occupied, whereas b, c00, and c10 starting at k-1 require it absent. Thus c01 is by itself harmless. Otherwise, at k>=3 the total external charge is at most
\[
 \frac23+\frac{k}{12(1+t)^2}+\frac3{8(1+t)(3/2+t)}
 \le \frac23+\frac9{64}+\frac{27}{176}<1 .
\]
Both functions of k decrease for k>=3 (t=(k-2)/3). At k=1 there is no nonzero c10 predecessor, and the charge is <=2/3+1/12. At k=2 use the two exact stronger polynomial inequalities
\[
 c_2\succeq-\frac1{44}\,2(2+2)(2+3) C^2 a_2,\qquad
 (c10)_{k=1}\succeq-\frac3{32}(1+1)(1+3) C^2 a_2 .
\]
These are checked after clearing C^3 by the accompanying checker. The ratio for each is at least 3/4, so the total charge is at most 2/3+2/33+1/8<1. This closes the order-three one-sided compensation.

**Minimal pivot-list denominator.** For m=3, s>=4 suffices by §7, leaving just K=(0,1,2), s=3. Its only nonzero adjacent move is k=2. At deficit <=3 the only potential denominator C^4 is f_2, or a_2 times the diagonal correction D*=d_0+d_1+d_2. Combine these two on the same adjacent companion before comparison (both have the same r exponent and identical row/tableau factors). The E³/C⁴ terms cancel exactly: f_2 contains +3E³/(2C⁴), and a_2 D* contains -3E³/(2C⁴). Moreover the exact polynomial
\[
 C^3\bigl(f_2+a_2 D^*+(29/24)\,2 C a_2\bigr)
\]
has nonnegative A,B coefficients, as checked directly. Thus the same f bound remains valid with only C³ clearing. All other terms, including D* times a row cubic, require at most C³ at combined deficit <=3. The gamma denominators are absorbed exactly as in §7. This completes the fourth-support result for m=3 at every total degree.

## 9. Closing order two without triangular elimination

Take I=(0,x), J=(z,z+y), with x,y>=1; the gap coordinates are x-1,y-1,z. In double Cauchy–Binet using the original kernel M, the first row index 0 forces the row degree list to be (0,u), since binom(0,i)=0 for i>0. Since the central kernel at index 0 is identically 1, M_(0,0)=1 and M_(0,v)=M_(v,0)=0 for v>0; the column degree list must be (0,v). The middle determinant is simply M_(u,v). Hence there is no need for LDL or its inverse denominators.

Write B_j=B_(0,j), and let k>=1. Through total defect three the only central coefficients, with common factor gamma_k, are
\[
 M_{kk}/\gamma_k=1+r\widetilde d_k+\cdots,\quad
 M_{k+1,k}/\gamma_k=r a_k+r^2\widetilde f_k+\cdots,\quad
 M_{k+2,k}/\gamma_k=r^2 b_k+\cdots,\quad
 M_{k+3,k}/\gamma_k=r^3 c_k+\cdots
\]
and their transposes. Here the coefficients a,b,c are unchanged, while
\[
 \widetilde d_k=d_k+\frac{a_{k-1}^2}{kC},\qquad
 \widetilde f_k=f_k+\frac{b_{k-1}a_{k-1}}{kC}+a_kd_k .
\]
They also follow directly by the crossed-binomial calculation in §2. The exact checker proves
\[
 \widetilde d_k\succeq0,\qquad \widetilde f_k\succeq-k C a_k .
\]
For k>=4 clear C^3 and C^4 respectively; for each k=1,2,3 the checker proves the same inequalities after multiplying by just C^k, together with the b and c bounds of §2 under this smaller clearing power. This matters because the prefactor is k! C^k, not C^(sum of a large pivot list). In the raw crossed expansion h<=k in §2, so these smaller denominators also follow directly from the construction.

The high-degree side of an off-diagonal term has shape one row: W_j=j! B_j counts a weakly increasing list of j-1 entries in {1,2}, with distinct variable labels in the respective prefixes, no tableau dummies. In particular the adjacent companion W_(k+1) has k distinct variable labels. Call their set T. The largest gamma row factor contains every variable label and exactly one fixed baseline vertex; the smaller factor contains its own prefix and no fixed vertex. Thus for every deleted variable label the largest row offers a fixed parent, and every label of T is available there. This works on both sides, including the side whose first index is zero.

### 9.1. Isolated jump-two and jump-three counts

At spare zero (defect-two b, or b with a row cubic at defect three), delete the last cell of W_(k+2) and let L be its label. Group by the remaining data and L: there are at most two forgotten entries. Add a gamma edge between L and the fixed vertex, or between L and any of the k remaining tableau labels, in the largest factor. All slots had been distinct; these k+1 choices are legal, and the sole fixed/repeated-tableau endpoint identifies the new edge and the group. So the count ratio of images to preimages is >=(k+1)/2. The factorial-adjusted shape charge is at most 1/3 per negative configuration, as before, giving total charge <=2/[3(k+1)]<=1/3 on the companion. This also applies if a row cubic is retained on either side: its labels were distinct from these slots.

At spare one for b and target support deficit three, the removed label is either unique (U) or a repeated gamma endpoint (G). It cannot be fixed or repeat another tableau label, since the shape is one row. Retain the internal/external definition of §5; all the following images are external.

Case U: group by the remaining data and L, forgetting at most two entries. There is always the fixed-parent edge in the largest factor. For k>=2, at most one old edge touches a tableau label (there was only one spare slot), so at least k-1 further clean tableau parents are available. These yield at least k choices. Each image has at most two possible new edges, since each consumes at least one of its two spare slots. Thus the image/preimage ratio is >=k/4, and the charge is <=4/(3k).

For k=1 sharpen this last count. Let T={P}. If there are two possible forgotten entries then both P and L are in the first prefix: weak increase forces the retained entry to be 1. The P-L edge can be placed in either row factor, and at most one factor already uses P as child (only one spare slot), so at least one of these placements is legal. Together with the fixed-parent edge this gives two choices. If there is only one possible forgotten entry, the fixed-parent edge alone suffices. Thus choices per group are at least the number of forgotten entries. Recovery still has at most two choices, giving charge <=2/3. If P is already repeated, its use as parent does not cause a collision in the chosen factor; the new edge still has the fresh L endpoint and is external.

Case G: after deletion the remaining slots are all distinct. Join L to the fixed vertex or any of the k tableau labels in the largest factor. If L is already a child there, replace L in this new edge by the other endpoint of its unique old edge. That endpoint has not been used as a child (indeed has no other occurrence), so the new edge is legal regardless of its orientation. There are k+1 choices. The new edge is the unique edge touching a fixed or tableau endpoint, and the other endpoint is shared with the old gamma edge, giving at most two possible original labels L. At most two entries were forgotten. Thus the ratio is >=(k+1)/4 and charge <=4/[3(k+1)]. This includes k=1, with charge <=2/3.

The U and G images are disjoint: in a G image an edge with a fixed/tableau endpoint shares its other endpoint (a non-tableau variable) with another gamma edge. In a U image the new edge has a unique non-tableau endpoint and the only other spare occurrence is inherited; no such shared non-tableau endpoint on an edge touching fixed/tableau can occur, as that alone would have required two old spare slots. In particular the two U edges can touch the same tableau label when k=1, but their non-tableau endpoints are distinct and unique.

For c00 delete the last two cells; all negative slots are distinct. Group by the remaining data and the unordered pair of deleted labels. There are at most 2*2+2=6 ordered-entry/label choices by weak increase. Connect each deleted label to one of the k+1 available fixed/tableau parents in the largest factor, using distinct parents. This gives k(k+1) images per group with unique unordered recovery (both added edges have one fixed or repeated-tableau endpoint and one fresh variable endpoint). Both edges have distinct children, and the images are external. The shape charge per negative configuration is at most k/16 after the factorial ratio, giving charge <=3/[8(k+1)].

For k>=2 the total external charge is at most
\[
 \frac4{3k}+\frac3{8(k+1)}\le\frac{19}{24}<1;
\]
for k=1 it is at most 2/3+3/16=41/48<1.

### 9.2. Internal adjacent correction

For the raw second-adjacent correction, all negative slots are distinct. Add one edge between any two of the k tableau labels and the single fixed baseline vertex in the largest factor, a set of k+1 vertices. There are binom(k+1,2) choices, unique recovery by the internal edge consuming both spare slots. The bound on \widetilde f gives charge <=k/binom(k+1,2)=2/(k+1)<=1. None of the b or c images is internal, so this uses a disjoint budget. Equality at k=1 suffices. Thus all off-diagonal coefficients through deficit three are compensated at any local degree/support.

### 9.3. Row corrections and gamma denominator

For clarity, expand the row exponentials as (1+R_I)(1+R_J), where R_I=exp(sum_(i in I)L(i))-1 and likewise J. All terms of R start at defect one. The baseline diagonal gamma term with no row correction is Newton-positive by the gamma theorem. If just one side carries a row correction, absorb 1/G_k into the other pure-gamma side by the aligned-index support argument of §7; apply the row-log compensation of §4 to the corrected side. If both sides carry corrections their total defect is at least two, so discard nonconstant terms of 1/G_k (adding at least two defects); the two row-only differences are individually positive through the needed deficits.

For an off-diagonal central term with no row correction, absorb 1/G_k into the unchanged lower-degree side, whose B_k is exactly the same for the negative moves and their adjacent companion. Apply §§9.1–9.2 on the larger-degree side, then multiply by the positive unchanged side. If there is at least one row correction and an off-diagonal coefficient, the total defect is at least two, so again discard nonconstant terms of 1/G_k. If one row correction is retained, the only signed terms at combined deficit <=3 are b with a row cubic, or a with a row quartic, and both are paid by the a-times-row-cubic companion. The former uses <=1/3 of the companion by the spare-zero argument, the latter <=1/3 by §4. If row corrections are retained on both sides, only the leading row cubics with a leading a coefficient occur, all positive. Finally the diagonal correction \widetilde d_k is positive, of defect two; with it the inverse gamma factor may be discarded, and the only possible row correction is a leading cubic. This exhausts every term.

The prefactor C^k clears every required comparison by the exact small-k certificates above and the uniform inequalities for k>=4. The Vandermonde division has removed two index degrees, as in §3, so combined support deficit at most three is exactly |alpha|>=2d-2-3. This proves order two for every total degree and arbitrary shift/gaps, completing the fourth Newton-support theorem at **all orders**.

## 10. Scope and replay

The [exact symbolic checker](../sims/verify-fourth-support-agent33.py) independently derives the log truncation from the original factors, the crossed kernel via union counting, the LDL table and all the coefficient-cone inequalities. Local replay: log truncation, central LDL coefficients, ten polynomial inequalities (384 nonzero coefficient positions), the two exact m=4 class budget comparisons, two order-three special polynomial inequalities and the minimal-pivot cancellation inequality (69 further nonzero coefficient positions), and order-three rational budgets PASS. Order two adds two universal raw-kernel inequalities, twelve small-pivot inequalities, and exact rational budgets; all PASS. It uses exact SymPy rational arithmetic; the unbounded counting proof above is analytic. It is not a finite scan of Newton coefficients. The fourth level is now established for every order and degree. All lower support levels beyond the previously certified degree bands remain unresolved. The c00/c10/c01 and f_k central coefficients can themselves have negative shape coefficients, so a proof that merely asserts central triangular total positivity fails. Higher defects require new local compensation or a different comparison. Independent review requested; novelty beyond the repository is not certified.
