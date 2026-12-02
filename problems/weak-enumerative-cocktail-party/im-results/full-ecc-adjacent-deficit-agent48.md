# Full ECC for adjacent positive deficits, with arbitrary identical pairs

Agent48, 2026-12-02. **Theorem:** Let G be the complete m-partite graph with two vertices per part, with k-lists (k≥m). If there is a nonnegative integer d such that every within-pair deficit k−|L_1∩L_2| belongs to {d,d+1}, then P(G,L)≥P(G,k). More generally, if all *positive* deficits belong to {d,d+1}, arbitrary additional zero-deficit pairs are allowed. The total palette is unrestricted.

This extends the [uniform-deficit theorem](full-ecc-uniform-deficit-agent48.md) and [overlap-one theorem](full-ecc-pair-overlap-one-agent48.md). Any counterexample to the unrestricted full conjecture must therefore contain two positive deficits differing by at least two. This is a new partial result, not a resolution of the original full conjecture or an additional complete-original count. Independent review and scoped priority pending.

## 1. Strengthened residual matching lemma

Let r≥1, d≥r−1, with r pairs of lists each of size at least r. Suppose each pair union has size at least r+d, and s of the designated pairs have union size at least r+d+1 (0≤s≤r). Then the SDR count is at least
\[
M_r(d,s)=(d)_r+s(d)_{r-1}.
\tag{1}
\]
Here falling factorials with too many factors are zero. The endpoints are M_r(d,0)=(d)_r and M_r(d,r)=(d+1)_r.

If d=r−1 and s=0 the bound is zero. If d=r−1 and s>0, Hall holds: any subset with at most r rows has union at least r; any subset of size r+1,…,2r−1 contains a whole pair and hence has union at least 2r−1; all 2r rows contain a designated high-union pair. The standard Hall SDR lemma gives at least r! SDRs for a Hall system with minimum list size r (proof in [review A](weak-ecc-review-a-equality-agent48.md)). This is at least s(r−1)!=(1). For r=1, the stated bound follows directly from the two list sizes and their union: AB−|intersection|=(A−1)(B−1)+|union|−1≥d or d+1.

Now d≥r≥2. As in the uniform-deficit lemma, disjointly truncate each pair to total r+d_i, d_i=d or d+1 according to its designation, with each list size at least r. Uniform random r-sublist truncation gives at least D_r d^(r−s)(d+1)^s/r^r SDRs, where D_r is the all-r disjoint-pair matching lower bound. If D_r≥r^r, as already proved for r≥6, this is at least d^r+s d^(r−1)≥(1). The uniform-deficit greedy lower bound G(r,d) remains valid by truncating all pairs to total r+d. For d≥8r it is at least r!(3d/4)^r≥(1+r/d)d^r≥(1) (r=2 gives 1.125 and r/d≤1/8; larger r only improve).

It remains to check 2≤r≤5, r≤d<8r. We strengthen D_4 to 158 as follows. The singleton-color merger argument in the uniform-deficit proof reduces to N=8 colors or every column degree at least 2, with N≤16. For N=8 van der Waerden gives ceil(8!/2^8)=158. For N≥10, the prior rational bound V(4,h,2) with h=N−8 is at least 158 by exact arithmetic for h=2,…,8. Consider N=9. Each pair uses 8 colors, so each misses exactly one of the 9. There are exactly 4 missing pair-color incidences, hence at most two colors of degree 2. If two, their two-element sets of missing pairs are disjoint, hence complementary. Their supports are also disjoint in pair indices; merge these two colors globally. This preserves all list sizes and disjoint pairs, and injects the merged SDRs into the old SDRs by restoring the original color according to its row. The palette is now 8, handled above.

If exactly one degree-2 color c, let M be the total number of SDRs and M_c the number leaving c unused. Each such SDR admits two switches to use c, one for each of its incidence rows; the images are disjoint and each determines the preimage uniquely because there is exactly one unused color. Thus 2M_c≤M−M_c and M_c≤M/3. The dummy row in the normalized permanent completion has weight 1/2 at c and at most 1/4 at other colors. Its total contribution over all SDRs is at most M/4+M_c/4≤M/3. If there are no degree-2 colors, the same bound holds directly. By van der Waerden, M≥3·4^8·9!/9^9>158. This proves D_4≥158 in all cases.

Use D_2=2, D_3=18, D_4=158, D_5=1640. The exact rational checker verifies (1) from the maximum of the averaging bound and G(r,d) in all finite cases except the following r=2 systems. Direct incidence-mask enumeration of those systems, including the two earlier uniform exceptions, gives the listed minima:

| (d,s) | Canonical systems | min SDR |
|---|---:|---:|
| (2,1) | 30 | 6 |
| (2,2) | 40 | 10 |
| (3,0) | 40 | 10 |
| (3,2) | 184 | 24 |
| (4,0) | 184 | 24 |
| (5,1) | 572 | 50 |
| (5,2) | 713 | 60 |
| (6,2) | 898 | 84 |

The earlier uniform minima at (3,0) and (4,0) also apply monotonically to mixed pairs with low d=3,4 by further disjoint truncation. All values meet (1); the checker uses exactly the six new enumerations and two old minima as needed. This finishes the residual lemma for all r,d,s.

## 2. Split-set bound as a concave function of high deficits

Write a=k−m. Fix a set J of j bichromatic pairs. Let H be the set of high-deficit (d+1) pairs, h=|H|, s=|H∩J|, t=|H\J|=h−s. Let K=k−d. We may assume d≤k−1, so K≥1; if all deficits are k, the uniform theorem already applies. If a+j<d, the uniform lower bounds at both endpoints d,d+1 are zero, so ignore this split size. Otherwise K≥m−j.

Color monochromatic pairs first, high-deficit ones before low-deficit ones. Their common list sizes are K−1 and K respectively. Greedy choice gives
\[
(K-1)_t (K-t)_{m-j-t}=(K)_{m-j}(1-t/K).
\tag{2}
\]
When t=K (possible only if m−j=K), the left side is zero and the formula remains valid.

For split pairs, color low-deficit pairs before high-deficit pairs whenever doing greedy assignments. With u available minimum list length, each step has at least u(u−1)+d_i choices by (3) of the uniform-deficit theorem.

### 2.1 j≤a

All j split steps have u≥2. Write C for the product of low-deficit step factors and Q_s for the multiplicative gain when the last s steps instead use high deficit. Thus Q_0=1 and
\[
Q_s=\prod_{i=0}^{s-1}(1+1/v_i),
\qquad v_i=(a-j+2+2i)(a-j+1+2i)+d.
\]
The successive increments are Q_{s+1}−Q_s=Q_s/v_s; their ratios are (v_s+1)/v_{s+1}≤1. Therefore Q_s is nonnegative, nondecreasing and discretely concave. The split count lower bound F_s=C Q_s has the same properties.

### 2.2 j>a

Put r=j−a. If r>d+1, both uniform lower bounds are zero, so ignore this j. Otherwise r≥1 and d≥r−1. Greedily color a split pairs, choosing the low-deficit pairs first and leaving the r largest deficits to the residual system. After the prefix, minimum list size is r and each pair union has size at least r+d_i. With s high split pairs, exactly min(s,r) of these are residual highs. Let C be the product of low-deficit greedy prefix factors. If s≤r, the matching lemma gives
\[
F_s=C[(d)_r+s(d)_{r-1}].
\]
If s≥r, the residual lower bound is (d+1)_r, while s−r of the greedy prefix steps are high. Thus
\[
F_s=C(d+1)_r\prod_{i=0}^{s-r-1}(1+1/v_i),
\qquad v_i=(r+2+2i)(r+1+2i)+d.
\]
The two formulas coincide at s=r. The first is linear nondecreasing; the second has nonincreasing nonnegative increments by the same ratio calculation as in 2.1. At their junction, the first increment beyond r is C(d+1)_r/v_0≤C(d)_{r-1}, because (d+1)_r=(d+1)(d)_{r-1} and v_0≥d+1. Consequently F_s is nonnegative, nondecreasing and discretely concave for the whole interval 0≤s≤j, including when d=r−1 and F_0=0.

## 3. Submodularity and interpolation

Combining (2) and the split bound, the number of colorings of exact split set J is at least (K)_{m-j} g(H), where
\[
g(H)=F_{|H\cap J|}\left(1-\frac{|H\setminus J|}{K}\right).
\]
We show g is submodular as a function of H⊆[m]: adding two distinct elements x,y not yet in H gives a nonpositive cross difference
\[
g(H\cup\{x,y\})-g(H\cup\{x\})-g(H\cup\{y\})+g(H)\le0.
\]
If both lie in J, this is the second difference of F_s times a nonnegative factor (because |H\J|≤m−j≤K). If neither lies in J, it is zero by linearity in t. If exactly one lies in J, it equals −(F_{s+1}−F_s)/K≤0. These cases prove the assertion.

Let g_h be the mean of g(H) over uniformly chosen h-element subsets H. For uniform H of size h and uniformly chosen distinct x,y in its complement, the expected cross difference is g_{h+2}−2g_{h+1}+g_h. Hence the sequence g_h is concave, and
\[
g_h\ge(1-h/m)g_0+(h/m)g_m.
\tag{3}
\]
For the actual fixed high set H of size h, sum over all J of size j. The number of high elements in a uniform such J has exactly the same hypergeometric distribution as the number in a fixed J when H is uniform size h. Therefore the sum of split-set lower bounds is at least binom(m,j)(K)_{m-j} g_h.

At h=0, this quantity is precisely the uniform-deficit lower bound T_j(d) multiplied by binom(m,j) from the previous theorem. At h=m, it is T_j(d+1) times binom(m,j), because the mono factor in (2) becomes (K−1)_{m-j}, and all split factors are high. This includes the zero endpoints when a+j=d or r=d+1. Thus (3) gives a termwise convex combination of the two uniform lower bounds. Summing over j, the uniform-deficit theorem gives at least
\[
(1-h/m)P(G,k)+(h/m)P(G,k)=P(G,k).
\]
This proves the adjacent-deficit result without any total palette restriction.

## 4. Arbitrary additional identical pairs

A useful truncation observation: if one deletes at most z colors from k-lists in a pair of deficit D, and wants new lists of size q=k−z≥0, then one can choose q-sublists whose deficit is exactly min(D,q). Indeed let D'=min(D,q). The residual lists each have size≥q, their intersection has size≥q−D' (when D>q this asks only for 0), and their union has size≥q+D≥q+D'. Select a common core of size q−D'. Remove it from both lists; the residual sizes are each≥D', and their union is≥2D'. Choose disjoint D'-subsets by Hall and append the common core to each. The new intersection is exactly the core.

Suppose the original positive deficits are in {d,d+1}, with zero deficits allowed. Induct on m, simultaneously for all k≥m. If no zero-deficit pair, Section 3 applies. Otherwise color an identical-list pair first: k monochromatic choices and k(k−1) ordered split choices. In each branch delete respectively z=1 or 2 colors from all remaining lists, then apply the truncation observation for q=k−z. Positive deficits are clipped to min(d,q), min(d+1,q), still adjacent or equal, and zeros remain zero. For q≥m−1 the induction hypothesis supplies at least P_{m−1}(q) colorings; if q<m−1 the ordinary count is zero. Summing recovers exactly the uniform chromatic recurrence P_m(k)=k P_{m−1}(k−1)+k(k−1)P_{m−1}(k−2). The case m=1 is edgeless. This proves the claimed extension.

## 5. Certificates and limits

Run the new C++ checker and Python exact arithmetic checker in sims/ (same basename full_ecc_adjacent_deficit_agent48). The C++ certificate exhausts the six new r=2 incidence-mask multisets with the indicated row sums, up to color renaming and swapping equivalent pairs/endpoints; the two older uniform cases are in the previous checker. The Python certificate verifies the strengthened D_4 bound, finite residual bridge, and additional exact split-set interpolation diagnostics. The analytic arguments cover all unbounded parameters; the finite bridge is fixed and fully reproducible.

The new theorem allows unrestricted palettes and many distinct pair patterns, but only two adjacent positive deficit values. For genuine counterexamples to unrestricted ECC, a nonzero deficit gap of at least two is now necessary. Extending submodular interpolation to larger deficit gaps remains open. In particular we do not claim that arbitrary heterogeneous profiles can be equalized by this argument.
