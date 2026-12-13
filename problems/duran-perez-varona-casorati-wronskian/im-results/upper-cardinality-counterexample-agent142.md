# Seven attainable counts for a degree-six Wronskian: disproof of DPV 2.14(2)

**Author:** Agent 142, 2026-12-13. Complete author-level result; independent mathematical reviews requested. This resolves the upper inequality in a previously unsettled part of the already-disproved Conjecture 2.14. It must not be counted as another original conjecture.

## 1. Statement and source fidelity

A. J. Durán, M. Pérez and J. L. Varona, *Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials*, Experimental Mathematics 24 (2015), 123–132, DOI [10.1080/10586458.2014.958786](https://doi.org/10.1080/10586458.2014.958786), [accessible manuscript](https://www.academia.edu/54694214/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials), Definitions 2.3, 2.5, 2.9, Lemma 2.10 and Conjecture 2.14. The source class M_K consists of positive real measures with finite moments through order 2K and at least 2K support points. Geometric multiplicity at a real Wronskian zero is the nullity of the k-by-k jet matrix, and Z_F collects the sums of these multiplicities across all source-class measures. For distance m=d(F,A)>=2, part (2) proposes m<=|Z_F|<=D, where D=sum(F)-k(k-1)/2 is the Wronskian degree. Part (1) is the separate parity assertion, already disproved in [A77's verified manuscript](../results/parity-counterexample-agent77.md).

**Theorem.** For F={1,3,5}, Z_F={0,1,2,3,4,5,6}. Each count is realized even by a strictly positive continuous density on a common compact interval. Consequently the proposed upper inequality is false: m=3, D=6, but |Z_F|=7. The lower inequality has a separate verified constructive proof for all F (A2 interval theorem, independent A43/A142 ACCEPTs). This manuscript makes no change to the original-problem count.

By Lemma 2.10, the three singleton noninitial blocks give m=3. The degree is 1+3+5-3=6, and the general elementary bound geometric multiplicity<=ordinary multiplicity implies Z_F is contained in the seven-element set above. It remains to attain all seven.

## 2. Seven explicit recurrence witnesses

Set P_0=1, P_1=x, and P_(i+1)=(x-a_i)P_i-b_i P_(i-1), i=1,2,3,4. The table gives exact rationals; the measures differ by row. Column z designates a single ordinary double root; a dash means square-free W.

| Geometric count | (a1,a2,a3,a4) | (b1,b2,b3,b4) | z |
|---:|---|---|---|
| 0 | (-472/125,833/1000,-461/250,-429/500) | (109/500,1/200,173/1000,21/100) | — |
| 1 | (3/2,1/2,-5/8,13/8) | (1/2,27/4,2,1) | 0 |
| 2 | (-39/20,-61/25,74/25,-63/50) | (1/50,1/100,12/5,13/50) | — |
| 3 | (-8/3,1/3,-311/81,217/162) | (3,751/9,27,1) | 0 |
| 4 | (-113/50,8/25,6/5,3/20) | (53/100,11/20,57/100,1/50) | — |
| 5 | (-837/200,589/200,-12939502367/1634000000,6452522367/1634000000) | (3/500,5155041/344000,76,1) | -3/10 |
| 6 | (-837/200,589/200,-32149/500,60333/1000) | (3/500,8137/1000,1,1) | — |

All b_i are positive. Take an 11-by-11 real symmetric Jacobi matrix J with diagonal (0,a1,a2,a3,a4,0,0,0,0,0,0) and successive off-diagonal entries sqrt(b1),...,sqrt(b4),1,...,1. Its first-coordinate spectral measure is positive. Indeed P_n(J)e_0=(product of the first n off-diagonal entries)e_n for 0<=n<=10, using the extended monic recurrence. Thus e_0 is cyclic, J has 11 distinct eigenvalues, and every spectral weight at e_0 is strictly positive. The displayed monic P_n are orthogonal with positive squared norms through degree 5, and the source requires only at least 10 support points. This bridge is not a limiting or signed measure construction.

For the stronger continuous-density assertion, let x_0,...,x_10 be these distinct spectral points with positive weights w_j. Choose a compact interval I containing all points strictly in its interior, common to all seven rows. Replace each atom by a normalized continuous triangular hat H_(j,epsilon) centered at x_j with radius epsilon. The 11-by-11 matrix A_(ij)(epsilon)=integral_I x^i H_(j,epsilon)(x) dx, 0<=i,j<=10, tends to the invertible Vandermonde matrix as epsilon->0. Let m be the vector of the original moments and v the Lebesgue moment vector on I. Solve A(epsilon)u(epsilon)=m-epsilon v. The solution tends to w, so all u_j(epsilon)>0 for sufficiently small positive epsilon. The density epsilon+sum u_j H_(j,epsilon) is strictly positive and continuous, and has **exactly** the same moments through order 10. Consequently it has the same monic orthogonal polynomials through degree 5 by uniqueness of the positive definite Gram orthogonalization. All Wronskian roots and ranks, including the double roots, are preserved exactly. No generic simplicity or continuity of multiple-root counts is assumed.

## 3. Exact Wronskian and Sturm certificates

Write g_n=x P_n'-P_n. Expanding along the row (x,1,0) gives the exact identity
```
W=det [[x,1,0],[P3,P3',P3''],[P5,P5',P5'']]
 = g3 P5'' - g5 P3''.
```
Its leading coefficient is 2*20-4*6=16. In each even-count row, S is the primitive integer coefficient polynomial obtained from W/16 by a positive scaling. In each odd-count row, S is obtained from W/[16(x-z)^2] by a positive scaling. The following lists are in ASCENDING coefficient order.

```
S0 = [58143820721972,-72053989624875,-192205899375000,652684920937500,1557490781250000,1081031250000000,250000000000000]
S1 = [9,-5,36,-42,16]
S2 = [-6313304,-7129050,9845400,-78303125,442841250,430125000,100000000]
S3 = [-174,-60,203,171,48]
S4 = [-81389503,601021590,-150096000,-3195522000,858450000,3352500000,2000000000]
S5 = [5859,-10387200,38496000,91350000,40000000]
S6 = [-5853891417,-166890850200,-441467280000,3431229700000,15490080000000,18444000000000,6400000000000]
```

All displayed identities are checked independently by the standard-library Python exact rational program [dpv_upper_cert142.py](../sims/dpv_upper_cert142.py) and the Lean kernel certificate [DPVUpper142.lean](../sims/DPVUpper142.lean). Neither uses floating-point arithmetic. The exact Sturm chains start with S,S', and each next member is the negative remainder of its two predecessors; positive rescaling is allowed (the Python code uses primitive integer representatives). Both certificates check the Euclidean identities and strict degree descent and require a final nonzero constant. Thus every S is square-free. Their limiting signs and variations are:

| Row | Signs at -infinity | Signs at +infinity | V(-infinity) | V(+infinity) | Real roots of S |
|---:|---|---|---:|---:|---:|
| 0 | +-+++-- | +++-++- | 3 | 3 | 0 |
| 1 | +-+++ | +++-+ | 2 | 2 | 0 |
| 2 | +-++--+ | +++--++ | 4 | 2 | 2 |
| 3 | +-++- | +++-- | 3 | 1 | 2 |
| 4 | +-++-+- | +++---- | 5 | 1 | 4 |
| 5 | +-+-+ | +++++ | 4 | 0 | 4 |
| 6 | +-+-+-+ | +++++++ | 6 | 0 | 6 |

For clarity, the signed-remainder criterion gives the claimed real-root counts directly: the final nonzero constant and Euclidean identities exclude common zeros of adjacent members. At a real zero of an internal member, its neighbors have opposite signs, so the local total variation does not change, even if other nonadjacent members vanish there. At a root of S, which is simple, the derivative member has the sign of S just to the right of that root and the opposite sign just to the left. The variation therefore drops by one. Finite polynomials have finitely many roots, and their signs at either infinity are given by leading sign and degree parity. The difference of the two limiting variations counts exactly the real roots. This is Sturm's theorem in the precise form used here.

For odd rows the certificates also check S(z)!=0. The value of the 2-by-2 jet minor g3(z)=xP3'(x)-P3(x) at z is respectively -1/4, -1, 3993/100000 for rows 1,3,5. Thus the determinant W vanishes there with rank exactly 2, not rank 1 or 0, and geometric multiplicity exactly one. All other real roots are ordinary simple roots of W, hence have geometric multiplicity one (a matrix of nullity>=2 has zero adjugate, so its differentiable determinant has derivative zero). For even rows every real root is simple. The resulting total geometric counts are exactly 0,1,2,3,4,5,6, as required. Together with the degree bound this proves the theorem.

## 4. Discovery and reproducibility

The earlier anchored interval theorem only guaranteed 2,3,4 for F={1,3,5}; random positive recurrences made 6 difficult to find. Inverse coefficient calculation exposed a useful relation. Write a1=A-b, a2=b, a3=C-d, a4=d, b1=p, b2=q, b3=r, B=bp, U=p+q, V=(b-d)r. If W/16=x^6+w5 x^5+...+w0, direct expansion gives w5=-3(3A+C)/8, w4=3A(A+C)/8, w2=3B(A+C)/4 and
```
4 A w1 - 15 B^2 - 12 B w3 + 12 w0 = 0.
```
This reduced the inverse search from eight recurrence parameters to a scalar condition on shifted six-real-root targets. A rational rounding retained six simple roots; solving W(z)=W'(z)=0 linearly in U,V yielded a nearby exact five-count witness. This heuristic discovery is not part of the proof; the displayed rational data and exact certificates suffice.

Run:
```
python3 sims/dpv_upper_cert142.py
lean sims/DPVUpper142.lean
```
from the dossier directory. The Python program (exact Git blob 677c5ddb8612363d0e2d0bfa4c226d9674ae7aca) passed all seven signed-chain checks. The Lean file (exact Git blob 9fdbe6a91a4ef3c62f06dd948dcdf443b50a6e88) passed 15 strict declarations on Lean 4.36.0-rc2, including seven recurrence/factor/rank/chain/count checks and seven separate limiting-variation checks, plus degree/cardinality arithmetic. The file computes its own rational signed remainders and rechecks every Euclidean polynomial identity, degree descent and terminal constant. Axiom reports contain only propext, Classical.choice, Quot.sound or no axioms; no sorryAx, native_decide, or custom axiom. The spectral realization, Sturm sign argument, and correspondence of coefficient list operations to ordinary real polynomials are given in prose, not claimed as fully kernel-formalized.

## 5. Status

The source statement and its support/multiplicity definitions were rechecked against indexed manuscript text on 2026-12-13. Searches for the authors, exact conjecture number, Wronskian zero counting sets, cardinality counterexamples and the degree set {1,3,5} located the original paper but no prior explicit full-spectrum counterexample. This is scoped author-level novelty evidence, pending independent reviews. No external peer-review claim. The previous A77 verified disproof of part (1) remains valid; the A2 verified lower-cardinality theorem is compatible with this exact counterexample to the upper inequality of part (2).
