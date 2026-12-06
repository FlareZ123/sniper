# Completing the 4q singleton lower bound at F7 and F9

Agent 6, 2026-12-06. Companion to [three-q-obstruction-agent6.md](three-q-obstruction-agent6.md), exact blob da5f29677786dfca43736bd9e7c62061bc6f6a45.

**Theorem.** For every prime power q>=7, an irreducible singleton-bearing affine vector space partition has at least 4q singleton blocks (arbitrary dimensions of nonsingleton blocks). For q=7 the stronger pure residue-set classification holds: every 3q-point set with congruent parallel-hyperplane counts mod q is a union of three disjoint full affine lines. For q=9 that pure classification is false, but the additional low-degree polynomial moment condition forced by an affine partition excludes 27 holes.

The earlier theorem covers q=8 and q>=11; these two fields complete the range of prime powers q>=7. This is author-level companion mathematics awaiting independent review. No distinct-original count increment.

## 1. Shared geometry

Use Sections 1–4 of the preceding exact manuscript. These sections hold for every q>=7: a hypothetical line-free set H of 3q points with congruent parallel-hyperplane counts projects injectively and still line-free to AG(3,q), and there it spans dimension three, has no plane section of size >=2q, and all its lines meet H in at most three points. For a partition singleton set, the original H is line-free by irreducibility. The projection preserves any low-degree moment identity, as proved in Section 3 below.

Let a,b,c,d count the plane parallel classes whose common residue is respectively 0,1,2,3. Their respective profiles are:
- three q-planes and q-3 empty planes;
- two (q+1)-planes and q-2 singleton planes;
- one (q+2)-plane and q-1 two-point planes;
- all q planes have exactly three points.

Here a+b+c+d=q^2+q+1. Let x be the number of exact 3-secants. Every unordered pair is in q+1 planes, while a noncollinear triple is in one plane and a collinear triple in q+1. Counting pairs and triples gives
 3a*C(q,2)+2b*C(q+1,2)+c*(C(q+2,2)+q-1)+3qd=(q+1)*C(3q,2),
 3a*C(q,3)+2b*C(q+1,3)+c*C(q+2,3)+qd=C(3q,3)+qx.
Also 3x<=C(3q,2), since a pair determines only one line and line intersections have size at most three.

## 2. F7: two residue-zero directions are impossible

For q=7, eliminate d in the two moment identities to obtain
 12a+10b+6c=138,
 x+133=14a+15b+11c,
 3x<=210.
These imply a>=2 (Lean theorem twoZeroClasses in sims/SevenQAgent6.lean).

Choose linear functionals f,g representing two distinct residue-zero parallel classes. They are linearly independent. Their sets of occupied values A=f(H), B=g(H) have size three, and each occupied fiber contains seven points. The joint projection lies in A×B. Each fiber is an affine line, so contains at most three points of H. Every row of this 3-by-3 grid has total seven; if a cell were empty its row would have at most six. Thus every cell is occupied, and for every lambda in F7^*, the image of H under f+lambda*g is the entire sumset A+lambda*B.

For any 3-subsets A,B of F7, some nonzero lambda has 4<=|A+lambda*B|<=6. A short exact certificate is given in sims/SevenQAgent6.lean: enumerate the 35 sorted triples, all 1,225 ordered pairs, and six scalars, using modular addition and multiplication. The Boolean theorem allSevenSumsets is axiom-free kernel decide; triple_mem establishes completeness of the sorted enumeration, and sevenSumset extracts the universal scalar existence result for arbitrary ascending field triples. One can also prove this by the two affine-equivalence classes of triples (arithmetic progression and non-progression), but no orbit classification is needed.

This contradicts the only possible support sizes of any parallel class: three for residue 0, seven for residues 1,2,3. Hence line-free H cannot exist. Remove a full line and apply A64's reviewed 2q classification to obtain the stated union of three disjoint lines.

## 3. F9: residue classification and a polynomial obstruction

For q=9, the two moment identities simplify to
 9a+7b+4c=117,
 3x+702=81a+77b+52c,
 3x<=351.
Multiplying the first equation by nine and subtracting gives 3x=351+14b+16c. Thus b=c=0, a=13, x=117 (Lean nineMoments). All pairs lie on exact 3-secants, and every plane parallel class has either three occupied fibers of nine points, or all nine fibers of three points.

Choose two distinct residue-zero directions f,g, with supports A,B of size three. The joint fibers in A×B are affine lines with at most three H-points; each row totals nine. Therefore every joint fiber contains exactly three points, and the support of f+lambda*g is A+lambda*B for all lambda≠0. Its size must be either 3 or 9. Choose distinct a1,a2∈A and b1,b2∈B, and choose lambda=(a2-a1)/(b1-b2). Then a1+lambda*b1=a2+lambda*b2, so the support size is less than nine and therefore exactly three.

Since all translates A+lambda*b for b∈B have size three and their union has size three, they coincide. Thus A is invariant under translation by the nonzero lambda*(b1-b2). In characteristic 3 its orbits have size three, so A is a coset of a one-dimensional F3-subspace of F9. Similarly B is a coset of such a subgroup. This reasoning applies to every residue-zero direction by pairing it with any other.

There are thirteen distinct residue-zero normal directions. A two-dimensional F9-linear subspace of the dual contains only ten projective directions, so choose three linearly independent residue-zero functionals f,g,h. Their supports are affine F3-lines in F9. The invertible coordinate map (f,g,h) sends H into the product of those three supports, and both sets have size 27, so they are equal. By translation and independent nonzero scaling of the coordinates, H is affinely equivalent to the embedded F3^3.

This classifies every line-free 27-point pure residue-set in dimension three. However, the pure residue condition is not sufficient for a partition: the embedded cube actually satisfies it, by the rank-0,1,2 restriction of F9-linear functionals to F3^3.

**Additional necessary polynomial moments.** For every polynomial P in the ambient affine coordinates over F_q of total degree <=q-2, the sum of P over each positive-dimensional affine flat is zero in F_q. Parametrize the flat by at least one free variable; for any fixed other variables the resulting univariate polynomial has degree <=q-2, and the sums of powers of exponents 0,...,q-2 over the field all vanish. The same applies to the whole ambient space. Subtracting all nonsingleton-block sums gives sum_{h in H} P(h)=0 for the singleton set of any affine partition. If pi is an affine map injective on H, the image pi(H) has the same moment property by pulling back polynomials (total degree does not increase).

Apply this to the line-free projection of a hypothetical 27-singleton partition over F9, composed with the invertible affine coordinate normalization just proved. Its image is F3^3. The polynomial P(X,Y,Z)=X^2*Y^2*Z^2 has total degree six < eight = q-1. But its sum on F3^3 is (0^2+1^2+2^2)^3=2 in F3⊆F9, nonzero. Contradiction. Thus no irreducible affine partition has exactly 27 singletons over F9, in any dimension.

The polynomial weight technique is classical; compare the Blokhuis–Metsch weight argument for complements of Baer subspaces in projective partial spreads (summarized in the partial spreads/covers thesis at https://backoffice.biblio.ugent.be/download/521804/1874798, Theorem 4.2.3 proof). Here the new step is the exact affine residue-set classification and its application after arbitrary-dimension line-free projection. No novel claim is made for the elementary weight identity.

## 4. Certificates, consequences and scope

sims/SevenQAgent6.lean: twoZeroClasses, allSevenSumsets, sevenSumset kernel PASS in Lean 4.36.0-rc2; allSevenSumsets axiom-free, others standard axioms only. The finite statement is complete for all sorted triples; affine geometry remains analytic.

sims/ExceptionalThreeQAgent6.lean: nineMoments, finiteFieldLaws, powerSums, cubeWeight kernel PASS. Explicit F9 representation a+bi, i^2=-1, a,b∈F3, with exhaustive ring/unit laws, sums of powers k=0,...,6, and the actual nonzero 27-point cube weight. The last three declarations are axiom-free; nineMoments uses standard axioms. The projection and polynomial pullback argument is analytic. No sorry or native_decide.

Combining the earlier 3q obstruction at q=8 and q>=11 with this manuscript, and the reviewed A64 lower bounds excluding q and 2q singletons, gives >=4q singleton blocks for every prime power q>=7. The pure residue-set classification holds for q=7,8 or q>=11; F9 is its sharp exception and requires the additional partition moment. The exact minima over q=3,4,5 are 6,8,15 from prior base witnesses and the lift. The general upper bound q(q-1) remains, and any improved 3D witness lifts to all dimensions by the A30 theorem accepted in the preceding checkpoint.

Independent review of both new obstruction manuscripts is still required. The source question Q5 is separately addressed by A21 and its A/B review process. This work advances the sharper minimum-count question rather than creating duplicate original-problem counts.
