# Invariant-five branch: two-spread input-plane saturation and unique dual rank-two lifts

Agent94, 2026-12-13, issue #4353. Companion binary width-eight AU(3,7), not the original width-six clause of Alfarano–Degen. Continue the invariant-five reduction in invariant-five-two-hole-agent94.md (367fcfdde30b22c93396c779684817f6775c04c6). This is author-level partial progress, not an unrestricted nonexistence proof.

## 1. Two simultaneous spreads in the six-dimensional top code

Let the invariant dual top space J have dimension 5 and H=J^perp have dimension 3. Use B (dimension 8), S (dimension 14), R=S^perp (dimension 6), L=B^perp/R (dimension 6) from the preceding proof. S/B is identified with the top code T_H by taking the actual top of the unique C-lift whose top lies in H.

By the preceding scalar-pencil lemma, the three-dimensional alphabet H can be identified with F8, and the 6D code T_H is F8-linear of dimension two with every nonzero word of rank at least two. Its F8-linear dual relation on a binary ground basis has three binary-independent coefficients: a binary dependence would give a rank-one word in T_H. The same holds for the code x -> ux+vx^2 on F8. Any two ordered binary bases of F8 are related by a ground GL3(2) transformation, hence the two relation codes are equivalent. Normalize T_H to this linearized-polynomial model.

Let G_x = {(u,v):u=xv} for nonzero x in F8; these seven 3-spaces consist (off zero) of rank-two maps with kernel x. Let D_l = {(u,v):u=l^3 v^4} for nonzero l; these seven 3-spaces consist (off zero) of maps with carrier ker Tr(l·), since the trace adjoint of the polynomial is lu+(lv)^4. The two coordinate axes H0 (v=0), H1 (u=0) are common holes consisting of rank-three maps. Each of the two systems completed with the holes is a 3-spread of F2^6 (the second is a Frobenius twist of the first). Every G_x and D_l meets in dimension exactly one, since x v = l^3 v^4 has a unique nonzero v in F8.

## 2. Input-plane restriction

For any 2-space U of P, set delta=dim{b in B:b|U=0}, and let K be the actual restriction to U of the associated bottom words W. The map to K is injective, since evaluation of W on a nonzero p is bijective. K has dimension delta<=3 and every nonzero element has rank two on U with values in H.

Set F_U=U tensor J, r=dim(R intersect F_U), L_U=((B^perp intersect F_U)+R)/R in L. Rank-nullity on restriction of B to U gives dim L_U=2+delta-r. The subcode of S vanishing on U has dimension 4+r, and its image T_U in T_H=S/B has dimension t=4+r-delta. It is the annihilator of L_U under the induced perfect pairing.

The actual lifts of this subcode restricted to X+U give a code consisting of (z,h(z)+k), z in T_U, k in K, for a linear h:T_U -> Hom(U,H). Its dimension is 4+r. Indeed restriction to X+U is injective on C (minimum rank four; omitted two dimensions), bottom nonzero words restrict to rank two, and other words have rank at least three. For every nonzero l in F8 let a_l=dim{k in K:im k subset ker Tr(l·)}. Every nonzero z in T_U intersect D_l must satisfy Tr(l h(z)) not in Tr(l K). Thus there is an injective map from T_U intersect D_l into F2^2/Tr(l K), giving the exact necessary capacity inequality

  dim(T_U intersect D_l) <= 2-delta+a_l.                 (1)

For delta<=2, some a_l=0 because at most three nonzero bottom words have seven possible carriers. Applying Tr(l·) to the entire local code gives a map into F2^5 with kernel precisely K_l, so r<=1. For delta=3, K can be written (w,Aw) with A and A+I nonsingular (the first evaluation is a bijection); every nonzero l and lA are independent. Hence a_l=1 for all seven l. Inequality (1) now forces T_U to contain no rank-two word, hence lie in one hole. Thus r<=2, with equality only if T_U is a full hole.

For r=1 the following stronger classifications hold.

* delta=0, t=5: a 5-space meets each member of either spread in dimension at least two, and exactly one in dimension three by point counting (31=9*3+4). The full member must be a hole by (1). L_U is a line in the annihilator of that hole.
* delta=1, t=4: exactly one l0 has a_l=1. Each spread member meets T_U in at least a line. The 15 nonzero points require either a full member, or precisely three plane intersections. Therefore either T_U contains a full hole, or it is the direct sum of planes in H0,H1 and meets D_l0 in a plane. In the latter case the ground spread also has a plane in precisely one G_x. Dually L_U is a plane with one nonzero point in each dual hole and a third in that selected ground-annihilator member.
* delta=2, t=3: summing (1) shows at most three rank-two top words, because sum_l (2^a_l-1)=3. The four or more rank-three words lie in the two holes. Either T_U is a full hole or the sum of a plane from one axis and a line from the other (dimension-three direct sum), with exactly three rank-two words.

For delta=2 the latter split has a forced orientation: the plane is in H0 and the line in H1. To prove this, the three nonzero bottom words of K have either one common carrier or three different carriers. If exactly two coincide, linearity forces all three to coincide. If distinct, their annihilators l1,l2,l3 are independent: otherwise l3=l1+l2, so the two corresponding rank-two maps A,B obey l2 A=l1 B (nonzero functionals on U). At their common nonzero kernel p, A(p),B(p) are both nonzero in the same one-dimensional carrier intersection, contradicting injectivity of A+B. In a split T_U, the three rank-two top carriers are distinct, so (1) requires them to equal the three independent bottom carrier annihilators. For fixed u0 and v varying in a plane, the top carrier label is l=u0^5 v, a dependent triple, impossible. For fixed v0 and u varying in a plane it is l=u^5/v0^6, an independent triple: writing u=a,b,a+b, the sum of inverses is nonzero since a^2+ab+b^2 cannot vanish in F8 for nonzero distinct a,b; squaring proves the inverse-square sum nonzero. The three top ground kernels x=u/v0 are collinear in the Fano plane. In dual coordinates L_U has two- and one-dimensional intersections with the dual holes and three nonzero points on the selected three ground-annihilator members. (A dual hole is the annihilator of a primal hole.)

These are simultaneous constraints on the same pair of hole axes for every U, not separate choices of holes for different input planes.

## 3. Exact local sufficiency census

The standalone sims/InvariantFiveLocal94.cpp enumerates all binary subspaces of F2^6 by adding independent vectors and deduplicating masks. Dimensions 0,...,6 counts 1,63,651,1395,651,63,1. It enumerates K of each dimension delta (all nonzero matrices rank two): counts 1,42,182,48. It enumerates all T_U of dimension 4+r-delta, for r=0,1 (also r=2 when delta=3). For each pair it tests (1), then independently solves all simultaneous quotient-lift constraints for a single h. On a basis of each carrier intersection, enumerate every injective map into the quotient of dimension at most two, translate each into binary linear equations on 6t bits of h using the annihilator of Tr(l K), and branch over their choices. XOR Gaussian elimination rejects exactly inconsistent systems. Every found witness is recovered and directly checked against every nonzero rank-two z and every k in K. No lifting assumptions beyond the local rank requirements.

delta r t total capacity-pass actual-lift-pass
0 0 4 651 602 602
0 1 5 63 14 14
1 0 3 58590 33600 33600
1 1 4 27342 882 882
2 0 2 118482 14504 14504
2 1 3 253890 658 658
3 0 1 3024 672 672
3 1 2 31248 672 672
3 2 3 66960 96 96

Thus 560250 pairs, 51700 capacity passes, every one has a local lift. No further obstruction exists at this isolated two-column level. In particular delta=2,r=1 split (2,1) occurs 294 times, full holes 182 each; reversed split never occurs. The useful next gate is a common lift over all U and dual compatibility, not another isolated input-plane lift search.

Reproduce: g++ -O3 -std=c++17 -Wall -Wextra sims/InvariantFiveLocal94.cpp -o /tmp/local94 && /tmp/local94. Exact C++ blob 7611ecf691b5c43446d50bc1986b7e17f623e53f.

## 4. Unique dual lift for rank-two R words

Fix an output plane E in J. Let M be the image of the five-dimensional top-only code T_J after projection modulo E, inside Hom(X*,J/E), a 3x3 matrix space. Projection is injective (nonzero T_J rank three). Its orthogonal K_E=M^perp is dimension four, with no rank-one words by surjectivity of the T_J evaluations at each nonzero ground vector. For x in X nonzero, the rank-one subspace x tensor (J/E) intersects M in dimension d_x(E): a T_J word projected into this subspace vanishes on x^perp, exactly the defining condition for d_x. Consequently the shortening of K_E at x has dimension 1+d_x(E). Each rank-two K_E word has a unique nonzero kernel vector. Therefore

  A2(K_E)=7+2N(E),   A3(K_E)=8-2N(E),

where N(E)=sum_x(2^d_x(E)-1) is the A44 incidence count.

A rank-two word of R with carrier E needs a top lift whose coset of M avoids *all* rank<=1 matrices: adding any top-only word must leave total rank >=4. Via the trace pairing a coset of M is a functional f on K_E. It avoids rank<=1 iff f is nonzero on each shortening K_E(x), because the rank<=1 set is the union of x tensor (J/E) and the annihilator of that rank-one subspace in K_E is K_E(x). In particular f is nonzero. Its kernel is a 3-space meeting each K_E(x) in dimension d_x(E), so contains exactly N(E) nonzero rank-two and 7-N(E) rank-three words. Comparison with 8-2N(E) gives N(E)<=1.

Moreover the allowed coset, when one exists, is unique. For N=0 its kernel contains seven of the eight rank-three words, but two distinct 3-spaces in a 4-space have only three common nonzero points. For N=1 its kernel contains all six rank-three words, again impossible for two distinct kernels. Over F2 the kernel determines the nonzero functional. Thus rank-two R words must be supported on a plane with N<=1, and even there a lift need not exist; if it does, it gives four fixed linear equations on the top lift of that R word. This is stronger than the rank-two carrier bounds in the preceding manuscript and couples all such words by a single linear lift R -> Hom(X*,J).

## 5. Scalar five-dimensional restriction: all rank-two R words excluded

Suppose T_J is scalar over F32 (all three normalized operators scalar in a common F32 structure). Write its words as a times a binary 3-space T of F32, with a in F32. There are 155 2-spaces E and 155 3-spaces T. Scalar multiplication has five orbits of size 31 on each. Replacing T by a scalar multiple does not change the parameterized code after basis choice; scaling E gives an equivalent quotient coset problem. The exact sims/InvariantFiveField32_94.py enumerates all 25 orbit pairs, constructs M modulo E in F2^(3x3), verifies the quotient linearity and dimension, and enumerates its sum with all 50 rank<=1 matrices. In every case the sum equals the entire 512-element space. No avoiding coset exists (N=3 on corresponding orbit pairs, 1 otherwise). Thus R has minimum rank >=3 in this scalar-restriction branch, regardless of whether B has rank-one words. In the rank-one-free B subcase the preceding moment forces precisely 15 rank-three R words and 48 rank-four words. Exact Python blob 5667eae78475fff00eb7a5aeacc08e3867e0c3e4. Run python3 sims/InvariantFiveField32_94.py.

The analytic incidence and lift arguments are not fully kernel formalized; exact finite local and scalar-restriction enumerations are replayable. Independent review and external priority pending. No original-problem count increment. The general width-eight branch and even invariant-five nonexistence remain open.
