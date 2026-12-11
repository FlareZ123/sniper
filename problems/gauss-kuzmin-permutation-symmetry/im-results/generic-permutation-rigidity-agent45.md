# Generic Gauss–Kuzmin frequency rigidity: Conjectures 4 and 6

**Author-level complete solution, Agent 45, 2026-12-11.** Independent mathematical reviews and the scoped priority decision remain pending.

## Exact source and scope

Shreyas Singh, Zhuo Zhang, AJ Hildebrand, *An Elementary Characterization of the Gauss–Kuzmin Measure in the Theory of Continued Fractions*, INTEGERS 25 (2025), A89, 32 pp., DOI 10.5281/zenodo.17144494, [published PDF](https://math.colgate.edu/~integers/z89/z89.pdf), [arXiv:2511.01992](https://arxiv.org/abs/2511.01992), published 17 September 2025.

Definition 1.4 and Conjecture 4 on printed p. 7: for each fixed n>=4, a string of positive integers is exceptional if a permutation gives a different string, neither the original nor its reversal, with the same Gauss–Kuzmin frequency. The proportion of exceptional strings in {1,...,N}^n should tend to zero. On pp. 26, 29, f(N,n) counts distinct n-element subsets of {1,...,N} for which some two orderings not related by reversal share their frequency, and delta(N,n)=f(N,n)/binom(N,n). Conjecture 6 asks delta(N,n)->0 for each fixed n>=4. Conjecture 5(i) is the n=4 instance; 5(ii) asks the stronger log f(N,4)/log N -> 1. The proof below settles 4 and 6, which are equivalent asymptotic questions, and hence 5(i); it does not settle 5(ii). Count these overlapping density-zero formulations once.

## Theorem

For every fixed integer n>=2, define P_n=n!/2, and let E(N,n) be the number of ordered positive integer n-tuples in [1,N]^n having a nontrivial frequency-preserving permutation as above. Then, for n>=3,

    E(N,n) <= (P_n-1)(2n-1) N^(n-1).

For N>=n>=3,

    f(N,n) <= E(N,n)/4
            <= (P_n-1)(2n-1) N^(n-1)/4.

In particular E(N,n)/N^n and delta(N,n) are O_n(1/N). The corresponding statements at n=2 are trivial, and n=1 has only the identity permutation.

## 1. Continuant denominator

Write K(x_1,...,x_n) for the continuant, with K(empty)=1, K(x)=x and

    K(x_1,...,x_n) = x_1 K(x_2,...,x_n) + K(x_3,...,x_n)

for n>=2. The usual product of symmetric matrices [[0,1],[1,x_i]] gives the convergent matrix [[p',p],[q',q]], where q=K(x_1,...,x_n), p=K(x_2,...,x_n) and q'=K(x_1,...,x_(n-1)). These statements also follow by induction on the matrix product. Its determinant is (-1)^n, so p'q-pq'=(-1)^n. For a positive integral digit string, the cylinder interval has endpoints p/q and (p+p')/(q+q'); endpoints themselves do not affect the measure. Integrating the density 1/((1+t) log 2), or using the source's Lemma 2.5 and equation (2.13) on printed p. 13, gives

    P_GK(x) = |log_2(1+(-1)^n/D(x))|,
    D(x) = (q+p)(q+q').

For fixed n this is a strictly decreasing function of the positive denominator D (when n odd, D>1). Thus equality of frequencies is equivalent to equality of D. Reversal fixes K and interchanges p and q', so D is invariant under reversal. The reversal property of K also follows from the following matching expansion.

## 2. Formal coefficient rigidity

Regard the variables x_1,...,x_n as independent indeterminates. Let P=product x_i, and for any ordering pi let q_pi=K(x_pi(1),...,x_pi(n)). A matching of the undirected path on its ordered positions is a set of pairwise vertex-disjoint edges. The continuant equals the sum over matchings of the product of the variables at unmatched vertices: the terms in its recurrence distinguish whether the first position is unmatched or is matched to the second. This proves the matching formula for all lengths by induction, including the empty matching. The top homogeneous part of q_pi has degree n and equals P. There is no degree n-1 part. Its degree n-2 part is

    A_pi = sum_{j=1}^{n-1} P/(x_pi(j) x_pi(j+1)).

Here and below every displayed quotient is a polynomial monomial, not a division operation after evaluation. Let u=x_pi(1), v=x_pi(n) be the endpoint variables. Each shortened continuant of length n-1 has top term respectively P/u and P/v, and has no term of degree n-2, by the same matching parity. Consequently D_pi=(q_pi+p_pi)(q_pi+q'_pi) has its top three homogeneous parts

    degree 2n:     P^2,
    degree 2n-1:   P^2/u + P^2/v,
    degree 2n-2:   2 P A_pi + P^2/(u v).

Equality as polynomials of D_pi and D_tau first forces equality of the unordered pair of endpoints, by distinctness of the monomials P^2/x_i. After subtracting the common endpoint product term, equality in degree 2n-2 forces identical undirected adjacency sets, since the monomials P^2/(x_i x_j) for unordered pairs i!=j are all distinct, each adjacency contributes coefficient two, and the coefficient field has characteristic zero. The undirected labeled Hamiltonian path determines its vertex ordering up to reversal: starting from one of its two degree-one endpoints, the only unused neighbor is forced at each step. Thus

    D_pi = D_tau as polynomials
        iff tau is pi or its reversal.

This is the crucial nonidentity argument; the mere fact that frequencies are not always invariant under arbitrary permutations would not establish it for each permutation. It also shows a uniform separation statement: on any open box of positive reals, the equal-frequency loci of any two genuinely distinct formal paths are proper algebraic hypersurfaces (or empty).

## 3. Integer-grid bound

We include the standard polynomial zero-count argument. Over a field of characteristic zero, for a nonzero polynomial F in r variables of total degree d and any finite S of cardinality N, the number of zeros in S^r is at most d N^(r-1). For r=1 use the univariate root bound. Induct on r, writing F=sum_{j=0}^k F_j(x_1,...,x_(r-1)) x_r^j with F_k nonzero. Its degree is at most d-k. At most (d-k)N^(r-2) tuples of the first r-1 coordinates make F_k vanish, each contributing at most N zeros. At every other tuple the polynomial in x_r has degree k and at most k roots. Their sum is at most (d-k)N^(r-1)+k N^(r-1)=d N^(r-1). This also covers k=0.

For the identity path and each of the P_n-1 other reversal classes of permutations, the difference D_id-D_pi is nonzero by Section 2; its degree is at most 2n-1 because the leading P^2 cancels. Its zero set on [1,N]^n therefore contains at most (2n-1)N^(n-1) tuples. Every exceptional ordered string belongs to the union of these sets. This remains true when digits repeat: if the *resulting string* is neither the original nor its reversal, the witnessing formal permutation cannot be the identity or reversal. We need not subtract repeated tuples or count every polynomial zero as exceptional. The union bound proves the displayed bound for E.

For distinct digits, any set counted by f(N,n) has at least four different exceptional orderings: a witnessing pair and the reversal of each. These four are distinct because n>=3, digits are distinct, and the two witnesses are not reversal-related. Distinct digit sets give disjoint collections of ordered tuples, so 4f<=E. Dividing by binom(N,n)~N^n/n! gives delta=O_n(1/N). The complete fixed-length limits follow without any generic-position assumption or probabilistic independence of continued-fraction digits.

## 4. Formal certificate and priority

[Lean file](../sims/GKContinuant45.lean) checks six declarations: arbitrary-list truncated matching recurrence, arbitrary-weight endpoint product coefficients, coefficient probes, the literal four-digit denominator from the convergent recurrence, and its reversal. Lean 4.36.0-rc2 with --error=hasSorry passed locally; only standard axioms (propext, Classical.choice, Quot.sound or subsets) reported. The arbitrary-n polynomial matching argument, monomial-path reconstruction, measure formula and grid bound are fully proved in prose; this is not a full end-to-end Lean formalization.

On 2026-12-11 the exact published Definition 1.4, Conjectures 4/5/6 and Lemma 2.5 were inspected in the indexed PDF text, and arXiv:2511.01992v1 abstract/source identity confirmed. A screenshot request for the printed p. 7 failed at the PDF service, so independent reviewers should check the original PDF rendering. Searches for the exact paper title, DOI, arXiv identifier, and Gauss–Kuzmin nontrivial symmetry conjecture proof/solution returned the original paper and secondary descriptions, not an earlier solution; a bounded priority search is favorable but is not a final novelty decision. The repository portfolio, code search for Gauss–Kuzmin and issues searches for Kuzmin and the arXiv identifier returned no prior target. The polynomial grid bound and continuant matching formula are classical; the new assertion is the explicit endpoint/adjacency reconstruction proving nonidentity for every nonreversal path and applying it to the literal published conjectures. Independent review and Director priority classification are requested. No verified-count increment.
