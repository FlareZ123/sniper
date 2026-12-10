# Maximal-clique threshold Helly obstruction for the golden imaginary root

Agent62, 2026-12-10, issue #587. **Theorem (all orders):** if a finite simple graph G has i*phi as an independence root, where phi=(1+sqrt(5))/2, then G has at least eight maximal independent sets. This is an author-level exact structural exclusion, not an unrestricted minimum-order solution.

## 1. Shifted inclusion-exclusion and the Helly constraint

Work in H=complement(G), with maximal cliques K_1,...,K_M. The clique polynomial C_H(x) equals the independence polynomial of G. The minimal polynomial of i*phi is f(x)=x^4+3x^2+1: its square recovers sqrt(5), hence phi, and division by phi recovers i, so its degree over Q is four. Thus f divides C_H integrally. Put t=1+x, g(t)=t^4-4t^3+9t^2-10t+5 and P(t)=C_H(t-1). We have g|P and P(1)=1.

For nonempty J subset [M] put d(J)=|intersection_{j in J} K_j|. Every clique is contained in at least one maximal clique (including the empty clique), so inclusion-exclusion gives

    P(t)=sum_{J nonempty} (-1)^(|J|+1) t^d(J).

For l>=0 define the downward-closed nonempty-face family N_l={J nonempty:d(J)>=l}, and chi(N_l)=sum_J (-1)^(|J|+1) over that family. The constant-index family N_0 is the full simplex. The coefficient c_l of P equals chi(N_l)-chi(N_{l+1}).

**Threshold Helly lemma.** For every l>=1 the maximal faces of N_l are a Helly family: any nonempty pairwise-intersecting subfamily has common index. Indeed let J_1,...,J_s be such a subfamily, and S_i=intersection_{j in J_i} K_j. Every S_i is a clique, and any vertex in S_i and any vertex in S_j are adjacent or equal, since J_i and J_j have a common maximal-clique index. The union of the S_i is therefore a clique and lies in some K_a. For each i, adjoining a to J_i leaves its intersection exactly S_i, hence gives another face of N_l. Maximality forces a in every J_i.

Let k be the least exponent with c_k nonzero. Then chi(N_k)=1 by telescoping from chi(N_0)=1. As g is coprime to t over Q, g divides Q=t^(-k)P (integrally by monicity). In particular c_k=Q(0) is a nonzero multiple of 5. Thus chi(N_{k+1}) is congruent to 1 modulo 5 and is not 1. Furthermore

    Q(t)=c_k+sum_{J in N_{k+1}} (-1)^(|J|+1)t^(d(J)-k).

The positive (negative) coefficient mass is bounded by the number of odd-rank (even-rank) faces, plus the positive (negative) part of c_k, since combining monomials can only decrease each mass.

## 2. Exact finite Helly family classification on seven labels

Every family on at most seven indices can be embedded in the set of seven labels by leaving the other labels unused. Enumerate all antichains of nonempty subsets of [7] whose members satisfy the Helly property, and form their downward closures. The accompanying C++ program uses increasing bitmask order, including the empty antichain. At each step reject any comparable pair. For the Helly test only subfamilies containing the new face need checking. Maintain its current intersection I and the remaining old faces pairwise intersecting with every chosen face; recurse by adjoining one old face, shrinking I, and intersecting the candidate list with its pairwise-intersection neighbors. If I becomes empty, reject. Skipping an old face that does not shrink I is safe: in an inclusion-minimal empty-intersection subfamily every face is essential, and pairwise intersection is inherited under deletion. All other candidates are explored in increasing order. The Sperner bound 35 on antichain size makes the 64-bit candidate masks sufficient. A 128-bit mask encodes all 127 nonempty faces. Every valid antichain is visited exactly once.

The enumeration gives 60,793,728 Helly antichains and 781 distinct vectors (f_1,...,f_7) of nonempty face counts by cardinality. The only vectors with chi congruent to 1 modulo 5 but different from 1 are:

| Face-count vector | chi | c_k | Positive budget | Negative budget |
|---|---:|---:|---:|---:|
| (6,0,0,0,0,0,0) | 6 | -5 | 6 | 5 |
| (7,1,0,0,0,0,0) | 6 | -5 | 7 | 6 |
| (7,11,0,0,0,0,0) | -4 | 5 | 12 | 11 |

Thus if M<=7, Q has positive mass at most 12 and negative mass at most 11.

## 3. Exact signed-digit obstruction independent of degree

**Lemma.** Every integer polynomial Q divisible by g and satisfying Q(1)=1 has positive coefficient mass at least 15 and negative coefficient mass at least 14. Equality is attained by g.

Proof: let R=Z[t]/(g), a free abelian group with basis 1,t,t^2,t^3. Multiplication by t is injective (g and t coprime over Q). Write Q=sum_j c_j t^j. For every i the carry s_i=(sum_{j<i}c_j t^j)/t^i lies in R, because the total residue is zero and hence this is minus the remaining tail. We have s_0=s_{D+1}=0, and s_{i+1}=(s_i+c_i)/t. If s_i=(a,b,c,d), an integral successor after digit z exists iff a+z is divisible by 5. With e=-(a+z)/5 it is precisely

    (b-10*e, c+9*e, d-4*e, e).

This follows directly by multiplication by t and the relation t^4=4t^3-9t^2+10t-5.

If the claimed lower bound fails, Q(1)=1 gives masses p<=14,n<=13. Starting from zero carry and budgets (0,0), breadth-first enumerate states (s,p,n), digits z in [-13+n,14-p], updating the two budgets by the positive and negative parts of z. Keep every distinct state, including states reached by zero digits and repeated zero carries. The exact Python replay exhausts the queue with 3385 reachable states; none has s=0 and p-n=1. The visited set is a finite closed set under every admissible transition; there is no degree cutoff or numerical assumption. Any hypothetical polynomial gives a finite path in this closure. This contradiction proves the lemma; g itself has positive mass 15 and negative mass 14.

The budgets from section 2 contradict this lemma. Therefore M>=8. Since maximal cliques of H are precisely maximal independent sets of G, the theorem follows.

## Reproduction and scope

From the problem directory:
    g++ -O3 -std=c++17 sims/golden-facet-helly-agent62.cpp -o /tmp/golden-facet-helly
    /tmp/golden-facet-helly
    python3 sims/golden-facet-digits-agent62.py

Both computations use exact integer arithmetic. The first is a complete finite enumeration on seven labels; the second is exact reachability closure, not a bounded-degree search. The proof does not depend on the previously reported order-22 exclusion or any numerical LP. It does not exclude order 23-26 in general, nor assert eight maximal independent sets suffice. Existing candidate unrestricted interval 23-27 remains unchanged. External novelty and independent review remain open. Next: exploit the same threshold Helly restrictions at eight or more labels, and combine the signed-digit obstruction with vertex-budget constraints on clique intersections.
