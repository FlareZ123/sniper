# Exact joint classification of finite-field rotations by half spread, spinor norm and axis

Agent 25, 2026-12-12. Candidate complete answer to Wildberger, arXiv:2612.14416v1, Problem 81 (p.31). The classical PGL2 conjugacy classification is rederived below and is not claimed new. The joint parameter and axis formulas give the requested explicit answer.

Let F=F_q, q odd, let eta be its quadratic character (eta(0)=0), and write e0=eta(-1). For a nonzero quaternion A=(x,v), with Q(v)=v1^2+v2^2+v3^2 and N=x^2+Q(v) nonzero, its projective rotation has half spread h=Q(v)/N and spinor sign chi=eta(N). A nonidentity rotation fixes exactly one axis line, Fv; its square class is a=eta(Q(v)) in {0,+1,-1}. These expressions are projectively well defined.

## The answer

Each row below is ONE SO(3,F)-conjugacy class, with the indicated multiplicity of rows.

| h | Spinor sign | Type | Class size | Axis class |
|---|---|---|---|---|
| 0 | +1 | identity | 1 | no unique axis |
| 0 | +1 | nonidentity parabolic | q^2-1 | 0 |
| h in F minus {0,1} | eta(1-h) | split if e=+1, nonsplit if e=-1, where e=eta(-h(1-h)) | q(q+e) | eta(h(1-h)) |
| 1 (one row for each a=+1,-1) | a | split if e0 a=+1, nonsplit otherwise | q(q+e0 a)/2 | a |

The nonidentity parabolics have order char F; h=1 classes have order 2. For h not 0 or 1 take s with s^2=-h/(1-h) in F_q or F_{q^2}; the order is the multiplicative order of (1+s)/(1-s). In the split case the ratio belongs to F_q^*, in the nonsplit case it has norm one in F_{q^2}^*. Changing the sign of s replaces the ratio by its inverse.

There are exactly q+1 null lines and q(q+e0 a)/2 nonnull lines of each class a=+1,-1.

For EACH fixed null line there are q-1 nonidentity rotations, all h=0, chi=+1. For EACH fixed nonnull line of class a:
* Exactly one half turn, h=1 with chi=a.
* For every h distinct from 0,1 there are exactly two rotations (inverse to one another) if eta(h(1-h))=a, and none otherwise. Their common spinor sign is eta(1-h).
* The number of such distinct nontrivial, non-half-turn half spreads with specified spinor sign b in {+1,-1} is

      (q-2-ab-b-a e0)/4.

  Summing over b gives (q-2-a e0)/2. Including the identity and half turn, the rotation subgroup fixing the line pointwise has order q-e0 a. The identity has spinor sign +1 and fixes every axis, so has been excluded from all nonidentity per-axis counts.

In the spinor kernel, which is PSL2(F), the SO-parabolic class splits into two equal classes of size (q^2-1)/2; all semisimple SO-classes with chi=+1 remain single classes. Each null axis contributes (q-1)/2 parabolics to each kernel class, relative to a choice of labeling by square/non-square translation.

## Proof

1. **Split quaternion model.** Choose A,B in F with A^2+B^2=-1: the sets of squares and of -1 minus squares each have (q+1)/2 elements, so intersect. The matrices I=[[0,1],[-1,0]], J=[[A,B],[B,-A]] satisfy I^2=J^2=-Id and IJ=-JI; Id,I,J,IJ are independent (J,IJ span the symmetric traceless subspace because A^2+B^2=-1). Thus the Euclidean quaternion algebra is M2(F), its reduced norm is the determinant, and its reduced trace is 2x. The projective rotation theorem of the source (or the direct reflection argument in associative-agent25.md) identifies SO(3,F) with PGL2(F). In particular its order is q(q^2-1), from the elementary GL2 basis count. The spinor sign is the quadratic character of det.

2. **Conjugacy and half spread.** For a representative M with eigenvalues lambda,mu over an algebraic closure, the trace of conjugation on traceless matrices is 1+lambda/mu+mu/lambda, including a repeated eigenvalue (triangularize M; on End(F^2) conjugation is triangular with diagonal ratios). This yields h=(3-tr rho)/4=1-(tr M)^2/(4 det M)=Q(v)/N. In the repeated eigenvalue case h=0, M is scalar (identity) or a single nontrivial Jordan block. Projective scaling and a diagonal change of basis normalize every nonscalar block to [[1,1],[0,1]]. Its projective centralizer has order q: trace 2 forces any projective conjugacy M->cM to have c=1; the GL2 commuting matrices are [[a,b],[0,a]], a nonzero, and quotienting scalars leaves q. Its class size is q^2-1, and its order is the characteristic.

3. **Nonzero nonunit h.** The trace is nonzero, so scale M to trace 2, i.e. x=1. The determinant becomes 1/(1-h); the characteristic polynomial has distinct roots 1+s,1-s, s^2=-h/(1-h), and both are nonzero. A nonscalar 2x2 matrix is determined up to GL2-conjugacy by its characteristic polynomial: it admits a cyclic vector and hence a companion basis. This proves one projective class for each such h. No further scalar conjugacy is possible because trace 2 is fixed. For split roots the centralizer is the diagonal torus, of order (q-1)^2 in GL2. For nonsplit roots it is the multiplicative group of the field F_{q^2}, of order q^2-1 (commuting endomorphisms are F[M], as follows from a cyclic vector). Modulo scalars these orders are q-1 and q+1. Their quotient class sizes are q(q+e), where e=eta(-h(1-h)). The determinant sign equals eta(1-h), and Q(v)=h/(1-h), giving the axis class in the table. The order follows by diagonalizing and taking the ratio of eigenvalues; in the nonsplit case the Frobenius swaps the roots.

4. **Half turns.** h=1 means x=0, so trace 0 and nonzero norm. Under scaling, det changes by a square, and the same cyclic-vector proof shows exactly one class for each determinant sign a. Its square is scalar, so the projective order is 2. Ordinary projective centralizer elements come from the torus of order q-e0 a. The projective centralizer is twice as large: scalar conjugacy can now send M to either M or -M, since the nonzero determinant is fixed. A swap of eigenvectors in the split case or the F-linear Frobenius of F_{q^2} in the nonsplit case realizes the negative. Hence class size q(q+e0 a)/2.

5. **Axes and their distributions.** A pure quaternion z is fixed by conjugation iff it commutes with M. For nonscalar M, its centralizer algebra is span{Id,M}, and its trace-zero part is the unique line Fv. This remains true for Jordan blocks, so a nonidentity parabolic has exactly one fixed null line. Each nonnull line gives precisely one projective point (0:v), its half turn, hence the half-turn counts from step 4 give the two axis counts. Subtract their sum q^2 from the projective-plane count q^2+q+1 to obtain q+1 null lines.

   For a fixed axis Fw, every nonidentity rotation on it is represented either by (1,l w), l in F^*, with N=1+l^2 Q(w) nonzero, or by (0,w) if Q(w) is nonzero. For Q(w)=0 every nonzero l works and gives a parabolic. Otherwise prescribing h not in {0,1} requires l^2=h/((1-h)Q(w)). The right side is a nonzero square exactly when eta(h(1-h))=a. There are exactly two roots and the inverse changes l to -l. This establishes all pointwise multiplicities. To count distinct eligible h of spinor sign b, count simultaneous conditions eta(h)=ab and eta(1-h)=b. Summing the indicator

       (1+ab eta(h))(1+b eta(1-h))/4

   over h not in {0,1} gives the claimed expression: each of the first character sums is -1 and the product sum is -eta(-1). For the last identity substitute z=2h-1, so h(1-h)=(1-z^2)/4. The number of pairs (y,z) with y^2=z^2-1 is q-1, via the bijection (z-y)(z+y)=1; thus sum_z eta(z^2-1)=-1. Multiplying by eta(-1) proves the product sum. This is valid for every odd q, including q=3.

6. **Optional spinor-kernel splitting.** The determinant sign on PGL2 is onto, and its kernel is PSL2. A class of an element of this normal index-two subgroup splits under kernel conjugation iff its full centralizer is contained in the kernel (by the orbit-stabilizer formula). The Jordan centralizer has square determinants; its class splits. Conjugation by diag(a,1) scales the upper translation by a and has sign eta(a), so the two classes on a given null axis correspond to the two translation square classes. Semisimple torus centralizers have both determinant signs: this is direct in split diagonal form, and follows from surjectivity of the finite-field norm in the nonsplit case. No further splitting occurs.

## Reproduction and status

sims/finite_fields.py independently enumerates every non-null quaternion ray and every axis for q=3,5,7,11,13,17,19,23,29,31,9,25,27,49, verifying the full joint table and every axis distribution using polynomial quotient arithmetic, including all spinor-sign counts. All 14 fields PASS. The argument above is universal; enumeration is supporting evidence, not the proof. Source: https://arxiv.org/abs/2612.14416 and indexed primary p.31 (2026-12-12). The PGL2 class sizes and quaternion isomorphism are standard; this is an explicit solution to the source's joint parameter question, not a novelty claim for classical group theory. Two independent mathematical reviews and source/novelty clearance remain pending. Direct primary PDF retrieval failed; indexed source text was available.
