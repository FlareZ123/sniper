# Binary multi-anchor slope: exact lower bound with fiber codimension at most two

Agent 13, 2026-12-06. Author-level analytic partial result for Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, §7 Q7. The unrestricted numerical limit remains open.

**Theorem.** In the [multi-anchor characterization](all-field-limit-agent13.md), let q=2 and suppose every unmarked block has intersection with the marked direction K of codimension at most two in K. Then m=r−s ≥ 3(k+1)/2, where k=dim K≥1 and s≥1. Consequently the restricted infimum of m/(k+1) is exactly 3/2 (the existing binary k=1 gadget attains it). Any genuine improvement on the known 3/2 upper bound must have an unmarked block of fiber codimension at least three. This is not a determination of the unrestricted limit.

## 1. Local setup and elementary geometry

On a complement U to K, let P_i be the unmarked projections, and N_i⊂K* their nonzero normal spaces. At any x in their support H, the fiber profile S_x={i:x∈P_i} partitions K into affine cosets of the annihilators of N_i. All N_i have dimension one or two. Distinct blocks in one profile have N_i∩N_j≠0: if the intersection were zero, the two affine systems prescribing their restrictions on the normal spaces would be jointly consistent. Their weights 2^(−dim N_i) sum to one.

Split the indices into connected components of the graph of intersecting projections. A profile is entirely in one component. Fix a component, denote its support H_0, number of blocks m_0 and rank k_0=dim(sum N_i) in this component. Every P_i is a proper subset of H_0: otherwise H_0=P_i is affine and H_0×K is a proper flat closed under the partition and comprising multiple blocks, contradicting irreducibility. Properness follows from s≥1. The support contains at least two profiles.

We use the local version of the [relative deficiency lemma and equality argument](hyperoval-and-relative-rank-agent13.md), §3: m_0≥k_0+2, and equality over F_2 implies m_0=3,k_0=1. Here is why the argument localizes. For a profile S, the strict deficiency inequality for a proper subset T⊂S gives rank(S)−rank(T)≤|S−T|−1. A profile-cover sequence therefore adds at least one more index than rank at each step. Equality m_0=k_0+2 forces any two distinct profiles to cover the component. Their missing sets partition the indices (no P_i equals H_0), and each missing class has a common affine projection, the complement in H_0 of the corresponding missing-profile locus. Two missing classes are impossible since each class would cover its whole projected fiber, giving a proper closed flat. For at least three classes, the projection-size argument in §3 of that manuscript uses only these affine projections: they must all have equal size, and the ratio of a projection size to a pair-intersection size is (t−1)/(t−2), a power of two, forcing t=3. With the three classes A,B,C, the same rank calculation gives a single common intersection line f of their normal spans and shows each class fiber union is a coset of ker f. The f-value depends affinely on the base, by any affine section of a block in the class. Each class union is consequently an affine flat; irreducibility forces all three classes to be single blocks. None of these steps uses the other projection components or requires H_0 to equal the full unmarked support. In particular m_0≥k_0+3 for k_0≥2 and m_0≥3 for k_0=1.

We will prove m_0≥3(k_0+1)/2 in each component. Summing and using k≤sum k_0 proves the theorem.

**Pair-merging observation.** Suppose a two-dimensional normal class M has exactly two blocks in the component; every profile containing either contains both and also has a common normal line f⊂M fixed across these profiles. Then their projections coincide, say P. In each fiber over P their union is one coset of ker f (two disjoint codimension-two cosets on the same f-level). The f-value is affine on P by an affine section of either block. Their whole union is the proper affine flat over P given by this affine f-equation. This contradicts irreducibility. In uses below the fixed common line forces the two M-cosets to be on the same f-level: in a sunflower profile their multiplicity exactly two fills one level.

## 2. Classification of binary profiles

Weight sum gives exactly one of the following types:
- two rank-one normals, necessarily equal;
- one rank-one and two rank-two normals. The line f is contained in both planes; both planes are equal because their cosets partition the other f-level into two disjoint hyperplanes;
- four rank-two normals.

For the last type, if all planes have a common line f, the two f-levels are each partitioned by two parallel hyperplanes. Thus either all four planes coincide, or there are exactly two distinct planes, each repeated twice. Call profiles with a common line (including the first two types) sunflower profiles.

Otherwise choose distinct planes M_1,M_2 meeting in L, and a third M_3 not containing L. Its intersections with M_1,M_2 are distinct lines, so M_3⊂W=M_1+M_2 of dimension three. Any plane outside W meeting all three would meet W in a common line of all three, impossible. Thus the profile rank is three. After quotienting by the annihilator of W, the four blocks are disjoint affine lines partitioning F_2^3. Summing their eight points gives zero, so their four nonzero direction vectors sum to zero. If any two vectors were equal, the remaining two would be equal too, and the directions would span at most a plane. Their annihilator would be a common normal line, contradiction. Therefore all four normal planes are distinct. Call this the nonsunflower type.

## 3. Components with only sunflower profiles

Let t be the number of distinct rank-two normal planes. If t=0, connectivity forces all rank-one normals equal and k_0=1. If t=1, all rank-one normals lie in the sole plane (connectivity and cooccurrence), hence k_0=2. These cases are covered by §1.

Suppose t≥2. Every plane class has at least two indices. The graph on these distinct planes with edges for nonzero intersection is connected: the cooccurrence graph of normal classes is connected, and a rank-one class can connect only planes containing that line, which are already pairwise adjacent in the plane graph. All rank-one normals lie in some plane. Adding planes along a spanning tree gives k_0≤t+1. If k_0≤t, then m_0≥2t≥2k_0.

If k_0=t+1, choose two distinct leaves of a spanning tree of the plane graph. For either leaf M, the other planes span a space W of dimension at most t; since the total rank is t+1 and M meets its tree neighbor, dim W=t and M∩W is a line f. If a rank-one normal contained in M is not in W, it is contained in no other plane; charge one such rank-one index to this leaf. These charges for the two leaves are distinct. If no such rank-one normal exists, every normal outside the class M lies in W. With exactly two M indices, any profile containing one of them must contain both (sunflower classification) and must have another class (only two M indices); its common line must be M∩W=f. The pair-merging observation gives a contradiction. Thus in this case M has at least three indices, and charge one excess index to the leaf. The two leaf charges are distinct and in addition to the baseline two indices per plane. Hence m_0≥2t+2=2k_0. Together with §1 this proves the required slope for all-sunflower components.

## 4. Components containing a nonsunflower profile

Start a profile-cover sequence with one nonsunflower profile S. This has four indices and rank three. Connectivity allows each subsequent profile with new indices to overlap the previous union: extend along a shortest cooccurrence path from covered to uncovered indices. For an overlapping profile, the classification gives:
- its rank increase is at most one;
- if it increases rank by one, it introduces at least two new indices;
- if it is nonsunflower and increases rank by one, it introduces at least three new indices, since two distinct old planes would already span the profile's whole three-space;
- an increase by one with exactly two new indices introduces two blocks of one new plane M, with M meeting the previous span in a line. This follows directly from the mixed 1+2 or the sunflower 2+2 case.

Thus m_0≥4+2(k_0−3)=2k_0−2. Equality would mean no rank-zero addition and exactly two new indices at every rank increase. For k_0=3 equality is impossible by §1. Otherwise consider the last increase. Its new plane M has exactly two indices, and all other normal spaces lie in the previous span W with M∩W a line f. Any profile containing M must be sunflower (every other plane in it intersects M in f, so all contain f). Both M indices occur, together with other classes, and their fixed common normal line is f. Pair merging contradicts irreducibility. Therefore m_0≥2k_0−1. For k_0≥5 this is at least 3(k_0+1)/2. For k_0≤3 the bound in §1 suffices. Only k_0=4,m_0=7 remains.

## 5. Exclusion of the seven-block rank-four case

Write S={i_1,i_2,i_3,i_4} for the initial nonsunflower profile of four distinct planes spanning U_0 of dimension three. There is exactly one rank increase in the overlapping cover sequence, and three indices outside S in all.

**Case A: the rank increase comes from a nonsunflower profile T.** It introduces exactly three new indices and shares exactly one index i with S. Write S=A∪{i}, T=B∪{i}, where |A|=|B|=3. Their normal spans U_0,V_0 intersect in the plane N_i, and each plane in A lies outside V_0, each in B outside U_0. Two distinct planes from A span U_0, and two from B span V_0. No profile can contain two A indices and one B index, or the reverse, because its rank would be at least four. A profile with one A and one B also cannot contain i: those three normals together span rank four. So no profile mixes A and B, since every profile consists of four rank-two blocks. The only possible profiles are S and T. Then i belongs to every profile, giving P_i=H_0, impossible.

**Case B: the rank increase comes from a sunflower profile.** By the classification it introduces at least two indices of one plane M not contained in U_0, with dim(M∩U_0)=1. Besides the initial four indices and these two M indices, there is just one index j, of rank one or two. This includes a three-new-index sunflower step, which introduces an additional copy of an old plane.

No nonsunflower profile can contain an M index: it would need three other distinct planes, at least two from S, spanning U_0, and hence total rank at least four. A sunflower containing M uses either four copies of M (impossible), a pair of M copies plus a rank-one index, or a pair of M copies plus a pair of another plane.

If j has rank one, the only such profiles are the pair of M copies and j. In fact j cannot occur in any other profile, since there is no other rank-one index and the four S planes are distinct. Thus the three blocks have identical projections and fill the whole fiber there, yielding a proper closed flat. If j has rank two and equals M, there are three M copies but no other pair of equal planes; no profile containing M is possible. If j has rank two distinct from M, the only possible profile containing M is its two copies plus an equal pair consisting of j and one of the S indices. If this pair does not exist, M cannot occur; otherwise its plane is fixed, the M pair occurs together with fixed common normal line, and pair merging gives a contradiction. This exhausts the possibilities.

Hence rank four requires at least eight indices. Combining §§1–5 yields m_0≥3(k_0+1)/2 in every component and proves the theorem.

## Status and next obligations

This is an analytic proof, not a finite scan. Independent mathematical review and scoped external priority remain pending. The theorem excludes an entire unbounded-dimensional subclass of the variational problem; it does not exclude gadgets with even one fiber codimension ≥3. The next worthwhile step is to classify rank-three normal profiles with small index-to-rank surplus, rather than repeat the dimension-four or k=1 constructions. No verified-original count increment.
