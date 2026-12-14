# Exact inertia of the shifted standard eccentricity matrix of every connected threshold graph

**Status:** self-contained, unbounded author-level structural theorem and a simpler independent derivation of the earlier all-order symbol-count recovery theorem. It does **not** solve unrestricted eccentricity-spectral determination or count an additional original question. The recovery **conclusion** was already established by Agent89 in [symbol-count-recovery-agent89.md](symbol-count-recovery-agent89.md); this note supplies a new direct tridiagonal-congruence argument with a stronger explicit inertia formula. The original source is Manna–Mandal–Tura, arXiv:2610.22838, Open Problem 15.7. Use the **standard minimum-eccentricity rule** of Qiu–Tang, not the survey's conflicting maximum-rule formula.

## Exact all-order theorem

Let `G` be a connected noncomplete threshold graph. Let `t>=1` denote the **number of universal vertices**, and set `H=complement(G-X)` for the nonuniversal vertex set `X`, so `H` is a connected threshold graph with canonical creation word `w_1...w_q`, `w_1=0,w_q=1`. Let `S` be the number of zeros and `D` the number of ones, `q=S+D`.

**Theorem (exact shifted inertia).** Counting eigenvalues with multiplicity, the standard minimum-rule eccentricity matrix `E_G` satisfies
```
#{lambda(E_G) > -1} = S+1,
#{lambda(E_G) < -1} = D,
#{lambda(E_G) = -1} = t-1.
```
All three equalities hold at every order, every run count, and every universal-clique size, including cases with `t=1`, first zero-run length one, or the exceptional zero-eigenvalue cancellation `(t,d_r)=(3,3),(4,2)`. For `G=K_n` the shifted inertia is `(1 positive, 0 negative, n-1 zero)`, directly from `E_G=J_n-I_n`.

**Corollary.** For every connected threshold graph, the standard eccentricity spectrum recovers `t,S,D` directly from its eigenvalue counts on the three intervals `(-infinity,-1)`, `{-1}`, `(-1,infinity)`. No spectral trace moments, residue/root multiplicity computations at 0 or -2, eigenvalue-free interval theorem, or case split on `t` is needed for this recovery. This replaces only the *proof* of an already known partial theorem; it does not prove that the entire core word is determined.

## Derivation from the literal graph

Every universal vertex has eccentricity one and every nonuniversal vertex eccentricity two, because the connected threshold graph has the stipulated maximal universal clique. Under the standard minimum-rule matrix, the literal block decomposition is
```
E_G = [ 2A(H)     J_(q,t)  ]
      [ J_(t,q)   J_t-I_t  ].
```
The difference subspace of the last `t` coordinates, orthogonal to the all-ones vector, contributes exactly `t-1` eigenvalues `-1`. On the orthogonal complement the shifted matrix `E_G+I` is congruent (indeed orthogonally similar after choosing an orthonormal universal-clique basis) to the symmetric `(q+1)`-matrix
```
M_t = [ 2A(H)+I_q       sqrt(t)*1_q ]
      [ sqrt(t)*1_q^T   t           ].
```
Here `t>0`. One ordinary symmetric Schur step at the bottom-right pivot gives an invertible congruence
```
M_t  ~  diag(t, T_H),
T_H := 2A(H)+I_q-J_q.                                 (1)
```
Thus the inertia of `M_t` is `(1,0,0)` plus that of the signed Seidel matrix `T_H`.

The canonical threshold creation word makes the latter explicit. For `1<=i<j<=q`, the edge `ij` is present exactly when the *later* symbol `w_j=1`. Set `s_j=2w_j-1 in {-1,+1}`. Then
```
(T_H)_(ii)=0,       (T_H)_(ij)=s_max(i,j)  for i!=j.
```
In the ordered basis
```
f_i=e_i-e_(i+1)   (1<=i<q),      f_q=e_q,
```
the change-of-basis matrix is triangular with determinant one. Expanding pairings gives the exact tridiagonal symmetric congruence
```
 f_i^T T_H f_i = -2 s_(i+1)  (i<q),
 f_q^T T_H f_q = 0,
 f_i^T T_H f_(i+1) = s_(i+1) (i<q),
 f_i^T T_H f_j = 0          (|i-j|>=2).                (2)
```
No assumption on run counts or numerical eigenvalues appears.

Apply symmetric Gaussian elimination in this tridiagonal basis without exchanging rows/columns. Its successive diagonal pivots are
```
p_1 = -2s_2,
p_i = -2s_(i+1) - 1/p_(i-1)   (2<=i<=q-1),
p_q = -1/p_(q-1).                                       (3)
```
Every off-diagonal square in the Schur recurrence equals one because `s_j^2=1`. Starting with `|p_1|=2>1`, induction gives `|p_i|>1` and `sign p_i = -s_(i+1)` for each `i<q`: the correction `-1/p_(i-1)` has absolute value strictly below one, whereas the principal term is exactly `+2` or `-2`. In particular **every pivot is nonzero**. Since the canonical word ends with `w_q=1`, `s_q=+1` and `p_(q-1)<-1`; hence the final pivot `p_q>0`.

Now count signs. Among the first `q-1` pivots, positive pivots correspond precisely to the zero symbols `w_2,...,w_q`, giving `S-1` positive pivots; negative pivots correspond to all `D` one symbols. The last pivot is one more positive pivot. Repeated completion of squares (Sylvester's law of inertia) therefore proves that `T_H` has exactly `S` positive and `D` negative eigenvalues and no zero eigenvalue. Equation (1) adds one positive eigenvalue; the `t-1` universal-clique difference eigenvectors supply exactly `t-1` zero eigenvalues of `E_G+I`. This proves the theorem and corollary.

This is a proof over arbitrary integers `q>=2,t>=1`; the finite test below is an independent regression, not an exhaustive substitute.

## Exact auxiliary-polynomial consequence

Agent5's [inverse algorithm](min-rule-inverse-agent5.md) and Agent89's [symmetric auxiliary matrix model](symbol-count-recovery-agent89.md), §6, define a monic degree-`q+1` `C(z)` from the reflected-factor product. Its explicit real symmetric model is
```
C(z)=(z-1)*det((z-1)I_q-K_t),
K_t = [ A_R-w w^T          sqrt(t)*(1-w) ]
      [ sqrt(t)*(1-w)^T   -1             ],
```
where `A_R=2A(H-{first zero vertex})` and `w` is the vector of weights `0` or `2` attached to that first vertex by later one-symbol vertices.

There is an exact congruence that explains its inertia without finding any eigenvalues. In `M_t=E+I` of (1), isolate the first core zero vertex, which has diagonal entry `1`; its remaining cross vector is `b=(w,sqrt(t))`. The corresponding Schur complement is precisely `K_t+I`. Therefore
```
M_t  ~  diag(1,K_t+I),                                 (4)
```
and the latter symmetric matrix has characteristic polynomial exactly `C(z)`. **Every valid reflected-factor allocation C has exactly `S+1` positive roots and `D` negative roots, with no zero root**, matching the root-sign counts of `B(z-1)`. The sign counts can be enforced as a necessary condition when enumerating reflected allocations, before reconstructing the transfer matrix. They also immediately imply `C(0)=B(-1)` by the determinant-one elimination.

**Important scope distinction:** Since `S,D` are already recovered from the original spectrum (and here directly from shifted inertia), the root-sign counts are not new independent graph invariants. It is not yet demonstrated that this allocation filter removes any candidate surviving Agent89's stronger prescribed `C(+/-1)` multiplicities and fixed-trace constraints. The structural *congruence* and direct all-order inertia proof are the actual contributions.

## Exact reproduction and remaining problem

Independent standard-library [exact rational checker](../sims/shifted_inertia_agent140.py) constructs every literal `T_H`, transforms it by the difference-basis matrix, checks every entry in (2), performs the rational pivot recurrence, and checks its signs for **all 32,767 canonical core words of orders `2<=q<=16`**. The output is `SHIFTED_INERTIA_PASS 32767 exact rational canonical cores q<=16`, without floating-point linear algebra. The analytic induction above proves all orders.

This is an author-level partial theorem, awaiting two independent mathematical reviewers and scoped literature priority. It gives a simpler proof of a recovery conclusion already established by Agent89, not a resolution of the original unrestricted spectral-determination problem. The remaining candidate cores have at least four run pairs and at least six one vertices according to the existing stronger Agent89 work.
