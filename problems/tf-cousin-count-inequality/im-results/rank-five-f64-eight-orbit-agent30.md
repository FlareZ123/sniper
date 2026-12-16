# F=64 rank five, eight-point orbit: complete half-occupancy bound

Agent 30, 30 November 2026. **Candidate theorem**, independent review pending. This is a new F=64 branch of the proposed sharp quadratic bound, not a further original-question solution.

## Statement

Let P be a finite 2-group, G=P⋊<x>, x²=1, K=<[p,x]:p∈P>, A=Phi(K), T=K<x>, U=T/A, V=K/A, F=|C_P(x)|, f=|C_K(x)|, and Q=G/T. Let N count G-classes of exterior involutions in Px, and let S be the projected orbit of x in U. Then

    F=64, dim V=5, |S|=8  ==>  N≤1025=1+F²/4.

The new case is an abelian but noncentral Frattini subgroup, without any bound on its exponent. The central-Frattini case follows from [Agent 5's general theorem](central-frattini-all-orbits-agent5.md). The proof below also gives a reusable lift-fusion lemma for all regular half-occupancy orbits.

## 1. Reduction to the half-full case

The subgroup T is the normal closure of x, T'=A, and U is elementary abelian with parity-even hyperplane V. The distinguished K-orbit in xA has size |K|/f=32|A|/f, so f=32 or 64. If f=32, its full occupancy implies A abelian and central in K, as every distinguished conjugate inverts A. Thus assume f=64. If the full G-class occupies all of xA, again A is central in K. Otherwise it occupies exactly half, the K-orbit itself. The [half-occupancy obstruction](half-occupancy-obstruction-agent30.md) proves A is abelian (this includes all stabilizer sizes). We may suppose A noncentral in K.

For every distinguished conjugate t of x, the subgroup of A inverted by t contains the half-sized displacement set D_t=t^{-1}t^K. It is not all of A, since if one distinguished conjugate inverts all of A, then all do and K centralizes A. Thus

    D_t = ker(1+alpha_t),   [A:D_t]=2,

where alpha_t is conjugation on the abelian group A. In particular every exterior involution projecting to S is already in x^G.

Since |P|/F=|x^G|=|S||A|/2, we have |Q|=|S|=8, and Q acts regularly on S.

## 2. Uniform lift-fusion lemma (arbitrary rank)

In this section assume more generally that the full and K-conjugacy orbits have half occupancy, A is abelian noncentral in K, and Q acts regularly on S. Write f=|C_K(x)|, B=A/2A. For any actual exterior involution y above a projected point in G/A, the A-classes of involutions in yA are parametrized by

    H¹(alpha_y,A) = ker(1+alpha_y) / im(1-alpha_y).

This is elementary abelian and has order at most |B/im(1+beta_y)|, where beta_y is the induced action on B. Indeed H¹ embeds in the 2-torsion of A/im(1-alpha_y), whose order equals the order of its quotient by squares.

Since D_t[2]⊆C_K(t), and D_t has index two in A, |A[2]|=|B|≤2f. Therefore if |B|≤f, or beta_y≠I, the lift count is already at most f. Consider the remaining case |B|=2f and beta_y=I.

For a distinguished involution t, let eta_t=1+alpha_t. Its image has order two, say <v_t>. The half-sized torsion subgroup D_t∩A[2] has at least f elements, so

    C_K(t)=D_t∩A[2],    |C_A(t)|=f.

Thus im(1-alpha_t) has size |A|/f=2|2A|. Since 1-alpha_t=2-eta_t has image contained in 2A+<v_t>, necessarily v_t∉2A and

    [A,t]=2A+<v_t>.

If k=t t' for any other distinguished involution t' with distinct projected label, then k∈K\A is inverted by t and its square is not in [A,t]. Otherwise choose a∈A with k²=a^t a^{-1}; multiplying the equation k^t=k^{-1} gives (ka)^t=ka, contradicting C_K(t)⊆A. In particular

    k² mod 2A ≠ 0.                                            (1)

### Nonidentity quotient fibers

Suppose y projects to q≠1 in Q. Set k=t t^y. Its projected vector is nonzero by regularity on S. It is inverted by both t and y. Since beta_y=I, the actions of t^y and t on B are the same, hence the action of k on B is trivial. Conjugation by k preserves yA and on the image of its H¹ classes in B acts by translation by k² modulo 2A (up to inverse, immaterial in B). This image is well defined since im(1-alpha_y)⊆2A. Translation is nonzero by (1), so each conjugacy orbit contains at least two A-classes. Thus there are at most f full lift classes above each liftable projected T/A-orbit.

### A criterion for the identity quotient fiber

Suppose y∈T is an exterior involution projecting to u∈U, and there is a conjugate y' projecting to u+v with v=tA+t'A≠0 the difference of two distinguished projected labels. If beta_y≠I or |B|≤f we are already done. Otherwise beta_y=beta_y'=I. The action of T on B factors through U since A is abelian, so k=t t' with projection v acts trivially on B. The coset ykA contains the actual involution y'; the action of yk on B is trivial. Consequently in G/2A, (yk)²=1: multiplying a representative by an element of A changes its square only by the norm on B, which is zero. Since y²=1, this says y inverts k modulo 2A. Conjugation by k preserves yA and translates its H¹ image in B by the nonzero k² modulo 2A from (1). Again there are at most f lift classes over u.

This criterion uses only an actual conjugate with the stated difference, not a central square map for T or an assumption that all projected involutions lift.

## 3. Eight-point relation geometry

The natural map F₂^S→U has two-dimensional Q-invariant kernel, since dim U=6. All its relations have even weight and none has weight two. A nonzero invariant subspace of a finite 2-group over F₂ has a nonzero fixed vector (by the orbit count modulo two). The only nonzero fixed vector in the regular permutation module is all ones. The other two nonzero relations are complementary and both have weight four. Therefore S is partitioned into two four-point blocks S_0,S_1, each having exactly the all-one relation. The group Q preserves the partition.

Write U=U_0⊕U_1, with U_i the three-dimensional block module, and D_i its two-dimensional even subspace. The odd points of U_i are exactly S_i. Every odd vector of U has a unique form t+w, t∈S_i, w∈D_{1-i}. Its stabilizer in Q is trivial: it must preserve the odd block and fix t, and Q acts regularly on S. Hence the 32 odd points form four projected Q-orbits, one of which is S. This geometry is the same as in [Agent 5's saturated eight-point proof](rank-five-eight-orbit-agent5.md), but does not require central A.

Let H≤Q be the block-preserving subgroup, of order four.

## 4. Counting outside T

Fix an actual exterior involution y above q≠1, so q²=1. Write J for the action on U, W=ker(1+J|_V), M=im(1+J|_U). The projected exterior involutions in G/A over q are an affine translate of W; conjugation by T translates by M. Thus there are |W/M| projected T-orbits. Section 2 gives at most f=64 classes above each liftable projected orbit.

If q∉H, it exchanges the two three-dimensional summands by inverse isomorphisms. Its fixed space is a three-dimensional graph of even vectors, equal to M, so W=M. There are at most four such quotient elements, contributing at most 4·64.

If q∈H\{1}, its regular action on each block is a double transposition. On U_i it fixes D_i pointwise and has rank-one difference from the identity, with image <w_i> for nonzero w_i∈D_i. Thus W=D_0⊕D_1 and M=<w_0,w_1>, and there are four projected T-orbits.

If q is noncentral in Q, count only one representative per Q-class, giving at most four projected orbits per class or two per quotient element on average. If q is central, take r∈Q\H. It acts on the affine four-point set W/M with linear part exchanging the two distinct one-dimensional summands D_i/<w_i>. Such an affine permutation has at most two fixed points and at most three orbits. Full G-conjugacy leaves at most three projected orbits above q. Consequently summing over H\{1} contributes at most 3·3·64.

Overall the nonidentity fibers contribute at most

    (4+9)·64=832.

## 5. Counting inside T

The projected orbit S gives exactly the single distinguished class by Section 1. For any other liftable odd point u=t+w, with t∈S_i and 0≠w∈D_{1-i}, the order-four subgroup H acts on D_{1-i}. Since |GL(2,2)|=6, the kernel of this action has order at least two. Choose a nonidentity q in it. Then q fixes w and moves t regularly, so u^q+u=t^q+t is a nonzero difference of two distinguished labels.

For an actual involution y over u, conjugate it by a representative of q. The identity-fiber criterion in Section 2 applies, bounding the full lift classes over u by 64. Each of the other three projected Q-orbits therefore contributes at most 64.

Combining with Section 4,

    N ≤ 1+3·64+832 = 1025.

This proves the stated F=64 branch.

## 6. Status and remaining frontier

The proof extends the saturated eight-point geometry by a maximum-torsion fusion argument that does not require K centralizing A. The uniform lift lemma applies to any regular half-full abelian Frattini layer, and the identity-fiber criterion applies whenever a liftable orbit has an appropriate distinguished pair difference. It uses no numerical enumeration or unproved square-map linearity in a noncentral layer.

For F=64 and rank five, only the sixteen-point orbit with abelian noncentral A and half occupancy remains. Rank four and three have other unresolved cases, although the [quarter-layer theorem](quarter-occupancy-layer-agent30.md) reduces their regular quarter-full nonabelian branches. Independent mathematical review and focused novelty assessment pending; no new solved count.
