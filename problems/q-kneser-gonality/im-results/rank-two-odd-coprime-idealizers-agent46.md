# Odd coprime idealizer theorem for canonical rank-two paired extensions

Agent 46, 2026-12-04. Analytic companion to [the rank-two reduction](rank-two-semifield-paired-extension-agent46.md). Independent review and scoped priority pending. No unrestricted gonality conclusion.

Let q be even, K=F_(q^d), ell:K->F_q with ell(1)=1, and X=ker ell. For any compatible extra graph N in the fixed-high canonical paired core, the rank-two reduction yields a 2d-dimensional nonsingular F_q-subspace S=L_N of M_2(K), with

    I in S, S intersect K I = F_q I, tr(S) subset X.

In fact the following holds for any nonsingular F_q-subspace with exactly these properties and dimension 2d, independently of the paired shear.

**Theorem.** The left and right idealizers of S, even when defined inside End_Fq(K^2), are fields of respective sizes q^a,q^b, where a,b are odd divisors of d and gcd(a,b)=1. In particular if d is a power of two both idealizers are exactly F_q. If one idealizer has size q^r>q, then in a K-basis it has the form diag(c,c^(q^s)), c in F_(q^r), with gcd(r,s)=1. Writing ell(z)=Tr_(K/F_q)(h z), its existence requires Tr_(K/F_(q^r))(h)=1.

Proof. The identity belongs to S, so any left/right idealizer element lies in S, hence is K-linear. Every nonzero element is invertible, acts bijectively on S by multiplication on the relevant side, and its inverse belongs to the idealizer. These finite division rings are fields, by the little Wedderburn theorem, and their dimensions over F_q divide dim S=2d.

Suppose an idealizer contains F_(q^2). Choose c in that subfield but not F_q, with representing matrix P. If P is scalar then P in S contradicts the scalar-line condition. Otherwise its minimal polynomial over K equals its degree-two irreducible polynomial over F_q: the latter annihilates P, and a degree-one minimal polynomial would make P scalar. Its characteristic polynomial is consequently the same polynomial. The matrix trace tr(P)=c+c^q is a nonzero element of F_q (the quadratic extension is separable in characteristic two). But P in S implies ell(tr(P))=0, whereas ell is the identity on F_q. Contradiction. Thus a,b are odd, and since they divide 2d they divide d.

Let an idealizer subfield have size q^r, r odd and dividing d. Over K it is simultaneously diagonalizable, since a generator has separable minimal polynomial dividing T^(q^r)-T. After a choice of basis and field parameter, its representation is diag(c,c^(q^s)). Equality of the two characters on any subfield larger than F_q would produce forbidden scalar matrices; therefore gcd(r,s)=1. Since ell vanishes on the matrix traces, putting h_r=Tr_(K/F_(q^r))(h) gives Tr_(F_(q^r)/F_q)(h_r(c+c^(q^s)))=0 for every c. Trace nondegeneracy and Frobenius invariance force h_r fixed by q^s, hence in F_q. Finally ell(1)=1 and r odd imply h_r=1.

For the coprimality assertion, suppose a and b have a common divisor r>1. It is odd. Choose subfields of size q^r in the two idealizers, denoted P_c and Q_c for c in E=F_(q^r). Both representations have two distinct Frobenius characters over K, by the scalar-line condition. Regard S as an E-vector space by left multiplication by P_c. Fix a generator c of E/F_q. Right multiplication by Q_c is E-linear, and satisfies the separable minimal polynomial of c over F_q, which splits over E. Its eigenspaces therefore decompose S. An eigenvector A in the eigenspace corresponding to c^(q^i) satisfies

    A Q_c = P_(c^(q^i)) A.

If A is nonzero it is invertible, so the two matrices on either side are similar after cancellation of A. The unordered pair of two Frobenius exponents of Q must therefore equal the pair for P translated by i modulo r. There is at most one such i: a nontrivial translation stabilizing a two-element subset would exchange its two elements and have order two, impossible for odd r. Consequently only one eigenspace is nonzero, and the displayed intertwining identity holds for all A in S. Taking A=I gives Q_c=P_(c^(q^i)); hence every A commutes with the same nonscalar diagonalizable matrix having two distinct eigenvalues in K. Its centralizer in M_2(K) is K-conjugate to the entire diagonal algebra, of F_q-dimension 2d. Since dim S=2d, inclusion forces equality. The diagonal algebra contains nonzero singular matrices, contradiction. QED.

## Consequences for semifield constructions

The rank-two representation uses a nucleus of degree d, through scalar multiplication on K^2. The two other nuclei have dimensions a and b (left and right idealizers of the matrix code); they must be odd and coprime. This obstruction is invariant under isotopy and the rank-two placements in a Knuth orbit: whenever the degree-d nucleus is used for the scalar field, the other two dimensions must satisfy the theorem. The center is F_q, because the scalar intersection is only F_q and the common idealizer degrees are coprime.

In particular the new family of Micheli and Papikian, *New semifields from Drinfeld modules*, arXiv:2612.03134v1, submitted 2026-12-02, [Theorem A and section 4.1](https://arxiv.org/abs/2612.03134), has nuclear parameters (2d;2,1,d;1) for every even d>=4. Its degree-two nucleus excludes EVERY rank-two placement of this family from the canonical paired-core reduction, before testing the additional shear. The same argument excludes the characteristic-two degree-eight family of their Theorem B when its degree-four nucleus is used: the remaining dimensions are 1 and 2, from the stated multiset {1,2,4}. (Theorem B itself requires q>=3.) No priority claim is made for the source family's construction.

For d=6 the only allowed ordered other-nucleus pairs are (1,1),(1,3),(3,1). For d=4,8,16,... they must both be trivial, so future rank-two searches should prioritize semifields with trivial other nuclei. This is a general obstruction on the maximum matrix spaces arising from paired-compatible graphs, not an exclusion of all rank-two semifields or of arbitrary paired cores. No literature-wide novelty assessment is claimed.
