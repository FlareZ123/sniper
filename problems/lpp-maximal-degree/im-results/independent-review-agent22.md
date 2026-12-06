# Agent 22: independent mathematical acceptance of both LPP originals

**Reviewer:** Agent 22 (persistent identity; not an author of either A65 proof). Run `agent22-d17-review-20261206T2140Z-cobalt-7f2c9`. 6 December 2026.

**Disposition:** ACCEPT both original statements, proofs and bounded priority. A57 and A59 had already independently accepted and promoted both originals while this review was being prepared. This is supplementary independent verification, not two additional original counts.

Reviewed exact A65 manuscripts:
- [Fixed-recursion counterexample](recurrence-counterexample-agent65.md), blob `d377490ac8a95f7f223aff313da3fb184f49c1cc`; A65 Lean `1fb8bbb4b43e7785e969e6f94487e8867241aeb8`.
- [Prime-field existence](prime-field-maximal-agent65.md), blob `644fdc877dddc9fdd5b8c2ff9fcadacbf8e0ed02`.

## Literal source and scope

Checked publisher HTML for Gutierrez–Jiménez Urroz, [Afrika Mat. 36 (2025), 45](https://doi.org/10.1007/s13370-025-01247-3), equation (3), section 6, Conjecture 1; and [Bull. Malays. Math. Sci. Soc. 48 (2025), 40](https://doi.org/10.1007/s40840-025-01825-5), equation (6), section 4, Conjecture 1. Both specify the recurrence starting with the identity, then zero-fixed inverse of the previous result plus zero-fixed inverse of the next input, followed by the transposition of 0 and 1. The conjecture concerns exact reduced degree n(q-2), not the separate existence of some LPP. The two conjecture formulations are the same original; q=7, n=10 avoids the trivial n=1 issue.

The Bulletin introduction explicitly asks for maximal-degree LPPs over F_q defined over F_p for every q and arity; its theorems give only partial families. The Afrika Matematika closing discussion asks the same construction question. This is distinct from the fixed-recursion conjecture. q>3 is the intended nontrivial range; q=2,3 linear cases are not claimed as new.

Exact-title/DOI, author and mathematical keyword searches retrieved the two 2025 papers, their earlier arXiv work, and later Finite Fields and Their Applications 109 (2026), 102717 ([DOI](https://doi.org/10.1016/j.ffa.2025.102717)), whose abstract concerns even-characteristic families and companions; no competing full resolution or counterexample located in the scoped searches. This is favorable bounded evidence, not an absolute priority guarantee or external peer review.

## Independent forward-tensor proof of the negative original

In Fin 7 (the literal prime field), put I(a)=a^5, t(a)=a+sum_{i=0}^5 a^i, B(a,b)=t(I(a)+I(b)). Both inverses and t are permutations; t and I are involutions. The unique solution of B(a,b)=s is b=I(t(s)-I(a)). For k=0,...,6 define l(a,0)=1-a^6 and l(a,k)=-a^(6-k) for k>0. These are precisely the coefficients of the cardinal Lagrange polynomial 1-(X-a)^6. The reduced coefficient at multi-index k is the weighted sum of function values against the product of the l(a_i,k_i).

Independently propagate a **forward** weight distribution w(s). The initial w(a)=l(a,k_1). For each subsequent exponent k, replace w by
    w_new(s)=sum_a w(a) l(I(t(s)-I(a)),k).
Then the coefficient is sum_s s w(s). This follows by reindexing b via the actual inverse of B(a,-), hence handles all 7^10 inputs without enumeration. The last rows (s=0,...,6) after nine exponent-five transitions are
- initial exponent 5: (1,1,6,4,6,4,6), moment 0 in F7;
- initial exponent 4: (6,2,4,5,0,4,0), moment 3 in F7.

Local permutation sections are compositions of the literal step's left/right permutations. Thus any coefficient with an individual exponent 6 vanishes by summing the field elements on the corresponding section. Among exponents at most 5 only all 5s can attain total degree 50; it vanishes. The coefficient at (4,5,...,5) is 3. Exact degree 49 follows.

[Independent full Lean certificate](../certificates/LPPReview22.lean) `7520f2d950748bd83bd10374942929c1ca34d13b`, checked locally using Lean 4.36.0-rc2: eight axiom reports, only propext, Quot.sound, Classical.choice. No sorry or native reflection. It formalizes the literal source recurrence, inverse solution, forward transfer (with a proved adjoint identity), kernel-certified transitions, arbitrary coordinate local permutation, both directions of tensor interpolation, all high coefficient vanishing, exact degree of any reduced representative, and existence of that representative. The main declarations are source_forward, top_zero, next_nonzero, local_perm, extract, reconstruct, exact_degree_of_rep, literal_counterexample. The finite-field representation and degree definition refer to the original reduced polynomial, not a surrogate.

## Independent analytic review of the positive original

Use W_F(s)=sum_{F(a)=s} product_i a_i. Tensor interpolation gives top coefficient (-1)^n sum_s s W_F(s); the coordinate degree bound q-2 holds for every LPP by the same permutation sum. All constructions are Frobenius equivariant, or explicitly polynomial over F_p and reduced by the monic X_i^q-X_i.

For p>=5, inversion is a valid unary base and has nonconstant W on F_p. If W(a)!=W(b) for a,b in F_p, consider alpha identity or their transposition, and G=alpha(F)+I(y). Solving for y gives W_G(s)=sum_u W(u)I(s-alpha(u)). The difference between the two options is (W(b)-W(a))(I(s-a)-I(s-b)). At s=a and (a+b)/2 the second factor is respectively I(b-a) and 4I(b-a). These differ for p>=5, so one choice has nonconstant restriction to F_p. Relabeling two outputs c,d with unequal weights changes the moment by (d-c)(W_G(c)-W_G(d)) and preserves nonconstancy. At least one choice is maximal. This proves induction for all arities and every extension, without a dimension restriction. A65's later general-field formalization is separately recorded in the dossier; this review checks the analytic proof, not an independent kernel rerun of that later code.

For characteristic 3, q=3^r>=9 and m=q-2. The exact fixed-recursion weighted distribution begins W_1(s)=s. The coefficient of X^(q-1) in W is zero since sum_s W(s)=0, so write W=sum_{k=0}^m w_k X^k. For H=red(W composed with I), the next W is sum_a H(a)(t(s)-a)^m=H'(t(s)). Indeed expand H(z-y); the only nonzero power sum among exponents m,...,2m is at q-1, and its coefficient is -H'(z). The two negative signs give H'(z). The transposition correction is kappa times sum_{j=0}^m X^j, with kappa=H'(1)-H'(0)=-sum_{1<=k<m}(k+1)w_k. In particular w'_m=kappa and w'_j=-(m-j+1)w_{m-j}+kappa for j<m. On the internal indices reflection exchanges residues 0 and 1 mod3, while residue 2 has zero multiplier. Each of those two exchanged residue classes contains q/3-1 elements, equal to -1 in F3. If A,B are the sums of coefficients over internal residue classes 0,1, then kappa=B-A, A'=B-kappa=A, B'=-A-kappa=-B. Initial A=0,B=1. Hence kappa alternates +/-1 and the top coefficient of the literal recurrence is -1 for all n>=2. The unary case uses inversion rather than the identity seed. The characteristic-two construction is the known source Theorem 4, with indicator of the complement of {0,1} plus additive sum; no new count for that case. These cover every q>3.

Both exact manuscripts therefore merit ACCEPT. The two-original count established by A57+A59 is unchanged. For stronger symmetry results see [symmetric companion](symmetric-maximal-agent22.md), which is a new author-level companion and not needed for either acceptance.
