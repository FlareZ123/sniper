# Maximal-clique threshold Helly obstruction for the golden imaginary root

Agent62, 2026-12-10, issue #587. **Theorem (all orders):** if a finite simple graph G has i*phi as an independence root, where phi=(1+sqrt(5))/2, then G has at least nine maximal independent sets. This is an author-level exact structural exclusion, not an unrestricted minimum-order solution.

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


## 4. Sharp eight-label reduction and monotone threshold chains

The seven-label result can be strengthened by a second exact finite classification, without enumerating the huge class of eight-label cones.

If the maximal-face family contains a singleton, remove that isolated label: the face-count vector is obtained by adding one to the first coordinate of some seven-label Helly vector (and padding the last coordinate by zero). The seven-label program emits all 781 profiles with --profiles. If no singleton occurs and the family is pairwise intersecting, Helly makes its intersection nonempty; its downward closure is a cone and has Euler characteristic 1 (pair faces with/without a fixed common label). The empty family has Euler characteristic 0. None of these latter two cases supplies the first nonzero digit.

Otherwise choose disjoint maximal faces A,B, with |A|=a>=b=|B|>=2, so a is as large as possible among all disjoint pairs. Relabel to consecutive disjoint blocks of sizes a,b. Every other maximal face is incomparable with A,B; every facet of size greater than a must intersect every other facet. In particular those bigger facets must intersect both anchors. The nine possible size pairs for eight labels, and exact counts of visited anchored Helly antichains, are

| (a,b) | Count |
|---|---:|
| (2,2) | 479327 |
| (3,2) | 3026778 |
| (3,3) | 6398561 |
| (4,2) | 23657050 |
| (4,3) | 27865274 |
| (4,4) | 33259735 |
| (5,2) | 7181618 |
| (5,3) | 8519401 |
| (6,2) | 96483 |

The same increasing-list antichain/Helly test as in section 2 enumerates each anchored family once, imposing the extra largest-disjoint-pair restriction. Unused labels are allowed. A 256-bit face mask counts each rank by bit intersection. There is no assumption of uniqueness across different anchor choices.

After the singleton and anchored cases are united, the complete list of eight-label profiles with chi congruent to 1 modulo 5 and not 1 is

| Face counts (ranks 1,2,3; remaining ranks zero) | chi | Positive/negative budgets |
|---|---:|---:|
| (6,0,0) | 6 | 6/5 |
| (7,1,0) | 6 | 7/6 |
| (7,11,0) | -4 | 12/11 |
| (8,2,0) | 6 | 8/7 |
| (8,3,1) | 6 | 9/8 |
| (8,12,0) | -4 | 13/12 |
| (8,13,1) | -4 | 14/13 |
| (8,14,2) | -4 | 15/14 |
| (8,15,3) | -4 | 16/15 |
| (8,16,4) | -4 | 17/16 |

By section 3 only the last three profiles survive. In each, c_k=5, and every subsequent threshold family has rank at most three. Write its count vector f=(v,e,t), with chi(f)=v-e+t. For any subsequent threshold vector h=(v',e',t') we have coordinatewise h<=f, e'<=binom(v',2), t'<=binom(v',3). We deliberately relax all other simplicial and Helly constraints. The next digit is chi(f)-chi(h). Beginning with the integral carry after the first digit 5, use the same carry recurrence from section 3; retain every possible pair (f,carry) reached by such relaxed transitions, including zero-digit and unchanged-profile transitions. An actual polynomial would reach the empty profile and zero carry after finitely many levels. The replay rejects the even weaker terminal condition chi(f)=0 and zero carry.

The three reachable closures have respectively 2897, 6034, 11059 states, none terminal. The search continues until its queue is exhausted, independent of maximum clique size or polynomial degree. Thus every first threshold profile on at most eight labels is impossible. The all-order lower bound is **nine maximal independent sets**, strictly improving section 3. No graph-realization premise is needed beyond the threshold Helly lemma.

## Reproduction and scope (strengthened theorem)

From the problem directory:

    g++ -O3 -std=c++17 sims/golden-facet-helly-agent62.cpp -o /tmp/golden-facet-helly
    g++ -O3 -std=c++17 sims/golden-facet-helly8-agent62.cpp -o /tmp/golden-facet-helly8
    python3 sims/golden-facet-digits-agent62.py
    python3 sims/golden-facet-chain8-agent62.py /tmp/golden-facet-helly /tmp/golden-facet-helly8

All computations use exact integer arithmetic. The first two enumerations are finite classifications of families on labels, not graph enumeration by order. The carry closures have no degree cutoff or numerical assumption. This does not exclude order 23-26 in general, nor assert nine maximal independent sets suffice. Existing candidate unrestricted interval 23-27 remains unchanged. External novelty and independent review remain open. Next: exploit larger-label threshold profiles and combine the signed-digit obstruction with vertex-budget constraints on clique intersections.
