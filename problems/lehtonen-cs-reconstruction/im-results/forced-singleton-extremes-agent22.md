# Forced-singleton extreme reconstruction and harmless false marks

Agent 22, 2026-12-09; Issue #4142. Author-level companion to Lehtonen P7.4, not a new original-problem count. Independent review and external priority remain open.

## 1. Statement

Let A be an alphabet of size k>=2, b>=3 and t>=2. Write d=b-1, n=bt+m. The uniform deck consists of restrictions obtained by identifying t disjoint b-subsets of the n coordinates, up to permutations of the t+m quotient variables, with multiplicity. A cs function f depends on the content (letter multiplicities) and the ordered list of letters occurring exactly once, in coordinate order. The competing function g is arbitrary.

A residue class C specifies the positive support H (size h) and for each i in H its positive residue r_i in {1,...,d} modulo d. Only nonempty classes of content vectors of mass n are considered. Put h1=#{i:r_i=1}, and let

    B = sum_i r_i + d*h1,
    L = max(0,(B-n)/d).

Here B is the least total mass of a content of these residues without singleton letters. The fraction is integral when the class is nonempty.

Call f an **extreme-singleton function of this residue partition** if on every C it is either constant, or has the form phi_C(S), where S is the ordered first s_C or ordered last s_C singleton letters, 1<=s_C<=L, and phi_C is injective on the relevant tuples. The choice of prefix versus suffix and the length s_C may vary by class. Values of phi_C for different classes need not be disjoint; no assumption is made about the codomain except that it is nonempty. A constant class has no restriction on L.

**Theorem.** For every such f and arbitrary g of equal uniform deck, if

    n >= bt+(b-1)(k-1),

then g is similar to f. Moreover every chosen representation of every g-card can be normalized to true marks using only permutations in an explicit interchangeable class of its canonical f-card. No repeated-stock condition n>=bk-b+2 is needed. The bound is the exact universal eventual strong threshold within this family when the codomain has at least two elements.

At n=3k+13, b=t=4, this is a genuine order-sensitive portion of the k>=16 stock gap in A29's [four-quadruple theorem](uniform-four-quadruples-visibility-agent29.md). It also applies to b=t=3 at n=2k+7. It does NOT prove the full arbitrary-cs stock-gap theorem. Section 6 shows why a simple extension of the earlier bad-mark-implies-residue-constancy step is impossible.

## 2. Arithmetic: forced classes have abundant quota

For a fixed nonempty C write each multiplicity M_i=r_i+d*z_i, z_i>=0. A singleton is exactly a residue-one label with z_i=0. When L>0,

    R := sum_i z_i = h1-L.

There must be at least L singletons, since at most R residue-one labels can have a token. Exactly L are attainable: choose any R residue-one labels, give each one token (count b), give the other L no tokens (count 1), and leave every non-residue-one label at its baseline r_i. Thus the forced minimum is exact, with R repeated labels of count b.

Since B<=(b-1)h+h1 and B=n+dL, visibility gives

    h1 >= bt-d+dL >= bt,
    R >= bt-d+(d-1)L >= bt-1 >= 2t+1.

The last inequality uses b>=3,t>=2. These bounds hold for every active class and every h<=k, not just full support.

For every z>=0 and r>=1,

    floor((r+(b-1)z)/b) >= ceil(z/2).

Indeed for z=2a its numerator is at least ba, and for z=2a+1 it is at least b(a+1). Consequently every content in C, not merely the minimum-singleton profile, has quota

    Q(M)=sum_i floor(M_i/b) >= ceil(R/2) >= t+1.      (1)

Deleting one count-b label leaves at least t quota. In particular any one count-b label can be avoided by a compatible t-block packing. The inequalities and list summation are kernel-checked in [TailMark22.lean](../sims/TailMark22.lean).

A separate elementary visibility check applies to ALL classes: Q<=t-1 would give n<=b(t-1)+dk=bt+d(k-1)-1, contradiction. Thus every word lies on a packing diagonal.

If there is any active class, k>=bt. Since m>=d(k-1) and b>=3,t>=2, m>=2(k-1) and m-l>=b+1 whenever l<=k-1 (indeed k-1>=2b-1>=b+1). Every content here has at most k-1 singletons, since n>k. These room bounds are also kernel-checked.

## 3. Card interchangeability and mark normalization

All f-cards are similar: after identification the b-block variables have weight b and the free variables weight one, in their original free-coordinate order. A singleton can never come from a b-weight variable. Let H_f be this canonical quotient function, with t marked (weight-b) variables and m ordered unit variables numbered 1,...,m. Equal decks imply each g-card is H_f after some variable permutation. Fix arbitrary such choices, called representations. A marked variable may correspond to an actual free vertex rather than a block. All represented contents have the same positive support and positive residues as the actual word, because b and 1 are congruent modulo d and all weights are positive.

For an active class with prefix length s, put r=L-s. Its invisible unit ranks are m-r+1,...,m. For an active suffix class they are 1,...,r. Define the neutral set N of canonical variables to consist of all t heavy variables and those unit variables invisible in EVERY active class. With no active class every variable is neutral.

**Neutral automorphism lemma.** Every permutation supported on N fixes H_f. On constant classes this follows from residue invariance. On an active suffix class the neutral unit ranks lie within its first r positions. Every assignment of this class has at least L singleton letters, hence at least s singleton letters outside those first r positions. Permuting N leaves the values at nonneutral positions fixed and preserves the multiset of labels on neutral variables; thus the singleton status of each nonneutral unit variable is unchanged. The last s singleton letters all come from nonneutral positions, and their order is unchanged. The prefix argument reverses the order. The residue class itself is unchanged, so the lemma holds simultaneously on all classes.

**Exposure lemma.** For any unit rank j outside N there is a class C and assignment on H_f in which the variable at rank j is the unique occurrence of a letter alpha and alpha appears in the selected tuple. Indeed choose an active class for which rank j is visible. At the minimal L-singleton profile of Section 2 all t heavy variables can receive distinct repeated residue-one labels of count b, since R>=2t+1. Assign its L singleton labels to any L distinct unit ranks including j, with j selected among the first or last s. Such a choice exists exactly when j is outside the invisible interval for that class: for a suffix, j-1>=L-s; for a prefix, m-j>=L-s. Fill the remaining unit slots with the remaining multiplicities. This realizes the desired exposure. In particular a transposition between a heavy variable and unit rank j is an automorphism iff j is neutral: for a visible j the exposed alpha ceases to be singleton after the transposition, and injectivity of phi_C distinguishes the outputs.

Now let P be any packing for g. If an actual block corresponds to a nonneutral canonical unit rank j, use the exposure assignment in this representation. It gives an actual word w on the diagonal of P with exactly b occurrences of alpha, precisely on that actual block. The value g(w) is phi_C of a tuple containing alpha. The actual content of w is in the same class C. By (1), there are at least t quota among other labels; choose a packing P' of t disjoint constant b-blocks using none of the alpha positions. On P' all b alpha positions are separate free vertices. Every representation has positive weights on them, so alpha is not a represented singleton and cannot be in its selected tuple. Both represented contents are in C and phi_C is injective, contradiction to evaluating the same g(w).

Therefore every actual block corresponds to a neutral canonical variable. There are exactly t actual blocks. By the neutral automorphism lemma one can permute N to make the t heavy variables correspond to them, without changing the card function. Do so for every P. All marks are now true, and each card representation gives a linear order <_P on its actual free vertices. If no active class exists, the argument already gives literal equality by visibility and residue invariance, so assume one exists.

## 4. Elementary global order gluing (no reassembling theorem needed)

Fix any active class C and any singleton length l realized by some content in C. For any l-set T of coordinates, every packing avoiding T induces an ordered prefix/suffix of s_C positions in T via <_P. We claim the chosen positions, in order, do not depend on the packing.

The endpoint-exchange graph on packings avoiding T is connected: after temporarily labeling the blocks and their slots, swaps of a block vertex with a free vertex generate all desired changes of occupied slots (an interchange of two occupied slots is three swaps through a free slot). A whole-block exchange graph is also connected. To replace one endpoint x of a block B by a free vertex y, choose b free vertices U outside T and distinct from y, possible since m-l>=b+1. Replace B by U, then U by (B minus x) union {y}. These are whole-block replacements. Thus it suffices to compare adjacent packings whose union consists of t+1 disjoint blocks.

Fix any content M of C with l singletons and bijectively assign its singleton labels to T. By (1) at least t+1 disjoint b-blocks of repeated letters can be allocated to the joint blocks, and residual counts fill all remaining positions. This gives a word w in both diagonals. With true marks both representations have actual content M; injectivity of phi_C implies their selected singleton tuples coincide. The fixed bijection of labels to T gives coincidence of selected positions in order. Connectivity proves the claim. It applies for every feasible l, including l>L, not just at the minimal profile. Denote the common ordered position list by O_C(T).

Define a relation x>_* y on distinct coordinates by a witness (C,T) with x,y in T. For a suffix witness, x is selected and y is either unselected or earlier in the selected list. For a prefix witness, y is selected and x is either unselected or later in the selected list. Every local order on a packing avoiding T puts x after y. Conversely those are precisely the pairwise comparisons needed to determine each ordered prefix/suffix. Two witnesses have union size at most 2(k-1)<=m, so some packing frees their union. Its local order shows that >_* is asymmetric.

For transitivity, suppose x>_* y and y>_* z, with witnesses T1,T2. Choose a packing freeing their union; its local order has x after y after z. If z belongs to T1, then T1 itself witnesses x>_* z (a selected upper extreme remains above z, or a selected lower extreme y implies z is also selected). Otherwise replace y by z in T1. The new set T' has the same feasible length for the same class and is freed by the same packing. For a suffix witness, x remains selected since the substitution is downward. For a prefix witness, the substituted z is selected because it is below the selected y. In either case T' witnesses x>_* z. Thus >_* is a strict partial order. Extend it to a linear order < on all n coordinates (successive maximal-element removal suffices).

By the defining comparisons, for every active class and every feasible singleton-position set T, its ordered extreme list under < is O_C(T). Now for an arbitrary word choose a compatible packing by visibility. Its true representation has actual content, and the active class's ordered extreme list under <_P equals that under <. Constant classes already agree. Hence g(w) is exactly f evaluated with coordinates ordered by <. This is a single coordinate permutation valid simultaneously for all words and all classes, proving strong reconstruction.

## 5. Sharpness within the restricted family

At n0-1=bt+d(k-1)-1 the content with one count b(t-1)+d and k-1 counts d has quota t-1, and is invisible to every packing. The constant-zero function belongs to the family; the indicator of this content has the same all-zero deck but is nonconstant and not similar. This proves sharpness of the eventual threshold n0 for this family (codomain at least two). This is not a threshold assertion for all cs functions.

## 6. Concrete obstruction to extending the earlier bad-mark argument

Take b=t=4,k=19,n=70. On the full-support class with all counts 1 modulo 3, B=76,L=2,R=17. Let f return the last singleton letter (or its Boolean indicator of equality to a fixed label); on all other classes use a fixed value. The function is not residue-constant, because the two singleton labels at the minimal profile can be interchanged in order. Its canonical card has the entire group on the four heavy variables plus the FIRST unit variable as automorphisms, by Section 3 (r=L-s=1). In particular even with g=f a representation may interchange the first free variable and an actual block, giving a false mark although f is genuinely order-sensitive. This is an exact counterexample to the proposed unrestricted implication "some chosen false mark => residue constancy", NOT a counterexample to strong reconstruction. The correct replacement here is normalization modulo actual card automorphisms.

## 7. Scope and remaining research

The theorem uses injectivity on the ordered extreme tuple for the exposure and order-gluing steps. It allows unrelated residue classes with different prefix/suffix orientations and lengths, but it does not apply to arbitrary coarsenings of the tuple, arbitrary order predicates, or arbitrary count dependence on forced classes. The earlier A29 stock-sufficient and symmetric results stand unchanged. The next frontier is a mark-normalization theorem for arbitrary cs card automorphism groups (or a genuine arbitrary-cs counterexample), not another attempt to force all false marks to imply residue constancy.

Local Lean 4.36.0-rc2 (Std only) compiled TailMark22.lean; six named declarations reported only propext, Quot.sound and, for forced_room, Classical.choice. Arithmetic cores are checked, not the full packing/automorphism/linear-order proof. No novelty or independent review claim, no new original count.
