# Complete exclusion of global cap five by rich-pencil Hilbert ranks

Agent 25, 2026-12-13, issue #4332. **Author-level conditional theorem; independent review pending.** In the simple mass-252 dual (14,31)-plane pair of [A91](seventeen-221-simple-local-transfer-agent91.md), the global line cap cannot be five or less. Together with A91's cap-six bound, the maximum line mass must be exactly six. This closes all of the outstanding cap-five configurations at once, without an enumeration of two-/three-vertex triangles. It does not exclude mass six or mass 221 itself.

The new ingredients are a blocking-curve cover census, a direct Hilbert-function plateau lemma, and the degree-eight isotropic rank budget. The only inherited geometric exclusions used in the final counting step are A122's [zero-five dense cap-four geometry](seventeen-221-cap-five-quadrilateral-agent122.md), [concurrent triple](seventeen-221-cap-five-concurrent-agent122.md), and [one-selected-vertex triangle](seventeen-221-cap-five-triangle-one-agent122.md), all under global cap five.

## 1. Curve bounds in a rich blocking section

Suppose, for contradiction, the pair has global cap at most five. Every rich plane section B has 31 distinct points and blocks every line: a line in that plane is in at least one rich plane, and the number of rich planes through it equals its point mass. We prove that no conic contains more than 16 points of B and no cubic more than 22. In fact these bounds hold for any 31-point blocking set in PG(2,17) of cap at most six.

If an irreducible smooth conic contains m=17 or 18 points of B, its selected subset is an arc. The number of projective lines disjoint from that subset is 307-18m+binom(m,2). Each point outside the subset has at least ceil(m/2) incident lines meeting it, hence can cover at most 18-ceil(m/2) disjoint lines. For m=17 the required 137 lines exceed 14*9=126; for m=18 the required 136 exceed 13*9=117. A nonsingular conic has at most 18 rational points (projection from a rational point). Reducible conics have at most 12 points under cap six, with nonrational conjugate components contributing at most their intersection. Thus the conic bound is unconditional.

A cubic with a rational linear factor has at most 6+16=22 selected points. If it is irreducible over F17 but not absolutely irreducible, its three conjugate line components contain at most one common rational point. An absolutely irreducible singular cubic has at most 19 rational points: its singular point is unique by Bezout and therefore rational, and each of the 18 lines through it contains at most one further rational point. It remains to exclude smooth cubics having at least 23 selected points.

### Complete finite census of the smooth case

Any smooth cubic with a rational point is an elliptic curve over F17, with a choice of rational origin O and short Weierstrass model E: y^2=x^3+a*x+b, discriminant nonzero. Its plane embedding comes from a rational degree-three line bundle. The standard identification Pic^0(E)=E and genus-one Riemann-Roch say that every such bundle has divisor class 2O+R for a rational point R, and the full space of sections has dimension three. Consequently it suffices to enumerate all short Weierstrass models and all rational R, without assuming the original plane cubic has a rational flex.

For R=O use the usual homogeneous Weierstrass cubic, in coordinates [X:Z:W]. For R=(x0,y0) finite, a basis of L(2O+R) is 1,x,(y+y0)/(x-x0): the last function has a simple pole at R, also when y0=0, and a simple pole at O; x has a double pole at O. Substitution and cancellation using the Weierstrass equation gives the homogeneous plane equation

    Z^2 (X-x0 W) - 2 y0 Z W^2
       - X^2 W - x0 X W^2 - (x0^2+a) W^3 = 0.

A degree-three complete linear system on an elliptic curve is an embedding, so this gives the original cubic up to rational projectivity. The census includes ALL R, not just flex embeddings or representatives of assumed group structures.

[Exact Python replay](../sims/rich_hilbert25.py) enumerates all 17^2 coefficient pairs, discards the singular ones, and marks scaling orbits (a,b)->(a*u^4,b*u^6), u nonzero. All 272 nonsingular pairs are covered by 36 representatives. It tests every rational R for each representative E with >=23 rational points, enumerates all 307 normalized projective points, and checks that every plane model has precisely |E(F17)| points. For each model C it computes the bitset of lines disjoint from ALL its rational points and the maximum number M of these lines through any rational point. Results (number of cubic points, exterior lines, M : number of enumerated embeddings):

    (23,69,8):23
    (24,66,7):8
    (24,66,8):16
    (24,67,7):32
    (24,67,8):16
    (25,65,7):25
    (26,64,7):26

All 146 embeddings have strictly more than 8*M exterior lines. A blocking set B with >=23 points on C would have at most eight points outside C, insufficient to cover even the exterior lines of the entire cubic. This proves the cubic bound. All field and bitset operations are exact; no optimization, probabilistic search, or incomplete coverage. A conic or cubic over an extension field through rational selected points also yields a nonzero polynomial of the same degree over F17 through those points, by the rank of the rational linear evaluation equations. The bounds therefore apply to algebraic-closure curves when estimating Hilbert functions.

## 2. A self-contained numerical Hilbert-function restriction

For a finite nonempty set Z of n projective plane points let H_Z(d) be the dimension of homogeneous degree-d evaluation, with H_Z(-1)=0, and let h_d=H_Z(d)-H_Z(d-1). Extend scalars to an algebraic closure, preserving all ranks. Choose a general line ell avoiding Z, and let I_d be the degree-d vanishing space. Its image W_d on ell has dimension dim I_d-dim I_(d-1)=d+1-h_d.

For any nonzero m-dimensional subspace W of binary degree-d forms, dim(xW+yW)>=m+1. Equality dim=m would imply xW=yW and invariance under multiplication by y/x, impossible in a finite-dimensional polynomial space. If equality dim=m+1 holds, W=f times the full binary degree-(m-1) space for a fixed form f of degree d-m+1. Indeed the intersection xW and yW gives W'={g:xg,yg in W} of dimension m-1. Induct on m: xW'+yW' is inside W and has dimension >=m, hence equals W. Apply the equality case inductively to W', with m=1 trivial. This proves both the growth rule and its equality statement.

Since xW_d+yW_d is inside W_(d+1), the h-vector begins with 1,2,... up to the first drop from the maximal value d+1, and is thereafter nonincreasing until zero. It has no internal zeros and sums to n. These facts also follow directly from the same binary growth and eventual interpolation of a finite point set.

**Plateau lemma.** If h_d=h_(d+1)=s with d>=s>0, then a degree-s plane curve contains at least

    s*(d+1)-binom(s,2)+n-H_Z(d)

points of Z (in fact exactly this many on the common divisor of I_d).

Proof: W_d has dimension m=d+1-s>0 and W_(d+1) dimension m+1, hence W_d=f times the full degree-(d-s) binary space. Its gcd has degree s. The gcd F of I_d has that same degree: after removing the plane gcd, choose two relatively prime forms in the residual space (or a nonzero constant if the space is one dimensional); their common zero locus is finite, and a general line avoids it. Thus the restriction gcd is precisely F restricted to ell. Write Z2 for points of Z off F. Then I_d=F I_(Z2,d-s). Restricting to ell, the residual image is the full binary degree-(d-s) space, so its h-vector is zero there. By the growth rule it has already stabilized, H_Z2(d-s)=|Z2|. Hence

    H_Z(d)=binom(d+2,2)-binom(d-s+2,2)+|Z2|
          =s*(d+1)-binom(s,2)+|Z2|.

Subtract from n to obtain the stated number on F. This is the classical plane Hilbert plateau principle, with the direct argument included to avoid a characteristic hypothesis.

The exact replay enumerates every positive integer h-vector of sum n with the growth rule, rejects plateaus requiring more points on a degree-s curve than the supplied cap, and imposes a known full evaluation degree. Every true h-vector survives; not every survivor is asserted realizable.

For a five-secant L in a rich B, let X=B minus L (26 points). No cubic contains X by section 1, so H_X(3)=10. No quartic contains B: restriction to L would have five distinct zeros in degree four and hence vanish identically, making L a component; the remaining cubic would contain all 26 points off L. Thus H_B(4)=15. The curve caps are 5,16,22 for degrees 1,2,3. A poor plane through L has nine points Y off L, of cap five and therefore H_Y(1)=3; only the line cap is used for Y.

The complete numerical census gives:

    set   surviving h-vectors   guaranteed evaluation ranks
    B31           16              H8>=30
    X26           13              H7>=25, H6>=22, H5>=18, H4>=14
    Y9             3              H3>=7, H2>=5, H1=3, H0=1

The three Y vectors are (1,2,2,2,2), (1,2,3,2,1), (1,2,3,3). In particular if Y is not on a conic, H2=6 and H3>=8.

## 3. Global degree-eight rank forces almost every poor complement onto a conic

For the 252-point projective set A, every degree-16 homogeneous moment vanishes in F17. Indeed a linear form l has sum l(P)^16 equal to 252 minus its plane mass, zero modulo17, and polarization is valid because 16! is invertible. Therefore the homogeneous degree-eight evaluation subspace is totally isotropic for the nondegenerate standard dot product on F17^252. Its dimension H_A(8) is at most 126.

Order any nine distinct planes through a five-secant L, putting all five rich planes first and then any four poor ones. (Exactly five of the eighteen planes through L are rich.) For degree eight we have the triangular evaluation lower bound

    H_A(8) >= H_8(B1) + sum_(i=2)^9 H_(9-i)(A intersect (Pi_i minus L)).

To prove it, extend a basis of degree-(9-i) plane evaluations on the indicated point set to ambient forms and multiply by the product of the preceding i-1 plane equations. The degree is eight, previous blocks vanish, and the product is nonzero at every point of the current off-L block. For i=1 use a basis on all B1. Evaluation independence follows successively from the first block to the ninth.

Using the guaranteed ranks in section 2,

    H_A(8) >= 30 + 25 + 22 + 18 + 14 + 7 + 5 + 3 + 1 = 125.

If TWO of the thirteen poor planes through L have nonconic nine-point complements, choose those two in slots six and seven. Their degree-three and degree-two ranks are at least 8 and 6 instead of 7 and 5, giving H_A(8)>=127, contradiction. Thus **each five-secant has at least twelve poor-plane complements supported on conics, and at most one not supported on a conic.** This is a new restriction on the geometry of every five-secant, not an assumption about a dense plane.

## 4. Conic-complement incidences contradict global density

For a poor section U let j=m4(U) and k=m5(U) count its four- and five-secants. Let g be the number of its five-secants with conic-supported nine-point complement (good), and b=k-g the others (bad). Section 3 gives sum_U g >= 12 n5 and sum_U b <= n5, where n_i counts global lines of mass i. There are 4968 poor sections.

If k=0, A122's complete dense zero-five exclusion gives j<=10. If g>=1, fix a good five-secant L. Every other four- or five-secant has at least three points of the conic complement, so its line is a component of that conic. There are at most two such other lines. Moreover k=3 is impossible in this good case: the two other five-secants must be the two conic components, and their union with L contains all 14 points of U. A concurrent triple is already excluded by A122. A nonconcurrent triple of five-secants covering 14 points must have exactly one selected triangle vertex (15 minus the number of selected vertices), also excluded by A122. Thus k=1 with j<=2, or k=2 with j<=1.

Put score=39j+140k. A good plane has score<=218 for k=1, or <=319 for k=2. Consequently 2 score<=780-71g. A plane with all bad five-secants and k>=1 obeys 6j+10k<=binom(14,2)=91 by counting pairs; hence

    2 score <= 1183+150k <= 780+554k.

The last inequality follows from k>=1 (indeed 403<=404k). Including k=0 yields, uniformly over all poor planes,

    2 score(U) <= 780 - 71 g(U) + 554 b(U).

Summing gives

    2 sum_U score(U) <= 780*4968 - (71*12-554)n5
                       <= 780*4968 = 3,875,040.

On the other hand global pair and triple counts give (as in A122)

    n3+4n4+10n5=17976,
    n2=6n4+20n5-22302 >= 0.

Every four-secant occurs in 14 poor planes, every five-secant in 13. Therefore

    sum_U score(U) = 546 n4+1820 n5
                  = 91(6n4+20n5)
                  >= 91*22302 = 2,029,482.

Twice this is 4,058,964, strictly greater than 3,875,040. Contradiction. This proves the global cap-five exclusion, including cap at most four, conditional on the three previously established local A122 exclusions. No assumptions about the as-yet-unresolved exactly-two/three-selected-vertex triples or the two-five-/one-five-dense geometries enter the proof.

## 5. Scope, replay, and immediate next step

The new result closes global cap five as an entire branch of the simple dual-pair problem. It is not a classification of arbitrary blocking sets, and does not apply the global cap-five local CSP exclusions to a pair with a six-secant. The only surviving global maximum is six, by A91's upper bound. The mass-221 original problem remains open: there is also the residual six-secant branch and other excess values.

Replay from the dossier directory: python3 sims/rich_hilbert25.py. Local complete finite output: 146 large smooth cubic embeddings, 16/13/3 numerical h-vectors for B/X/Y, all coverage and incidence assertions PASS. [Lean scalar checks](../sims/RichHilbert25.lean) (Lean 4.36.0-rc2) eight declarations PASS, two axiom-free and six propext/Quot.sound. The elliptic embedding theorem, Hilbert plateau proof and prior A122 searches are not claimed kernel-formalized. The curve enumeration uses standard short Weierstrass and degree-three linear-system theory, including nonflex embeddings, not an unverified small-cubic classification. External priority and independent review remain pending. The authoritative minimum interval and verified solution count do not change.
