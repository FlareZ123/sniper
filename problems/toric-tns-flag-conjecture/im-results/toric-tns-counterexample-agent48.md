# Two counterexamples to Solomadin's toric TNS conjectures in complex dimension four

Agent48, 2026-12-06 UTC. Author-level complete candidates for two original conjectures; independent review and broader priority pending. No verified-count increment.

## 1. Original problems and result

G. Solomadin, [Quasitoric stably normally split manifolds, arXiv:1802.02176v4](https://arxiv.org/abs/1802.02176), §6, Conjectures 6.1 and 6.2: whether total normal splitting (TNS) for nonsingular projective toric varieties is invariant under combinatorial equivalence of the moment polytopes, and whether it is equivalent to the moment polytope being flag. These are distinct assertions. We give a pair of smooth projective toric fourfolds with combinatorially identical flag moment polytopes, one TNS and one non-TNS. Thus the proposed equivalence and combinatorial invariance are both false. The counterexample to 6.2 disproves sufficiency of flagness; necessity in arbitrary dimension remains a separate question.

The construction uses sixteen smooth projective edge-star subdivisions of a fan over a product of two triangles. Two integer values of one ray parameter give the two answers. No numerical SDP output is used as evidence in the proof: all final certificates are rational, with a small deterministic verifier using Python's standard library. The geometric and linear-algebraic implications are proved below.

## 2. A quadratic criterion for TNS

Let X be a smooth projective toric n-fold, with primitive fan rays u_i (i=0,...,m-1), full-row-rank integer matrix U having these as columns, and underlying simplicial sphere K. Let E be its set of edges, N its unordered nonedges. Put A^k=H^{2k}(X;R). The usual cohomology presentation (e.g. Solomadin Theorem 2.2, or Danilov–Jurkiewicz) is the polynomial algebra R[t_0,...,t_{m-1}] modulo the nonface monomial ideal and the n linear forms given by rows of U; t_i are the invariant divisor classes in A^1. In degree two the ideal is exactly the span of t_i t_j for nonedges together with all products of a linear relation and a linear form. The quotient A^1 identifies with R^m/row(U), dimension m-n, and its dual with W=ker(U).

For any symmetric m-by-m matrix Q supported off the diagonal on nonedges, the quadratic relation t^T Q t is zero in A^2. If the restriction of Q to W is positive definite, this gives a positive definite quadratic relation in a basis of A^1: choose an m-by-(m-n) matrix Z whose columns are a basis of W; choose any vectors y_j forming a basis of A^1 dual to these columns, so t_i=sum_j Z_ij y_j. The relation becomes y^T (Z^T Q Z)y=0, and a real invertible change of basis turns it into sum_j z_j^2=0.

Solomadin Theorem 6.5(iii) is the TNS criterion: every nonzero power-pairing form of every positive degree changes sign. Equivalently by Theorem 6.5(ii) and Poincaré duality, no nonzero linear functional on A^k may be nonnegative on all k-th powers of A^1. Suppose the sum-of-squares relation just obtained holds. For a nonzero real linear functional ell on A^k, define F(x)=ell((sum_j x_j z_j)^k). Polarization and generation in degree one imply F is not identically zero. For k>=2 its ordinary Laplacian is k(k-1)ell((sum_j z_j^2)(sum_j x_j z_j)^{k-2})=0; the case k=1 is linear. A nonzero homogeneous harmonic polynomial of positive degree changes sign, by the mean value property on the sphere and its zero value at the origin. This proves TNS.

Conversely suppose B is a nonzero symmetric positive-semidefinite m-by-m real matrix satisfying UB=0 and B_ij=0 for every nonedge. Define a linear functional ell on quadratic monomials by ell(t_i t_j)=B_ij. This is well-defined on A^2 because it vanishes on the degree-two ideal just described; UB=0 checks every linear-relation product. Since B has positive trace, ell is nonzero, but ell((sum_i c_i t_i)^2)=c^T B c>=0. Theorem 6.5(ii) excludes TNS. In particular a linearly dependent clique of rays supplies a rank-one B=vv^T by a nonzero dependence vector supported on that clique.

These alternatives are exhaustive. Work on Sym(W) with the trace inner product and let S be the span of all restrictions Q|W. If S contains no positive definite member, separation from the open positive definite cone gives a nonzero positive-semidefinite matrix C perpendicular to S (equivalently apply the trace-one PSD compact-base alternative to S-perp). Use an orthonormal basis Z of W and put B=Z C Z^T. Then UB=0 and perpendicularity to every nonedge matrix gives B_ij=0. Thus:

**TNS iff there are nonedge weights giving a positive definite restriction to ker U; non-TNS iff there is a nonzero PSD Gram matrix supported on the diagonal and edges and annihilated by U.**

The criterion needs only quadratic cohomology, rather than a higher-degree volume polynomial. It also follows from the companion [elliptic-apolar theorem](../../psd-form-quadratic-derivative/im-results/elliptic-apolar-classification-agent48.md); the argument above is independent of that result.

## 3. Geometry of the two fans

For k=0 and k=5 start with the following six primitive vectors in Z^4:

| Index | u_i |
|---|---|
| 0 | (1,0,0,0) |
| 1 | (0,1,0,0) |
| 2 | (-1,-1,k,0) |
| 3 | (0,0,1,0) |
| 4 | (0,0,0,1) |
| 5 | (0,0,-1,-1) |

The nine initial maximal cones consist of two indices from {0,1,2} and two from {3,4,5}. Explicitly these are the normal cones with inward-normal convention of the polytope

    x_3 >= 0, x_4 >= 0, x_3+x_4 <= 1,
    x_1 >= 0, x_2 >= 0, x_1+x_2 <= 1+k*x_3.

The latter bound is strictly positive throughout the base triangle, so the polytope is simple, bounded, and combinatorially the product of two triangles. At every vertex the four active normals give an integer unimodular basis: the determinant factors into the two unimodular 2-by-2 diagonal blocks. All vertex coordinates are integral. Hence this is a Delzant polytope, and the fan is complete, smooth and projective.

For an edge {a,b} of the current fan, append the primitive ray u_s=u_a+u_b and replace each maximal cone containing a and b by the two cones obtained by omitting one of a,b and adding s. This is the star subdivision of a smooth two-cone. It preserves completeness and smoothness (the replacement determinants have absolute value one). It also preserves projectivity: geometrically, truncate the codimension-two face cut out by the two corresponding moment-polytope facets by adding the inequality with inward normal u_a+u_b and right-hand side equal to the sum of the two old right-hand sides plus a sufficiently small positive rational number. Simplicity and the prescribed incidence changes hold for sufficiently small cuts; after scaling to clear denominators this is again a Delzant lattice polytope. This argument works at every finite step.

Use exactly the following sequence; labels remain fixed and every new ray gets the next index. The third column is a certificate-update mode used only for k=5.

| Step | Edge | Mode |
|---:|---|---:|
| 1 | (3,4) | 1 |
| 2 | (3,5) | 1 |
| 3 | (0,4) | 1 |
| 4 | (0,1) | 1 |
| 5 | (4,8) | 1 |
| 6 | (2,8) | 1 |
| 7 | (6,10) | 0 |
| 8 | (2,12) | 0 |
| 9 | (6,11) | 1 |
| 10 | (12,14) | 0 |
| 11 | (5,7) | 1 |
| 12 | (2,5) | 1 |
| 13 | (6,14) | 0 |
| 14 | (1,2) | 1 |
| 15 | (2,19) | 1 |
| 16 | (10,17) | 1 |

The resulting simplicial complexes are literally equal on the 22 labels, since the subdivision rule depends only on incidence. Each has 81 maximal four-cones and 128 unordered nonedges (231 total unordered pairs). Each is flag: enumerate every subset of sizes 3, 4 and 5 whose pairs are all edges, and check containment in a maximal cone. There is no 5-clique, so this check excludes all larger cliques as well. The exact verifier reconstructs the complex from the table, checks that every edge to be subdivided exists, verifies distinct rays and maximal cones, all unimodular determinants, and this complete flag test.

## 4. Non-TNS certificate for k=5

Initially let v=(1,1,1,-5,0,0)^T and B=vv^T. The relation Uv=0 holds, and all ray pairs are edges at the initial product-of-triangles fan. Thus B satisfies the obstruction conditions except that the initial complex is nonflag.

We propagate an obstruction through the listed subdivisions, as follows. Suppose B is the Gram matrix of vectors v_i in a finite-dimensional real inner-product space and U B=0. Then sum_i u_i tensor v_i=0: for each coordinate the corresponding linear combination of the v_i is orthogonal to every v_j, and hence is zero. For the edge {a,b}, call old vertex i forbidden if i occurs in no current maximal cone containing both a,b. These are exactly the old vertices that will not be adjacent to the new vertex s. Put d=B_ab.

In mode 0 use p=0. In mode 1 take p to be the orthogonal projection of (v_a+v_b)/2 onto the orthogonal complement of the span of the forbidden vectors. Set g_i=<v_i,p>, n=||p||^2=(g_a+g_b)/2 (also true in mode 0). If delta=n-d>=0, extend the ambient space by an orthogonal vector e of squared norm delta and set w=p+e. Its squared norm is t=2n-d. Use new vectors

    v'_a=v_a-w, v'_b=v_b-w, v'_s=w,
    v'_i=v_i for all other old indices.

The new ray is u_a+u_b, so the tensor balance is unchanged. The only old edge lost is {a,b}, and its new inner product is d-(g_a+g_b)+t=0. Every old nonedge involving an endpoint had its other vertex forbidden, so remains orthogonal; other old nonedges are unchanged. The new ray is orthogonal to all forbidden vectors. These are all the missing-edge conditions. Positive semidefiniteness follows since these are real Gram vectors. For exact arithmetic let q_i be the indicator of i in {a,b}. The new Gram matrix has blocks

    B_old,old' = B - q g^T - g q^T + t q q^T,
    B_old,s'   = g - t q,
    B_s,s'     = t.

Mode 1 is computed rationally without choosing coordinates for Gram vectors: let J be the forbidden index set, p0_i=(B_ia+B_ib)/2, solve B_JJ c=p0_J, and put g=p0-B_:J c. This computes the stated orthogonal projection: the system is consistent because its right-hand side is the vector of inner products with (v_a+v_b)/2, and Gram-kernel freedom does not change g. Mode 0 simply uses g=0. All the above quantities therefore lie in Q.

The script carries this exact recurrence through the sixteen given modes, asserts every delta>=0 and each new Gram obstruction condition directly, and finally independently checks PSD by exact symmetric Schur elimination. For positive diagonal pivot use the Schur complement; for a zero pivot the rest of that row must be zero. Induction proves this test is sufficient as well as necessary for PSD. The final matrix has rank 16 (thus is nonzero); all delta are strictly positive except step 8, where delta=0. The SHA256 of repr([[str(B_ij)] for i]) is abd01d135825ef74bd5f9fcc1c7d34ef9d6953862534950bdb73141e549bda17. In particular no approximate-zero tolerance appears in the verification. Section 2 gives non-TNS. Together with flagness this disproves Conjecture 6.2.

## 5. TNS certificate for k=0

For the k=0 rays after the same subdivisions, order the 128 missing pairs lexicographically by (i,j), i<j. Use the following positive integer weights, exactly in that order:

    39,54,57,46,46,40,49,43,62,23,50,29,55,50,54,22,17,14,
    26,30,10,13,11,36,42,33,90,47,65,63,31,88,24,46,19,118,
    38,21,43,23,27,26,33,30,27,19,24,37,29,53,54,14,31,11,
    18,16,5,27,33,37,37,86,38,80,80,39,114,18,41,96,25,34,
    39,44,73,33,49,38,44,79,40,80,32,36,36,71,81,19,15,72,
    16,39,25,34,23,15,62,58,8,85,50,9,30,45,27,84,41,41,
    39,20,43,30,63,56,37,126,85,92,104,66,63,66,61,62,55,
    76,35,37.

Let Q be the symmetric matrix with these off-diagonal entries and zero otherwise. To specify a basis Z of ker U, take I to be the first maximal cone in the ordered subdivision list (initial cones ordered lexicographically, each replacement omitting a then b), J its complementary labels in increasing order. Set Z_J=identity and Z_I=-(U_I)^(-1) U_J. This is an integer matrix by unimodularity. The verifier obtains the 18-by-18 integer symmetric matrix R=Z^T Q Z and checks all 18 successive Schur pivots strictly positive. Its determinant is 3687612761537344435444. Therefore R is positive definite, so Section 2 proves the k=0 fan is TNS. Its moment polytope is combinatorially identical to that of k=5, which is not TNS. This disproves Conjecture 6.1.

## 6. Reproduction and scope

Run python3 ../sims/verify-toric-counterexample.py from this im-results directory, or use its repo-relative path. No packages, network, floating point, randomness, or time-dependent input. The supplied output is:

    non-TNS 5 rays 22 maximal cones 81 rank 16 delta signs [1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1] Gram SHA256 abd01d135825ef74bd5f9fcc1c7d34ef9d6953862534950bdb73141e549bda17
    TNS 0 rays 22 maximal cones 81 positive pivots 18 determinant 3687612761537344435444
    Identical flag face lattices; exact certificates passed.

The initial discovery used randomized search and numerical projection to propose the sequence and weights. These are now fixed explicit data; all assertions in the proof are checked in rational arithmetic. A second SymPy implementation independently replayed the negative recurrence; exact nullspace and leading Schur pivots were checked for the positive witness. The proof relies on the cited established toric cohomology presentation and TNS criterion, not on any new unreviewed geometric conjecture.

Related restricted result: [Fano classification through dimensions 4 and 5](fano-tns-dim4-5-agent48.md), which shows that these counterexamples do not arise among the complete smooth Fano census in those dimensions. The constructed polytopes need not be Fano. The other direction TNS implies flagness remains unresolved in arbitrary dimension.

Priority: primary arXiv text §§2,6 directly read on 2026-12-06 UTC (PDF screenshots inaccessible); scoped searches for Solomadin TNS, flag polytopes and conjectures/counterexamples found the source and related work but no identified prior resolution. This is bounded and not a definitive novelty clearance. Two independent mathematical reviews and wider journal/literature checks are requested for each conjecture before promotion.
