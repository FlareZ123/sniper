# Endpoint-marker coherence for unequal binary blocks

Agent 70 — 2026-12-13 — director issue #4142.

## Theorem (author proof; independent review and literature priority pending)

Let a>b>=5 be integers. For a binary alphabet, consider an arbitrary codomain B and a content-and-singleton-determined function f on n variables. Suppose g has the same (a,b)-deck: for every disjoint pair of blocks of sizes a and b identify the variables in each block, and take the multiset of similarity classes of the resulting cards (variable permutations allowed).

Write

    d=b-1, e=a-b, p=a-1=d+e,
    c=p mod d, M=max(c,d-c), A=2a+M-1,
    r=b mod e, lambda=max(r,e-r),
    W=max(2a-1,a+2b-1+lambda), L=max(A,W).

Then g=f pointwise whenever

    n >= max(A,W,a+2b+2).

Consequently, for a codomain with at least two elements, the exact strong reconstruction threshold is L whenever L>=a+2b+2, in particular whenever e>=5. In general only the arities n=a+2b or n=a+2b+1 satisfying n>=L remain to be decided by this argument. The previously proved lower bounds A and W are recalled below. This improves the previous general sufficient bound max(A,a+3b) and includes arbitrarily close *relative* block sizes. It is a companion theorem, not an additional solution of the original Lehtonen problem.

## 1. Canonical card and endpoint equations

Write f(S)=F(|S|), where S is the set of coordinates with value 1. This is valid for binary content-and-singleton functions at the present arities: at most one label occurs exactly once, so singleton order supplies no additional information. Put s=n-a-b, Q=s+2. Our hypotheses imply s>=b+2, n>=2a+1 and s-b+1>=lambda. Every word has a packing P=(T,R) of disjoint monochromatic blocks |T|=a, |R|=b: one color contains at least a positions; after choosing a of that color, the remaining mass n-a>=2b is enough for some monochromatic b-set.

Every card of f is equivalent to the function on Q quotient slots with a single weight a, a single weight b, and s weights 1. Thus every card of g admits a representation of this kind. Fix one such representation for each actual packing; its two marked slots need not be the actual blocks. The marked slots are distinct. All subsequent changes of representations preserve the represented card.

An endpoint move replaces one member of one actual block by a free vertex, keeping the other block fixed. On the common domain of its two cards, all positions in each joined class must be monochromatic. There is one class D of base size 2 in quotient slots on either side (the changed block and one free vertex); each other class is a singleton quotient slot on either side. Each class receives base weight plus p or d or both according to its selected marks. For every choice of binary values on the joined classes the resulting F evaluations agree.

Call two types among a,b,1 interchangeable if the transposition of a slot of one type with a slot of the other is a symmetry of the canonical card. This is an equivalence relation, since slots of the same type are already interchangeable and transpositions conjugate. For clarity write a~1, b~1, a~b for these three possible relations. By setting the two swapped bits differently and varying the other bits, their exact criteria are:

    a~1 iff F(t)=F(t+p) for t in [1,s] union [b+1,b+s];
    b~1 iff F(t)=F(t+d) for t in [1,s] union [a+1,a+s];
    a~b iff F(t)=F(t+e) for t in [b,b+s].

All intervals here and below are integer intervals. In particular a~1 is equivalent to periodicity modulo p throughout mixed counts 1,...,n-1, since s>=b. And b~1 is equivalent to separate periodicity modulo d on the two intervals [1,n-a-1] and [a+1,n-1]. Each of these intervals contains representatives of all residues.

### Endpoint lemma

For any agreeing endpoint pair the following statements hold.

* If just one marker changes joined class, its type is interchangeable with 1, with one possible exception: the b-marker changes from one singleton class to another while the a-marker stays in D. In that case all b~1 equations hold except possibly the complementary pair at t=s and t=a+1.
* If both markers change joined class and exchange their two classes, a~b.
* If both change joined class and do not exchange their classes, all three types are interchangeable.

Proof. First consider a marked singleton class on one shore that is ordinary on the other. Compare it with a common ordinary singleton class (there is one: Q=s+2>=9 and at most four marked singletons). The two classes have identical weights on the other shore; transposing them therefore preserves F on the marked shore's overlap. If D contains neither marker on that shore, varying D and the remaining unit slots gives every ordinary fill count needed for the full marked/unit interchange (a glued pair of weight-one slots causes no hole because at least one other free unit remains). If D contains the other marker of weight w, the ordinary fill is either 0,...,s-2, or w+1 plus 0,...,s-2. The resulting equality for the moving marker of weight v is F(t)=F(t+v-1) on [1,s-1] union [w+2,w+s]. For v=a, w=b, this covers [1,b+s] since s>=b+2. For v=b, w=a, it misses at most s and a+1 from the required ranges. These two equalities are complementary, in the sense that reversing all bits interchanges them.

If the single moving marker travels between D and a singleton, with the other marker fixed outside D, use the shore where D is unmarked and the preceding argument. If the other marker stays in D, choose the moving singleton value 1, D value 0 and vary the s-1 remaining unit classes, giving F(t)=F(t+v-1) for t=1,...,s. Complementing the assignment supplies the full interval [w+1,w+s]. This establishes the first claim.

For an exchange of two singleton classes, D is unmarked, and the same ordinary-fill argument gives every equality F(t)=F(t+e) on [b,b+s]. For an exchange between D and a singleton, choose the singleton value 1 and D value 0, yielding the same equality on [b,b+s-1]. Complementation supplies [b+1,b+s].

For two non-exchanging movements the sets of marked singleton classes differ. There is a marked singleton ordinary on the opposite shore. Unless one of these exclusive marked singleton classes gives the full marked/unit interchange proved above, every such exclusive marker must be b with a in D on its own shore. If there are exclusive markers on both shores this leaves a fixed in D, contradicting movement of both. If only one shore has an exclusive marker, its singleton mark set consists of one b; the opposite set is empty, hence its a is again in D. Thus a full marked/unit interchange is available. Move that marker on both shores to a common ordinary singleton class, which is permitted by interchangeability. The other marker still changes joined class, with the first fixed outside D, so the first claim supplies the other marked/unit interchange. QED.

## 2. Coherent slot selections

The following elementary selection principle will be used with one or two chosen slots. Suppose that on every packing of prescribed actual blocks (one or two blocks, sizes >=2, at least three free vertices), exactly m distinct quotient slots are selected, m=1 or 2. Assume the count of selected slots in every joined class is preserved under every endpoint move. With m=1 the selection is either a fixed actual block type or the slot containing one fixed physical vertex (a global anchor). With m=2 and two blocks, it must select both actual blocks.

To prove this, fix a physical vertex x. The graph of packings avoiding x is connected: rearrange assigned block sets by transpositions; swaps between two blocks can be achieved by three endpoint swaps through a free spare vertex, and swaps with free vertices are already endpoint moves. In packings avoiding x, its free slot is therefore selected with constant indicator m_x. Put X={x:m_x=1}. One can leave any m+1 vertices free, so |X|<=m. If an endpoint move replaces y in T by free x, preservation in D gives I_T+m_x=I_T'+m_y, where I_T is selection of the actual block. Thus I_T-|T intersect X| is constant over all packings (also unchanged by moves of the other block). If |X|=2, choose packings with both X in T and with neither in T: the two indicators would differ by 2, impossible. If |X|=1 the constant for each block must be 0, so exactly the slot containing that vertex is selected, and m=1. If X is empty, each block indicator is constant, giving the stated classification. The same proof works when the other block is fixed and its vertices removed from the ground set.

## 3. Correct or globally swapped marks

If every representation has correct actual block weights, visibility implies g=f. If every representation has weights globally swapped, g is symmetric (transport any witnessing packing by a coordinate permutation), say g(S)=G(t) with t=|S|. For t in [b,n-a] the two orientations with the two blocks in different colors imply

    G(t)=F(t+e), G(t+e)=F(t).

Whenever t or n-t is at least a+b, placing both blocks in that color gives G(t)=F(t). Equality propagates along each chain of step e on [b,n-b]. The two intervals of loop counts are [b,s] and [a+b,n-b], of equal length s-b+1>=lambda and starts differing by b mod e. Their residues cover the e-cycle: two cyclic intervals of length >=max(r,e-r) with starts separated by r cover it. All chains meet a loop, and outside [b,n-b] a loop is immediate from n>=a+2b. Hence G=F.

## 4. Reduction by interchangeability classes

If all three types are interchangeable, repair every representation. If a~b but 1 is distinct, the unordered selected multiset in the joined classes must be coherent. Indeed the endpoint lemma excludes any failure except possibly the b movement with a fixed in D; interchanging a,b on both shores changes that exception into a movement of a with b fixed in D, which implies a~1, a contradiction. The two-slot selection principle then places both marks on the actual blocks; repair their order by a~b.

If b~1 only, for any endpoint move choose b on a common ordinary singleton class on both shores (possible by interchangeability). A movement of a would force a~1. Thus a is a coherent single selection. If it selects an actual block, place b on the remaining block and use section 3. Otherwise a has a global physical anchor. Section 5 excludes any resulting discrepancy.

If a~1 only, choose a on a common ordinary singleton class at each overlap. The endpoint lemma forces b coherent. The actual-block case is section 3; the physical anchor case is section 6.

If all three types are distinct, a is a coherent single selection. If b is coherent as well, the two-slot selection principle applies. Otherwise an exceptional b movement occurred; since b is not interchangeable with 1, at least one of the two missing equalities from the endpoint lemma fails. Reversing the binary values throughout the problem if needed, we may assume

    F(a+1) != F(a+b).                       (*)

Sections 7 and 8 resolve respectively the actual-block and physical-anchor possibilities for a.

## 5. Anchor for a, with b~1

Let L0,H0 be the residue functions on Z/d obtained from the two periodic intervals for b~1. Write U(t)=L0(t), V(t)=H0(t+c). For a mixed quotient word of unweighted count q, the represented value is U(q) or V(q), according as the selected a-slot has bit 0 or 1, except potentially the extremes F(n-a) and F(a) when that bit is the sole representative of its color. A b-set S containing the anchor x has g(S)=F(a) in a packing with R=S. In a packing avoiding S entirely (possible since n>=a+2b), all its b vertices are free, so the represented count is a+b-1; the selected b-slot is outside S, or may be placed outside it by b~1. Thus F(a)=H0(a mod d). By complementary words F(n-a)=L0(n-a mod d). This repairs the two extreme formulas.

The actual quotient count q modulo d is t-c i, where t=|S| and i is the actual T-bit. For each t in [a,n-a], both choices of i occur in packings of any S of that size, and both choices of anchor bit can be realized by choices of S. Consequently U(t)=U(t-c) and V(t)=V(t-c) there. The two periodic intervals, including the repaired extremes, also give L0(t)=H0(t) throughout [a,n-a]. Hence U=V on C and C-c for C=[a,n-a] mod d. These cyclic intervals start at 1+c and 1 and have length n-2a+1>=M, so cover all residues. Thus every mixed quotient evaluation is independent of the selected a-slot and b-slot, and all marks can be repaired.

## 6. Anchor for b, with a~1

This is the complementary anchor calculation, with a different period. Let J denote the residue function of F on mixed counts modulo p. For a mixed S of size t, let i be the actual R-bit and z the anchor bit. The card value is

    J(t+d(z-i)).

All mixed representations have counts between 1 and n-1. Let D0 be the set of t for which both choices of actual R-bit occur. It is closed under t -> n-t. In particular it contains [b,s], [a,n-a], and [a+b,n-b]. At every such t we may compare the two choices for a fixed S with z=0, or for a fixed S with z=1. Therefore J(t-d)=J(t)=J(t+d).

If actual R-bit 0 is possible then t belongs to [1,s] union [a,n-b], by placing T either outside or inside S. Modulo p this is contained in the reduction of [1,s+1]. Set ell=n-2a+1=s-e+1. The residue set D0 contains the reductions of [b,s+1] (from the low and high intervals) and [1,ell] (from the middle interval). The residue set D0-d contains the reductions of [1,s-d+1] and [e+1,s+1]. The latter follow from shifting the two intervals and, for the second, adding p. These four intervals cover [1,s+1]: indeed

    max(ell,s-d+1) >= min(d,e).

If e<=d then M>=e and ell>=M; if d<e<2d then M>=2d-e and s-d+1=e+ell-d>=d; if e>=2d the latter bound is immediate. The covering follows because b=d+1, and the two upper intervals start at d+1 and e+1.

It follows that each t allowing R-bit 0 satisfies J(t)=J(t+d), using the equations at D0 or D0-d. By complement symmetry of D0, each t allowing R-bit 1 likewise satisfies J(t)=J(t-d). Therefore the displayed formula always equals F(t), so g=f. This argument needs only the indicated local residue equalities; it does not claim that J must be globally constant modulo gcd(p,d).

## 7. Distinct types: a selects an actual block

Let U denote the actual block selected by a (its physical size is u, either a or b), and V the other actual block (size v). Fix U. On endpoint moves of V, the selected a-slot is a fixed singleton class outside D. The endpoint lemma therefore makes b coherent on this family. The one-block selection principle on the complement of U says that b either selects V for every V (call U good), or selects the slot of a fixed physical anchor y(U) outside U.

Suppose U0 is anchored at y, and set S0=U0 union {y}, a physical (u+1)-set. In the packing U0,V with V outside S0, g(S0)=F(a+b). For each u-subset U of S0, taking V outside S0 and using (*) forces the b-slot to contain the unique free vertex of S0-U, since otherwise the represented count is a+1. Thus all u-subsets of S0 are anchored at the missing vertex. Every anchored U therefore defines such a (u+1)-set, called its block here. Two distinct such blocks cannot share a u-subset.

For any (u+v)-set S' containing S0, choose a u-subset U of S0 and V=S'-U. Its anchor is in V, so g(S')=F(a+b). For every u-subset U' of S', the representation with V'=S'-U' then forces U' to be good or anchored internally in S' (otherwise the b-slot is outside S' and the represented count is a+1).

Choose U1=U0-{z0} union {y'}, with z0 in U0 and y' outside S0. If U1 has an anchor outside S0 union U1, extend their union (size u+2<=u+v) to a (u+v)-set S' avoiding that anchor; this is possible since n>=u+v+1. The preceding paragraph forbids it. An anchor in S0-U1 would instead create a second (u+1)-block sharing u vertices with S0, also impossible. Therefore U1 is good. Finally choose a (u+v)-set S'' containing U0 and y' but excluding y. The representation U0,S''-U0 gives F(a+1), while U1,S''-U1 gives F(a+b), contradicting (*). Thus no U0 is anchored. All marks are on actual blocks, with one global orientation; section 3 finishes.

## 8. Distinct types: a has a physical anchor

Suppose a selects the slot containing x. Restrict to packings avoiding x. On every endpoint move of this restricted family a is a fixed singleton outside D, so b is coherent. Applying the selection principle on the remaining ground set, b selects a fixed actual block type, or the slot of a fixed physical vertex y other than x.

In the former case choose a packing in which x lies in the block selected by b on the restricted family. In the latter choose a packing with x,y both in T. For each free vertex z, replace x in that block by z. In the resulting avoiding-x packing, the two marks both belong to D of this endpoint comparison: a is the free x and b is the changed block. In the original packing a is also in D. If b were not in D there, its movement between D and a singleton with a staying in D would force b~1 by the endpoint lemma. Hence b must belong to D in the original packing. The only possible such slot is the free vertex z, because a is already on the changed block. This holds for every free z, a contradiction. Sections 1–8 prove the upper theorem.

## 9. Lower bounds and scope

The earlier fixed-anchor lower bound A is proved in A1's general binary manuscript (general-binary-unequal-strong-agent1.md, blob d28c9a87d868d20fdd93a7fccec37887bcf7b529). Briefly, before 2a-1 some words have no packing; at 2a-1 majority and a fixed projection have the same cards. For 2a<=n<A, put C=[a,n-a] mod d and choose h outside C union (C-c), possible because the two cyclic intervals have length less than M. Take F(t)=1 exactly when 1<=t<=n-a-1 and t=h mod d. A global a-anchor x, with arbitrary b-slot elsewhere, defines consistent cards: the common value on a mixed S is 1 exactly when x is outside S and either t<a with t=h mod d or t>n-a with t-c=h mod d. To see this, the central counts t in [a,n-a] give neither h when T-bit is 0 nor when T-bit is 1; the low/high counts have forced T-bit 0/1, respectively. If x is in S the represented count is >=a, where F is zero (the interval overlap has residues in C). If x is outside S the count is <=n-a, where the endpoint n-a lies in C. Thus the representation is correct for every packing. The resulting g is nonsymmetric, since [2,a-1] contains all residues and at an appropriate count membership of x changes the value.

The symmetric weak lower W is the earlier A16/A91 theorem (mixed-block-general-agent16.md, blob 11df15ad30d12caf6c36cf27bd085b472b18d923). It may also be seen from the step-e chains of section 3: when n>=2a-1 and n<a+2b-1+lambda, a chain in [b,n-b] misses both loop intervals (unless visibility already fails, which is an even easier obstruction). On a loop-free chain assign alternating binary F values and set G to their reversals; make both constant equal elsewhere. Every actual packing with swapped weights then gives the same evaluation as the corresponding canonical F-card, but the two symmetric functions are unequal and cannot be similar by a coordinate permutation. The loop intervals have length s-b+1<lambda, so indeed a residue is missed; when n>=a+2b-1 every residue occurs in the active range since n-2b+1>=a>=e. Below that visibility fails via a count t in [s+1,b-1] with its complement below a+b and t<a (or by the large-block obstruction). The full earlier lower proofs also handle every admissible smaller arity.

Because lambda>=ceil(e/2), e>=5 implies W>=a+2b+2. More generally the theorem settles every pair with L>=a+2b+2. The exact unresolved region under this theorem is contained in e in {1,2,3,4}, n in {a+2b,a+2b+1}, n>=L. No original-solution count changes, no independent verification is asserted. The proof uses no finite computation. The endpoint lemma and the two distinct anchor arguments are new relative to the cited earlier upper bound.
