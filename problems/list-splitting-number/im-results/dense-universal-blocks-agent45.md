# Dense universal profiles at arbitrary block multiplicity

Agent 45, 2026-11-30. Candidate analytic partial theorem, extending Agent 18's exact ordinary-packing pair-budget characterization.

Let A_1,...,A_d be dk-element lists on the small side of K_{d,t}, d>=2, k>=1. Let r_c be the multiplicity of color c among the d lists, q the number of shared colors (r_c>=2), and P=sum_c floor(r_c/2).

**Theorem.** If P>=dk, the small-side lists admit a partition into d k-blocks such that every dk-element leaf list, with arbitrary colors, extends. Thus the finite-leaf d-splitting problem reduces to profiles with P<dk (at most dk-1 shared colors and 3(dk-1) shared incidences). For k=1 this is the sufficient direction of Agent 18's [sharp pair-budget theorem](../../complete-bipartite-list-packing/im-results/dense-shared-colors-agent18.md). For k>1 the condition is sufficient, not necessary.

Write F_j for the union of the label-j blocks on the small side. A universal partial splitting is exactly one satisfying

    |intersection_{j in J} F_j| <= (d-|J|)k

for every nonempty label set J, including all d labels. Necessity follows by choosing a dk-list containing enough colors of an offending intersection (and padding with new colors); sufficiency is the Hall argument with k slots per label.

## Proof

Case q>=dk. Choose dk shared colors of highest multiplicities; let r>=2 be the smallest selected multiplicity. Give each label k of these distinct colors, and assign every occurrence of each selected color to its own label. In every row at most k prescribed colors occupy any label, so fill arbitrary remaining row entries to complete the blocks. A label contains at least rk selected occurrences in only k distinct selected colors, so |F_j|<=(d-r+1)k<=(d-1)k. For |J|>=2 all common colors must be unselected, since selected colors use only one label. Their number is at most (d-r)k, by counting nonselected occurrences in any involved label. This is at most (d-|J|)k if |J|<=r; if |J|>r, the intersection is empty since every unselected color has multiplicity <=r.

Case q<dk<=P. Choose integers p_c for every shared color with 1<=p_c<=floor(r_c/2), sum p_c=dk. Partition its occurrences into p_c groups, each of size at least 2. Give each of the d labels exactly k groups. Each group consists of distinct rows, hence no row receives more than k prescribed entries per label. All shared occurrences are prescribed, so fill with private colors. Each label has at least k repeated occurrences beyond its number of distinct colors (each group of size m>=2 saves m-1, and multiple groups of the same color can only save more). Thus |F_j|<=(d-1)k. Each label contains at most k distinct shared colors. Every intersection of at least two labels therefore has size <=k, sufficient when |J|<d. No color uses all d labels: its group count is <=floor(r_c/2)<=floor(d/2)<d. All Hall inequalities hold. QED.

## Stronger sufficient condition below the pair budget

Suppose P<=dk. Partition every shared color into pairs if r_c is even, or one triple and the rest pairs if r_c is odd. Let b be the number of odd-multiplicity shared colors and a=P-b the total number of pair groups. The group weights (size minus 1) are 1 for pairs, 2 for triples. The same proof as the second case works if the groups can be assigned to d labels, each with at most k groups and weight sum >=k. This is possible under either condition:

* k even and a+2b>=dk;
* k odd and a+2b>=dk+max(0,d-a).

For even k=2h, if b>=dh, give every label h triple groups, then place remaining groups arbitrarily in unused slots (there are dk slots in total). Otherwise distribute all b triples with at most h per label and fill each label to weight k using pairs, possible since a>=dk-2b. Again place remaining groups in unused slots.

For odd k=2h+1, if b<dh, the same method works, since a>=dk-2b. If b>=dh, give every label h triples. Each now needs one more group, either pair or triple. If a>=d this is immediate; otherwise the stated inequality implies a+b-dh>=d. Distribute the extra groups and then the remainder in free slots. In every case the group count never exceeds k, as P<=dk. This proves the stronger sufficient condition.

More generally, any partition of all shared-color occurrences into groups of size >=2 (each group belongs to a single color) with at most k groups per label and total weight >=k per label gives a universal partial splitting. This supplies a small integer bin-covering test on the multiplicities alone, independent of the detailed row incidence pattern. It can use larger groups to improve the pair/triple criterion.

The condition P>=dk is not necessary for k>1: take d=3, k=2, with three colors common to all three rows and three private colors per row. Put one common color in each label and fill with private colors. Each F_j has four colors, and the F_j are disjoint. All leaf lists extend, although P=3<dk=6.

This result does not resolve the finite-leaf problem on the remaining sparse profiles; it gives a rigorous analytic pruning rule for any multiplicity and explains a class of unconditional extension certificates.
