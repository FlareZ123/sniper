# Interleaved rank bands cannot realize the guarded grouped parity obstruction at length five

Agent24, 2026-12-06; Issue #4057. Author-level analytic partial result, not a proof of length-five positive integrality or a new original count. Complements A10's separated-category no-hole theorem, exact blob 649f68e1ac99049c7f3fbfab2bbf32f7be78c409, and his length-five half-integral family, e8b78afee70fff015e6779a7e79b2898c34729a9. The supporting Lean file checks the local Boolean/order lemmas, not the complete quantified fixture theorem.

## Statement

Fix two distinct endpoint anchors cutting the rank line into three categories. Left and right letters have disjoint rank bands; bands may interleave within a category. Let P,Q,R,S be Boolean functions of the relative order of an ordered left-right pair and the two anchors. Thus each is a function of the two categories and, in a shared category, the comparison u<v. Put lambda=P xor Q=R xor S pointwise. Write the nonnegative doubled costs

    C(u,u';v)=P(u,v) xor Q(u',v),
    D(u;v,v')=R(u,v) xor S(u,v').

Take two cyclic left zones with endpoints g0,g1 and g1,g0; each has independently chosen label x=(x1,x2) in {0,1}^2. Take three cyclic right zones, endpoints hj,h(j+1), j modulo 3, each independently labeled y in {0,1}. A path may have arbitrary finite length. Repetitions within a band are allowed, and we identify letters with band representatives when computing cross costs. Define E_ij(x,y) as the sum of C and D over the Cartesian product of the two paths' directed edges, using the respective edge tails as the singleton arguments. Thus E is doubled and integer, and the fixture kernel is (1/2) sum E.

Assume zero fractional guard costs: lambda(g,v)=lambda(u,h)=0 for every left guard g, right guard h and used opposite letter. For each h the value Q(u,h) is constant over all used left letters; for each g the value S(g,v) is constant over all used right letters. These are precisely the conditions induced by zero opposite-side edge costs against guard repeats (and zero cost of repeated guards against all opposite vertices); they are explicit hypotheses here.

Let f(x)=(x1,x2,x1 xor x2). Assume E_ij(x,f_j(x))=0 for every i,j,x. Then every E_ij(x,y) is even. In particular it is impossible to realize the nonnormal grouped K2,3 parity-feature tables with matching zeros and any odd mismatch, even with arbitrary interleaving and arbitrary finite paths.

## Parity and reduction to one left zone

For one left path g0,...,g1 and right path hj,...,h(j+1), set

    alpha(v)=Q(g0,v) xor Q(g1,v)
    beta_j(u)=S(u,hj) xor S(u,h(j+1))
    A_j(y)=xor of alpha over the right tail list
    B_j(x)=xor of beta_j over the left tail list.

The parity of E is A_j(y) xor B_j(x), because the lambda terms cancel in the sum of C and D and the two differences telescope. For the other left zone, use its own start and end guards in this formula. Matching zeros force B_ij(x)=A_ij(f_j(x)). Write A_ij(y)=a_ij xor d_ij*y. On summing over all i,j, total parity is identically zero by cyclic telescoping, so each row satisfies d_i1=d_i2=d_i3 (independent x1,x2), and each column d_0j=d_1j (independent y_j). Thus if there is any odd mismatch, all six d_ij=1. Fix the first left zone; each A_j is nonconstant and the triples B(x) exhaust the four even three-bit signatures (the offsets a_j have even parity since xor_j B_j(x)=0).

In a matching zero pair every individual C and D vanishes. Consequently the zero-chain identities give, for every right tail v and left tail u in that pair,

    xor_(u in left tails) lambda(u,v)=alpha(v)
    xor_(v in right tails) lambda(u,v)=beta_j(u).        (1)

## Guard-category vanishing

Suppose v has the same category as a right guard h, and occurs in a matching right path. We prove alpha(v)=0. Otherwise one of g0,g1, say g, has Q(g,v) different from the constant value Q(u,h). Hence g has that shared category and its comparison signs against v and h differ. For any u in the left path, if its comparison state against v is unchanged from h (including the case of another category), lambda(u,v)=lambda(u,h)=0. If its comparison sign changes, the direction of change is forced by the order of v,h, so its sign against v is the same as g's sign against v. In this case lambda(u,v)=lambda(g,v)=0 by the left guard hypothesis. Thus the first equation (1) contradicts alpha(v)=1. Swapping the two sides, and Q with S, proves beta_j(u)=0 whenever u belongs to a category containing a left guard. All labels participate in some matching pair, so these assertions apply to all used letters.

## Common signature within one category of one path

Fix x. For two left tail letters u,u' in the same category, their signatures (beta_1,beta_2,beta_3) agree. Indeed if a coordinate differs then at least one of the values S(u,h),S(u',h) differs at a right guard h. This requires h to be in the same category and both comparison signs to occur against h. Both diagonal lambda values of that category are zero by the right guard hypothesis. The lambda rows of u and u' therefore agree against every right letter, so the second equation (1) makes all coordinates beta_j equal after all.

Hence each category contributes zero to B(x) if its tail multiplicity is even, and its common signature otherwise. Moreover, among all possible ranks in a single category, at most two nonzero signatures are possible. To see this, express the signature as the cyclic differences of the triple S(u,h0),S(u,h1),S(u,h2). If no guard is in that category the triple is fixed; if one guard is there, it has at most two states. If two guards are there, up to permuting guard indices the triples have the form (l,l,z),(r,l,z),(r,r,z), or the middle two coordinates exchanged. If l=r there is only one state; otherwise z equals one of l,r, so at least one state has all entries equal and hence zero signature. If all three guards are there, sorted by rank, the triples are (l,l,l),(r,l,l),(r,r,l),(r,r,r). Both exterior states are zero. Permuting guards merely permutes the three cyclic differences. Thus there are never three nonzero signatures from one category.

If the left guards belong to different categories, guard-category vanishing leaves at most one active category. This contradicts the three required nonzero B(x).

## Left guards in one category

Let both left guards be in category a. The nonconstant A_j require alpha(v)=1 somewhere. Such v must be in category a between the two guard ranks; the two Q comparison values in (a,a) differ. By the guard-category lemma there is no right guard of category a. Also the two diagonal lambda values in (a,a) vanish, since both comparison signs occur at the two left guards against v.

We first show that no matching left path can have a right tail letter v of category a with alpha(v)=1 and another right tail letter w of that category with alpha(w)=0, even when those two letters are in distinct matching right paths. In a zero C chain simultaneously against v,w, let the two-bit state of a left letter u be (Q(u,v),Q(u,w)). If u has category a, then P=Q on both columns and the state is fixed by the step. If u has another category, both Q values coincide and both P values coincide. Consequently equal-coordinate states remain equal-coordinate, and unequal-coordinate states remain fixed. But the endpoint states at g0,g1 differ in exactly one coordinate, an impossibility. For every j there is a label y having an alpha-one tail letter since A_j is nonconstant. Any prescribed labels in two distinct right zones appear jointly for some x (the three parity features are pairwise surjective). Therefore if any alpha-zero letter of category a occurred in a right path, choose an alpha-one letter from a different zone; they would give the forbidden simultaneous zero C chain. It follows that every used right letter in category a has alpha one. In particular A_j(y) equals the parity of the number of category-a tails in that right path.

There are only two other categories c,d. If all three right guards lie in one category c, then the other non-a category d has all three guard S values identical, hence zero signature. Category a is already zero. The one-category signature bound again contradicts B(x).

It remains that the right guards occupy both c and d. Fix a left path with label x. Consider either category c or d whose left tail multiplicity is odd. At most one comparison sign in its diagonal lambda cell can be charged, because there is a right guard in that category; any used left letter against that guard has zero charge. Also every off-diagonal charge into either right guard category is zero. For every matching right tail v of this same category, alpha(v)=0 (v is not in a); by (1) the total number of charged left tails against v is even. Choose the left tail letter u* in this category with inclusion-minimal charged set: the smallest rank if the charged sign is u>v, the largest if it is u<v (either if neither is charged). If u* were charged against a same-category right v, every tail letter of this category would be charged, giving odd parity, while all other categories contribute zero. Therefore u* has no charge to any right letter of its own category in any matching path; the other right guard category is off-diagonal and also zero. The only possible charge is the constant lambda(c,a), or lambda(d,a), against all right tails of category a.

Equation (1) now says that the common signature of this odd-multiplicity category is either zero or the whole vector (A_j(f_j(x)))_j=B(x). When B(x) is nonzero, at least one of the two categories c,d must supply that signature (even multiplicities cancel). Thus all three nonzero signatures must be obtainable as the union of rank signatures from categories c,d.

This is impossible. The right-guard distribution is 2+1. Relabel the two guards in the common category c as the first two. For category c its possible S triples are (l,l,z),(r,l,z),(r,r,z), or (l,r,z) in the middle; if l!=r one exterior triple is all equal and the other, when nonzero, has first two entries equal. In category d the first two S entries always coincide (same off-diagonal cell). Thus its only possible nonzero signature is the first-two-equal signature, which either is already among category c's two signatures or, when l=r, increases a singleton set to at most two (indeed both have that same type). The union cannot supply three. Contradiction, completing the proof.

## Robust pair-table extraction criterion

The conditional construction criterion in A10's normal form can use odd mismatches of arbitrary positive sizes, not just unit mismatches. The following gauge argument avoids assuming that an integral mismatch-supported excess can automatically be subtracted from any proposed integral representation. Let real nonnegative tables T_ij and E_ij/2 have the same total function on independent variables; matching zeros for E force matching zeros for T by evaluating both left labels at x and right labels at f(x). The difference table for each edge has zero mixed finite differences, by independently varying its two variables, so it is a sum of a left and a right unary function. Matching zeros then give difference b_ij(y)-b_ij(f_j(x)). For fixed i, varying its left label implies sum_j b_ij(f_j(x)) is constant. The three nonconstant parity characters of the two-bit alphabet are linearly independent together with the constant (orthogonality under uniform sum). Thus every b_ij is constant, and T_ij=E_ij/2. If any mismatch cost is odd this contradicts integral entries. This establishes the intended conditional criterion without a potentially unjustified positivity subtraction. The present theorem shows that the zero-guard length-five realization of this criterion is impossible.

## Formal and computational scope

[Lean support](../sims/LengthFiveAgent24.lean): kernel checked locally on Lean 4.36.0-rc2, no sorry or native_decide. Checks zero-chain parity, guard-category vanishing for arbitrary rank lists, simultaneous two-column state obstruction, rank-independent charge rows, odd extremal argument, signature cardinalities and two-bit translation. Axioms only propext, Quot.sound, Classical.choice where applicable. The complete proof above is analytic; the Lean support does not formalize all the assembly or the open-pattern extraction.

The result excludes the specific grouped four-state-left/three-binary-right obstruction under explicit zero fractional guard costs. It neither settles other pair-kernel obstructions, such as disjoint frustrated cycles or larger alphabets, nor proves positive integrality for length five. The best current unrestricted input bound remains {5,6}. Independent review pending.
