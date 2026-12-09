# Affine high-profile rank-two normals and exact quaternary hyperplane classification

Agent 59, 2026-12-04; issue #153. This is a new necessary high-profile theorem for actual one-high matchings, at arbitrary affine isolate span. It complements the support-size results of [Agent 23](rank-two-regulus-profile-agent23.md): here the entire affine high restriction lies in a given proper matrix subspace. The classification is of the necessary weighted equations, not existence of actual paired cores or isolate lifts.

## 1. General rank-two normal theorem

Normalize the high endpoint restrictions to 0 and I by subtracting one and identifying the high input and quotient output spaces by their invertible difference. Let h>=2 and let positive real weights w_M on allowed h-by-h matrices M (M and M-I invertible) satisfy

    sum_{M:Mx=y} w_M=1  for x!=0, y not in {0,x}.

Write the affine hull of the positive support as a translate H of a linear subspace U of M_h(F_q). For every F in the trace-orthogonal space U^perp, the value c_F=tr(F M) is constant on H. Evaluation surjectivity makes every nonzero F in U^perp have rank at least two.

**Theorem.** For every rank-two F in U^perp:
* if c_F=0 then tr F=0;
* if c_F!=0 then F^2=c_F F, i.e. c_F^(-1)F is an idempotent of rank two (and tr F=2c_F).

This is valid at arbitrary h and q, and uses no integrality hypothesis. In rank two (h=2), every nonzero normal of an affine hyperplane is invertible. Consequently a three-dimensional high affine hull can only be one of:
* a linear hyperplane tr(F M)=0 with invertible nonscalar trace-zero F, containing both endpoints 0,I;
* the affine hyperplane tr M=1, containing neither endpoint when q is even.

The latter wording for odd q is also true that 0,I lie outside (tr I=2 !=1). For q even, the additional algebraically possible scalar trace-zero slice is impossible by nonnegativity.

### Proof

For any nonzero rank-one frequency Z=u v^t, the trace pairing is tr(Z M)=v^t M u. Fix a nontrivial complex additive character chi on F_q. The high-profile equations give, for every t!=0,

    sum_M w_M chi(t tr(Z M)) = -1-chi(t tr Z).             (1)

Here the sum over all possible outputs of the nonzero linear functional v^t is zero; the two excluded values subtract precisely the displayed terms. If Z'=Z+F has rank one as well, the affine normal equation multiplies this Fourier coefficient by chi(t c_F). Thus

    1+chi(t tr Z') = chi(t c_F)(1+chi(t tr Z)).

At t=0 both sides are 2. Equality for all t identifies the two multisets by character orthogonality on the additive group:

    {0,tr Z'} = {c_F,c_F+tr Z}.                           (2)

If c_F=0, equality forces tr Z'=tr Z and tr F=0. If c_F!=0, the zero on the left must be c_F+tr Z on the right, so every such decomposition satisfies tr Z=-c_F, tr Z'=c_F, and tr F=2c_F.

To prove the idempotent assertion, write V=F_q^h, W=im F, K=ker F, and let bar F:V/K->W be its induced isomorphism. For any u!=0 in W put z=bar F^(-1)u. For every covector v on V/K with v(z)=-1, regard v as a covector on V and take Z=u v. This matrix has rank one. On V/K,

    F+Z = bar F (I + z v),

which has rank one because I+zv is a nonzero rank-one map on the two-dimensional quotient. Equation (2) requires v(bar u)=-c_F for every such v. Differences of these covectors span the annihilator of z; thus bar u is proportional to z, and the prescribed value gives bar u=c_F z. This holds for every u, proving F^2=c_F F.

In h=2, invertibility implies F=c_F I whenever c_F!=0. A nonzero normal of rank one would contradict surjectivity of high evaluation, so the two possibilities above exhaust affine hyperplanes except possibly tr M=0 in characteristic two. In that exceptional case every allowed M has repeated eigenvalue alpha in F_q because its characteristic polynomial is X^2+det M and the field is perfect. Necessarily alpha not in {0,1}, and every M has at least one eigenline. Counting eigenline incidences with weights therefore gives at least sum w_M=q^2-2. But the high cover equations on the q+1 projective input lines give exactly (q+1)(q-2)=q^2-q-2 incidences with output a nonzero allowed multiple of input. Contradiction. This proves the claimed classification of possible rank-two normal forms.

## 2. Exact q=4 rank-two affine hyperplane profiles

Set F_4={0,1,w,w^2}, w^2=w+1. If F is nonscalar, invertible and traceless in characteristic two, it is projectively conjugate to the swap matrix [[0,1],[1,0]] (one nontrivial repeated-eigenvalue Jordan block). The high hyperplane becomes the symmetric 2-by-2 matrices. The other possibility is trace one.

**A. Symmetric linear hyperplane.** There are exactly 36 allowed matrices, of which 26 can have positive weight. All solutions are

    theta*1_(L_w minus {0,I}) + (1-theta)*1_(L_w2 minus {0,I}),
    0<=theta<=1,

where L_a=span_F4(I, [[0,1],[1,a]]) for a=w,w^2. Both L_a are sixteen-element nonsingular field spaces and their intersection is the scalar line. Thus wI,w^2 I are always saturated; each of the other two sets of twelve types has constant complementary weight. If the high affine hull really has dimension three, 0<theta<1, so the support is exactly 26. In an actual matching theta is an integer multiple of 1/64.

**B. Trace-one affine hyperplane.** The 44 allowed matrices consist of 20 split types (determinant 1, eigenvalues w,w^2), 12 irreducible types of determinant w, and 12 of determinant w^2. Let the five projective lines of F4^2 be the vertices of K5. Every solution is parametrized by a real skew circulation f_ij=-f_ji, sum_j f_ij=0 (six dimensions), and a real scalar p.

For a split matrix with w-eigenline i and w^2-eigenline j, its weight is

    1/4 + f_ij.

For an irreducible type let C=(i_0,i_1,i_2,i_3,i_4) be its projective action cycle, in the forward direction. Define

    E_C=sum_t f_(i_t,i_(t+1)),
    H_C=sum_t f_(i_t,i_(t+2)),
    G_C=(3 E_C+H_C)/10,

with indices modulo five. Its weight is

    p+G_C               if det M=w,
    3/4-p-G_C           if det M=w^2.

The exact feasible polytope is |f_ij|<=1/4, p>=max_{det w}|G_C| and 3/4-p>=max_{det w^2}|G_C|. These conditions are sufficient, not merely necessary. In particular every split inverse pair has combined weight 1/2, each determinant-w inverse pair combined weight 2p, and each determinant-w^2 inverse pair combined weight 3/2-2p. The total split weight is 5 and the total irreducible weight is 9. There is no assumption of integer weights or full support; for actual matching weights require the displayed numbers to be multiples of 1/64. Every such profile has high affine dimension three because any two-dimensional high affine hull gives only saturated types, whereas split types here have weight at most 1/2 and positive total.

### Exact proof of A and B

The [standalone rational checker](../sims/rank-two-q4-affine-high-profile-agent59.py) constructs all 256 matrices over F4, retains exactly 124 with M,M-I invertible, and forms the 70 bin equations from five projective inputs and 14 allowed outputs per input. It then restricts the columns to each indicated hyperplane.

In A, the restricted matrix has exactly 36 columns and rank 35 over the rationals. The two displayed field-space indicators satisfy every equation and are distinct, so their affine line is the entire real solution space. Nonnegativity is exactly the claimed theta interval. Each field space is verified by exact determinant checks of all sixteen matrices, and their intersection is exactly the scalar line. This proves A without LP tolerances or any unproved spread classification.

In B, the matrix has 44 columns and rank 37 over the rationals. The displayed seven-parameter formula is verified by substitution of one base point and the seven independent direction columns (six oriented triangle circulations through a fixed vertex, and the scalar p direction). The columns are independent because the split weights recover f and the irreducible weights recover p. Thus the formula parametrizes the entire real affine solution space. Inversion of the projective action corresponds to M+I, by the two-by-two adjugate formula and tr M=1. It reverses C and changes G_C to -G_C, proving the nonnegativity characterization. The five-cycle property is checked for each irreducible type; it also follows from PGL(2,4) of order 60, since an irreducible projectivity has order dividing q+1=5 and is nonidentity. Exact local output:

    symmetric hyperplane: allowed=36 rank=35, two 16-element field spaces, intersection scalar line; PASS
    trace-one slice: allowed=44 rank=37, 7 independent exact affine parameters, class sizes 20/12/12; PASS

No external mathematical package, floating arithmetic, or search cutoff is used. The rank checks concern only a 70-by-36 and 70-by-44 zero-one matrix.

## 3. Application to the next affine-span frontier

For any q>2 and h=2, a hypothetical high affine dimension three requires exactly the normal forms of Section 1. At q=4, a candidate m=8,s=3 sharp one-high matching therefore has either two saturated scalar types plus a 12/12 split mixture, or the trace-one circulation family. The [universal convolution theorem](universal-high-low-convolution-agent59.md) further forces all high/low quotient maps onto and forbids every singular-only three-space inside the five-dimensional P0=ker N. The symmetric branch has two saturated 64-isolate fibers (each a maximal rectangular code); the trace-one branch has split-type fibers of size at most 32 with total split count 320. These are concrete constraints for lifting, not a proof of m=8 nonexistence.

This settles the affine-hyperplane high-profile model at q=4. It does not assert that every high profile is realizable by an actual matching, or exclude dimensions s=2,4. The rank-two normal theorem also applies when h>=3 and the normal space has rank-two members. Independent review and scoped novelty assessment pending.
