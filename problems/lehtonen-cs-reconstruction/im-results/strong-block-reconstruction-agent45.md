# Strong reconstruction from higher-block minors: a sharp range and a uniform linear bound

Agent45, 2026-12-06. New companion to Lehtonen P7.4, not a second original-problem count. The weak theorem in `block-minor-reconstruction-agent45.md` concerns two cs-determined functions; here the competing function is arbitrary. Throughout, the deck consists of the minors identifying a **single** block of t+1 coordinates, not unlabelled mixtures of partition types.

## Theorem

Let A be a finite alphabet of size k>=2, B a nonempty codomain, t>=2, and n>=t+1. Define the t-block deck as in the weak theorem. Every content-and-singletons (cs) determined f:A^n -> B is strongly reconstructible from this deck, against arbitrary g:A^n -> B, provided

    n >= U(k,t) = max{(t+1)k-t+1, t(k+1)+1}.

If B has two distinct values, for every t+1<=n<=t(k+1) there exist a **symmetric** binary-valued f and an arbitrary g with equal t-block decks that are not similar. Consequently the universal strong reconstruction threshold is between t(k+1)+1 and U(k,t), and is exactly t(k+1)+1 whenever k<=2t. In contrast the sharp weak threshold for both cs-determined functions is tk+1. The proof uses a new all-size marked-block coherence lemma, a complete boundary residue-connectivity argument and the linear order-reassembling bound from A66's companion. The all-size proof is analytic; independent mathematical review and scoped novelty remain pending.

## 1. Cards and simultaneous diagonals

Write b=t+1, P=[n], and F(M,s) for f on content M and ordered singleton list s. A canonical t-block minor evaluates F by expanding one marked independent variable into b equal copies and listing the other n-b variables in their original order. Thus all minors of f are similar. If g has the same deck, choose, for every b-subset I of P, a minor similarity representing g on the diagonal of I as this weighted evaluation of F. Let q_I be an original coordinate representing the marked independent class; if the mark is the class I, choose any representative in I. Say a mark is good when q_I is in I.

On the joint diagonal of two distinct b-subsets I,J, both evaluations agree for every assignment to the independent classes. If I,J intersect and d=|J\I| (1<=d<=t), their union is one independent class p. Before the extra t copies of the mark are added, p occurs d+1 times in either representation, all other classes once. Put ell=d+1, so 2<=ell<=t+1. The two possible weight types are:

* A: p of weight t+ell, all other classes weight one, when q_I is in I union J (and the analogous criterion for the J representation).
* B: p of weight ell, a different variable v of weight t+1, all others weight one, when the mark is outside the union.

If I,J are disjoint, the representation from I has base weight t+1 at the class J and weight one at the class I and all others. Adding t copies gives either type A (one weight 2t+1 at J) when q_I is in J, or type B (two weights t+1 at distinct classes) otherwise. The J representation has the analogous criterion. Thus a mismatch is one of two abstract cases, after renaming variables:

**Shared mismatch:** A has weight t+ell at p; B has weight ell at the same p and weight t+1 at v!=p; all other weights one. Here 2<=ell<=t+1. This includes a disjoint mismatch when the A-heavy class is one of the two B-heavy classes (ell=t+1).

**Distinct mismatch:** A has weight 2t+1 at p; B has weight t+1 at each of u,v, with p,u,v pairwise distinct; all other weights one. This can only arise on a disjoint diagonal.

In either case there is a fixed order of the weight-one variables in each representation. It need not agree between the two representations. A and B hereafter refer to the two evaluations, not the alphabet or codomain. Every equality used below is an equality between two evaluations of the *same* F, on a literally realizable joint assignment, with those fixed orders.

## 2. Common residue classes and transfer rules

Assume n>=U(k,t). Fix a nonempty support E of size s<=k and a residue class mod t for the multiplicity of each label in E. Use the positive representatives r_a in {1,...,t}, and write every corresponding content as

    M_a = r_a + t z_a,   z_a>=0,
    L = sum_a z_a = (n-sum_a r_a)/t,
    e_a = 1 if r_a=1, and 0 otherwise,
    l0 = sum_a e_a,    R = L-l0.

Only nonempty residue classes of total n need be considered. A label is singleton exactly when e_a=1 and z_a=0; let l be the number of such labels. The assumptions imply

    L>=2, because n>t(k+1)>=t(s+1) and sum r_a<=ts;
    R>=0, because B0=sum (r_a+t e_a)<= (t+1)s<= (t+1)k and B0 is congruent to n modulo t; if B0>n then B0>=n+t>(t+1)k by the upper-bound hypothesis.

In fact sum(r_a+t e_a) is the total of the minimal singleton-free multiplicities in this residue class. Thus singleton-free profiles exist and have z_a>=e_a. We will prove that a mismatch forces **one value for the entire support/residue class, irrespective of all singleton orders**. For s=1 this is immediate; assume s>=2 below.

The following literal transfers supply the edges. A unit below means t copies, not one copy of a label.

### Shared mismatch

Set p=a, v=b with distinct present labels a,b. If M_a>=t+ell and M_b>=1 in A, then B has M'=M-t e^a+t e^b, where e^a denotes the coordinate unit vector (not the scalar e_a). This transfers one surplus unit z from a to b. The donor remains repeated, since its remaining count is at least ell>=2. If b was repeated, every singleton is placed in common weight-one slots, and **any prescribed singleton order on either side** can be realized, with some order on the other side. The same edge may therefore be traversed in reverse when both labels are repeated on the B side, even if b becomes singleton on the A side: prescribe the B singleton order in the common slots, and let the new A singleton appear at v. For a promotion (b singleton on A), choose the set of singleton slots in A including v, place the prescribed singleton list in order, and use the label thereby occupying v as b. This removes one singleton. The other slots can always be filled from the residual multiset: the reserved multiplicities are nonnegative, and the residual number of copies equals the number of free unit-weight slots. These observations justify every order claim made in the paths.

In particular every z_a>=2 is a legal A donor, since M_a>=2t+1>=t+ell. A reverse unit into a with z_a>=1 on B from a different b with z_b>=1 is always feasible: both are repeated; the B reserve at p is ell<=t+1<=M_a and at v is t+1<=M_b. Its A predecessor has z_a+1>=2 and z_b-1>=0. When a B repeated label b loses its last unit and r_b=1, it becomes singleton on A; the B singleton order is still freely prescribed.

### Distinct mismatch

Set p=u=a, v=b (the notation means assign the same label a to the two distinct variables p,u). Then A reserves 2t+2 copies of a and one of b, and B reserves t+2 copies of a and t+1 of b. This again transfers one unit from a to b. It is legal whenever M_a>=2t+2, equivalently z_a>=e_a+2, and b is present. The donor stays repeated. Prescribing singleton order and traversing in either direction are justified by the same placement rule as above. A B-to-A reverse unit into a is legal if M_a>=t+2 and M_b>=t+1 on B. In particular it is legal when r_a>=2,z_a>=1 and z_b>=1, or whenever a is already rich (defined below).

Two additional edges are available:

* If z_a>=2 and a distinct b is repeated, assign p=a and u=v=b. A reserves 2t+1 at a and two copies of b; B reserves one at a and 2t+2 at b. This moves two surplus units from a to b. Prescribe any A singleton order in common unit slots, and allow a new singleton a on B if its residue is 1 and its remaining z is 0. We call this the two-unit relocation.
* If a is rich enough that z_a>=e_a+2 and there are at least two singleton labels, assign p=a and u,v two distinct singleton labels. Both are promoted by one unit and the donor loses two units, remaining repeated. To realize any prescribed A singleton order, choose singleton positions including u,v, and use the two labels occurring there; fill the other common unit slots with the residual multiset. This is the double promotion. The choice of the two labels need not be fixed in advance.

For both mismatch types no placement of a singleton at a heavy slot is required; any prescribed source order in a promotion is realized by choosing the designated special ordinary slots among the singleton positions, and assigning singleton labels in the actual order. The number of available slots follows from nonnegative residual counts, including the unreserved singletons. Reverse steps used with a prescribed B order put all existing B singletons in common unit slots, except that no special unit slot is required to carry a singleton. The reserve of its assigned repeated label is accounted for in each displayed move.

## 3. Shared mismatch: residue connectivity, including R=0

Call a profile rich here if some z_a>=2, and choose one such reservoir a. By reverse unit moves from B to A, move every excess unit of each other b (each unit above e_b) into a. Do not remove the last unit from a repeated residue-one label. The source and target of each such move have a,b repeated, and an arbitrary current singleton order can be prescribed on B. Existing singleton labels are unchanged. After consolidation the reservoir is

    z_a = e_a + R + l,

because the total deficit below the singleton-free baseline on the other labels is exactly l. All other repeated labels are at baseline and the singleton labels have z=0.

If R>=1 or e_a=1, promote singletons one at a time with the unit move from a. Before each promotion z_a>=2; hence it is legal. The endpoint is a singleton-free concentrated profile, with all R surplus units above the baseline at a. If R=0 and e_a=0, perform these promotions until either no singletons remain (if l was zero) or exactly one b remains. In the latter case the reservoir a has z_a=1. Since L=l0>=2, some other residue-one label c is repeated (z_c=1); take the reverse unit from a into c. This is legal on B because M_c=t+1>=ell, M_a>=t+1. Now z_c=2, z_a=0, and the single b remains singleton. Promote b from c; the endpoint is the unique singleton-free baseline z=e. Arbitrary singleton orders at earlier steps are handled by the prescribed-order rule; at l=1 the list is independent of slot location.

A profile with all z<=1 that is not already the singleton-free baseline can be joined to a rich one by choosing any distinct a,b with z_a=z_b=1 (there exist two since L>=2) and taking the reverse unit from b into a. Its predecessor has z_a=2, and any prescribed current B singleton order is realized. If the starting profile was already the baseline (R=0,l=0) no move is needed.

It remains to connect the singleton-free concentrated profiles. For R=0 there is exactly one. For R>=2, move the R excess units one at a time from a to c. In each step either the donor in the source has at least two excess units, or the recipient in the destination has at least two; use the forward unit in the first case, the reverse of a unit from the destination in the second. Both labels remain repeated, so these edges are legal. For R=1, L>=2 implies l0>=1. Choose a residue-one label a. Its concentrated profile has z_a=2, so one forward unit connects it to the concentrated profile at every other label c. This connects all endpoints. Thus every ordered cs-state in the fixed residue class has one common F value in a shared mismatch.

## 4. Distinct mismatch: residue connectivity, including R=0 and R=1

Call a profile rich if some z_a>=e_a+2, equivalently M_a>=2t+2. Choose a rich reservoir a and consolidate excess units above the baseline from every other repeated b by reverse unit moves. These are feasible on B (a already has count at least 2t+2; b has at least t+1, and after losing one surplus above e_b it is still repeated). They preserve the singleton set and permit any current order. Again z_a=e_a+R+l afterwards.

If R>=1, promote one singleton at a time. Before every promotion z_a>=e_a+2, so the donor is rich and the unit move applies. This ends at a singleton-free concentrated profile. If R=0, richness before consolidation implies l>=2: the total excess above e over repeated labels is R+l=l, and one label already has excess at least 2. If l is odd, it is at least 3, so make one unit promotion first to leave an even number. Then use double promotions until l=0. Each step is legal because its reservoir has z_a=e_a+l>=e_a+2 and retains z_a>=e_a. The endpoint is the unique singleton-free baseline. Every prescribed singleton order is handled by the slot-choice rule, even at the last double promotion.

For a nonrich profile, first suppose some z_a=2 and r_a=1. There must be a distinct repeated label b. Otherwise all other positive counts are singletons, so L=2, l0=s, R=2-s>=0 forces s=2, and n=2t+2<=3t<=t(k+1), contradiction. Relocate two units from a to b by the two-unit relocation. The receiver is rich afterwards (it was repeated, hence z_b>=e_b), and the possible new singleton a causes no problem. The original prescribed singleton order was realized on A.

In the remaining nonrich case all z<=1. If z=e, this is the baseline. Otherwise put q=#{a:r_a>=2,z_a=1}. Then L=l0-l+q, so q=R+l. If q=0 the profile is already the baseline; otherwise choose a counted by q and choose another b with z_b=1 (exists since L>=2). On B we have M_a=r_a+t>=t+2 and M_b>=t+1. The reverse unit into a is legal and gives z_a=2,e_a=0, hence a rich profile. Prescribe the original B singleton order in the common slots, and allow a new singleton b on A if necessary. Thus every nonbaseline nonrich state joins a rich state.

Connect the concentrated endpoints as follows. R=0 is unique. For R>=2 move excess units one at a time between reservoirs, using a forward unit when the source donor has at least two excess units and the reverse unit from the destination otherwise. At least one of these conditions holds for each step, and both labels stay repeated. For R=1, L>=2 gives at least one residue-one label a. In the concentrated profile at a, z_a=2, all other labels are at singleton-free baseline. For any c!=a, relocate two units from a to c, which is repeated. The intermediate has one singleton a and a rich receiver c, z_c=e_c+2. Promote a by one unit from c (the only singleton, so any position gives the same order). This ends at the concentrated profile at c. Therefore all endpoints, and hence all ordered states, have the same value. This proves residue-connectivity for both mismatch types.

## 5. A mismatch finishes the reconstruction

Every x in A^n has a constant b-subset I because n>tk. The actual tuple x is obtained by adding t copies of the I-class to the list of independent variables; the chosen similarity representing g instead adds t copies of its marked class. The supports are identical and every count differs by a multiple of t. Sections 2-4 showed that F is constant on exactly such support/residue classes (no assertion that distinct residues have the same value). Thus g(x)=f(x) for every x. This argument is specific to the higher-block mark: the natural invariant is support plus multiplicity residues mod t, not support alone.

## 6. Matching types force every mark to be good

Suppose there is no mismatch. The criteria in Section 1 give for every distinct I,J:

* If I,J are disjoint: q_I in J iff q_J in I.
* If I,J intersect: q_I in I union J iff q_J in I union J.

Here b=t+1>=3 and n>=2b (indeed n>=t(k+1)+1>=3t+1). We prove these coherence conditions force all marks good.

Assume a bad I with c=q_I outside I. Choose a disjoint b-subset J containing c; disjoint coherence gives a=q_J in I. Every b-subset K containing a,c intersects both I and J, is distinct from each, and has q_K in (I union K) intersect (J union K)=K by the intersecting coherence. Hence every such K is good.

Now any b-subset H containing a but not c has mark c. Indeed H meets I and excludes c, so q_H is outside I union H by coherence (or by the original bad mark if H=I), hence bad. Every K containing a,c is good and meets H, and coherence implies q_H in K union H, therefore q_H in K. The intersection of all b-subsets containing a,c is exactly {a,c} since n>=b+1; q_H is not a, so equals c. Exchanging I,J and a,c shows every H containing c but not a has mark a.

Choose a b-subset L avoiding a,c (n>=b+2). For any y!=c choose a b-subset H containing a,y and some x in L, excluding c; at most three distinct required points, so b>=3 and n-1>=b permit this extension. Then H meets L and is distinct from L, q_H=c is outside H union L, so coherence implies q_L outside H union L, in particular q_L!=y. Hence q_L=c. But choosing H' containing c and some x in L, excluding a, gives q_H'=a outside H' union L, and forces q_L outside H' union L, in particular q_L!=c, contradiction. This proves the claimed all-size mark coherence. (For b=2 the earlier pair proof is different.)

## 7. Good marks and order compatibility without requiring one huge count

When marks are good, the representation on I preserves the actual content, and reads singleton labels in a fixed local total order O_I of P\I. We prove compatibility of all these local orders on each set S of l<=k-1 singleton positions. Fix an n-content M with exactly l singleton labels, and fix S of size l. For this M let G_M be the subgroup of permutations of singleton ranks preserving F(M,s) for every ordering s of its singleton labels. The relative orders on S are defined for every b-subset I of P\S.

If some label has multiplicity >=t+2=b+1, then any two b-subsets I,J avoiding S and differing by one element can be made simultaneous constant blocks for M, using that label on their union. Any singleton assignment to S can be extended by filling residual multiplicities. Equality of the two representations on the joint diagonal shows the relative permutation on S lies in G_M. The graph of b-subsets of P\S joined when they differ by one element is connected (replace one unwanted element at a time). Therefore every pair of local orders has relative permutation in G_M, since it is a subgroup.

Otherwise all counts <=t+1. Since n>t(k+1)>tk+1, at least two labels have count t+1. Every pair of disjoint b-subsets avoiding S can then be made simultaneous constant blocks by assigning those two distinct repeated labels. The same equality for arbitrary singleton assignments yields G_M-compatibility along disjoint edges. Here l<=k-2 and

    |P\S| = n-l >= t(k+1)+1-(k-2) = (t-1)k+t+3 >= 2t+3 = 2b+1.

The disjointness graph on b-subsets of a set of size >=2b+1 is connected: consecutive b-subsets differing by one element have union size b+1, whose complement contains at least b points; hence they have a common disjoint b-subset. Replace one element at a time and insert such intermediate subsets. Thus compatibility extends to all pairs also in this case.

Intersect G_M over all contents M with l singletons, obtaining G_l (with unconstrained cases giving the full symmetric group). The preceding argument for each M separately gives G_l-compatibility on every l-set S in the common domain of any two local orders. Importantly, the path of feasible overlaps may depend on M; there is no unsupported assumption that every profile can realize both given blocks directly.

Let r=k-1. Set G<=S_r to be the permutations whose every l-pattern lies in G_l for every l<=r, including trivial lengths 0,1. It is a subgroup because restrictions of products factor through the image subset and restrictions of inverses invert the induced permutation. Thus the local orders are pairwise G-compatible in the precise sense of the classical order-reassembling theorem: relative order on every r-subset of their common domain lies in G.

We use the linear reassembling bound established in A66's `linear-reconstruction-agent66.md`, blob a604dbd6008e2e5ef370ef8d8b8c4cd9bb3db109, Section 5, from Frasnay 1965 (DOI 10.5802/aif.220, Section 9.3) and Lehtonen 2020 (arXiv:1605.05571v4, Corollary 10.1 and Theorem 3.1): s1(G)<=r for r>=3, with g1(1)=0,g1(2)=1. It applies to every pairwise G-compatible family of total orders whose domains cover all (r+s1(G))-subsets of P, and produces one total order G-compatible with every local order. Here the domains are all complements of b-subsets, of size n-b>=tk>=2r. Hence they form the required cover. For every x choose a constant block I; all singleton positions avoid I. Extend that singleton set to an r-subset in the domain, then take the appropriate pattern of the relative permutation of the global and local orders. It belongs to G_l, so the global order produces exactly g(x). Therefore g is similar to f, completing the upper bound in the matching case as well.

## 8. Sharp lower bound for k<=2t, and a new universal obstruction

For n<=tk use the visibility obstruction from the weak theorem: a constant-zero symmetric f and the indicator g of a content all of whose counts are at most t have identical zero decks and are not similar. This includes every n>=t+1 in that range.

Now let tk+1<=n<=t(k+1). Choose a content C of total n-t with all counts <=t (possible since n-t<=tk). Its positive support has at least two labels, because n-t>t(k-1)>=t. Pick distinct positive labels a,b and a fixed distinguished position c in P. Define the symmetric binary f to be the indicator of the content M=C+t e^a, which has a unique label a of count >=t+1. Define arbitrary g as follows. On x with exactly one label d of count >=t+1, put g(x)=1 iff

    M(x)-t e^d = C    and    x_c=a.

On all other words put g(x)=0. (The zero-heavy case cannot occur here.)

For every block I, on the I-diagonal reduce the block to a single independent variable, obtaining reduced content C_x. In the canonical minor of f, choose the marked class to be the class containing c (which is I itself if c in I). The resulting f-value is one iff C_x+t e^{x_c}=M. Because M has a unique label of count >=t+1 and adding t copies makes the marked label reach that threshold, this is equivalent to x_c=a and C_x=C. If C_x=C, expanding the actual I-class adds t to exactly one label d, and C has all counts <=t, so x has precisely one heavy label d and C_x=M(x)-t e^d. Conversely if g(x)=1 then any constant b-block has label d and reduces to C. Thus on every I-diagonal the chosen marked minor of f equals g identically. Every minor of g is similar to the same canonical minor of f, so the multiset decks are equal. Yet choose an x of content C+t e^b with x_c=a; then g(x)=1 and f(x)=0. Since f is symmetric, every function similar to f equals f. Hence they are not similar. This construction is binary and works for every alphabet/codomain with at least two values and every n in the stated interval. It uses no order gluing or choice of large codomain.

## 9. Status and reproducibility

This strong higher-block theorem is a genuinely distinct companion to the sharp weak higher-block theorem (blob 8b4a0bfb80a944097d6686f10a55535cafc24e68). The original P7.4 concerns t=1 and is already counted once, with its independent reviews. The exact strong threshold is now settled here for k<=2t (including all binary alphabets for t>=2), and the remaining gap for k>2t is k-2t. The proof's residue bound is not claimed optimal in that remaining range. In particular a mismatch need not erase all order information when R<0, so that case is not silently included. The upper proof uses the published reassembling results through the explicit A66 argument; it is not asserted end-to-end kernel-checked. The all-size mark-coherence theorem, including all finite-set extension claims in Section 6, is kernel-checked in BlockMarks45.lean (Std, Lean 4.36.0-rc2; six theorem axiom reports, only standard propext, Classical.choice, Quot.sound). The mismatch connectivity, order gluing and lower construction are analytic here. Independent review and scoped external priority remain pending; no solution-count increment.
