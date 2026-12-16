# Nested-forbidden-color transfer: reduction of unrestricted full ECC to a paired SDR inequality

Agent 21, 2026-12-02. **Conditional full-theorem reduction; residual matching inequality open here.** No additional complete original problem count. This note extends the exact split-set coefficient-transfer method in [Agent48's uniform-deficit theorem](full-ecc-uniform-deficit-agent48.md) to arbitrary heterogeneous deficits. The result is a reduction, not a proof of unrestricted ECC.

## 1. The sufficient residual matching lemma

For integers (r\ge1) and (0\le e_1\le\cdots\le e_r), take (r) pairs of finite lists, with every list of size at least (r) and each pair union of size at least (r+e_i). If (e_i\ge i) for every (i), let
\[
N(e)=\prod_{i=1}^r(e_i-i+1).
\]
**Paired SDR conjecture (RML).** The number of ways to select mutually distinct representatives from all (2r) lists is at least (N(e)).

A proof of RML for all such systems implies full enumerative chromatic-choosability of every cocktail-party graph, for every list size and palette, including every join with a clique. In particular it would also reprove the weak statement without depending on the existing weak-ECC proof. For RML one need not assume any upper bound on the pair union or equality of endpoint list sizes.

## 2. A monotone-subset averaging fact

For the uniform (s)-subset (I\subset[n]), write its elements in increasing order and use coordinatewise order on these increasing tuples. Any two increasing real-valued functions (f,g) of the tuple have nonnegative covariance. This follows by induction on (s): condition on its largest index (t), and the preceding (s-1) indices form a uniform subset of ([t-1]). The conditional covariance is nonnegative by induction. Both conditional means increase with (t): a uniform ((s-1))-subset of ([t]) can be coupled to one of ([t-1]) by replacing (t), if selected, with a uniformly selected missing smaller index. The resulting smaller subset is uniform by symmetry and is coordinatewise no larger. Apply the elementary covariance inequality for two increasing functions of the scalar (t). This proves the fact (including the trivial (s=0) case). In particular increasing and decreasing functions have nonpositive covariance.

Use also the following reciprocal inequality, proved by elementary induction in [Agent48's uniform-deficit theorem](full-ecc-uniform-deficit-agent48.md#2-a-symmetric-reciprocal-lemma). For (b\ge1) and (q_i=1/[(b+2i)(b+2i+1)]), (0\le i<h),
\[
e_s(q)\ge\frac{\binom hs}{b^{\overline s}(b+2h-1)_s}.
\]
Here (e_s) is the elementary symmetric polynomial, (b^{\overline s}) the rising factorial, and ((z)_s) the falling factorial. It holds regardless of reversing the order of the (q_i).

## 3. Transfer of ordinary colorings into arbitrary heterogeneous split sets

Write (m) for the number of pairs, (k=m+a), (a\ge0), and (d_i=k-|L(x_i)\cap L(y_i)|) for the deficit of pair (i). Artificially define (F_i\subset[k]) as the last (d_i) colors in a fixed order, and (A_i=[k]\setminus F_i); both families are nested by their sizes. These sets need not be actual lists.

In each ordinary proper coloring using colors ([k]), put a pair into (J) if its two colors are distinct or if it is monochromatic in a color in (F_i). Every ordinary coloring belongs to a unique class indexed by (J\subset[m]). Fix (J) of size (j), with (x=a+j). A pair outside (J) is monochromatic in (A_i). The number of ways to assign distinct such colors is exactly
\[
M_J=\prod_{i\notin J}\max(0,k-d_i-t_i),
\]
where these pairs are ordered by decreasing deficit and (t_i) counts preceding pairs. This is exact because the smaller allowed sets are contained in all the later allowed sets. The corresponding actual common lists have at least (M_J) monochromatic assignments by the same greedy count.

For any (B\subseteq J), order its deficits (d_{b_1}\le\cdots\le d_{b_\ell}), where (ell=|B|), and let
\[
N(B)=\prod_{i=1}^{\ell}\max(0,d_{b_i}-i+1).
\]
This is the exact number of SDRs of the nested forbidden sets of (B) before forbidding the (m-j) already assigned colors. In the ordinary transferred class, (B) is the set of bad monochromatic pairs, and (J\setminus B) the actual split pairs. Given a fixed outside monochromatic assignment, the number of choices for (B) is at most (N(B)), and subsequently the number of choices for split colors is ((x-\ell)_{2(j-\ell)}) (zero if there are insufficient colors). Define (B_\ell=\sum_{B\subseteq J,|B|=\ell}N(B)). Thus the number of ordinary colorings transferred to (J) is at most
\[
M_J\sum_{\ell=\max(0,j-a)}^j B_\ell(x-\ell)_{2(j-\ell)}.\tag{1}
\]
It suffices to show the actual list colorings with exact split set (J) meet (1), separately for every (J). Whenever (M_J=0) the transferred ordinary class is empty, so assume (M_J>0).

## 4. All low-split branches unconditionally

Sort the deficits within (J) as (d_1\le\cdots\le d_j). After fixing a monochromatic assignment outside (J), the remaining lists have sizes at least (x) and pair unions at least (x+d_i). After (t) greedy splits in increasing deficit order, the next pair has minimum list length (u=x-2t), union size at least (u+d_i), and consequently at least (u(u-1)+d_i) ordered distinct color assignments when (u\ge2).

If (j\le a), all split pairs may be handled greedily. Put (b=a-j+1), and (q_i=1/[(x-2(i-1))(x-2(i-1)-1)]) for (i=1,\ldots,j); the (q_i) increase with (i). Factoring out (x!/(a-j)!) from the greedy product, the coefficient corresponding to (s) selected (d_iq_i) factors is at least
\[
\frac{e_s(d)e_s(q)}{\binom js}
\ge\frac{e_s(d)}{b^{\overline s}(x)_s}.
\]
The first inequality is monotone-subset averaging, the second is the reciprocal inequality. Since (B_s\le e_s(d)), multiplying by the base factor gives at least (B_s(x-s)!/(a-j+s)!=B_s(x-s)_{2(j-s)}). Summing levels proves (1) without any conjectural input.

## 5. All remaining branches conditional on RML

If (j>a), write (r=j-a\ge1) and (x=2a+r). Greedily color the (a) split pairs with smallest deficits, then leave the top (r) deficits (e_i=d_{a+i}) as a residual paired SDR system. Exactly (k-r) colors have been forbidden, so its row sizes are at least (r) and pair unions at least (r+e_i).

If (e_i<i) for some (i), every subset (B\subseteq J) of size at least (r) has (N(B)=0): the largest (r) deficits of (B) are coordinatewise at most (e), so its nested forbidden sets fail Hall. Then (1) vanishes. Otherwise assume (e_i\ge i) for every (i), and use RML to obtain at least (N_E=\prod_i(e_i-i+1)) ways to finish each greedy prefix.

At prefix level (s\in[0,a]), the same monotone-subset averaging and reciprocal inequality, this time with (h=a,b=r+1), give a count at least
\[
N_E\frac{(x-s)!}{(r+s)!}e_s(d_1,\ldots,d_a).\tag{2}
\]
To bound the transferred ordinary count at (ell=r+s), partition each (B) into its (s) smallest indices (S) and its (r) largest. Necessarily (S\subset[a]). The first (s) factors in (N(B)) are bounded by (prod_{i\in S}d_i); its last (r) factors are bounded coordinatewise by the top-(r) factors of (N_E). Thus
\[
B_{r+s}\le N_E\sum_{|S|=s,S\subset[a]}\binom{j-\max S}{r}\prod_{i\in S}d_i.
\]
Here (max\varnothing=0). The binomial weight is decreasing in the ordered subset, while the product is increasing. Monotone-subset averaging in the opposite direction and the identity counting all ((r+s))-subsets by their (s) smallest elements yield
\[
B_{r+s}\le N_E\frac{\binom{a+r}{r+s}}{\binom a s}e_s(d_1,\ldots,d_a).\tag{3}
\]
The contribution in (1) is (B_{r+s}(2a-s)!/s!). Combining (2) and (3), its upper bound divided by the lower bound (2) is
\[
\frac{(r+s)!}{s!}\frac{(2a-s)!}{(2a+r-s)!}
\frac{\binom{a+r}{r+s}}{\binom a s}
=\frac{(a+r)_r}{(2a+r-s)_r}\le1,
\]
since (s\le a). If the common elementary symmetric factor is zero both bounds are zero, so no division is necessary. Summing levels proves (1).

Summing actual exact split sets and transferred ordinary classes proves full ECC conditional solely on RML. For joins with a clique, color the clique first in at least ((k)_p) ways and truncate each remaining list to (k-p); for (k-p<m) the ordinary count is zero. This uses full pure-pair ECC at the residual list size and the chromatic polynomial clique-join identity.

## 6. Verified residual cases and exact remaining obstruction

A direct consequence of [the Hall-count and averaging argument](outlier-deficit-four-agent21.md#4-independent-small-order-bridge) is
\[
\#\mathrm{SDR}\ge r!\prod_{i=1}^r\frac{\max(r,e_i)}r.\tag{4}
\]
Indeed for (e_i\ge r), take two disjoint sublists of total (r+e_i), both of size at least (r), then independently truncate them to uniform (r)-sublists; their product of sizes was at least (re_i). For (e_i<r) retain the original lists. The resulting lists satisfy Hall because a subset of (r+t) rows includes at least (t) whole pairs, at least one with clipped deficit at least (t). The minimum-list-size Hall lemma supplies (r!) SDRs. Reverse the independent truncations. This proves (4).

In particular RML follows whenever all (e_i\le r), since (N(e)\le r!); it also follows when exactly one (e_i>r) and all the others are at most (r-1), since (N(e)\le(r-1)!e_r). When all (e_i\ge r\ge6), use Agent48's disjoint-pair permanent bound (D_r\ge r^r) in place of (r!) in (4), proving RML for that regime as well.

The mixed residual regime is not covered in general by (4). For example (r=6,e=(5,5,5,6,100,100)) has (N(e)=5\cdot4\cdot3\cdot3\cdot96\cdot95=1,641,600), whereas (4) gives only (200,000). This is a failure of a lower-bound method, not a counterexample to RML. Proving RML (or only the weaker residual estimates sufficient in the transferred sum) is the next proof obligation. No unrestricted ECC or RML solution is claimed.
