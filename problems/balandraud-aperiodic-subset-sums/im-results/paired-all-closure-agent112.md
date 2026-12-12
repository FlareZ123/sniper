# Every paired minimum counterexample excluded (A112, 2026-12-12)

**Author-level theorem, all cardinalities and all finite abelian ambient groups:** conditional on the repository's universal saturation, corrected one-pair lifted-period theorem, binary-rank-three reduction and A14 all-order-four-origin-pair exclusion, no lexicographic minimum counterexample to BGGH Conjecture 1.6 in a subgroup/quotient-closed class has an occurring nonzero involution difference. This completes the paired branch, not the original conjecture. The result strengthens [large paired closure](paired-triangle-closure-agent112.md), eliminating the remaining m<512 range. No recent sharp ZSF preprint used. Independent mathematical reviews and external priority HOLD.

## 1. Inputs and reduction

Use the notation and exact inputs of the [large paired manuscript](paired-triangle-closure-agent112.md), blob bd5b29a4272523d0478ad812706805ea09d7edd5. In particular S has size m, generates G of order M, F(n)=1+floor((n+1)^2/4), |Sigma(S)|<F(m), delta=M-|Sigma(S)|>0, and every proper quotient support is full. Fix an occurring t in G[2] minus zero. The [A14 all-order-four-origin-pair theorem](paired-special-general-agent14.md) excludes the only possible exceptional order-four lift in A87's cost-two theorem. Thus every t-pair reserve, and any proper set of full binary fibre positions containing its reserve translate, has aperiodic projected support modulo <t>. For M>=100, [A94 rank-three](binary-rank-three-agent94.md) gives R=|G[2]|<=8 and at most two terms per G[2]-coset, with all collisions in the single direction t. We use A14's [split theorem](paired-split-closure-agent14.md) for M=2 mod4, and the large paired manuscript for m>=512. It remains to treat M>=100, 4|M, 14<=m<512, and M<100, 4|M.

As proved in A14/A112, after reserving any t-pair, the two distinct projected layers have lengths d-1 and m-d-1, where d=(m-v_t)/2 and v_t counts unpaired terms. The exact inequality v_t^2+4delta<=2m-3 follows. In particular m>=4, d>=2, and no term projects to a nonzero involution in Q=G/<t>: reserve a pair avoiding that term and use aperiodicity of the residual projection. All conclusions apply after a singleton sign flip preserving distinctness, as such a flip destroys at most one pair. Balance each weight-two projected antipodal orbit to one term on each sign side. Let r,j,s,b0 be the numbers of sign orbits of weights 4,3,2,1. Then
```
m=4r+3j+2s+b0, v_max=j+2s+b0,
v_max^2+4delta<=2m-3.
```
For m>=14, 3v_max<m, so r>0 and u=r+j>0; 4u<=m+v_max. The five Lean declarations in [PairedFinite112.lean](../sims/PairedFinite112.lean) check this and the residual arithmetic below.

## 2. Finite lifted-period framework, 14<=m<512 and M>=100

Define D=max(1,M-F(m)+1), and v as the largest nonnegative integer of parity m with v^2<=2m-3-4D. Necessarily
```
max(100,F(m-1)+1) <= M <= F(m)-1+floor((2m-3)/4),
4|M, R in {2,4,8}, R|M,
m<=2(M/R-1), M(R-1)<R F(m).
```
The last two follow from the collision cap and missing-point separation. Suppose extracted actual terms (cost at most b) supply a full affine J-coset with J of order four containing t. Lift the exact stabilizer of the projected remaining support to P>=J, order h, q=M/h>=2; put a=|S intersect P|. In G/P the remaining nonzero terms number c, have multiplicity at most L, and their support z is aperiodic. We have c>=max(0,m-a-b), z>=c+1. Define the balanced-layer function
```
Q(c,L)=1+(L-r0)(F(l)-1)+r0(F(l+1)-1), c=L*l+r0, 0<=r0<L.
```
Then z>=Q(c,L) by splitting into L distinct nonzero layers, applying minimum-cardinality induction and aperiodic Kneser, and minimizing via discrete convexity of F (first differences floor((n+2)/2)). This holds even when some layers are empty. All z corresponding P-cosets are full in Sigma(S).

The group P[2] has at least p2=max(2,R/(q & -q)) elements, where integer division is used and q & -q is the largest power of two dividing q. Indeed T/P[2] embeds in G/P for T=G[2]. Thus p2 is a power of two dividing h. Every P-coset contains >=B=max(F(a),h-h/p2) points of Sigma(S); here use A11 quotient saturation and origin support for F(a), and missing-point separation modulo P[2] for the other credit. Every P-coset has at most 2h/p2 actual S terms and the origin has at most 2(h/p2-1). The actual rank can be larger than p2, which only strengthens these inequalities.

A surviving scalar row must satisfy
```
z<q, (q-z)(h-B)>=D, h*z+(q-z)*B<F(m),
F(a)<h, q*F(a)<F(m).
```
All z lower bounds used below are integers. They may replace actual z since all exclusion tests are monotone in z, and B<h by the origin cap.

**Phase 1: exclude cyclic-four cross-t differences.** Every cyclic J containing t has no full bin: use the same virtual cost-two extraction as A14 Section 3 (the restricted 1-,2-,3-term sums of a full C4-bin each fill a fibre). Thus occupancy of every J-coset is <=3. Its origin is empty because no projected nonzero involution term in Q. If two terms in a J-coset differ outside <t>, a disjoint t-pair can be reserved (there are >4 pairs when m>=14). Choosing one from each pair fills an affine J-coset. Apply the framework with b=4, L=min(3h/4,2h/p2), a<=3h/4-3. [Exact finite sieve](../sims/PairedFiniteSieve112.cpp) finds zero surviving rows across all profiles in the specified range. Therefore every cyclic J-bin contains at most one t-coset of actual terms, hence at most two terms. For elementary J the same conclusion follows from A94 E={0,t} directly.

## 3. New two-layer payment for injective doubling

For any order-four J containing t, all J-cosets of S have at most one occupied t-coset by Phase 1 and A94. Let T be the u=r+j oriented directions of weights 3 and 4 in Q and U=Sigma(T). Reserve a t-pair in one weight-four orbit. Choose one actual representative of each T direction from a doubled t-bin (for the reserve orbit choose from its other doubled bin). This is always possible for w=3 or4. Signs of the actual representatives need not agree with the chosen orientations; changing signs translates their projected subset-sum support, preserving all differences. If U contains two distinct sums whose difference is a nonzero involution d in Q, their actual representatives with the reserve supply a full affine J-coset, where J is the preimage of <d>. The cost is u+2<=floor((m+v)/4)+2. Lift its residual period as above. Now L=min(h/2,2h/p2), a<=h/2-2 (empty origin J-bin).

Here is the improvement that closes every remaining finite profile. Put x=m-a. Because P contains t, each projected sign orbit of S is entirely inside or outside P. Write r',j',s',b' for the outside counts of the four weights and e=1 if the reserved pair is outside P, else e=0. Thus e<=r'. The actual remaining nonzero term count is
```
c_act=3r'+2j'+2s'+b'-2e, x=4r'+3j'+2s'+b'.
```
Consequently c_act>=1 (S generates G, x>0), 4(c_act+2)>=3x-v, 3(c_act+2)>=2x. The latter two follow from j'<=v and the nonnegative weight counts. In addition, the number c1_act of occupied residual t-cosets outside P is at least 2r'+2j'+s'+b'-e: a w4 orbit leaves two t-cosets (one single, one paired), w3 leaves two singles because we deliberately took its representative from a doubled bin; a reserved w4 orbit leaves one singleton; w2 leaves at least one coset and w1 one. Hence 2(c1_act+1)>=x. Partition the residual nonzero terms into one per occupied t-coset and one additional per paired coset, giving counts c1_act and c2_act with c1_act>=c2_act>=0 and sum c_act. Each group projects modulo P with multiplicity at most h/4, since every P-coset consists of h/4 J-cosets and each J-coset meets at most one t-coset of S. Aperiodicity and Kneser give
```
z>=Q(c1_act,h/4)+Q(c2_act,h/4)-1.
```
For the scalar test let
```
c=max(0,m-a-b,1,ceil((3x-v)/4)-2,ceil(2x/3)-2),
c1=max(ceil(c/2),ceil(x/2)-1), c2=max(0,c-c1).
```
Since Q(.,p) is increasing and discretely convex (one-step first differences F(floor(c/p)+1)-F(floor(c/p))), Q(c1_act,p)+Q(c2_act,p)>=Q(c1,p)+Q(c2,p): first reduce the total to max(c,ceil(x/2)-1), without violating c1_act>=c2_act or the lower bound on c1_act, then balance as far as the lower bound permits. Equivalently minimize at each fixed total by choosing the smallest first count at least both half the total and the lower bound, then use monotonicity in total. Thus we may use the stronger z lower bound
```
z >= max(c+1,Q(c,L),Q(c1,h/4)+Q(c2,h/4)-1).
```
This uses the actual representative selection, not an assumed distribution of residual occupancies. All scalar conditions in Section 2 remain necessary. The exact sieve checks 80,971 admissible (m,M,R) profiles in both phases, all proper divisors h divisible by four, all feasible origin counts, and has **zero survivors in each phase**. In the origin loop it is safe to start at max(0,m-b-q+2) since c+1<=z<q. The upper endpoint is min(m,Lj-origin_cap,2(h/p2-1),floor(sqrt(4 min(h-1,floor((F(m)-1)/q))-1))-1), where Lj=3h/4 or h/2 and origin_cap=3 or2. The exact square-root loop corrects the floating initial estimate by integer inequalities; all products fit signed 64-bit for the bounded domain.

It follows that doubling is injective on U also for every M>=100, 14<=m<512. All further arguments of [large paired closure](paired-triangle-closure-agent112.md) Sections 2–4 apply without any further lower bound on m: two repeated copies are aperiodic, three zero-summing U-summands must form a diagonal triple of order dividing three, local parity word balls prove the full triangular bound, and the merged-layer restricted-double argument pays F(m). Therefore there is no paired minimum counterexample of order M>=100.

## 4. Every small order, M<100

For 4|M, the exact [A14 scalar table](../sims/paired_special_general14.py) applies to any t-pair reserve and its reserve-completed periods; its only survivors are (h,a)=(2,0),(4,2). The second requires both opposite order-four origin terms and is excluded by A14's special-pair theorem. Therefore the order-two reserve theorem, defect inequality, sign-balance argument, and no projected involution conclusion of Section 1 apply unchanged. No global T-bin cap is required here. For M=2 mod4 use A14's complete split theorem.

For 4|M<100 enumerate every m with F(m-1)<M, F(m)>M/2+1; m<=19. For each possible finite abelian quotient Q of order M/2, enumerate all orbit-count profiles r,j,s,b0 with total m, number of directions at most (|Q|-|Q[2]|)/2, v_max^2+4D<=2m-3, d=(m-v_max)/2>=2. The reserve projected support bound z=F(d-1)+F(m-d-1)-1 gives the necessary conditions z<|Q|, |Q|+z<F(m), |Q|-z>=D. There are 203 remaining quotient-type/weight profiles, including all abelian quotient types (no rank filter). All have a positive weight-four count, though that is not needed for the search.

For a chosen assignment of distinct antipodal direction representatives a in Q to weights w in {1,2,3,4}, normalize each block by negating indexed terms with the opposite projected sign. This only translates the total actual subset-sum support; duplicate indexed terms are allowed. Its projected support is the sum of the blocks {0,a,...,wa}. For each weight w>=3, every interior count k with 1<=k<w admits both binary labels (there are two different actual lifts among the indexed terms, and choose one and k-1 others). This works for nonsplit extensions too. Thus maintain exact projected support A and a guaranteed full-fibre set Y using
```
A' = union_{k=0..w}(A+k*a),
Y' = union_{k=0..w}(Y+k*a) union union_{k=1..w-1}(A+k*a)  if w>=3,
Y' = union_{k=0..w}(Y+k*a)                                 if w<=2.
```
Start A={0}, Y=empty. This enumerates weighted quotient supports instead of enormous actual-set enumerations, and is valid irrespective of the extension or labels. At any stage |Y|>=min(|Q|,F(m)-|Q|) rules out a minimum counterexample by monotonicity of Y and quotient saturation (or all fibres full). At a terminal assignment A!=Q rules it out directly by saturation.

[Exact small-order census](../sims/PairedSmallCensus112.cpp) generates all abelian quotient types from integer partitions of each prime exponent, one representative of each nonzero noninvolutory antipodal pair, and every selection of distinct directions with specified weights. It processes weights in descending order and chooses increasing direction indices within equal weights only, removing exactly permutation duplicates. Addition uses mixed radix coordinate addition and precomputed exact bitset translations (Q order<=48). The census visits 5,781,027 nodes including prunes and 1,184,987 unpruned terminal assignments, all with A!=Q; **zero survivors**. This proves the small paired branch.

## Evidence and scope

Reproduce the two C++17 programs with g++ -O3 -std=c++17 and run with default arguments; observed summary lines "profiles 80971 residual 0 0" and "TOTAL profiles=203 nodes=5781027 leaves=1184987 fail=0". Exact source blobs are d5bec8b852c954725611cbe4e79144318313f579 and 2e9016300b605b5c7b121782f494175b5b9b1979. The checked [PairedFinite112.lean](../sims/PairedFinite112.lean), blob adf2c898f37acb4d92c1a3816fd800c71eb0589b, passes five strict Lean 4.36.0-rc2 declarations with --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound). Together with the nine strict declarations in PairedTriangle112.lean, these check the decisive arithmetic, not the entire analytic group proof or C++ enumeration in Lean.

**Remaining unrestricted BGGH frontier:** collision-free minimum counterexamples in even-order groups (and independent review of the collective inputs, including odd-order closure). No original-solution count change. This theorem closes every paired minimum counterexample, not every individual set containing a collision in every class without the stated minimality hypotheses.
