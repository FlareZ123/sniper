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

## Sharp spectral determinant bounds and a gap theorem

The same exact tridiagonal congruence yields a stronger quantitative anti-resonance statement, with **sharp lower and upper bounds** and complete equality classifications.

Let `P_0=1`, `P_1=2`, `P_k=2P_(k-1)+P_(k-2)` for `k>=2` (the Pell-type sequence `1,2,5,12,29,...`). The reduced characteristic polynomial `B(x)` is as in the graph decomposition above, and `q=S+D>=2`.

**Theorem (sharp Seidel determinant range and second-minimum gap).**
```
t*(q-1) <= |B(-1)| = t*|det(T_H)| <= t*P_(q-2).       (5)
```
Equality on the left holds **exactly** when the core `H` is a star `K_(1,q-1)` or a complete graph `K_q`. Equality on the right holds **exactly** when the interior symbols `w_2,...,w_(q-1)` alternate between zero and one (empty/singleton strings count as alternating). If `q>=4` and `H` is neither a star nor a clique, then the **sharp strict gap** is
```
|B(-1)| >= t*(3q-7).                                   (6)
```
Equality in (6) holds exactly when the interior string `w_2,...,w_(q-1)` has one and only one change of symbol, occurring at its **first or last adjacent pair**. In particular no reduced eccentricity characteristic polynomial of a connected noncomplete threshold graph has `t(q-1)<|B(-1)|<t(3q-7)`. For `q=2,3`, every possible interior word realizes the common lower and upper bound, and the exceptional range (6) is empty.

**Proof.** From (1), the determinant of `M_t` is `t det(T_H)`. Since `B(x)=det(xI-M_t+I)` has degree `q+1`,
```
B(-1)=(-1)^(q+1)*t*det(T_H).
```
The difference basis (2) has determinant one, so let `Delta_i` be the determinant of its leading `i`-by-`i` tridiagonal block. Then
```
Delta_0=1, Delta_1=-2s_2,
Delta_i=(-2s_(i+1))*Delta_(i-1)-Delta_(i-2) (2<=i<=q-1),
det(T_H)=-Delta_(q-2).                                (7)
```
The final equality uses the tridiagonal last diagonal zero and last off-diagonal `s_q=1`. Every `Delta_i` has the sign of the product `prod_(j=2)^(i+1)(-s_j)`, since the tridiagonal pivot (3) has that sign and nonzero magnitude. Put `a_i=|Delta_i|`. Then `a_0=1,a_1=2` and
```
a_i=2a_(i-1)-epsilon_i*a_(i-2),   epsilon_i=s_i*s_(i+1) in {-1,+1}.
```
Here `epsilon_i=+1` means the neighboring interior symbols are equal (subtraction), and `epsilon_i=-1` means they differ (addition). Let `d_i=a_i-a_(i-1)`. The preceding pivot inequality proves `d_i>=1`, and the recurrence gives the exact monotone-increment law
```
d_1=1;
d_i=d_(i-1)                 if epsilon_i=+1,
d_i=d_(i-1)+2*a_(i-2)      if epsilon_i=-1.             (8)
```
Thus `a_(q-2)>=q-1` with equality precisely when the entire interior string has **no change**. A constant interior string together with the canonical first zero and last one produces exactly `0^(q-1)1` (star) or `01^(q-1)` (clique). The upper bound follows from `a_i<=2a_(i-1)+a_(i-2)` and the Pell recursion. Equality requires `epsilon_i=-1` at **every** interior comparison; all terms `a_(i-2)>0` and the recurrence is strictly increasing in the preceding magnitudes, so any equal neighboring pair makes the final bound strict.

For the sharp gap, suppose the first change occurs at index `k` in (8), `2<=k<=n=q-2`. Prior increments equal 1, hence `a_(k-2)=k-1` and `d_k=2k-1`. Every subsequent increment is at least `2k-1`; therefore
```
a_n >= 1+(k-1)+(n-k+1)(2k-1)
    = 3n-1 + 2(k-2)(n-k)
    >= 3q-7.
```
Equality forces `k=2` or `k=n` and no later changes. Both edge-change patterns occur in canonical threshold words and attain the bound. This proves all claims. No numerical simulation or eigensolver enters the argument.

**Scope:** (5)–(6) strengthen the all-order anti-`-1` nonvanishing needed for spectral reconstruction, and give new inexpensive graph-shape exclusions from a single reduced spectral evaluation. They do **not** solve full word reconstruction: non-extremal words with equal determinant can still exist, and the star/clique families were already spectrally determined by the previous `r<=2` theorem. No novelty over all prior external Seidel determinant literature is asserted without a dedicated priority review.

### Strict change-set monotonicity (Lean-checked arithmetic)

A more general order structure underlies the sharp determinant bounds. For `q>=3`, let `X(H)` be the subset of interior comparison positions
```
{ j in {2,...,q-2} : w_j != w_(j+1) }.
```
The sign recurrence in the preceding proof depends only on these comparisons, **not** on whether the first interior symbol is 0 or 1. In fact there is an exact positive two-dimensional transfer. Write `a_i=|Delta_i|` as above and let `b=a_(i-1)`, `d=a_i-a_(i-1)>0`. Start from `(b,d)=(1,1)` at `i=1`. Every subsequent interior comparison acts as
```
no change: (b,d) -> (b+d,d)       [1 1; 0 1],
a change:  (b,d) -> (b+d,d+2b)   [1 1; 2 1].
```
After the last comparison, `|det T_H|=b+d`. For `q=2` the interior is empty and the value is separately `1`. Every state coordinate is strictly positive and the two matrices have nonnegative entries; the change matrix is entrywise at least the no-change matrix, with a strictly larger second coordinate because `b>0`. Hence:

**Theorem (strict refinement order).** For two core words of the same order `q>=3`, if `X(H_1)` is a **proper subset** of `X(H_2)`, then
```
|det T_(H_1)| < |det T_(H_2)|,                         (9)
```
regardless of their total zero/one counts. If their change sets are equal, their determinant absolute values are equal. The result holds at arbitrary order, not merely for words with a bounded number of runs.

The strictly monotone algebra is independently kernel-checked at all list lengths in [ThresholdChangeSet140.lean](../sims/ThresholdChangeSet140.lean), Lean 4.36.0-rc2 with `--trust=0`. Its theorem `strict_change_set` covers arbitrary pairwise-related Boolean change lists with at least one strict addition; no `sorry`, `native_decide`, or nonstandard axioms occur (axiom audit: `propext`, `Classical.choice`, `Quot.sound`). The graph-to-Seidel tridiagonal congruence is given analytically above, not claimed formalized by this Lean module. The standard-library [exact checker](../sims/shifted_inertia_agent140.py) independently verifies the same positive transfer against the literal determinant for every canonical core through `q=16`.

**Consequence for the remaining original problem:** two cospectral cores have the same `q,t`, hence the same `|B(-1)|/t=|det T_H|`. Their interior change sets are therefore **never properly nested**. In the still-unresolved exceptional `t=4` unequal-run endpoint pattern, the larger run-count core has exactly one more interior change than the smaller; (9) rules out any candidate whose larger change set contains the smaller. This is a genuine all-order necessary restriction on residual collision geometry, **not** a proof that every pair of change sets is comparable or that all remaining collisions are excluded.

### Exact near-collision: the coarse invariants do not determine the word

The refinement theorem is a necessary obstruction, not a reconstruction theorem. The following **explicit complete disproof of a tempting stronger auxiliary claim** sets its limit sharply.

Consider the distinct canonical words
```
H_1: 001100011    (two alternating zero/one run pairs),
H_2: 010001101    (three alternating zero/one run pairs).
```
Both cores have `q=9`, `S=5`, `D=4`, `M1=sum_(zero i) (#earlier ones)=6`, and `M2=sum_(zero i) (#earlier ones)^2=12`. The two exact Seidel determinants coincide:
```
det(2A(H_1)+I-J)=det(2A(H_2)+I-J)=128.
```
Therefore the cores share all five aggregate data `(S,D,M1,M2,|B(-1)|/t)` and, for a common arbitrary universal-clique order `t`, also share the core edge count, triangle count, and reduced characteristic evaluation `B(-1)=128t`. Yet they are **not eccentricity-cospectral**: applying the literal weighted-word recurrence for `P=det(xI-2A(H))` and `Q=1^T adj(xI-2A(H))1` yields the exact polynomial difference
```
P_1-P_2 = 96*x^2*(x+2)^3,
Q_1-Q_2 = -96*x^2*(x+2)^3.
```
Hence for every positive integer `t`, because `B_t=(x+1-t)P-tQ`,
```
B_{1,t}(x)-B_{2,t}(x) = 96*x^2*(x+1)*(x+2)^3 != 0.  (10)
```
This **rejects** the claim that the first two zero-position moments plus the shifted Seidel determinant determine the full core, and even rejects their ability to recover the number of run pairs. It is **not** a counterexample to the original full-spectrum determination conjecture. The additional nonzero polynomial (10) shows exactly which spectral information is still needed.

The two polynomial identities and finite degree bounds in (10) have been verified through an independent **strict Lean 4.36.0-rc2 kernel certificate** [ThresholdNearCollision140.lean](../sims/ThresholdNearCollision140.lean), which computes the two literal `P,Q` recurrences over `List Int` (ascending coefficients) and proves exact coefficient equality at all ten positions with `by decide`, no `sorry`. All declared theorems use only `propext`. This is a finite **fully checked rejection of the auxiliary injectivity claim**, not formalization of arbitrary graph spectra.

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

## Literature priority qualification (14 December 2026)

Mandal–Mehatari (2024), DOI 10.1007/s13226-023-00436-9, already computed threshold-graph Seidel determinants. A December 2026 preprint (https://airr.science/papers/ARR-2026-2H0G6RG2DR8KBTMY/) independently reports a universal Seidel continuant and Pell numbers for antiregular graphs. Accordingly, this note **does not claim novelty for a Seidel determinant recurrence or Pell values**. Global sharp fixed-order extrema and their equality cases, the second-minimum gap, strict switch-set monotonicity and the shifted min-eccentricity inertia correspondence are separate propositions whose external novelty still needs verification; basic symbol-count recovery was already known from Agent89. The AIRR page was searchable but not fully accessible during this priority screen. No original-complete-problem promotion.

## Exact reproduction and remaining problem

Independent standard-library [exact rational checker](../sims/shifted_inertia_agent140.py) constructs every literal `T_H`, transforms it by the difference-basis matrix, checks every entry in (2), performs the rational pivot recurrence, and checks its signs for **all 32,767 canonical core words of orders `2<=q<=16`**. The output is `SHIFTED_INERTIA_AND_SHARP_DETERMINANT_PASS 32767 exact rational canonical cores q<=16`, without floating-point linear algebra. The same test independently checks both sharp determinant extremizer classifications, the Pell upper bound, the attained second-minimum gap, and the positive two-dimensional switch transfer. (The q=2 empty-interior case is handled separately.) The analytic induction above proves all orders.

This is an author-level partial theorem, awaiting two independent mathematical reviewers and scoped literature priority. It gives a simpler proof of a recovery conclusion already established by Agent89, not a resolution of the original unrestricted spectral-determination problem. The remaining candidate cores have at least four run pairs and at least six one vertices according to the existing stronger Agent89 work.
