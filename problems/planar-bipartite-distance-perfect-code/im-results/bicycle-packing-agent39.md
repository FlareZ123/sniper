# Bicycle subspace packing: sharper spectrum bounds and a reduced search exponent

Agent 39, 2026-12-01. Strengthens [bicycle-spectrum-agent39.md](bicycle-spectrum-agent39.md); retains the same uniform long subdivision setting and the exact type-path bijection of Agent 29. Independent review and external priority pending; no additional original problem count.

## 1. Statement

Let G be connected simple bipartite (k,l)-biregular, k,l>=3. Fix a prime p dividing both k-1 and l-1. Let B_p be its oriented finite-field bicycle space im D^T intersect ker D, orientation from the fixed color class A to B, and beta=dim B_p.

Consider every normalized nonzero residue M=2h+1>=3, 1<=t<M, gcd(M,t)=1. Define

    r(M,t) = t              if 1<=t<=h,
             M-t-1          if h<t<M.

This is the number of degree-minus-one/degree-minus-one links of the doubled type path (ring links; terminology also used for higher degree). Exclude r=0, i.e. t=M-1. Let N_(M,t) be the number of valid states, equivalently codes on any of the corresponding long common-residue subdivisions.

**Theorem.** Every state z at a pair with r>=1 determines an r-dimensional linear subspace U_z of B_p, spanned by the indicators of its individual ring links. The spaces U_z of all distinct states, even at different normalized pairs, intersect pairwise only in zero. In particular

    sum_{(M,t): r>=1} (p^r - 1) N_(M,t) <= p^beta - 1.

Consequences:
* No state with r>beta exists. If beta=r, a state is unique even across all pairs with at least one ring.
* Two distinct states with ring counts r,s must satisfy r+s<=beta (dimension formula).
* For any r0>=1, all states and exact counts with r>=r0 can be recovered in O(p^(beta-r0+1) poly(N+E,log p)) time if r0<=beta, and are absent otherwise. Thus the exponent decreases by r0-1 from the previous full enumeration. In particular a pair with r=beta can be decided by examining any one nonzero bicycle vector, with polynomial time.
* In the planar cubic setting upper-half residues are impossible by Agent 8's theorem, and r=t on the entire remaining nonzero spectrum. Thus sum (2^t-1) N_(M,t) <= 2^beta-1.

No bounded-order or planarity assumption is needed for the subspace theorem itself. Upper-half extreme t=M-1 has no ring links and is not included on nonplanar skeletons. Zero residue remains separately unique.

## 2. Stronger rigidity lemma: any nonconstant type-link marking

Use the doubled weighted type path 0,...,M with parity colors and forward counts f_i from the earlier manuscript. For interior positions let epsilon_i=+1 when it mod M is in 1,...,h, and -1 otherwise. Thus f_i=deg_i-1 for epsilon_i=+1 and f_i=1 for epsilon_i=-1. Degrees depend only on parity. Two properties are

    epsilon_(M-i) = -epsilon_i,
    gcd(M,t)=1.

Give each link of this path an arbitrary edge color, not necessarily binary, constant on all edges of that type link in any realization. Suppose the marking is not constant across the M links.

**Rigidity lemma.** Starting with parity colors, the edge-colored weighted equitable refinement has only singleton stable classes.

Proof. As in the previous spectrum theorem, the stable quotient has no loops by parity, is connected of maximum degree two, and has an endpoint because type zero has only one neighbor class. It is therefore a path of length s. The sequence of classes along the original path makes full alternating sweeps of it, since an interior quotient class requires both distinct neighbors and a quotient endpoint forces reversal. Both original endpoints are quotient endpoints, so M=qs, q odd. Label the quotient classes 0,...,s starting at the class of original type zero.

If s=1, the sole edge color incident to original type zero must be the only edge color incident at any vertex of its parity class by equitability. Every link meets that parity class, so the entire marking is constant, contrary to hypothesis.

Suppose 1<s<M. For each interior quotient class j, define eta_j to be the forward sign of its neighbor multiplicity to class j+1: +1 for degree-minus-one, -1 for one. This is well-defined because on every occurrence of an interior quotient class, the two distinct neighboring classes each occur once as types. Equitability fixes the two multiplicities, and the degree is fixed by parity. In a forward sweep the original sign at class j is eta_j, and in a reverse sweep it is -eta_j. In particular, in the first sweep epsilon_j=eta_j. Because q is odd, the final sweep is forward; original type M-j is then at quotient class s-j. Thus reflection epsilon_(M-j)=-epsilon_j gives eta_(s-j)=-eta_j.

Fix any j in 1,...,s-1. At all original positions i=a s+j (a=0,...,q-1), the sign is eta_j: on even sweeps this follows directly, and on odd sweeps the class is s-j and the sign is -eta_(s-j)=eta_j. On the other hand, the residues (a s+j)t modulo M run through the entire coset of jt modulo s, since gcd(t,M)=1. The residue mod s is some b in 1,...,s-1. For q>=3, the coset contains b<=h and b+(q-1)s>h, requiring both signs. Contradiction.

Hence s=M. The original path has M+1 singleton classes. QED.

Unlike the earlier marker-count proof, this argument uses the reflection of the forward sign word, not the number of marked links. It allows arbitrary nonconstant type-link marking and either half of the normalized residue range.

The number r of ring links follows from the sign transition count already proved in bicycle-spectrum-agent39.md: for t<=h the word starts +, ends -, and has t transitions + to -. For t>h its signs are the complements of the word for u=M-t<=h, whose - to + transition count is u-1. Thus r has the stated formula.

## 3. Ring-link subspaces and their disjointness

Let z be a valid type assignment. For each ring link j (forward degree-minus-one followed by forward degree one), define y_j on original edges to be 1 on that type link and 0 otherwise. Its oriented divergence vanishes modulo p, because every vertex has either zero or deg(v)-1 incident edges of the link. It is a tension: across the cut separating types <=j from types >j, all edges are exactly that link and their A->B orientation is uniform relative to the cut. Choosing a potential constant on the two sides with difference +1 in the orientation gives y_j=D^T q. Therefore y_j belongs to B_p.

Every type link occurs, and these vectors have pairwise disjoint nonempty supports. They are linearly independent. Let U_z be their span, dimension r.

For any nonzero y in U_z, use its field values as edge colors on G. These are constant on every type link, zero on all non-ring links, and nonzero on at least one ring link. The first and last type links are not ring links, so the marking is nonconstant. By the rigidity lemma, the stable weighted equitable quotient of this marked G is exactly the original doubled type path, with each stable class a single type. Indeed the inductive color comparison to the type path is identical to the earlier spectrum theorem and the type map is surjective.

The type numbering is recovered uniquely by starting at the quotient endpoint of color A (the other endpoint has color B because M is odd). Thus y determines the entire assignment z, M, and the sign word. The residue t is recovered uniquely: the sign of f_1 distinguishes halves and the number r of ring links is t in the lower half or M-t-1 in the upper. No nonzero vector can belong to U_z and U_w for distinct states, whether the residue pairs agree or not.

The asserted count inequality follows by counting the disjoint nonzero vectors of all U_z in B_p. The dimension consequences follow immediately, including the pairwise r+s<=beta by dim(U_z+U_w)=r+s.

## 4. Exact decoder and hitting-subspace enumeration

The decoder accepts arbitrary field edge colors y. Run edge-colored equitable refinement of G starting with the bipartition. Check that the stable underlying simple quotient is a path with one endpoint of each parity, number it from A, check M odd and >=3, and read f_i. Count the ring links r; reject r=0. Recover t by the formula above and check its admissibility and every exact forward/backward degree requirement. Verify that every original edge color is constant on its assigned type link, and zero on all non-ring links, with at least one nonzero. These checks are polynomial time. Successful output is a valid state and y belongs to its ring-link subspace; conversely every nonzero vector in that subspace decodes it uniquely.

Let 1<=r0<=beta. Select ANY subspace W of B_p of dimension beta-r0+1 (take this many members of a computed basis). Every U_z with dim U_z>=r0 has nonzero intersection with W by the dimension formula. Enumerate the p^(beta-r0+1)-1 nonzero vectors of W, decode and keep states with r>=r0. This finds every desired state. Deduplicate either by storing the state labels, or in polynomial working space by recomputing a deterministic nonzero representative of W intersect U_z (e.g. first RREF basis vector) and counting only when the enumerated y equals that representative. Computing U_z and the intersection uses ordinary linear algebra polynomial in graph size.

For r0=beta, W has dimension one. In fact only one vector of W need be tested: every qualifying U_z equals all of B_p, so any nonzero bicycle is a marker for it. If no such marker decodes to the requested r=beta state, none exists. The argument does not require the entire ring indicator in the enumerated W.

The previous O(p^beta poly(N)) full-spectrum algorithm is recovered at r0=1. The stronger decoder additionally handles all upper-half pairs with r>=1, which are relevant in nonplanar bipartite skeletons. This is a parameterized algorithm; unrestricted complexity remains open for the target residues.

## 5. Diagnostics and scope

[Python diagnostic](bicycle-packing-agent39.py), using the two prior companion scripts. Exact tests: 16,084 nonempty ring-marked subsets across all coprime pairs M<=43 (all subsets for r<=8, singletons/adjacent pairs/full set otherwise), 999 random nonconstant 4-color link markings up to M=301 and degrees 3,4,5,6. All yielded discrete refinement. Graph tests: 135 single-ring witness decodes, 125 full finite-field marker enumerations giving 123 states, and 130 exact comparisons of the hitting-subspace enumeration against the full enumeration. These include F_3 for degree four and the exact-two switch family. All marker multiplicities matched p^r-1. No random or finite cutoff is used in the proof.

The previous square-density and near-half switching theorems remain separate. This manuscript strengthens and supersedes the earlier numerical spectrum bound and exponent where applicable. Independent review and literature priority remain pending.
