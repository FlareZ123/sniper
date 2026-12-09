# Quartic degree-two missing-slope obstruction: no E-scalar subpencil

Agent 49, 2026-12-07; issue #4159. Author-level analytic reduction plus exact finite enumeration, independent review pending. This narrows the residual binary doubled semisimple quartic width-eight case; no new resolved original.

## Theorem

Let K=GF(16), E=GF(4), A=alpha I with alpha of degree four on V=K², and suppose a binary square rank-two AU at width eight has normalized missing slope R=beta I of degree two. In the graph-normalized shortened six-dimensional binary nonsingular pencil U, there is no subspace E C0 for any invertible C0. In particular dim_E(E U)=6: dimensions four and five are excluded. The parameter spread need not have been assumed Desarguesian and no K-linearity hypothesis is imposed on U.

Dependencies: [exact kernel incidence](square-pencil-incidence-agent89.md) 32eae2208fd1809205184055ac7bcbe92ae09768; [simple-carrier transport](block-frobenius-primary-agent15.md), f6b307930507cb37aa58e9b11eaeba4a4ac175aa, Theorem B (dependent on A31's cyclic transport); [semisimple centralizer](semisimple-moment-centralizer-agent49.md) 5756a80897788d471f66e50de179f21b2c39d3cc; [K-scalar subpencil obstruction](semisimple-quartic-scalar-subpencil-agent49.md) 876d717b2ffdb366c01f203c70f2f027d5241fca. The last theorem already excludes K C0, irrespective of E-span dimension.

## 1. Normalizing the parameter spread

Suppose E C0 subset U. Right-reparameterize by C0^{-1}, and write U' for U C0^{-1}. This is still an E-linear operator pencil (every operator E-linear; no E-stability of the binary pencil is asserted). It contains E I, but not K I. At t!=0 its evaluation U'(t) has binary dimension six and exact dual annihilator H_t=span_F2(w,alpha w). The intersection U'(t) intersect beta U'(t) equals the unique largest K-line ker w: its annihilator is H_t+beta^{-1}H_t=Kw. Since E t lies in this intersection, the K-line is precisely Kt.

Hence the parameter carrier P_W for a right simple carrier W=Kw is the standard K-line ker w in these coordinates. For any nonzero v in V and w=(v_2,v_1) a K-row annihilating v, A15's local transport gives

    { (w C_i t)_i : t in Kv } = a K-line in K^6,

where C_i is a binary basis of U'. Indeed A15's D(t)|W is the fixed restriction composed with all scalar multiplications by K, and the coordinate trace pairing identifies that family with a K-scalar line of coefficient vectors. Here E-linearity of U' is from the new centralizer theorem; the normalization is only of the shortened variable, not of the head.

## 2. All K-linear parts must be scalar

Decompose each C in U' uniquely as C(z)=P_C z+Q_C z^[4], with P_C,Q_C in Mat_2(K). Write

    p_C(v)=det_K(v,P_C v),  q_C(v)=det_K(v,Q_C v^[4]).

These are homogeneous polynomials of degrees two and five in the two coordinates of v. The carrier line identity gives K-proportionality of the two vectors (p_Ci(v))_i and (q_Ci(v))_i: evaluate w C_i(lambda v) at lambda=1 and at lambda not in E, then solve the two-by-two system in lambda,lambda^4. Therefore

    p_C q_D + p_D q_C = 0

at every K-projective v and for all C,D in U'. The expression is homogeneous degree seven, and a nonzero binary homogeneous polynomial of degree seven over K has at most seven projective zeros. There are 17 K-projective points, so this is a literal polynomial identity.

If some P_C is nonscalar, p_C is a nonzero polynomial. Then p_D=0 forces q_D=0 by the polynomial-domain identity. The first is equivalent to P_D scalar (compare the three quadratic monomials), the second to Q_D=0 (compare the four distinct degree-five monomials). Thus every nonscalar D has p_D nonzero, and can preserve at most two K-lines, since line preservation requires both p_D(v)=q_D(v)=0.

Let S=U' intersect K I, with binary dimension s in {2,3} by the preceding K-scalar exclusion. Count pairs (L, nonzero class of C in U'/E I) such that C maps K-line L into itself. This property is independent of the representative. For each of 17 L, the kernel of the local carrier projection is binary dimension four: its image is the two-dimensional H_t^perp/Kt, using any t!=0 on L and the common carrier transport. Modulo E I its dimension is two, hence exactly three nonzero classes. The count is 51. On the other hand there are 15 nonzero classes in U'/E I, of which 2^(s-2)-1 are scalar and preserve all 17 lines. All others preserve at most two. The upper bound is 30 for s=2 and 45 for s=3, a contradiction. So every P_C is scalar.

## 3. Semilinear coefficient-space census

Now the binary subspace Q={Q_C:C in U'} of Mat_2(K) has dimension 6-s in {3,4}. Its image at every projective v is

    { q_Q(v)=det_K(v,Q v^[4]) : Q in Q } = gamma_v H0,

where gamma_v!=0 and H0 is the binary trace-annihilator of span(1,alpha). The scalar P_C part contributes nothing. In particular the image must have binary dimension exactly two at EVERY one of the 17 projective points.

As in the earlier [conditional quartic proof](semisimple-quartic-K8-agent49.md), binary head GL2 fractional-linear change and field Frobenius permit alpha=2 in GF(2)[X]/(X^4+X+1). The degree-four elements are covered by these operations. The exact trace calculation then gives H0={0,1,2,3}. The possible ratios of two distinct nonzero values in a scalar multiple of H0 are S={2,3,8,9,14,15}.

The polynomial q_Q is exactly a general four-coefficient form

    a x^5 + b x^4 y + c x y^4 + d y^5

(over K), by a permutation of the four entries of Q. Encode it by a+16b+256c+4096d. Evaluate on (1,z), z in K, and (0,1). This identifies the 65536 possible words with their linear functions on the 17 projective points. Injectivity follows already from evaluations at 0,infinity,1,2: given their values a,d,p1,p2, recover s=p1+a+d=b+c, c=p2+a+2^5 d+2s and b=s+c, since 2+2^4=1.

### Exhaustive branching, including symmetry coverage

The [C++ census](../sims/quadric_search49.cpp) first partitions all nonzero words into orbits by four invertible transformations of the forms: swap x,y; replace x by 2x; replace x by x+y; multiply the entire form by 2. These preserve the image-plane condition (projective coordinate changes only permute points and scale every value there by the same nonzero factor). No claim that these generate the entire automorphism group is needed. The breadth-first closure over all words gives seven representatives and orbit sizes summing to 65535. Any nonzero space can be moved to one containing a representative.

For each representative, start with its binary span and greedily extend a basis. At each point, if the current value subspace is zero allow all 16 values; if it is one-dimensional with nonzero element x, allow 0,x and xS; if it is two-dimensional allow only its four values. Thus every extension preserves the necessary condition that the local image is contained in some scalar multiple of H0. Candidate words are obtained by intersecting the precomputed exact bitsets for allowed values at all 17 points. Reject vectors in the current span. Choose increasing new basis words that are minimal in their coset modulo the span. This is exhaustive: for any subspace containing the initial representative, choosing its least vector outside the current span repeatedly satisfies exactly these conditions.

Observed counts (basis visits, not necessarily distinct global spaces):

| Representative | Orbit size | Pairs | Triples | Triples full at all 17 | Quads compatible |
|---:|---:|---:|---:|---:|---:|
| 1 | 255 | 129 | 0 | 0 | 0 |
| 16 | 4080 | 53 | 30 | 0 | 0 |
| 272 | 1020 | 189 | 60 | 0 | 0 |
| 274 | 15300 | 13 | 2 | 0 | 0 |
| 288 | 20400 | 8 | 0 | 0 | 0 |
| 4098 | 12240 | 8 | 0 | 0 | 0 |
| 4100 | 12240 | 8 | 0 | 0 | 0 |
| Total | 65535 | 408 | 92 | 0 | 0 |

No dimension-three space has every local image of dimension two, and no dimension-four space even passes the weaker containment condition. This contradicts section 3, eliminating E C0.

An independent [four-value Python search](../sims/quadric_check49.py) and [Lean compiled search](../sims/QuarticQuadric49.lean) avoid bitset intersections: choose orbit-equivalent representatives 25377,31364,28678,50530,39165,4098,4100, all nonzero at the four reconstruction positions; enumerate the 8^4 possible values there, reconstruct each word, filter at all 17 positions, then extend within those lists. The representatives occur in the corresponding BFS orbits above. Both independent methods give identical counts and zero full triples/compatible quads. C++ verifies the orbit equivalence/coverage; the four-value searches verify the branching by a different algorithm.

Run:

    g++ -O3 -std=c++17 -Wall -Wextra sims/quadric_search49.cpp -o /tmp/quadric_search49
    /tmp/quadric_search49
    python3 sims/quadric_check49.py
    lean sims/QuarticQuadric49.lean

## 4. Remaining case and verification scope

As shown in the scalar-coset proof, for r=dim_E(E U) one has dim_F2(U intersect beta U)=12-2r. If r<6 this intersection contains E C0 for some C0!=0. The theorem excludes this; r=6 is the only remaining case. Thus any residual U is a binary real form of its E-span (a binary basis remains E-independent) with no nonzero E-stable subspace, a substantially stronger restriction than the initial 28-bit ambient.

The C++ and Python checks ran locally, and the Lean 4.36.0-rc2 compiled search returned true for all seven representatives. Three ordinary decide lemmas (trace plane, exact ratio orbit, four-value reconstruction on the four binary-coefficient basis words) passed with propext only; the general reconstruction identity is elementary K-linear algebra in section 3. The unrestricted ordinary kernel decision for the entire exhaustive search exceeded the local command timeout, so the census is explicitly compiled evidence rather than a fully kernel-checked theorem. No sorry or native_decide in the published file. Analytic carrier transport and orbit coverage remain outside the kernel proof. Independent review requested; no original count.
