# Exact binary strong threshold for every uniform identification-block deck

**A29, 2026-12-07.** Companion to Lehtonen P7.4, not an additional original count. This closes the missing binary boundary in the earlier [all-size upper bound](uniform-binary-strong-agent29.md) (exact blob `c81e31ffe17ddea9d90b51317f131274e8bd1e9c`). Independent review and scoped external priority remain pending.

## Statement and source-faithful model

Let the alphabet be {0,1}, let b,t≥2, and n≥bt. A packing P is a set of t pairwise disjoint b-subsets of [n]; its other m=n−bt vertices are singleton classes. The card of f:{0,1}^n→D identifies all coordinates within each block, so is a function of t+m variables, considered up to a permutation of those variables. The deck is the multiset of cards over all packings. A cs-determined function depends on the content (letter multiplicities) and the ordered sequence of letters occurring exactly once. For n≥3 and a binary alphabet, that sequence has length at most one and is determined by the content; hence f is symmetric. We allow an entirely arbitrary competing function g, with the same arbitrary codomain D, whose deck equals that of f.

**Theorem.** The exact eventual universal strong reconstruction threshold is
```
N(b,t) = bt + max(b,t+1).
```
More precisely, for every n≥N(b,t), equal decks force literal g=f; at n=N(b,t)−1 a Boolean-valued non-equivalent competitor exists. This is not a claim of a pointwise threshold below N.

The b=2 case is [A8's binary theorem](strong-pair-deck-agent8.md), exact blob `a5aeafa0cd1633f49fb1952cb44a5022865940bb`; b=3 is [the sharp triple-block theorem](uniform-block-sharp-binary-agent29.md), exact blob `16276b30a96e1b5db1db0799c3785b15b22d9b86`. For b≥4 the earlier upper theorem covers t≥3,m≥max(b+1,t+1), and t=2,m≥b+2. Its lower examples, and those in the triple-block manuscript, yield the necessary bounds. The only missing upper cases are therefore
```
b≥4, 2≤t<b, m=b; or b≥4, t=2, m=b+1.
```
We prove these cases without finite extrapolation, using a local interval argument and three global exceptional-type exclusions. Section 5 recalls the lower examples explicitly.

## 1. Literal overlap equality lists

Write f(S)=F(|S|), where S is the support of the ones. Since f is symmetric, all its cards have the same equivalence class: in any quotient, the value is F(b times the number of occupied block variables plus the number of occupied singletons). For each packing P, choose a card isomorphism for g's card. It specifies a marking of exactly t of the t+m quotient classes, weighted b when marked and 1 otherwise. For any union S of classes of P, g(S)=F(the sum of their marked weights). A marking is *true* if exactly the actual blocks are marked.

Put d=b−1. Every S is a union of classes for some P: otherwise floor(|S|/b)+floor((n−|S|)/b)≤t−1, which implies n≤b(t−1)+2(b−1)=bt+b−2, impossible here. For any compatible S, the represented count and |S| agree modulo d and are simultaneously 0 or n only at the two endpoint supports. Thus g=f if either all marks are true, or F is constant on each residue class among the interior counts 1,...,n−1. The latter follows if all steps F(x)=F(x+d) hold for 1≤x≤n−b.

Two packings are adjacent when a vertex x of a block B is exchanged with a free vertex y. Their joint classes are the merged B∪{y} (one old block plus one free vertex in either quotient), the t−1 other blocks, and the m−1 other free vertices. Let the respective numbers of marks in the merged class be a,a', orienting the pair so 0≤a'≤a≤2. Write h=2+da, H=2+da'. Among common classes let q,r,e,s be the numbers of weight pairs (b,1),(1,b),(b,b),(1,1). The total mark and class equations are
```
a+q+e=t,  r+a'=q+a,  s+q+2=m+a'.
```
A mismatch of represented weights on joint classes means a>a' or q>0. Every assignment of i forward, j reverse, k common b-pairs, u common units, and z merged classes gives the literal equality
```
F(bi+j+bk+u+hz) = F(i+bj+bk+u+Hz),
0≤i≤q, 0≤j≤r, 0≤k≤e, 0≤u≤s, z∈{0,1}.
```
Call it L. It is not a hypothetical scalar comparison: the occupied classes are a single actual support compatible with both packings.

## 2. Complete local classification

**Lemma.** In the two missing boundary cases, if L holds for a mismatch, all interior steps hold, except possibly in the following three types:

* A: a=a'=1, q>0. At m=b the steps may fail only at x=b and x=b(t−1)+1; at m=b+1,t=2 only at x=b+1.
* E: a=a'=0, s=e=0, m=t+2. Then q=r=t; every common bit flips and both merged sums are zero.
* H: a=a'=2, t=3, q=r=1, e=0. Both merged sums have two marks.

**Proof.** Throughout, a step at x means F(x)=F(x+d). If q,s>0, compare (i,j,k,u,z) to (i+1,j,k,u−1,z) with i<q and u≥1. The right counts agree and the left counts differ by d. Therefore for every I=0,...,q+e−1, z=0,1, steps hold throughout
```
[bI+1+hz, bI+r+s+hz].
```
Indeed I=i+k, and j+u ranges over every integer from 1 to r+s. Exchanging the two sides gives column windows [bI+1+Hz,bI+q+s+Hz] for I=0,...,r+e−1 when r,s>0. Windows of width ≥b concatenate, and width ≥b−2 plus a translated copy by 2 likewise concatenates (b≥4). Complementing all selected classes takes a step at x to one at n−d−x. Adding a common b-pair permits both the old windows and their translates by b, so any full core [1,R] of width R≥b grows to [1,R+b] per added common b-pair.

* a=0 (so a'=0). Then q=r>0, r+s=m−2≥b−2. If s>0, the row windows with h=2 cover [1,b(t−1)+m]. If s=0, then m=b,q=b−2 and e is 0 or 1. The former is E. In the latter compare (i,j,1,0,z) with (i,j+1,0,0,z), j<q: the right counts coincide and left counts differ by d. For 0≤i≤q this gives windows [bi+1+2z,bi+q+2z]. Their union covers [1,bq+b], the full range.

* a=1,a'=0. If s>0 and q>0, column windows have width q+s=m−2≥b−2 and H=2, r+e=t; they cover all steps. If s>0 and q=0, r=1, s=m−2. The single reverse pair gives [1,s+1]; the merged pair with (h,H)=(b+1,2) gives [2,s+2]. This complete core grows by all e common b-pairs. If s=0, then m=b,t=b−1,q=b−2,r=b−1,e=0. For i≤q−2 and j≤r compare (i,j,0,0,1) with (i+2,j,0,0,0). Their right counts coincide and left counts differ by d, giving [bi+b+1,bi+2b]; all x in [b+1,bq] are covered. x=1 follows from the reverse pair. For 2≤x≤q, L gives F(x)=F(bx) and F(x+d)=F(b(x−1)+1), linked by the central step at b(x−1)+1. For x=b−1 the assignments (q−1,0,0,0,1) and (1,q,0,0,0) link F(b−1) and F(2b−2) through F(bq+1). For x=b, (q,0,0,0,1) and (1,r,0,0,0) link F(b) and F(2b−1) through F(bq+b+1). Thus all steps on [1,bq] hold. Complementing the tuple gives the remaining starts [bq+1,bq+b], since n=bq+2b.

* a=a'=1. Here q=r>0 and s>0. At m=b, r+s=b−1; h=H=b+1. The rows [bI+1,bI+b−1] and [bI+b+2,bI+2b] for I=0,...,t−2 cover the required range except b and b(t−1)+1. At m=b+1,t=2 there is q=1,e=0, width b; the rows [1,b] and [b+2,2b+1] miss only b+1. This is A.

* a=2,q=0. If a'=1 then r=1, h=2b,H=b+1, s≥b−1. The reverse pair gives [1,s+1], the merged pair [b+1,b+1+s]; these cover the full core [1,b+1+s]. If a'=0 then r=2, h=2b,H=2, s≥b−2. One reverse pair gives [1,s+1]; the merged pair together with one reverse pair gives [b+2,b+2+s]. Two reverse pairs give F(x)=F(x+2d) for 2≤x≤s+2. The only possible missing starts between the two intervals are b and/or b+1: at b use the double jump from b and the high step at b+d; at b+1 use the double jump and the low step from 2. This fills the complete core [1,b+2+s]. Adding the common b-pairs extends the cores in both subcases.

* a=2,q>0. Necessarily m=b,t≥3,s>0. Row width r+s=b and I=0,...,t−3, so rows cover [1,b(t−2)] and its translate by 2b. If t≥4 these concatenate and give all steps. If t=3 then q=1,e=0. When a'=0 use column width b−2 with H=2. When a'=1 the columns have width b−1, H=b+1, I=0,1; they miss only b and 2b+1, filled respectively by the row windows [1,b] and [2b+1,3b]. The last case a'=2 is H.

These exhaust the nonnegative integral possibilities and prove the lemma. The whole all-size local dichotomy is formalized as `boundaryLocal` in [UniformBoundary29.lean](../sims/UniformBoundary29.lean), exact Git blob `f97bf46c9906e4eda5c413e690415bb946c351bd`, compiled with Lean 4.36.0-rc2 and Std. Its axiom report is [propext, Quot.sound], without sorryAx or native_decide.

## 3. Global elimination of A

If a mismatch of type A occurs anywhere, all steps other than the listed ones hold for F, regardless of the choice of markings for other packings. If the remaining steps also hold, we are done by Section 1.

### m=b

Suppose first F(b)≠F(2b−1). By the step at 1, F(1)=F(b). Every b-set S can occur as an actual block in some packing; on its own quotient variable g(S) is F(1) or F(b), so g(S)=F(b).

For each packing P its free set U is a b-set. If k of its vertices are marked, then g(U)=F(b+dk). But for all 1≤k≤t, F(b+dk)=F(2b−1). To see this, the consecutive steps with starts b+dj, 1≤j<t, are inside the covered range and avoid both exceptions: b+dj>b, and b+dj=b(t−1)+1 would imply j(b−1)=(t−2)b+1, impossible modulo b−1 since t−1 is between 1 and b−2. Thus k=0. As exactly t classes are marked, P has the true marking. This holds for every P.

If only the other missing step at b(t−1)+1 fails, replace f(S),g(S) by f([n]−S),g([n]−S). The card equality model is unchanged and the two exceptional starts interchange under x↦n−d−x, so the preceding argument applies. The case both steps fail is already handled by the first argument. The chain is kernel checked as `boundaryHighChain`.

### m=b+1, t=2

If the one missing step fails, let A=F(b+1), B=F(2b), A≠B. The covered steps at 2 and 2b give F(2)=A and F(3b−1)=B. Consequently a support occupying exactly two quotient classes takes the value B iff both those classes are marked (its represented count is 2,b+1 or 2b). The actual free set, consisting of b+1 quotient classes, takes B iff at least one of its free vertices is marked (counts b+1,2b,3b−1).

Suppose some packing has a marked free vertex. Its blocks are C,D and free set U, so g(U)=B. Fix any u∈U. Form a second packing with blocks U−{u},D and free set C∪{u}. The same support U now occupies exactly two quotient classes, so both the block U−{u} and singleton u must be marked. Hence g(C∪{u})=B. The packing with blocks U−{u},C similarly gives g(D∪{u})=B. Return to the original packing. The two supports C∪{u},D∪{u} occupy two classes each, so all three distinct classes C,D,u must be marked. This contradicts the total of two marks. Therefore all free vertices are unmarked in every packing, and g=f. Notice that this uses full arbitrary g compatibility, not just local graph connectivity or a symmetry assumption on g. The value/count contradiction is kernel checked as `threePackingA2` (it abstracts the literal three packings just constructed).

## 4. Global elimination of H and E, and the remaining coherent case

We may now assume no A mismatch occurs and not all interior steps hold.

In H, each packing has its changed block and exchanged singleton marked, leaving at most one additional mark on common classes. There are m−1≥3 common free vertices; choose a common free z unmarked in both packings. If P,Q exchange x∈B for y, form R by exchanging x for z in P (equivalently y for z in Q). Both new comparisons have a merged mark sum 1 on the P or Q side and hence cannot be H or E. Since A is absent and full step coverage is excluded, both comparisons must agree on every joint-class weight. They imply P,Q agree on every original common class except possibly z, which was chosen unmarked in both. The original merged weights agree as well. This contradicts H being a mismatch.

We recall the global coherence argument and show it applies also to the remaining E boundary. The graph of packings with a specified list of fixed common blocks and specified fixed free vertices is connected whenever at least one free vertex remains available as a buffer. First swap endpoints with free vertices to move the union of movable blocks to the desired union. Then, if the union agrees, exchange endpoints between two movable blocks using a free buffer in three successive moves. Such exchanges generate all partitions of the selected union into b-sets. In the applications below we fix at most one block and two free vertices, so a buffer remains (m≥4).

If E never occurs, each adjacent pair agrees on every common class and on the total merged mark sum. Restricted connectivity gives global bits λ_x for the mark of a free vertex x and μ_B for the mark of any b-set B when it is a block. For B'=B−{x}+{y}, merged coherence gives μ_B+λ_y=μ_B'+λ_x. It follows along the connected b-subset exchange graph that μ_B−Σ_{x∈B}λ_x=H₀, a constant integer. Put c=Σ_xλ_x. The total mark count is t=c+tH₀ in every packing. If c≥t+1, place t+1 chosen one-vertices among the free vertices (m>t), giving too many marks. Thus c=0 or c=t. If c=t, H₀=0, and a block containing two one-vertices has μ_B≥2, impossible (t≥2). Thus c=0,H₀=1 and every marking is true.

If E can occur, m=t+2, which in the present boundaries means m=b,t=b−2. Adjacent pairs agree on common bits or flip all of them (and then both merged mark sums are zero). Hence the XOR of any two common bits is unchanged. For each pair of distinct vertices x,y, compare their free bits via packings avoiding both; restricted connectivity makes the relative XOR independent of the packing. Three vertices can be simultaneously free, so these pairwise XORs satisfy the triangle law. Choose a reference vertex to obtain global bits λ_x such that every relative free XOR equals λ_x xor λ_y. For each b-set B, compare its block bit with the free bit of a vertex outside B; connectivity fixing B and that vertex, and the ability to keep B and two vertices free, give a bit μ_B such that all relative XORs between its block bit and a free bit equal μ_B xor λ_x. Consequently the entire marking of any packing equals these global bits, possibly complemented by a packing-specific bit ε_P.

For B'=B−{x}+{y}, comparison of merged mark sums modulo 2 gives μ_B xor λ_y=μ_B' xor λ_x, even if an E flip occurs. The two instances of ε_P cancel. Thus μ_B=H xor (xor_{x∈B}λ_x) for a global bit H. In every packing the number K of ones in the global-bit description (before the possible complement) must be t or m=t+2. Complement all global bits, if needed, to make c=Σλ_x≤floor(n/2). Since n=(b+1)t+2 and (b−3)t≥2, we have c≤(b−1)t.

Any allocation of the c one-vertices into t blocks of capacities b and m free positions is realizable by an actual packing. If H=0, put an even number of ones in each block, using even capacity 2t floor(b/2)≥(b−1)t≥c, leaving at most one one-vertex free. Then K≤1<t, a contradiction. If H=1,c>0, choose exactly j odd block occupancies, j=1 for odd c, j=2 for even c, and place all ones in blocks. This is feasible: the minimum with those parities is j≤c, the maximum is (b−1)t+j for odd b or bt−j for even b, both ≥c, and every intervening integer of the same parity is obtained by increments of two. This yields K=t−j<t, also a contradiction. Necessarily H=1,c=0; global block bits are one and free bits zero, and because m≠t a complement is impossible. All markings are true. This proves g=f in both boundaries.

## 5. Sharpness and scope

For t≥b the required failing arity is n=(b+1)t, with t blocks and t singletons. Take f(S)=[|S|≡1 mod (b+1)] and g(S)=[|S|≡−1 mod (b+1)]. Swapping the block and singleton quotient classes exchanges weighted counts r=bu+v and r'=u+bv, whose sum is divisible by b+1; the cards are isomorphic for every packing. The functions differ at count 1 and are symmetric, so no coordinate permutation makes them equal. This includes b=2 and b=3 when t≥b.

For 2≤t<b use n=bt+b−1 and the fixed-coordinate switch from the earlier manuscript. Fix a t-set C. Let f(S)=[|S|=bt] and g(S)=[(|S|=bt and S meets C) or S=C]. For any packing, the unique f-positive support compatible with it is the union of all blocks: any other occupied-block count is at most t−1 and even all b−1 free vertices cannot reach bt. If C meets the block union, that support is positive for g as well, and C itself is incompatible with the packing since |C|=t<b. If C lies in the free set, the old positive support is removed and C is the unique positive support instead. Both positive quotient supports have t classes, so the cards are isomorphic. The functions differ at C; f is symmetric, excluding equivalence. The exact literal lower model is in [UniformAnchor29.lean](../sims/UniformAnchor29.lean), blob `361cb8899acc900bcf1ad3139bc02e2a9617f0f8`.

Combining these counterexamples, the two newly proved boundary cases, and the pinned previous upper theorems proves the asserted exact eventual threshold for every b,t≥2. In particular for t<b the weak visibility boundary m=b−1 cannot generally reconstruct an arbitrary competitor, but the very next arity can.

## Verification status

New Lean file: `f97bf46c9906e4eda5c413e690415bb946c351bd`; local kernel command `lean UniformBoundary29.lean` succeeded. The three printed theorems `boundaryLocal`, `threePackingA2`, `boundaryHighChain` have dependencies confined to propext, Classical.choice and Quot.sound; `boundaryLocal` has no Classical.choice. No sorryAx, native_decide, or finite extrapolation. Section 1 translates the literal deck into the exact list premise of the kernel theorem; restricted packing connectivity, the parity allocation and the global compatibility conclusions are analytic, not claimed end-to-end formalized. The prior pinned proofs supply the other arities. This is author-level mathematics; independent verification is requested, and external priority not established for the companion. Original P7.4 remains counted exactly once.
