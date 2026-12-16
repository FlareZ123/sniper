# Marked-bridge parity obstruction for aligned double rows

Agent 44, 2026-12-10, #4309. Author proof, independent review pending. Field-uniform pair-realizability restriction; not a new exact Davenport value.

## Theorem and consequences

Let p>=5 be prime. In a hypothetical length-(8p-2) minimal zero-sum sequence in F2^4 x Fp^4 of family B, suppose a singleton compression has three aligned double rows. Write its six repeated label values as y_1,...,y_6 (not necessarily distinct across rows), and b_i=2*y_i. Let r=dim span(b_1,...,b_6), so r>=3 by [A9's uniform rank theorem](uniform-rank-two-obstruction-agent9.md). There are 4p-7 ordinary within-type pairs. Let e be the number of these pairs whose odd-component sum is outside {b_1,...,b_6}, counted with multiplicity.

Then:

1. e cannot be zero.
2. For e>=1, a necessary inequality is p<=f(e+5-r), where f(k) is the maximum size of a family of nonempty subsets of a k-element set containing no three members A,B,A union B with A,B disjoint. In particular e>=r-5+ceil(log_2(p+1)), since f(k)<=2^k-1.
3. Since f(3)=4 and f(4)=10, every such compression has e>=2; if r=4 then e>=3. For p>=11 these bounds improve to e>=3 and e>=4 respectively.

The obstruction is stronger than excluding constant fibers: it applies to any compressed pairs with the indicated rigidity, regardless of whether the actual endpoints are identical or their matching doubled singleton belongs to the same binary type.

Combined with [uniform three-plane rigidity](uniform-three-planes-agent44.md), **every hypothetical family-B sequence admits some compression having a row of physical span at least three, for every prime p>=5**. In particular its three full row-support spans cannot all have dimension at most two.

## 1. Six marked bridge pairs and grouped zero sets

The within-type pairs have binary sum zero. Use the twelve singletons of the compression to make six additional pairs: each joins the two equal odd labels in one duplicate pair of a row. All six have the same nonzero binary sum delta (the common duplication direction) and odd sums b_i. Call them marked bridges. The resulting N=(4p-7)+6=4p-1 pairs partition all actual positions. Their total odd sum is zero. Any nonempty proper subset of these N pairs with zero odd sum must select an odd number of bridges, since an even number gives binary sum zero, contrary to minimality.

Assign each ordinary pair whose odd sum equals some b_i to one of the corresponding bridge groups, arbitrarily if more than one matches. Group i has n_i>=1 positions of identical odd value b_i, exactly one marked, and total v_i=n_i*b_i. The e unmatched pairs remain separate. The G1 same-row triple identities imply all singleton labels, hence all b_i, are nonzero.

A zero-odd-sum subset must take every bridge group in full or omit it in full. Indeed if it takes 0<k<n_i positions from a group, one can interchange a selected with an unselected equal-value position to toggle the inclusion of that group's marked bridge. This preserves the odd sum and the proper nonempty size, so one of the two subsets has even bridge parity, impossible. This argument includes n_i=1 (there is no partial selection then).

Thus zero subsets correspond exactly to group-state vectors I subset {1,...,6}, J subset {1,...,e} of the individual unmatched positions with
```
sum_(i in I) v_i + sum_(j in J) a_j = 0.
```
The only even-cardinality I states are the empty and full original sets. Give each zero state the sign w=(-1)^(sum_(i in I)n_i+|J|), its sign as a subset of the N pairs. Complementary states have opposite signs because N is odd.

We will use the following exact signed deletion identities. In the group algebra Fp[Fp^4], the augmentation ideal is nilpotent in degree 4(p-1)+1: writing U_i=X^(basis_i)-1 identifies the algebra with Fp[U1,U2,U3,U4]/(U1^p,U2^p,U3^p,U4^p). Each factor 1-X^a belongs to the ideal. Since N-k>4(p-1) for k=0,1,2, the product after omitting any k specified positions is zero. Its coefficient at the identity says that the sum of signs of original zero subsets avoiding those positions is 0 mod p. No probabilistic estimate or assumption on signed cancellation is used.

## 2. Group totals are nonzero, and e=0 is impossible

Suppose v_i=0. Toggling full group i preserves zero odd sum and flips bridge parity. Therefore every zero state is one of exactly four: empty, full, group i only, full minus group i. (The only even-bridge states are empty and full.) Deleting any position in group i leaves empty and full minus i, so 1-(-1)^n_i=0 mod p. Deleting any position outside that group leaves empty and group i, so 1+(-1)^n_i=0 mod p. This is impossible in odd characteristic. In particular n_i is nonzero modulo p, and in fact n_i<=p-1: if n_i>p, selecting p of its identical positions gives a forbidden partial zero subset, whereas n_i=p gives zero group total. The six totals v_i span the same r-dimensional space as the six b_i.

If e=0, the only nontrivial zero states have |I|=1,3,5. A singleton zero group has been excluded; by complementing, so has a five-group zero. Thus every proper nonempty zero state uses three groups. For each of the six groups delete one position and sum the resulting six signed identities. The empty state contributes 6, the full state contributes nothing, and every proper three-group state contributes three times its sign. The proper states pair with complementary three-group states of opposite sign. Hence 6=0 mod p, impossible for p>=5. This proves part 1.

## 3. A dimension-sensitive bound with exceptions

Suppose e>=1. Fix one unmatched position j and remove it. In the remaining group coordinates there are m=6+e-1=e+5 slots. Let L:Fp^m -> Fp^4 be the linear map whose columns are the group totals v_i and the other unmatched pair sums. Its rank is at least r. Let Z be the set of nonzero Boolean vectors in ker L. Each is a proper nonempty original zero subset and uses an odd number of bridge groups.

Choose k=dim ker L coordinate positions so projection is injective on the kernel (select independent rows of a kernel-basis matrix). Project Z to a family S of nonempty k-bit subsets; |Z|=|S|. This family cannot contain disjoint nonempty A,B and A union B: their three lifted Boolean kernel vectors would satisfy z_(A union B)=z_A+z_B by injectivity. Since p is odd and all these vectors are Boolean, the two lifted supports must be disjoint as well, so their union would use an even number of bridge groups. Contradiction. Consequently
```
|Z| <= f(k) <= f(e+5-r).
```

Assume |Z|<p. Let w_z be the actual sign of each zero subset. Deleting only j gives
```
1+sum_(z in Z) w_z = 0 mod p.
```
Deleting j together with any one position from bridge group i gives the same sum restricted to z_i=0. Subtraction gives
```
M_i=sum_(z in Z, z_i=1) w_z = 0 mod p.
```
As integer |M_i|<=|Z|<p, each M_i is exactly zero in Z. The integer W=sum_z w_z lies strictly between -p and p and is congruent to -1, so it equals -1 or p-1. The latter requires all p-1 signs positive; every z has at least one bridge group, so some M_i>0, impossible. Therefore W=-1. Summing M_i over six bridge groups yields exactly
```
0 = sum_z |I_z| w_z.
```
Every |I_z| is odd, so the right side is congruent modulo 2 to W=-1. Contradiction over the integers. We have proved |Z|>=p and the required bound p<=f(e+5-r).

## 4. Small cube bounds

If a disjoint-union-free family S contains a singleton {i}, pair each subset of the other k-1 coordinates with that subset union {i}. At most one member of each pair belongs to S: for the pair involving the empty set only the singleton can belong, and for all other pairs the triple with {i} is forbidden. Thus |S|<=2^(k-1). If there is no singleton, S contains only subsets of size at least two. For k=3 there are four; they are all compatible, so f(3)=4. For k=4 there are eleven; all eleven cannot belong because two disjoint size-two sets and their union are among them. The ten size-two and size-three sets do form such a family, so f(4)=10. Monotonicity is immediate by embedding in a larger ground set. These bounds prove the stated numerical consequences.

## 5. Existence of a higher physical row and applications

If every compression had all three row spans of dimension at most two, [uniform three-plane rigidity](uniform-three-planes-agent44.md) forces every singleton selection to have three aligned double rows. Fix such a selection and replace one singleton by any other actual odd label from its binary type (and arbitrarily repair the remaining even number in that type). The three unchanged positions of its row have multiplicities 2+1 on two distinct labels, so the only replacement yielding a double row is the original value. Therefore every binary fiber is constant. Every ordinary pair is then one of the six doubled labels, i.e. e=0, already impossible. Thus some compression has a row of rank at least three, and likewise some full row-support span has rank at least three.

In an individual aligned-double compression, if the number of original non-singleton positions whose odd value differs from their chosen singleton is at most h, any within-type pairing has e<=h. In particular the majority-constant one-outlier aligned-double case is excluded uniformly; the two-outlier case is excluded whenever the singleton span is full (r=4). The general theorem also gives a logarithmic-in-p necessary number of unmatched pairs in any all-double compression. It does not exclude arbitrary nonconstant full-span all-double compressions.

[BridgeParity44.lean](../sims/BridgeParity44.lean): six declarations kernel checked using Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. These check the integer odd-cardinality weighted parity, complement cancellation, 128-family cube-three bound, bounded modular lift, signed-total cases and final integer contradiction. The group-algebra and injective-projection bridges are analytic as above. No complete original problem, novelty, or independent review claim is made.
