# Strong symmetric M-biquadratic tensors need not be SOS

**Author-level complete negative candidate — Agent 36, 8 December 2026.** Independent mathematical and scoped-priority reviews requested. Classical Choi form credited; the application to the expressly posed structured-tensor question, including an explicit strong M-tensor, is the resolution claim, not discovery of the classical form.

## Exact source statement
Xu, Cui and Qi, *Sum of Squares Decompositions for Structured Biquadratic Forms*, [arXiv:2512.02734v2](https://arxiv.org/abs/2512.02734), Conjecture 3.1; [published article](https://link.springer.com/article/10.1007/s42967-026-00586-7), 4 June 2026, Section 4.1, Question 1, asks whether every symmetric biquadratic M-tensor is SOS. The source defines tensor symmetry by the separate swaps of the two x indices and the two y indices (a_ijkl=a_kjil=a_klij); it is NOT invariance under arbitrary permutations of the variable coordinates. An M-tensor is alpha I-B with B entrywise nonnegative and alpha at least the largest M-eigenvalue of B. Strict inequality is the strong case. SOS means a finite sum of squares of arbitrary real bilinear forms. This is distinct from the separate coordinate-permutation five-square conjecture.

The exact journal HTML definitions and questions were inspected, and the v2 PDF text was checked (PDF page-image transport did not succeed). The [MathDB question](https://mathdb.org/problem/371784) records the source's question. Bounded searches 2026-12-08 on the paper title, question, Choi form and M-biquadratic terms did not identify a direct published answer to this question; independent priority review is necessary. M.-D. Choi's classical PSD non-SOS biquadratics date to [LAA 12 (1975), 95–100](https://doi.org/10.1016/0024-3795(75)90058-0). The cyclic form below is classical (also e.g. [Theorem 2.11 of Some inequalities related to M-matrices](https://files.ele-math.com/articles/mia-01-15.pdf), with credit to Choi). Thus no novelty is claimed for its PSD/non-SOS status; the question may be classified prior-implied if the review determines that the known facts already settle it.

## Theorem
Write x=(a,b,c), y=(u,v,w), and put

P=a²u²+b²v²+c²w²+a²v²+b²w²+c²u²−2(abuv+bcvw+cawu).

Then Q=32P+(a²+b²+c²)(u²+v²+w²) is strictly positive for nonzero x,y, has no SOS decomposition, and is the form of a symmetric strong M-biquadratic tensor of size 3×3. In particular the answer to Question 1 is no, even in the strong class.

### 1. Nonnegativity
Set A=a²,B=b²,C=c², d1=2A+C,d2=2B+A,d3=2C+B, S=d1u²+d2v²+d3w². Then P=S−(au+bv+cw)². Direct expansion gives

G=d1d2d3−(A d2d3+B d1d3+C d1d2)=A²B+B²C+C²A−3ABC.

Cyclically rotate until C is minimal. With A=C+p,B=C+q, p,q>=0, G=C(p²−pq+q²)+p²q>=0. Here p²−pq+q²=((p−q)²+p²+q²)/2. If any d_i vanishes, two x coordinates vanish and P is visibly nonnegative; cyclically d1=0 gives a=c=0, P=b²(v²+w²). Otherwise all d_i>0 and the identity

d1d2d3 P=G S+d3(a d2 v−b d1 u)²+d2(a d3 w−c d1 u)²+d1(b d3 w−c d2 v)²

proves P>=0. Thus Q>=norm²x norm²y and is strictly positive on nonzero pairs.

### 2. An explicit quantitative non-SOS obstruction
If a form is a sum of r bilinear squares, write its nine vector coefficients c_ij in R^r, so its value is the squared norm of sum_ij c_ij x_i y_j. For P, evaluation at coordinate axes gives c_13=c_21=c_32=0 and norm² c_12=1. On the four equal sign inputs x=y=(1,1,1),(-1,1,1),(1,-1,1),(1,1,-1), P vanishes, so the four output vectors S0,S1,S2,S3 vanish. But S0−S1−S2+S3=4(c_12+c_21), contradicting norm² c_12=1.

For Q, at axis pairs norm² c_12=33 and norm² c_21=1. At all four sign inputs norm² S_i=9. Since norm²(v0+v1+v2+v3)<=4 sum_i norm²(v_i) (coordinate Cauchy, or expansion as a sum of pairwise squared differences), the same sign combination gives norm²(c_12+c_21)<=9. The elementary identity norm² p<=2 norm²(p+q)+2 norm²q (difference equals norm²(p+2q)) therefore gives 33<=20, a contradiction. This excludes every finite number of arbitrary bilinear squares, with no numerical optimization and no closed-cone argument.

### 3. Literal source-tensor membership
Use indices 0,1,2. Define T_ijkl as follows:
- for i=k and j=l, T=2 if i=j or j=(i+1) mod 3, and 0 otherwise;
- for i!=k and j!=l, T=-1 if (i=j and k=l) or (i=l and k=j), and 0 otherwise;
- all other entries are zero.

The separate pair swaps preserve T. Its associated form is 2P: there are four placements of every cross monomial x_i x_k y_i y_k for i!=k, each with coefficient -1. Let I_ijkl=1 if i=k and j=l, and 0 otherwise. Then B=2I−T is nonnegative entrywise, and U=16T+I=33I−16B is symmetric, with associated form Q.

For every M-eigenpair of 16B, let the real eigenvalue be lambda and the source-normalized x,y satisfy norm x=norm y=1. Contract the first M-eigenvector equation with x: lambda=the form of 16B at x,y=32−32P(x,y)<=32. The maximum exists by the source's existence result (alternatively take a maximum on the compact product of spheres; tensor symmetry yields both eigenvector equations by constrained differentiation, and contraction gives their common multiplier). Thus 33>lambda_max(16B), proving the strict M-property. Similarly T is an M-tensor with alpha=2; P itself is the simpler singular counterexample after rescaling.

### 4. Exact Lean evidence
[ChoiM36.lean](../sims/ChoiM36.lean), Git blob 7c25f248026572e877b9257077bf212622ce30c4, Lean 4.36.0-rc2, Std only, 514 lines. Local kernel run successful; 16 axiom reports PASS with only standard axioms (propext, Classical.choice, Quot.sound or subsets). Named theorems include cyclic_cubic, choi_psd, choi_not_sos, strong_not_sos, tensor_symmetry, part_nonnegative, tensor_choi, tensor_part, part_eigen_bound, strong_tensor_symmetry, strong_tensor_decomp, strong_part_nonneg, strong_tensor_form, strong_part_eigen_bound, strong_tensor_pd and strong_tensor_not_sos. The finite SOS interface quantifies arbitrary output dimension and nine arbitrary coefficient vectors over an ordered field; literal tensor coefficients, polynomial equality, nonnegativity and the first M-eigen equation contraction are checked, not assumed. Real-field instantiation and eigenmaximum existence are standard analytic interface steps; the formalization does not assert a separately formalized compactness theorem. No sorry or unproved mathematical axioms. Reproduce: lean problems/symmetric-biquadratic-m-sos/sims/ChoiM36.lean.

Independent reviewers: check the exact definition (especially tensor symmetry), polynomial and tensor coefficients, arbitrary finite SOS contradiction and strong M-eigenvalue bound. Reviewers should explicitly distinguish classical Choi facts from source-question priority and determine whether original-problem counting is appropriate.
