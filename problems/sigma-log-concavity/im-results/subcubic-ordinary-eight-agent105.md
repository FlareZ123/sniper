# Ordinary sigma-coefficient LC through index eight for subcubic bipartite graphs

Author-level extension of [the prefix theorem](subcubic-ordinary-prefix-agent105.md). For every finite simple bipartite graph with maximum degree at most three, S_q^2 >= S_(q-1) S_(q+1) for every integer 1<=q<=8. The earlier theorem covers q<=6, including graphs with isolated vertices or leaves. No new original-problem count; independent review and external priority not completed.

## Exact intermediate-order bounds

By the isolate/leaf deletion lemma of the preceding prefix proof, it suffices to check graphs of minimum degree at least two (the simultaneous prefix is preserved inductively). Let n be the order and b the number of degree-three vertices. Then b is even and m=n+b/2. For p>=3, the bipartite Kempe lower and repeated-Holder upper bounds proved earlier give

    L_p = p^n ((p-1)/p)^m <= P(p)
    P(p)^6 <= p^(3n) M(p,2)^(n-b) M(p,3)^b,
    M(p,d) = p^(-d) sum_j Stirling(d,j) (p)_j (p-j)^3.

All these are rational. Round the lower bound up and the sixth-root upper down to multiples of p(p-1), since every proper coloring partition has at least two classes and every (p)_j for j>=2 is a multiple of p(p-1). The integer sixth-root algorithm certifies u^6<=floor(U)<(u+1)^6. For p=0,1 take P(p)=0; for p=2, bipartiteness gives P(2)=2^c with 1<=c<=floor(n/4), since minimum-degree-two simple bipartite components have at least four vertices.

Write A_p=p! S_p for surjective proper p-colorings. Inclusion-exclusion over absent colors gives

    A_p=sum_(j=0)^(p-2) (-1)^j binom(p,j) P(p-j).

Each even partial sum is an upper bound and each odd partial sum a lower bound (Bonferroni). The full sum is exact since terms for zero and one colors vanish. Bound positive terms using the lower endpoint for a lower bound and upper endpoint for an upper bound; reverse the endpoints for negative terms. Intersect all these bounds, including the full sum and nonnegativity. Call the resulting exact endpoints a_p,b_p. It suffices that

    (q+1) a_q^2 >= q b_(q-1) b_(q+1).

The [Python checker](SigmaOrdinaryEight105.py) verifies this integer comparison for all 175 profiles (n,b) with 17<=n<31 at q=7, and all 299 profiles with 17<=n<38 at q=8. It deliberately includes unrealizable profiles. For n>=31 at q=7 and n>=38 at q=8 the earlier uniform sufficient condition 2q(q+1)(q-1)^n<=q^n applies, and the condition is monotone in n.

## Small orders

The [C++ checker](SigmaOrdinaryEightSmall105.cpp) is exactly the previous double-lex min-degree-two census, with palette limit raised from seven to nine and arrays enlarged accordingly. Every bipartite adjacency matrix can be row- and column-permuted to double-lex order, by selecting the lexicographically maximum row-major matrix. Each such matrix is generated, including disconnected graphs, with side sizes l<=r, 2r<=3l, 4<=n<=16. The checker enumerates all canonical partitions of the left side, counts right-neighborhood color multiplicities, evaluates P(1)..P(9) by falling factorial weights and triangularly inverts to S_1..S_9. Counts fit uint64 (<=9^16), comparisons use uint128. All comparisons at q=2..8 pass; the 8+8 shape has 709691 double-lex matrices. The [stdout](SigmaOrdinaryEightSmall105.out) records all shape counts.

Together with the earlier prefix and deletion lemma, this proves the claimed all-order prefix. This is an exact computer-assisted proof, not a fully Lean-formalized result.

## Replay

From the dossier: run python3 im-results/SigmaOrdinaryEight105.py; compile g++ -O3 -std=c++17 im-results/SigmaOrdinaryEightSmall105.cpp -o /tmp/eight105 and execute it without defining NDEBUG. Intermediate-order stdout: `7 31 175 PASS` and `8 38 299 PASS`. The higher ordinary indices outside the earlier growing uniform range remain open.
