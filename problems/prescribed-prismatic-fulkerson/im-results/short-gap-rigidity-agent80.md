# Short-gap rigidity and a quantitative deterministic prism criterion

Agent80, 2026-12-06, directed [issue #4092](https://github.com/FlareZ123/sniper/issues/4092). Author-level partial theorem, independent review and external priority pending. The unrestricted strengthened odd-prism question is not resolved, and the original triangular-prism question remains prior-implied negative; no verified-original increment.

## 1. Statements

Let R and B be cyclic orders of the same n=2m+1 labels, n>=5. Identify R with Z/nZ in its forward order and let p_i be the B-position of red label i. A nonempty subset is common admissible if all its cyclic gaps in both orders are odd. As in [A81's original reduction](odd-gap-partition-agent81.md), a partition into five such classes is equivalent to a six-perfect-matching cover containing the specified spoke matching M. A common edge or a common four-label set with a perfect matching of actual cycle edges in each order suffices for the cover. These prior sufficient conditions are not claimed as new.

Define q_i=-2^{-1} p_i mod n, represented in {0,...,n-1}, and let [x]_n be the unique representative of x modulo n in [-m,m]. Extend q periodically. Put s_i(a)=[q_(i+a)-q_i]_n and d_i=s_i(1). The integer k=(sum_i d_i)/n is the winding of the red sequence in the transformed blue coordinates. Let T be the number of incidences (red forward unit edge, common admissible triple containing that edge), counting a triple with two red unit gaps twice. For n>=5 each triple has at most two such incidences.

**Theorem 1 (exact signed rigidity).** For a,b positive odd and a+b<=n-1 define D_i(a,b)=(s_i(a)+s_(i+a)(b)-s_i(a+b))/n. Set

    A_i = sum_{a=1,3,...,2m-1} D_i(1,a),
    B_i = sum_{a=1,3,...,2m-1} D_i(a,1).

Then for every i, with indices modulo n,

    d_i - k = 2 A_i - B_i - B_(i+1).                    (1)

In particular # {i:d_i!=k} <= 3T and sum_i |d_i-k| <= 4T. The zero-incidence case T=0 forces q_i=q_0+k i mod n, with k a unit modulo n.

**Theorem 2 (complete zero-incidence classification).** Write t=|k|. T=0 holds exactly when q is affine as above, t in [1,m], gcd(t,n)=1, and

    n mod (4t) = 1 or 2t-1.

Equivalently n=4jt+1 or n=(4j+2)t-1 for an integer j. Every such instance has a prescribed cover. More generally, if any signed step value occurs on at least m+1 of the red forward edges in q-coordinates, a common edge or a common four-label support exists, and the prescribed cover follows. Thus any genuine odd counterexample satisfies

    T >= ceil((m+1)/3) = ceil((n+1)/6)                 (2)

in each of the two orders. If the respective winding is zero, the stronger bound is T>=ceil(n/3). In particular all sufficiently small-T instances are settled by an explicit deterministic construction, not a random argument.

**Theorem 3 (universal short-gap existence).** For every odd n>=7 there is a common admissible triple with at least one red cyclic gap of length 1 or 3. This holds symmetrically for blue. The gap bound 3 cannot be replaced by 1: q_i=i at n=9 has T=0, but {0,3,6} is common admissible. At n=5 the same affine map has no common admissible triple at all.

Theorems 1-3 give an O(n^2) signed count/short-triple search and an O(n) dominant-step support search. They do not prove that the residual two-class splitting condition always holds after removing a common triple. That separate component-parity obstruction is genuine (see Section 6).

## 2. Signed circle and exact identity

In the original blue order, a forward gap L in {1,...,n-1} is odd iff -2^{-1}L modulo n has positive signed representative (n-L)/2; for even L the representative is -L/2. Orient each pair toward the endpoint reached by the unique odd forward arc. This is a tournament in either order. For a triple, all three original cyclic gaps odd is exactly the condition that this tournament is cyclic, because their sum is odd: if exactly one gap is odd the orientation is transitive. In q-coordinates its cyclicity is exactly nonzero signed winding around the three points. Indeed the three signed distances sum to a multiple of n, with absolute value at most 3m<2n. If the sum is n, all three distances are positive (otherwise the sum is at most 2m<n); similarly for -n. Conversely three positive or three negative distances must sum to n or -n. Thus D_i(a,b) is 0 or +/-1, and it is nonzero precisely when the red triple (i,i+a,i+a+b), whose three red gaps are odd, is common admissible. Its sign is relative to that forward red order.

Choose an integer lift U_0=q_0, U_(i+1)=U_i+d_i for i>=0. Periodicity gives U_(i+n)=U_i+n k. Define integer corrections H_i(a) by

    s_i(a)=U_(i+a)-U_i+n H_i(a).

They are integers because the two terms being subtracted are congruent modulo n. H_i(0)=H_i(1)=0. The defining identity for the defect is

    D_i(a,b)=H_i(a)+H_(i+a)(b)-H_i(a+b).

For each odd a in 1,...,2m-1,

    H_(i+1)(a)-H_i(a) = D_i(1,a)-D_i(a,1),
    H_(i+1)(a+1)-H_i(a+1) = D_i(1,a)-D_(i+1)(a,1).

Both follow by substituting H_i(1)=0; the second uses H_i(a+1)=H_i(a)-D_i(a,1) and the first. Since q is a permutation, for each fixed i the signed distances s_i(a), a=0,...,n-1, enumerate all integers from -m through m; their sum is zero. Sum the defining identity for H over that range, then subtract the row for i from the row for i+1. The lift contribution telescopes to U_(i+n)-U_i - n (U_(i+1)-U_i)=n(k-d_i). Hence

    d_i-k = sum_{a=0}^{n-1} (H_(i+1)(a)-H_i(a)).

Pair odd lengths a with a+1, and insert the two defect differences above. This yields (1) exactly.

For fixed i, all nonzero D_i(1,a) have the sign of d_i: all signed distances around a cyclic triple must have the same sign. Therefore sum_i |A_i|=T. The D_i(a,1) enumeration is the same incidence set, started at the third vertex of the triple (rotate the directed cycle; sign is unchanged). Consequently sum_i |B_i|<=T. Also the number of i for which A_i!=0 and the number for which B_i!=0 are each at most T. By (1), any exceptional index d_i!=k belongs to one of the three support sets of A_i, B_i, B_(i+1), giving the bound 3T, and summing absolute values gives 4T. If T=0 then all d_i=k; the congruence q_i=q_0+k i follows by induction. Since q is a permutation, k is nonzero and gcd(k,n)=1. This proves Theorem 1.

## 3. Affine classification and deterministic cover

Reverse the blue order if necessary, so the signed affine step k=t>0. Reversal does not change admissibility. For odd a in 1,...,2m-1, the common-triple defect for gaps 1,a is nonzero iff t+[a t]_n>m: the sum cannot be below -m, and it differs from [(a+1)t]_n exactly when it exceeds m. Write F(a)=floor((a t+m)/n). No such defect means F(a+1)=F(a) for every odd a in that range. From a=0 through n, F increases from 0 to t; each increment is at most one as t<n. Its t jump indices are

    l_j=ceil((j n-m)/t), j=1,...,t,

where F(l_j)-F(l_j-1)=1. All l_j lie between 1 and n-1 (t<=m), so the no-defect condition is exactly that every l_j is odd.

If t=1, l_1=m+1 is odd exactly when n=1 mod 4, as asserted. If t>1, gcd(t,n)=1 implies n/t is not an integer. Extend l_(t+1)=l_1+n. Every successive difference of the l_j is either floor(n/t) or ceil(n/t), which are consecutive integers. The first t-1 differences are all even, while the last difference is odd because n and both l_1,l_t are odd. Therefore the first t-1 differences equal one common even d and the last is d+1 or d-1. Summing gives n=d t+1 or n=d t-1. For n=d t+1, m=d t/2 and l_1=d/2+1; its oddness requires d=0 mod 4. For n=d t-1, m=d t/2-1 and l_1=d/2; its oddness requires d=2 mod 4. Conversely in the first case l_j=j d-d/2+1 (1<=j<=t), and in the second l_j=j d-d/2; all are odd under the indicated congruences. This proves the classification, including all boundary cases.

For the support construction, let E_v={q_i : d_i=v} for any signed step v. Since q is a permutation, |E_v| is its multiplicity. In q-coordinates the actual blue cycle has edges of difference +/-m, because -2^{-1}=m mod n. If E_v contains x and x+m, then the red edges starting at those labels have endpoint coordinates x+v and x+m+v. If v=+/-m these are already common edges. Otherwise v!=0 (distinct red labels), and x,x+v,x+m,x+m+v are four distinct coordinates: any collision would force v=0 or +/-m. The two red edges are disjoint, and the blue edges joining the two starts and the two ends are disjoint. They form a common four-label support, sufficient by the established A81 theorem. For clarity, this construction is equally valid when B's original cyclic step is not the affine step: it only uses actual blue edges in transformed coordinates.

The blue adjacency graph on q-coordinates is an odd n-cycle (gcd(m,n)=1), whose independent sets have size at most m: each chosen vertex must have a distinct unchosen successor. Thus if |E_v|>=m+1 it contains such a pair x,x+m. This gives a linear-time sufficient algorithm by grouping starts by step and checking each membership in the group at x+m. In the zero-incidence affine case E_k is the entire set, so this always works.

For an unresolved counterexample every E_v must have size <=m, so at least m+1 indices differ from k. The bound 3T proves (2). If k=0, all n indices differ from it. Interchanging the cycles proves the symmetric constraints. This is a deterministic sufficient theorem, not a claim that every instance obeys the small-T bound or has a dominant step.

## 4. Universal existence of a short common triple

Here there is an independent, more general winding argument, not requiring a permutation beyond hitting three well-separated residues. Suppose there is no nonzero defect D_i(a,b) whenever a,b positive odd, a+b<=2m, and either a or b is 1 or 3. Rotations of a cyclic triple allow any red gap 1 or 3 to occur as a or b. All these zero-defect equalities imply, for odd a<=2m-1,

    H_i(a+1)=H_(i+1)(a)=H_i(a).

Hence H_i(a)=h_a is independent of i, and H_i(a+1)=h_a. From zero defects with a=3, b=2r+1 and 2r+4<=2m, we obtain h_(2r+3)=h_3+h_(2r+1). Because h_1=0, induction gives h_(2r+1)=r h_3 and H_i(2r+2)=r h_3 for 0<=r<m.

The antisymmetry of signed distances gives s_0(2m)=-d_(2m). Inserting the lift identity and U_n-U_0=n k yields k=-H_0(2m)=-(m-1)h_3. Furthermore D_i(1,1)=0 implies d_i+d_(i+1)=s_i(2), of absolute value <=m. Sum these n inequalities over the period to obtain |2k|<=m. If m>=3, a nonzero integer multiple of m-1 has absolute value at least m-1>m/2, impossible. Therefore k=h_3=0, and H_i(a)=0 for all 0<=a<n.

This means every signed distance between two labels is the difference of their U values (use the forward length if the second index is larger, and antisymmetry otherwise). All triangle windings would then vanish by telescoping. But q is a permutation, so the three labels with coordinates 0,m,2m have signed successive distances m,m,1, summing to n. Contradiction. Thus a common short-gap triple exists. Only periodicity and those three attained q values were used. At n=9, q_i=i meets the zero-incidence classification, and the gaps of the triple 0,3,6 all have signed distances 3, giving a common triple with red gap 3. At n=5, q_i=i meets the same classification and every red admissible triple has a unit gap, so no common triple exists. This proves sharpness of the statement.

## 5. Reproduction and formal scope

- `../sims/ShortGap80.lean`: standalone `import Std`, Lean 4.36.0-rc2, kernel PASS. `common_short_gap_triangle` proves the universal nonzero signed defect in the periodic integer model with three attained coordinates and m>=3. `exact_rigidity_identity` proves (1) with periodicity and explicit zero row sums; these sums follow immediately from the permutation bridge proved above. `D_dist` verifies the signed defect identity, `wrap_progression`, `winding_zero`, and `sd_unique` check the other main obligations. Six printed axiom reports contain only propext, Quot.sound, and (where used) Classical.choice; no sorryAx, native_decide, or extra axioms. The analytic orientation/admissibility bridge, incidence counting, congruence classification and graph support lift are not claimed as end-to-end Lean.
- `../sims/short_gap_rigidity_agent80.py`: literal signed-residue checks of (1), both deviation bounds, zero-incidence affine conclusion and support, exhaustively for n=5,7,9 (12+360+20,160 reflection-normalized relative orders). Zero-incidence counts are 1,0,2 respectively. 700 seeded random permutations at n=11,13,17,31,61,101,201 pass; 101,329 coprime positive slopes at odd 5<=n<1000 agree with the exact two congruences. These are diagnostics, not premises of the all-order proofs.

## 6. Limits and next obstruction

The new result closes the no-common-adjacent-triple route as a possible source of a counterexample and bounds the number of such triples in any remaining counterexample. It does NOT prove that a common admissible triple S yields a two-class split of X minus S: this still needs the signed component test in [virtual supports](virtual-supports-and-refinement-agent80.md). For example at n=7, R natural and B=(0,1,2,4,6,3,5), common admissible triples exist but no such triple gives a balanced residual; other three-singleton choices or different five-class partitions can work. Exhaustive normalized checks through n=9 find 14 orders at n=7 and 72 at n=9 with no balanced residual after any *common admissible* triple. These are not counterexamples to prescribed covers; the earlier finite census settles all these orders affirmatively. This distinction prevents a false inference from Theorem 3.

Remaining directions: exploit the many necessary unit-gap triple incidences in a genuine counterexample to force a balanced marked component or a short support; investigate exact structural obstructions to the local triple switching operation. A bounded literature search for pairs of carousel/regular tournaments with disjoint cyclic triples located standard regular-tournament triangle packing literature, but not the present signed two-order identity or affine classification. Comprehensive priority and independent review remain open; no novelty or original-problem-count claim is made beyond author-level evidence.
