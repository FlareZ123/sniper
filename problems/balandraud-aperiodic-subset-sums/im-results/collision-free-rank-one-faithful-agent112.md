# Collision-free rank one: uniform faithfulness, improved defect and near-symmetry

**Agent 112, 2026-12-12. Author-level partial theorem, not unrestricted BGGH.** Dependencies: [A11 universal quotient saturation](quotient-saturation-agent11.md), exact 9e77a82b2e20162a8d6cf0b4067581b14930469f; [A94 sign-invariance and signed-envelope bound](even-paired-midpoints-agent94.md), exact 9ab196784165b087546c8991c132f7aac20251e3; [A116 collision-free boundary](collision-free-even-boundary-agent116.md), exact ffe6102bb2893337c1faa9c6080216dd7a097ee1 (Theorem B and its HP/Vosper reduction). Kneser and BGGH [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), Theorems 3.1–3.2. Thirteen unbounded integer lemmas in [CollisionFaithful112.lean](../sims/CollisionFaithful112.lean), exact c2defc4f968ad1fd13fdeea9c62452a998729a63, strictly kernel checked by Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, only standard axioms (propext, Classical.choice, Quot.sound). The group arguments, greedy construction and logarithmic summation below are analytic. Independent review and scoped priority HOLD.

## Setting and theorem

Write F(m)=1+floor((m+1)^2/4). Let S be a minimum-cardinality, then minimum-ambient-order counterexample in a subgroup/quotient-closed class, with m>=4096, G of order M, unique nonzero involution t, and S collision-free modulo T={0,t}. Put N=|Sigma(S)|, delta=M-N, u=|S minus (-S)|, s=(m+u)/2. Then:

1. For every C subset S generating H of index at most two in G, put D={0} union C union (-C), d=|D|-1. Every proper nontrivial P subgroup H satisfying |D+P|-|P|<=d has order 3 or 5. Consequently |jD|>=min(|H|,j(d-4)+1) for every j>=1 with d>=4. In particular every HP kernel for D has order 1,3 or 5. This is a uniform (not O(sqrt(m))) faithfulness loss.
2. Actual defect satisfies 2 delta < s^2+3s. In the symmetric branch, M<3m^2/8+5m/4+1.
3. Put L=ceil(log_2 m). Then **u^2<=32m(12L+49)**. In particular every asymptotically large rank-one collision-free minimum counterexample is near symmetric: u=O(sqrt(m log m)).

None of these results by itself closes the rank-one branch.

## 1. Uniform faithfulness via virtual two-term extraction

By A11, S generates G, N<F(m), M>F(m-1), every proper nontrivial quotient support is full, and at most one point of each T-coset is missing. In particular M/2<=N and m^2<4M<8F(m). S contains no involution. For every proper nonzero subgroup K of order h and index q, let a=|S intersect K|. The origin bounds are F(a)<h and q F(a)<F(m); hence (a+1)^2<4h and q(a+1)^2<(m+2)^2. If h is even, collision-freeness gives a<=h/2-1. Every proper subcollection of S is aperiodic and satisfies F by minimality. Flipping singleton antipodal signs preserves the counterexample, including minimality, and by A94 also collision-freeness. The full signed envelope E={0} union S union (-S) has at most one point per T-coset, except at most one double bin (necessarily the pair x,-x with 2x=t), since two elements in different antipodal orbits could be placed simultaneously in a sign-equivalent S.

Let C,H,D,d be as in the theorem. Suppose P is a proper nonzero subgroup of H, h=|P|, k=|D+P|/h, and (k-1)h<=d. Since D generates H, k>=2; hence h<=d<=2m and |H|/h>=M/(2h)>m/16>2. The total deficit of the occupied P-bins is kh-|D|<=h-1.

If h is even, T is contained in P, and the signed-envelope bound gives |D|<=kh/2+1. Thus (k-1)h<=kh/2, forcing k=2. A symmetric two-element generating set containing zero generates a group of order two, a contradiction to |H|/h>2.

If h is odd, at least one occupied nonorigin coset is not self-opposite: H/P has binary rank at most one, and its subgroup of involutions cannot generate H/P of order greater than two. Let a0=(|D intersect P|-1)/2, at most a=|S intersect P|. The sum of deficits of nonorigin occupied bins is at most 2a0. Opposite bins have equal deficits, so such a bin B has n=|B|>=h-a0>=2 (F(a)<h). All n elements of B can be placed simultaneously in a sign-equivalent S': no two are from the same antipodal orbit, and an orbit represented by both signs in S already contains its desired member. This does not change the origin occupancy a.

For each j=1,...,n-1, the j-term restricted sumset of B has at least n elements by BGGH Theorem 3.2 applied to a translate in the odd subgroup P. Adding Sigma(S' intersect P), of size >=F(a)>=a+1, fills its entire P-coset by n+F(a)>h. Thus deleting the selected n elements and the origin terms and reinserting n-2 virtual copies of the common projected value gives a residual sequence in G/P whose every attained coset (after one fixed translation by that value) is entirely present in Sigma(S').

Lift the exact stabilizer of this residual support to K subgroup G, of order h' divisible by h. K=G would make N=M, impossible. Write h'=l, q=M/l, a'=|S' intersect K|. The residual support in G/K is aperiodic, of size z<q; at least z full K-cosets lie in Sigma(S'). Nonzero terms of the residual sequence number c>=m-a'-2 and have projection multiplicity at most l: deleting the origin terms removed only zero projections, and virtual reinsertion loses at most two terms. Partition into l balanced layers of distinct nonzero projected values. Every layer support has trivial period because its period would persist in their sum. Minimality and Kneser give

    z >= 1+c^2/(4l)+c/2,    z>=c+1.

If h>=7 then l>=7. For l<=m, the verified integer inequality virtual_small_lift gives c^2+2lc+4l>=m^2+2m+5>=4F(m), so N>=lz>=F(m). For clarity the difference at c=m-a'-2 is 2m(l-a'-3)+(a'+2)^2-2la'-5. The origin bound and m>=4096 give 8a'<=m; for l>=16 we have 2(a'+1)<=l and l-a'-3>=l/4, so the positive term dominates 2la'. For 7<=l<=15, F(a')<l implies a'<=6 and l-a'-3>=1, also sufficient. For l>m, M<2F(m) implies 2q<=m+4; the verified virtual_large_lift gives q<c+1, using q(a'+1)^2<(m+2)^2. Indeed if 8q<=m, then 4(a'+1)<3(m+2); otherwise q>=64, so 8(a'+1)<m+2. Both contradict z<q. This excludes every odd h>=7.

For h=3,5, the general counting bound |D+P|-h>=|D|-|D intersect P| is not automatic for arbitrary D; here it follows from the same deficit count as follows: the outside bins occupy at least |D|-|D intersect P| positions in their union, which has size |D+P|-h. Since a<=1 for h=3 and a<=2 for h=5, |D intersect P|<=2a+1<=5. Thus |D+P|-h>=d-4. All other proper subgroups have |D+P|-h>d, except the trivial subgroup which gives d exactly. If jD has proper stabilizer P in H, Kneser applied to j identical summands gives |jD|>=j(|D+P|-h)+h>=j(d-4)+1; if the stabilizer is H then jD=H. This proves part 1.

## 2. Refined actual defect

Apply A116 Theorem B to the full E. Its HP quotient is Vosper, not AP. Let h be the kernel order, k=|Ebar|, q=M/h and e=hk-(2s+1), 0<=e<h. Part 1 gives h<=5. Put A=Ebar and g=2s+2. As in A116, 2E is h-periodic by the strict deficit bound, and all later balls are exact lifts of quotient balls. For e>=1, hk>=g and the Vosper bound gives |jE|>=min(M-h,jg-2) for j>=2. For e=0, h,k are odd, and the quotient has just one nonzero involution. Its nested symmetric balls can have at most one odd-cardinality increment: such an increment must add that involution. In the nonsaturated range the Vosper increments are at least k, so |jA|>=j(k+1)-1-min(j-1,1); the usual terminal truncation is q-1. Multiplying by h gives |jE|>=min(M-h,jg-2) for j>=2 since (j-2)(h-1)>=0. For j=1 it follows from |E|=g-1. Upon reaching M-h, the next ball is G by the quotient pigeonhole bound. Thus

    |jE|>=min(M-h,jg-2).

For a finite set B and group element x write lambda_B(x)=|(B+x) minus B|. Use B=G minus Sigma(S), |B|=delta. For x in S, lambda_B(x)=lambda_Sigma(S)(x)<=N-|Sigma(S minus {x})|<=ceil(m/2)-1<=s-1, and the same holds for -x. For delta=1 the desired bound is immediate. Otherwise select t0=2delta-2 distinct nonzero shifts from successive E-balls, possible since 2delta<=M. The ith shift has word length at most ceil((i+3)/g), with an extra unit permitted for the last at most h-1<=4 shifts when i>M-h-1. Hence total word length W is at most

    sum_{i=1}^{t0+3} ceil(i/g)-3+4
      <= (2(t0+3)+g)^2/(8g)+1
       = (4delta+2s+4)^2/(16(s+1))+1.

The elementary bound on the sum follows on writing t=kg+r, 0<=r<g: the sum is g k(k+1)/2+(k+1)r, and the difference from (2t+g)^2/(8g) equals (g-2r)^2/(8g) (word_weight in Lean). The overlap identity sum_{x nonzero}|B intersect (B+x)|=delta(delta-1) gives sum lambda_B over the t0 shifts at least delta(delta-1). Subadditivity of lambda along words yields

    16(s+1)delta(delta-1)
      <= (s-1)[(4delta+2s+4)^2+16(s+1)].

The strict inequality 2delta<s^2+3s follows from refined_defect in Lean: if T0=2delta-s^2-3s>=0, LHS minus RHS is exactly
4s^3+4s^2+24s+8T0^2+T0(8s^2+32s+8)+32>0. For u=0, m=2s and N<F(m)=s^2+s+1; the asserted order bound follows.

## 3. Order-dependent forbidden extraction budget

Suppose u>=80 (smaller u will trivially satisfy part 3). The A116 inequality 4(g0+1)delta<=11s^2 with g0=s-ceil(m/2)+1 gives 166delta<=11m^2, because 2(g0+1)>=u+3. Consequently 3M<=m^2 for m>=4096 (asymmetry_order).

Put L0=2F(m)-M>0, r=ceil(sqrt(2L0)), n=r+8, b=m-n. The checked budget_bounds and budget_payment give

    2r>=m,  3r^2>=(m+2)^2,  4n<=3m,
    (m^2-n^2)/4 >= M/2-6m.

Let J=2G, the unique index-two subgroup. There are more than two terms of S outside J, since 2F(|S intersect J|)<F(m). Reserve k=1 such term if their count p is even, and k=2 if p is odd. Then p-k is odd. Select at most b terms from the unreserved terms.

Claim: the subset-sum support of any such selection cannot contain an affine T-pair. If it did, lift the exact stabilizer of the projection of the remaining terms modulo T to P of even order h; P=G is impossible. Let q=M/h, a=|S intersect P|, c>=m-b-a=n-a the remaining nonzero projected terms, z<q the aperiodic residual support size. Collision-freeness gives multiplicity at most h/2, a<=h/2-1. The balanced-layer lower bound and saturation give

    z>=1+c^2/(2h)+c/2, z>=c+1,
    2N>=M+hz.

If h<=m, optimized_small_lift in Lean gives 2L0<=c^2+hc+2h, so hz>=L0 and N>=F(m). To see the scalar estimate directly, c>=n-a>=0, h>=2(a+1), and the quadratic bound at c=n-a is at least n^2+2n+2h-a^2-2a; a^2+2a<4h and h<=m give a lower bound n^2+2n-4m>=r^2>=2L0. If h>m and q=2, the reserved terms outside J=P give c>=1 and z>=q. For q>=3 we have 3q<=m, q(a+1)^2<(m+2)^2<=3r^2. The checked optimized_large_lift gives q<=c+1: q=3 implies a+1<r; if q>=4 and 16q<=m then 2(a+1)<m+2 and 9m<=16r; otherwise q>=256 gives 16(a+1)<m+2 and q<=m/3. Each contradicts z<q. This proves the claim.

## 4. Greedy growth with parity reserve

Select terms greedily among the unreserved ones, taking the term giving the largest increase in subset-sum support at each step. After i<b selections let B_i be their support, z_i=|B_i|, C_i the still available set, x_i=|C_i|=m-k-i, H_i=<C_i>. The claim in Section 3 guarantees z_i<=M/2. Since x_i>=r+6, every H_i has index at most two: if its index were q>=3 the origin cap and 3r^2>=(m+2)^2 would force x_i+1<r, impossible.

If H_i=J, every unreserved term outside J has already been selected. Their number p-k is odd. The complement map B_i to B_i, sending each sum y to the sum of all selected terms minus y, swaps the two J-cosets. Thus B_i has exactly z_i/2 points in each. Let D_i={0} union C_i union (-C_i), d_i=|D_i|-1, g_i=d_i-4. Since the original u singleton orbits lose at most i+k representatives,

    d_i >= m-k-i+max(0,u-k-i),    m/2<=g_i<=2m.

By part 1, |jD_i|>=min(|H_i|,j g_i+1). Write alpha=max_{c in C_i}lambda_{B_i}(c), so z_{i+1}=z_i+alpha. If |H_i|>=2z_i, select 2z_i-1 nonzero shifts in increasing word length, with total length <=(4z_i+g_i-2)^2/(8g_i) by the same weight bound as above. The total lambda is at least z_i^2 by the global overlap count. Hence

    alpha >= 8g_i z_i^2/(4z_i+g_i-2)^2.                 (*)

If |H_i|<2z_i, necessarily H_i=J and z_i>M/4>m^2/16>=m. Select z_i-1 nonzero shifts in H_i (|H_i|>=z_i). The total overlap on nonzero H_i shifts is 2(z_i/2)(z_i/2-1)=z_i^2/2-z_i by balance; hence the total lambda on the selected shifts is >=z_i^2/2. Their total length is <=(2z_i+g_i-2)^2/(8g_i), yielding alpha>=4g_i z_i^2/(2z_i+g_i-2)^2. Since g_i<=2z_i, balanced_compare proves this is at least (*). Thus (*) holds in either case.

For z_i>=m/4, (*) gives alpha>=g_i/18>=m/40, and for z_i>=m it gives alpha>=2g_i/9>=m/10. The elementary inequality (1+x)^(-2)>=1-2x for x>=0 yields from (*)

    alpha >= g_i/2-g_i^2/(4z_i) >= d_i/2-2-m^2/z_i.

For z_i<=m/4, the simple overlap count on the x_i distinct candidates gives alpha>=z_i(1-(z_i-1)/x_i)>=z_i/2. With L=ceil(log_2 m), starting at z_0=1 we therefore reach m/4 within 2L steps and m within a further 30. The budget b>=m/4>2L+30 (m>=4096) allows this. After the first such i0<=2L+30, z_i>=m+(i-i0)m/10. The reciprocal loss is bounded by

    sum_{i=i0}^{b-1} m^2/z_i <= 10m sum_{j=0}^{b-1} 1/(10+j)
      <= 10m(1+L),

using dyadic blocks of the harmonic sum and b<=m. Ignoring at most m per early ideal increment gives

    z_b >= (1/2)sum_{i=0}^{b-1}d_i - m(2L+30)-2b-10m(1+L).

The baseline contribution (1/2)sum(m-k-i)=(m^2-n^2+b(1-2k))/4>=M/2-6m-3b/4. The singleton contribution is >=u^2/32: take ell=floor(u/4)<=b, then for i<ell the extra term is at least u-k-ell, and u^2<=16ell(u-k-ell) by asym_gain. Therefore

    z_b >= M/2 + u^2/32 - (12L+49)m.

The forbidden extraction claim requires z_b<=M/2; rearrangement gives part 3. The bound also holds when u<80 because m>=4096. This completes the proof.

## Status and next target

The virtual extraction pays for a subgroup lift even when the generating remainder is proper; the parity reserve eliminates index-two extraction exceptions and permits full-strength word-ball averaging even after the remainder falls inside 2G. The remaining rank-one problem is concentrated on near-symmetric sets and, particularly, the near-full regime M-F(m) small. A proof must still handle this regime and all smaller m. This is complementary to A17's involution-free triangle for symmetric subhalves and A94's finite rank-two reduction. Neither global BGGH nor a new original problem is claimed solved.