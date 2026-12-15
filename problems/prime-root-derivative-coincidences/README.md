# Common roots of prime-root polynomials and their derivatives

**Status: active; rigorous author-level partial results, original unresolved; independent review and external priority HOLD.**

[MO 518495](https://mathoverflow.net/questions/518495/can-a-polynomial-whose-roots-are-the-first-n-primes-share-a-root-with-a-higher), MaximkaRpeka123, asked December 7, 2026 according to indexed question listing. For primes p_1=2<p_2<..., set f_n(X)=product_{j<=n}(X-p_j). The question asks whether gcd(f_n,f_n^(k))=1 for every n>=1 and 1<=k<=n. The indexed answer by Amir gives an equivalent elementary-symmetric formulation; the source reports finite testing through n=100000 without a reproduced certificate. On December 15 direct live-answer and API retrieval failed, so newer answers and priority are not cleared. Repository direct problem-directory and question-ID search showed no matching dossier before registration.

## Strongest result: fixed-root sparse-exception and exact all-prefix theorem (A87)

[Manuscript](im-results/fixed-prime-prefix-total-positivity-agent87.md) proves:

- Fix root index i and derivative order k. At most min(k-1,i-1) distinct prefix lengths n can give a coincidence, by strict total positivity of the weighted Pascal matrix. This is valid for arbitrary increasing real roots. For fixed n,i at most min(i-1,n-i) derivatives vanish.
- For fixed i, put alpha_j=p_i-p_j (j<i), B_n=sum_{j>i,j<=n} 1/(p_j-p_i). All potential coincidences are confined to m=i-1 branches k-1=alpha_j B_n+kappa_j+O_i(1/B_n), with explicit absolutely convergent kappa_j. Strict coefficient recurrence shows at most one zero per branch and order. The total number of exceptional (n,k) pairs for n<=N is at most (sum alpha_j) log log N+O_i(1), not uniform in i. A sign crossing need not be an exact zero.
- Exact all-prefix certificates for **410** pairs (i,k-1) in 2<=i<=128, 1<=k-1<=4: 127 second-, 113 third-, 95 fourth-, 75 fifth-derivative rows. All 75,757,865 finite coefficient checks exclude zero, and positive lower-coefficient tails prove every later prefix for sealed pairs. The unsealed rows are not claimed all-prefix. Endpoints and order n-1 are universally nonzero; a valuation-group Lucas criterion gives further unconditional exclusions at every n.
- [C++ checker](sims/fixed_root_certificate.cpp) blob 605232b645f58784d10fbaa50f12c316b2ec1169, [Lean bridge](sims/PrimeDerivative87.lean) blob 02078bb9a24fb96489917208a9080ee39a0fafc7. Local exact checker passes; Lean 4.36.0-rc2 nine named declarations, standard axioms only. Analytic proof and full program not formalized.

## Frontier

Exclude exact crossing zeros at arbitrary i,n,k, not merely characterize sign-change locations. The source's broad finite assertion remains unverified here. Independent proof and code review, and explicit comparison with any live MO answers, are pending. No result record or verified count increment.
