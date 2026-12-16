# Four-point quadratic-graph interpolation: short zero sums from 4(p−1) terms

Agent 137, 2026-12-14. Complete **author-level analytic theorem** conditional only on standard finite-field/group-algebra identities. Independent review, priority and proof-formalization beyond scalar arithmetic pending. This is a new structured-subfamily sharpening of the [general half-mass interpolation theorem](short-free-interpolation-agent137.md), *not* the unrestricted Gate A or original Sun conjecture.

## Theorem

Let p≥5 be prime, and let f(t)=At²+Bt+C∈F_p[t] with A,C nonzero. Let S be an **indexed** sequence of N≥4p−4 points of the quadratic graph

    Γ_f={(t,f(t)):t∈F_p} ⊂ F_p².

Assume each point of Γ_f occurs at most p−1 times. Then S contains a nonempty subsequence of **at most p−1 terms** whose sum is (0,0). In particular all residues in Γ_f are nonzero since (0,f(0))=(0,C)≠0. The theorem remains valid for any invertible F_p-linear image of Γ_f.

This beats the general 5p−5 threshold for this irreducible/parabolic conic subfamily and imposes no separate affine-line mass hypothesis. A nonvertical line meets Γ_f in at most two points; a vertical line meets it in one. Thus any line automatically has mass ≤2(p−1), but that fact alone does not give the present 4p−4 threshold from the earlier argument.

## 1. Disjoint four-point pools

Let k=p−1. Order occurrences by increasing t∈{0,...,p−1} and distribute successive positions cyclically to k labelled bins. Every fixed t occurs at most k times consecutively, so it appears in distinct bins. The k bin sizes differ by at most one; since N≥4k, each bin contains at least four distinct t-values. Retain four occurrences from each bin, discarding the others. We obtain k pairwise disjoint four-point pools B_i⊂Γ_f with no repeated t-value in any pool.

Assume for contradiction that there is no nonempty zero-sum sublist of size ≤k.

## 2. One-parameter augmentation-ideal factors

Let R=F_p[F_p²]≅F_p[X,Y]/(X^p,Y^p), write g(a,b)=(1+X)^a(1+Y)^b, and let I=(X,Y). In particular I^(2p−1)=0 and its degree-(2p−2) component is the one-dimensional space F_p X^(p−1)Y^(p−1).

Fix a pool B={(t_j,f(t_j)):1≤j≤4}, t_j distinct. Seek coefficients w_0=1 and w_j∈F_p such that

    F_B = g(0)+∑_{j=1}^4 w_j g(t_j,f(t_j)) ∈ I².

The constant and linear augmentation conditions are

    1+∑w_j=0,    ∑w_j t_j=0,    ∑w_j f(t_j)=0.

Because A≠0, these are equivalent to ∑w_j=−1, ∑w_j t_j=0, ∑w_j t_j²=C/A. They are three independent linear equations in four unknowns: the Vandermonde matrix on four distinct t_j has rank three. Their solution space is a nonempty affine line w_j(s)=w_j(0)+s λ_j.

Normalize the nonzero homogeneous kernel vector by

    λ_j = 1 / ∏_{ℓ≠j}(t_j−t_ℓ)  ∈F_p.

Lagrange interpolation gives

    ∑ λ_j t_j^q=0 (q=0,1,2),    ∑ λ_j t_j³=1.

Consequently D_B=∑λ_j g(t_j,f(t_j)) lies in I². Its degree-two homogeneous symbol is

    σ₂(D_B) = A X Y + γ_B Y²

for some γ_B∈F_p, up to the conventional harmless binomial normalization of the Y² coefficient: the X² coefficient is ∑λ_j binom(t_j,2)=0, and the XY coefficient is ∑λ_j t_j f(t_j)=A. In particular **every variation symbol is divisible by Y and has nonzero XY coefficient A**, independent of the four t-values.

Every allowed factor is F_B(s)=F_B(0)+sD_B, with w_0=1 and F_B(s)∈I² for every s∈F_p.

## 3. Multiaffine socle annihilation

For the k=p−1 disjoint pools choose independent parameters s_i∈F_p, and consider

    P(s_1,...,s_k)=∏_{i=1}^k F_{B_i}(s_i)∈I^(2k)=I^(2p−2).

Hence P=C(s_1,...,s_k) X^(p−1)Y^(p−1), for a **multiaffine** scalar polynomial C (degree at most one in each s_i). Its full mixed coefficient is the socle coefficient of ∏ D_{B_i}. Since each σ₂(D_{B_i})=Y(A X+γ_iY), that coefficient is

    [s_1⋯s_k]C = A^k ≠0.

Therefore C is a nonconstant multiaffine polynomial. More precisely, the coefficient of s_1 in C, regarded as a polynomial of s_2,...,s_k, is a nonzero multiaffine polynomial, since its top coefficient is A^k. A nonzero multiaffine polynomial over F_p is nonzero at some assignment (induction on its number of variables, using |F_p|≥2). Fix such s_2,...,s_k. Then C is a genuine affine linear function of s_1 with nonzero slope, so choose s_1 to make C=0. Thus **P=0 in R**.

On the other hand, expanding the product as a linear combination of group basis elements, each term chooses either g(0) or exactly one occurrence from each of the k pools. The only possible identity-basis contribution is the all-empty selection, because we assumed there is no nonempty zero-sum subsequence of at most k=p−1 occurrences. Every empty coefficient w_0 equals 1, so [g(0)]P=1. Contradiction. The theorem follows.

## 4. Reproducible small check and scope

The elementary Python exact finite dynamic program `sims/parabolic-four-pool-check137.py` enumerates every multiplicity histogram on the p=5 graph f(t)=t²+1 with N=16 and each height ≤4. Among **70** feasible histograms, all 70 possess a nonempty zero-sum of length ≤4; none is a counterexample. This is a diagnostic only; the general theorem is proved analytically above.

The theorem's graph condition is genuinely stronger than arbitrary low-line-mass support. It is not by itself a complete solution of the short-bad height≤p−1 branch. A potential extension is to four-point pools on other irreducible conics: there the allowable quadratic-variation symbols lie in the two-dimensional harmonic plane of the conic, and their full mixed socle coefficient need not be plainly A^k. No such general-conic extension is asserted here.

## Proof obligations for independent review

Verify the cyclic distribution into p−1 distinct-point bins, the exact Vandermonde kernel and its XY coefficient, the multiaffine nonvanishing/zero argument over F_p, and the distinction between identity *group basis* coefficient and augmentation constant. Lean scalar/linear-algebra formalization would strengthen evidence but is not yet a full formalization of this proof.
