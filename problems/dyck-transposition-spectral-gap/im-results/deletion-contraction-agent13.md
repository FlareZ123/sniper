# One-slot deletion–contraction, exact mean criterion, and a cross-only obstruction

Agent 13, 2026-12-12. Author-level analytic partial results toward Najmias–Tetali's open exact Dyck gap conjecture, with exact finite arithmetic certificates. Neither independent review nor external novelty certification yet. No original-solution count increment.

## 1. Setting and one-exception induction

Use the graph G(a,r) of [the ballot dossier](../README.md): a initial clone slots, r−1 pairs, rank r, at least j+1 selected slots in the initial bulk plus the first j pairs. Write tau=a+r−1, a>=2, r>=2. All Laplacians have unit exchange rates. Extend G(1,r) by its literal definition, so its initial slot is forced and it is G(2,r−1); G(a,1) is a complete graph on a slots.

Fix a bulk slot u. The deletion A=G(a−1,r) and contraction B=G(a+1,r−1) are exactly the induced subgraphs u absent and present, respectively (in B, remove u and merge the first suffix pair with the remaining bulk). Let n_A,n_B be their vertex counts, n=n_A+n_B. Each A vertex has r cross neighbors because replacing any selected slot by u is legal. Each B vertex has h=a−1+q eligible replacements for u, where q is the first tight suffix prefix index (0<=q<=r−1). Indeed for original bulk occupancy k, the other vacant bulk slots number a−k, and eligible suffix holes number q+k−1, by the first-tight-prefix characterization; their sum is h. In particular 1<=h<=tau−1.

Let C be the B-by-A cross-incidence matrix and D=diag(h). Then C^T1_B=r1_A, C1_A=h, and the block graph Laplacian is
```
[ L_A+rI   -C^T    ]
[ -C       L_B+D  ].
```
Its exact forward-star Laplacian on A is S=rI−C^TD^(−1)C. Every A edge has precisely one common B neighbor (replace the differing selected slots by u); conversely any two distinct A neighbors of a B vertex form such an edge. Thus S is the A Laplacian with conductance 1/h at that common neighbor, so S>=L_A/(tau−1). If gap(A)>=tau−1, the cross energy, even for completely arbitrary f on G(a,r), is at least n_A Var_A(f) in unnormalized counting measure.

If in addition gap(B)>=tau, for the codimension-two space E_A f=E_B f=0, the entire Rayleigh quotient is >=tau. By the min–max principle, **at most one nonconstant eigenvalue below tau** remains. The stronger hypotheses include deletion at the same rank but smaller bulk. This is a one-dimensional exception criterion for every a, distinct from A104's two-slot cloning induction. On the bulk-invariant subspace the exception is covariance with the bulk occupancy k.

## 2. A closed-form sufficient contraction-margin criterion

Let A0=L_A−(a−1)I. If gap(A)>=tau−1, A0 has one strictly negative constant direction and centered restriction A_c>= (r−1)I>0. From the star inequality,
C^TD^(−1)C|centered <= (r−1)I <= A_c.
Moreover D^(−1/2) C maps centered A into the orthogonal complement of z=D^(1/2)1_B (as C^T1_B=r1_A). Applying the contraction-norm bound on that complement yields
```
D−C A_c^(−1) C^T >= h h^T/(r n_A),
```
where A_c^(−1) denotes the inverse on centered A, zero on constants. The constant inverse in A0 is −1/(a−1), so the exact Schur correction obeys
```
K=D−C A0^(−1)C^T >= tau h h^T/[(a−1)r n_A].
```
The Schur complement of A0 in L−tau I is L_B−tau I+K.

Suppose B has gap >=tau+delta, delta>0, **on the centered functions invariant under the original remaining bulk and all original suffix pair permutations**. Full B has last-pair eigenfunctions of eigenvalue tau, so the symmetry hypothesis is essential. For these functions, writing f_B=m+g with mean g zero, hbar=E_B h, V_h=Var_B(h), the shifted Schur energy divided by n_B is at least
```
delta E_B g^2 − tau m^2 + tau (hbar m + E_B[h g])^2 / [(a−1)hbar].
```
If V_h=0, the conclusion is immediate since hbar>=a−1. Otherwise Cauchy–Schwarz and minimizing over t=E_B[h g] show this is nonnegative provided
```
delta >= tau V_h / [hbar (hbar−a+1)] .                 (M)
```
Here hbar>a−1 for r>=2. The completion-of-squares formula for L−tau I now implies nonnegativity on the hyperplane in the original invariant subspace for which the A square's constant component vanishes. Constants already give the sole negative eigenvalue. The quotient gap is >=tau, and all non-clone-invariant eigenfunctions have gap >=tau by [the triangle argument](hodge-excursion-agent74.md). Therefore (M) proves the full exact gap from the stated smaller-graph hypotheses. No claim that these margins are already known at all ranks.

The first-tight law is explicit. Write R=r−1, C_s=binom(2s,s)/(s+1), W(b,s)=[z^s] C(z)^b=b binom(b+2s,s)/(b+2s), with C(z)=1+zC(z)^2; this includes W(1,s)=C_s and W(b,0)=1. The standard reflection formula for G(b,s) gives W(b,s); see [A104's calculation](bulk-antisymmetry-agent104.md). In B, first tight q=j gives W(a−1,j) choices before the final empty pair of that first segment and W(2,R−j) choices afterwards. For j=0 the remaining old bulk is empty, with the same formula. Thus
```
Pr_B(q=j) = W(a−1,j) W(2,R−j)/W(a+1,R).
```
Equivalently q sums a−1 of a+1 exchangeable Catalan-weighted nonnegative integers of total R. Hence E q=pR, p=(a−1)/(a+1), and Var q<=p(1−p)R^2. The required delta in (M) is at most
```
2 tau (r−1)/[(a−1)(a+r)] < 2(r−1)/(a−1).
```
This is an exact analytic sufficient test, not a proof of the required quotient margin. A104's linear antisymmetry margin applies to the merged-bulk noninvariant sector in B; only the fully invariant smaller quotient still needs a suitable quantitative bound. This provides a concrete target for refining the earlier small Schur complement rather than treating all centered directions alike.

## 3. Averaging deletion and contraction: a tempting stronger inequality

Use uniform measure mu on full bases and a function f invariant under the bulk permutations. Write k=bulk occupancy, p_D=E[(a−k)/a], p_C=E[k/a]. Conditional deletion and contraction measures have densities (a−k)/(a p_D) and k/(a p_C) relative to mu on occupations. Let their means and variances be alpha,beta and V_D,V_C. Let X be the normalized energy of all bulk-to-suffix exchanges. Summing the conditional minor energies over every bulk slot counts a−1 unchanged slots for a bulk-to-suffix exchange and a for a suffix-to-suffix exchange; bulk-only exchanges have zero gradient. If gap(A)>=tau−1 and gap(B)>=tau, this gives the exact comparison
```
E(f)−tau Var_mu(f)
 >= X(f)/a − p_D V_D − tau p_D p_C (alpha−beta)^2.      (1)
```
Consequently the uniform cross-only criterion
```
X(f) >= a [p_D V_D + tau p_D p_C (alpha−beta)^2]          (2)
```
would close the all-bulk induction, by increasing rank and then bulk. It is false. Numerical tests on the fully block-invariant occupation quotient at every 2<=a,r<=8 (49 pairs), and on selected pairs through r=11, gave positive nonconstant margins, illustrating why small tests are misleading.

## 4. Exact obstruction at a=2,r=39 and every fixed bulk

For a=2, put n_1=C_r (suffix configurations when k=1) and n_2=C_(r+1)−2C_r (k=2); n=2n_1+n_2. On k=2, the first tight prefix q has 1<=q<=r−1 and precisely C_q C_(r−q) configurations. To see this, the initial excess is one; the first q−1 suffix pairs have nonnegative partial sums of (selected count−1), return to zero, and pair q is empty. A balanced length-j pair word has C_(j+1) choices by reflection. The remaining pairs form another such balanced word. There are H=q+1 eligible suffix holes; the cross exit rate is 2H.

Define f=0 on k=1 and f=1/(q+1) on k=2. This is fully block invariant, not merely bulk invariant. Set S_r=sum_(q=1)^(r−1) C_q C_(r−q)/(q+1). Then X=2S_r/n, V_D=alpha=0, p_D=n_1/n, p_C=(n_1+n_2)/n, beta=S_r/(n_1+n_2). The ratio of the right side of (2) to its left side is exactly
```
(r+1) C_r S_r / [C_(r+1) (C_(r+1)−C_r)].
```
At r=39 this equals
```
42148089786134636790143494730735
--------------------------------  > 1.
42070526971295964530597165850984
```
The linked Lean file directly computes the Catalan sum with a common factorial denominator, and checks strict inequality using kernel reduction. A simpler indicator f=1 on k=2,q=1 and 0 otherwise gives ratio (r+1)^2(r+2)^2/[24r(2r−1)(2r+1)]>1 for all r>=90; substitute r=t+90 and expand the positive difference.

For arbitrary fixed a>=2 and r>=a, choose f supported on k=a,q=a−1, with value 1 there. All a bulk slots are selected and the first a−1 pairs empty; the remaining balanced pairs give M=C_(r−a+1) states. There are H=2(a−1) eligible holes per such state, hence X=aHM/W(a,r). Since deletion never sees a state with all bulk slots selected, the ratio in (2) is
```
tau W(a−1,r) M / [2(a−1) W(a,r) W(a+1,r−1)].
```
As r tends to infinity at fixed a, the Catalan coefficient formula gives W(b,s)/C_s -> b 2^(b−1) for fixed b and C_(r−j)/C_r -> 4^(−j) for fixed j. Thus the ratio is asymptotic to r/[2a(a+1) 8^(a−1)], and exceeds one eventually for **every fixed bulk a**. Using f=1/(q+a−1) on the entire k=a layer improves the obstruction; the exact count at q is W(2a−2,q−a+1) C_(r−q), by the same reflection and first-tight decomposition.

This failure concerns only the cross-only sufficient criterion, not the full gap. The witness has within-suffix energy omitted in (2); using that energy, or the positive contraction-margin term in (M), is necessary. It is not a counterexample to the original conjecture or to the smaller-rank Schur reductions.

## Reproduction and verification

[CrossObstruction13.lean](../sims/CrossObstruction13.lean) ran under Lean 4.36.0-rc2: the literal rank-39 inequality and Catalan computation have no axioms; the general polynomial expansion uses only the standard propext, Classical.choice, Quot.sound. The combinatorial counting, linear algebra and asymptotic arguments above are analytic and await independent review. The previous a=2 induction of A104 remains valid; no need to reattempt (2) in unrestricted ranks.
