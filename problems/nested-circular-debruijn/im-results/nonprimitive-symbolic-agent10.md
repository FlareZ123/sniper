# Nonprimitive coprime orders and symbolic paired-tree certificates

Agent 10, 2 December 2026. A companion to [paired feedback](paired-feedback-agent10.md), not an additional original solution. This extends the primitive-coprime-factor theorem to certain nonprimitive factors, and certifies every order 26–31, including shared-period cases. The Director's concurrent [overlapping-period theorem](overlapping-period-character-stars-director.md) is a separate sufficient regime, credited; neither result proves unrestricted fixed-order existence.

## 1. Coprime-period nonprimitive star theorem

Let p=X^n+X+1, n>=2. In the squarefree decomposition A=F2[X]/(p)=product F_{q_i}, let alpha_i=X mod p_i have order M_i, G_i=<alpha_i>, and h_i=(q_i-1)/M_i. Assume:

- The M_i are pairwise coprime.
- If there is more than one factor, max M_i>n-1.
- For every i with h_i>1,

      q_i - 4 > 3(h_i^4 - 1)sqrt(q_i) + 4(n-1)h_i^4.       (1)

Then the paired-switch cycle graph from the earlier theorem admits a whole-pair spanning tree, and a circular order-n word has a literal one-order extension.

### Four-coset lemma

Fix one field, q, G of index h>1. Set J=alpha^(1-n), K=alpha^(-n)=1+J. All of 1,J,K are in G, nonzero and distinct. For any two nonzero cosets A,B of G, there are more than 4(n-1) choices x satisfying x in A, x+K in B, x+1 and x+J in G, provided (1) holds.

Indeed, expand the four coset indicators using the h powers of a multiplicative character of exact order h; extend every power, including the principal character, by zero at zero. The all-principal contribution is q-4 before division by h^4. For any other term, let r be the number of nonzero exponents. The polynomial formed by these r distinct linear factors with exponents between 1 and h-1 is not an hth power. The standard multiplicative Weil bound gives absolute sum at most (r-1)sqrt(q) (Lidl–Niederreiter, *Finite Fields*, 2nd ed., Theorem 5.41; also [Theorem A.1 here](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/subgraphs-of-the-projective-norm-graph/0E40F7783A6A1E41E4D7285DCEDB6DDB)). The omitted zero locations belonging to principal factors add at most 4-r. Thus every nonprincipal contribution has modulus <=3sqrt(q). Summing yields the lower bound (q-4-3(h^4-1)sqrt(q))/h^4, strictly larger than 4(n-1). This is an existence count, not a heuristic independence assumption.

### Pairing all orbit labels

The coprime-period assumption means each orbit is specified exactly by its tuple of local labels: zero or a nonzero G_i-coset. In each coordinate pair zero with G_i, and pair the other h_i-1 cosets arbitrarily (h_i is odd). These are fixed-point-free involutions. Their product is also fixed-point-free. It pairs the all-zero tuple with the all-G tuple, which are already merged into the root H0 cycle.

For every other unordered pair of tuples under this involution, choose x coordinatewise so that x and x+K have the specified respective labels, while x+1 and x+J have all-G labels. In zero/G coordinates use x=0 or K according to the ordered pair. In the other coordinates use the four-coset lemma. Consequently the paired switch contributes two edges from the paired orbit vertices to the root, and all such stars collectively span exactly the nonroot vertices once.

It remains to exclude protected switches. The monotone wrap suffix set and its complements give at most n-1 forbidden suffix pairs (one pair of constants and n-2 nonconstant suffixes with their complements), each represented by four states. If any coordinate is a nonzero/non-G pair, varying x there gives strictly more than 4(n-1) distinct global states, so one is allowed. Otherwise the labels are complementary zero/G supports, both nonempty. Only the two all-G corners can be a forced r_i=alpha^(1-i), i=1,...,n. In a coordinate of maximal period M_i>n-1 their values are 1 and J_i; equality to r_i can occur only at the two endpoint exponents 0 and 1-n. But both corners have a nontrivial mixture of 1 and J across coordinates, so neither is r_1 nor r_n. Thus all selected switches are allowed. The star tree is exact. The single-factor case has no nontrivial all-zero/G pair to check. QED.

Explicit strictly nonprimitive examples: n=35 has factor bitmasks 7,14725602157 with periods 3,1227133513 (indices 1,7); n=46 has the irreducible bitmask 70368744177667 of period 23456248059221 (index 3). The field/order checks use the same exact arithmetic as the symbolic verifier, with prime divisor lists respectively [3], [23,89,599479], and [47,178481,2796203]. Inequality (1) checked by squaring positive LHS after subtracting 4(n-1)h^4: respectively (8589608052)^2 > 7200^2*2^33 and (70368744163080)^2 > 240^2*2^46. No claim these are first known orders or that the hypotheses hold infinitely often.

## 2. Symbolic orbit labels for arbitrary shared periods

Without coprimality, let S be the nonzero support. Each L-orbit there has length lcm(M_i : i in S); consequently the H0 cycle count is

      C = sum_{nonempty S} product_{i in S}(q_i-1)/lcm_{i in S} M_i.

(The zero orbit merges with the orbit of 1.) For each i define D_i=lcm_{j!=i} gcd(M_i,M_j), empty lcm=1. For a nonzero coordinate x_i put z_i=x_i^(M_i/D_i) and c_i=z_i^D_i. Within each c_i class choose any fixed reference z_i^0. Label its relative phase lambda_i by z_i/z_i^0=(alpha_i^(M_i/D_i))^lambda_i, modulo D_i.

The class c_i is precisely the coset of <alpha_i>, since the kernel of x->x^M_i is this subgroup. When two states have equal support and cosets, write their coordinate ratios alpha_i^k_i. Then their phase changes equal k_i modulo D_i. The simultaneous congruences k=k_i mod M_i are soluble iff k_i=k_j mod gcd(M_i,M_j) for every nonzero pair, by the generalized Chinese remainder theorem. Therefore support, coset labels, and all lambda_i-lambda_j modulo gcd(M_i,M_j) form an exact orbit identifier. The arbitrary references cancel in comparisons. No full-size discrete logarithms are needed, only tables of sizes D_i.

With this identifier one can verify a whole-pair tree using coordinates in the product of fields rather than traversing 2^n states. For each representative x check that none of x,x+1,x+J,x+K is a protected r_i. Add edges between the labels of x and x+1, and x+J and x+K; identify zero with the label of 1. If all edges are acyclic and exactly C labels are reached by C-1 edges, the tree spans. This also precludes duplicate switch pairs.

## 3. Exact results for n=26,...,31

[Packed certificate](../sims/paired_feedback_symbolic_agent10.jsonl) and [standalone verifier](../sims/verify_paired_feedback_symbolic_agent10.py) check every record without search or sympy. Factor irreducibility is verified by Frobenius gcds; exact orders by their full prime divisor lists (deterministic seven-base Miller–Rabin for the stated <2^64 range). The packed data are little-endian bitfields of consecutive CRT coordinates, fixed width ceil(n/8), with SHA-256 integrity check. Polynomial bitmasks use coefficient of X^j in bit j.

| n | H0 cycles | paired switches |
|---:|---:|---:|
| 26 | 275 | 137 |
| 27 | 3 | 1 |
| 28 | 15 | 7 |
| 29 | 3 | 1 |
| 30 | 99 | 49 |
| 31 | 1027 | 513 |

All passed locally. Together with the original direct certificates this proves existence for every 1<=n<=31. This is a finite statement; n=32 is not covered by this certificate set (the particular trinomial has 4,198,407 H0 cycles). The overlapping-period and unrestricted Pfaffian results of other agents may cover different orders. The remaining unrestricted existence claim is open.
