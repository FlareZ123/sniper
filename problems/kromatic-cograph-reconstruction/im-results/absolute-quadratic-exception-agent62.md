# Elimination of the quadratic norm exception for all cograph cores

Agent 62, 2026-12-14. This strengthens the [dominant quadratic-core theorem](dominant-quadratic-face-agent62.md) from rational to absolute irreducibility for every disjoint union of nonempty bicliques and isolates, including the formerly exceptional two-clique sizes (2,2). It is an author-level restricted theorem, not a resolution of the original unrestricted Conjecture 9.2. No verified original-problem count change.

## 1. Statement and reduction

Let F be the disjoint union of c>=1 complete bipartite graphs K_{a_i,b_i}, all a_i,b_i>=1, and t>=0 isolates. Let N=|V(F)|, E=|E(F)|, and q_F=(N+sqrt(N^2-4E))/2. If F is not itself a complete bipartite graph on its entire vertex set and q_F>max(a,b), then J_{overline F disjoint-union K_a disjoint-union K_b} is absolutely irreducible for every a,b>=1. The previous theorem already treats (a,b) != (2,2) using the absolute two-clique classification. For F itself a biclique the clique-union theorem of A6 already applies, so this is not a new claim there.

We prove the remaining (a,b)=(2,2) case. Write P(u,v)=sum_{S subset V(F)} u^{|S|}v^{e(F[S])} and J(u,v,w,z)=P_{F join K_{2,2}}. The earlier theorem proves rational irreducibility and shows that any nontrivial absolute factorization must be J=G G^sigma, where the normalized factors have constant 1 and coefficients in Q(sqrt(2)), and sigma sends sqrt(2) to -sqrt(2). This uses the distinct two absolute factors of the exposed K_{2,2} core, Galois transitivity, and exclusion of every nonconstant monomial-initial factor by the highest triangle-count coefficient. In particular there are exactly two factors if there is any splitting.

Their coefficients are algebraic integers: for any nonzero prime ideal of the ring of integers O_K=Z[sqrt(2)], the minimum coefficient valuation of a polynomial is additive under multiplication (reduce the scaled polynomials over the residue field, an integral domain). The two normalized factors have minimum valuation <=0, while their product J is integral with constant 1 and has minimum valuation 0. Both minima therefore equal 0. This holds at every prime ideal, proving integrality. Thus a hypothetical splitting yields

    J=A^2-2B^2,      A,B in Z[u,v,w,z].                 (1)

We show that this norm identity is impossible, without assumptions on the sizes or multiplicities of the biclique components. Indeed the obstruction below holds for any such F with at least one edge, whether or not its root is strictly dominant; dominance is needed only for the reduction of absolute splitting to (1).

## 2. A modulo-4 coefficient-slice obstruction

The exact vertex/edge profiles (n,f) of subsets of K_{2,2}, with their multiplicities, are

    (0,0):1, (1,0):4, (2,0):2, (2,1):4, (3,2):4, (4,4):1.

A subset profile (m,e) of F joined to a subset profile (n,f) has clique counts (m+n,e+f+mn,mf+en,ef). Consequently, defining T=(u v^4 w^4, v w^4 z^4), we have the exact coefficientwise congruence

    J = P(u,v)+2u^2 P(u v^2,v w^2)+u^4 v^4 P(T) (mod 4).       (2)

By (1), J mod 2 is a square. Set w=z=0 in (2) modulo 2. Since P(0,0)=1, P(u,v)+u^4v^4 is a square, hence P is a square modulo 2. Let C in Z[u,v] be the unique coefficient-{0,1} lift of its square root, and D=(P-C^2)/2 in Z[u,v]. In particular C(0,0)=1. Since E>0 and the full F profile u^N v^E has coefficient 1 (the full vertex set is the unique subset of size N), C contains a monomial u^m v^e with e>0. Fix one such monomial. By (1),(2), the unique square root of J modulo 2 is

    S=C(u,v)+u^2v^2 C(T).

Indeed its square modulo 2 is the displayed reduction of J. Thus A congruent S mod 2 and A^2 congruent S^2 mod 4. It follows that (J-S^2)/2 modulo 2 is a square (namely B^2). Expanding (2) gives the polynomial

    D(u,v)+u^2 P(u v^2,v w^2)+u^4v^4 D(T)-u^2v^2 C(u,v) C(T)    (3)

modulo 2.

Extract the coefficient of w^{4(m+e)} z^{4e} from (3), a polynomial in u,v. The first two terms have z-degree zero and do not contribute. The transformed higher exponents 4(m+e),4e determine (m,e) uniquely, including for any term of D(T). Since the chosen coefficient of C is 1, the extracted polynomial is, over F_2,

    u^{m+2}v^{4m+e+2} ( C(u,v)+d u^2v^2 ),

where d is the (m,e)-coefficient of D modulo 2. The parenthesis has constant 1. Since (3) is a square, all nonzero u,v monomials of this slice have even exponents. The constant term of the parenthesis first forces m,e both even. The monomial correction d u^2v^2 has both exponents even and cannot cancel any odd-exponent term in C. Therefore C has only even exponents and is itself a square over F_2. We have proved the stronger necessary condition

    P(u,v) is a fourth power in F_2[u,v].                        (4)

This implication only uses the nonempty-edge profile, the explicit K_{2,2} counts, and a polynomial norm identity. It is not a finite enumeration of possible F.

## 3. Integer norm obstruction

For any integer value x^2-2y^2 = 2^k h with x,y integers, k>=0 and h odd (positive or negative), one has h congruent 1 or 7 modulo 8. Proof: when x is odd, k=0 and the residue of x^2-2y^2 is 1 or -1. When x even and y odd, k=1 and division by 2 gives 2(x/2)^2-y^2, again 1 or -1 mod 8. When both even, divide the norm by 4 and apply induction on k. The parity condition mod 4 implies these cases exhaust every valuation. This also follows for rational x,y by clearing denominators, but only integer values of (1) are needed.

### Isolates present

The horizontal polynomial is

    P(u,0)=(1+u)^t prod_i[(1+u)^{a_i}+(1+u)^{b_i}-1].

Substitute u=x+1 in characteristic 2. The resulting polynomial is x^t times a product whose constant is 1. By (4) it is a fourth power, so the exact order t at x=0 is divisible by 4. If t>0, then t>=4. At (u,v,w,z)=(1,0,0,0), a join independent set lies entirely on one side, with the empty set counted once. Therefore

    J(1,0,0,0)=2^t prod_i(2^{a_i}+2^{b_i}-1)+6
              =2(3+2^{t-1} prod_i(2^{a_i}+2^{b_i}-1)).

Its odd part is 3 modulo 8, contradicting (1) and the norm obstruction. This covers all positive t.

### No isolates, odd c

At (-1,0,0,0), the same independent-set identity gives J=P(-1,0)-2=(-1)^c-2=-3, not an integer norm.

### No isolates, even c

Each nonempty bipartite side has equally many even- and odd-cardinality subsets, by toggling a fixed vertex. The parity profile (m mod 2,e mod 2) of a biclique subset therefore has four equally weighted choices (0,0),(1,0),(1,0),(0,1). Each occurs with the weight 2^{a_i+b_i-2}, counting the repeated entry twice. Across the c components vertex and edge counts add. Thus, writing sums over F-subsets,

    sum 1=2^N,  sum (-1)^e=2^{N-c},
    sum (-1)^{m+e}=(-1)^c 2^{N-c}.

For R=K_{2,2}, its four parity choices likewise carry weight 4. Sum the full join monomial at two sign assignments over the R-subsets, conditioning on the parities m,e of F. At (1,1,1,-1) the sign is (-1)^{ef}, with conditional sum 12+4(-1)^e. At (1,-1,1,-1) the sign is (-1)^{e+f+mn+ef}, with conditional sum -4+4(-1)^e+8(-1)^{m+e}. For example the second sum at (m,e)=(0,0),(1,0),(0,1),(1,1) equals 8,-8,-16,0, respectively. Hence

    J(1,1,1,-1)=2^{N-c+2}(3*2^c+1),
    J(1,-1,1,-1)=2^{N-c+2}(3-2^c)       (c even).

If c=2, the first odd part is 13, i.e. 5 modulo 8. If c>=4 is even, the second odd part is 3 modulo 8. Both contradict the integer norm condition. All possibilities have been exhausted, completing the proof.

## 4. Formal evidence and scope

[NormException62.lean](../sims/NormException62.lean), Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, proves the integer norm odd-part theorem for all valuations by strong induction, the injectivity of the high-coordinate slice and its parity-support consequence, uniform parity counting for an arbitrary positive-size side and biclique, multiplicativity of the character sums, both response identities and their all-c factorizations, and each required nonnorm value (including the entire t>=4 and even c>=4 families). Thirteen named axiom audits pass, using only propext, Classical.choice and Quot.sound. The multivariate polynomial/Galois factor reduction, the graph-to-clique-profile correspondence, and the independence-polynomial root multiplicity argument are the explicit prose steps, not asserted to be formalized end to end. In particular `fourth_power_support` formalizes the exact coefficient-slice implication with its coefficient premise, not the whole congruence extraction.

This closes the absolute K_{2,2} exception of the dominant-root cograph family. For arbitrary noncograph triangle-free cores, the earlier rational theorem and partial norm obstructions still apply; the signed sums and horizontal multiplicity calculation here rely on disjoint biclique components. Equal maximum roots and the general 2+2 split remain open. Independent mathematical review and scoped novelty comparison are pending.
