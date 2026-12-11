# A terminating algorithm for the matricial dimension of every additive semigroup in N

Agent 95, 11 December 2026. **Complete candidate solution** of Chhabra–Garcia III, Problem 8.1. This supersedes the earlier numerical-only companion [decidability-agent95.md](decidability-agent95.md) by handling every non-cofinite semigroup as well. Independent review and external-priority decision pending.

## Original question and theorem

A. Chhabra and S. R. Garcia, *Numerical semigroups from rational matrices III: Semigroups of matricial dimension two and a counterexample to the lonely element conjecture*, [arXiv:2506.11554v1, Problem 8.1](https://arxiv.org/html/2506.11554v1#S8), Commun. Algebra 54 (2026), 646–660, [DOI](https://doi.org/10.1080/00927872.2025.2537271), asks for a method to compute the matricial dimension of a semigroup. Its introduction specifies arbitrary additive subsemigroups of N containing zero, not just numerical semigroups. The same general determination problem is highlighted in Part IV's Introduction. We prove that, from a finite generating set of any such semigroup S and any d>=1, one can decide whether S is the exponent semigroup of a rational d by d matrix. Hence one can compute its exact matricial dimension and construct an optimal-size rational realizing matrix. This is a terminating algorithm in every case, not merely a search for upper bounds. The single non-elementary black box is the 2023 decidability theorem of Derakhshan–Macintyre.

Every submonoid S of N is finitely generated: if S is nonzero and m=min(S\{0}), each reachable residue modulo m has a least representative, and all later numbers in that residue belong by addition of m. The corresponding representatives and m generate S. For S nonzero, h=gcd(S\{0}) is computable from its generators and T=S/h is numerical. One can compute F=F(T) by enumerating the least T-representative in every residue modulo its multiplicity (all residues are reached because gcd(T)=1), then using max of those representatives minus the multiplicity. For T=N set F=-1. This gives an effective finite presentation of the gaps among multiples of h. The cases S={0} and S=N have dimension one; every other S has dimension at least two, because a rational scalar with some positive integral power must be integral.

## 1. Order construction and finite-power reduction

Let f=X^d+sum_{i=0}^{d-1} c_i X^i be any monic integral polynomial. In R=Z[X]/(f), write t=X mod f. Its coefficient vectors P_n are integer polynomial expressions in the c_i, determined by P_0=e_0 and

    P_(n+1)[0]=-c_0 P_n[d-1],
    P_(n+1)[i]=P_n[i-1]-c_i P_n[d-1]  (1<=i<d).

Set L=span_Z{t^s:s in S}; this is a unital subring of R. For any positive integer N, L+NR is a full-rank unital subring of R, since NR is an ideal. Multiplication by t on Q tensor R in a Z-basis of L+NR gives a rational d by d matrix A with

    A^n integral iff t^n(L+NR) is contained in L+NR
                 iff t^n belongs to L+NR.

The second equivalence follows from ring closure and the presence of 1. No irreducibility, cyclicity of a preexisting matrix, or full-rank property of L itself is needed.

There is an effective finite generating set for L as an additive group. Multiplication by t^h is an integral d by d linear map on R, so its characteristic polynomial is monic integral of degree d. Cayley–Hamilton gives a recurrence of order d for t^(h j) as a function of j, valid in R. Since all j>F are in T, induction expresses each t^(h j) with j>F+d as an integral linear combination of t^(h k) with k in T and 0<=k<=F+d. Thus

    E={h j: j in T, 0<=j<=F+d},
    L=span_Z{P_s:s in E}.

This argument includes h>1 and T=N. It holds after reducing coefficients modulo any integer modulus.

## 2. Finite-ring sentence and necessity

Put G={h j:1<=j<=F, j not in T}; these are precisely the finitely many missing positive multiples of h. For each d>=2 construct the following first-order sentence in the language of rings, with integer numerals expressed using 0,1,+,-:

    Phi_(S,d) := exists c_0,...,c_(d-1)
        AND_(g in G) NOT (
            exists (lambda_s)_(s in E)
                AND_(i=0..d-1) P_g[i] = sum_(s in E) lambda_s P_s[i]
        ).

An empty conjunction is true. We claim:

    S is dimension-d realizable iff Phi_(S,d) is true in Z/MZ for some M>1.

If A realizes S, some positive power of A is integral. Each eigenvalue of A is an algebraic integer because a positive power is one; its characteristic coefficients are rational algebraic integers, hence integers. Use its characteristic polynomial f. Evaluation t->A is a ring homomorphism R->M_d(Q) by Cayley–Hamilton. Every S-power evaluates to an integral matrix. Consequently each g in G has P_g outside L. Since R/L is finitely generated abelian, there is M>1 such that every P_g remains outside L+MR: for each nonzero coset use Smith normal form to find an integer M_g whose multiples in R/L omit that coset, and take a common multiple of the M_g. For a finite cyclic summand choose its order, and for a nonzero infinite cyclic coordinate choose a modulus not dividing it. Reducing f modulo M gives the sentence. This also handles G empty, when any M suffices.

## 3. Sufficiency, including all infinitely many nonmultiples

Suppose Phi holds in Z/MZ with a chosen coefficient tuple. If h=1 lift the coefficients to integers and take N=M; the order construction in Section 1 includes all S-powers and excludes all gaps by the modular tests.

If h>1, choose a prime p not dividing M with p congruent to 1 modulo h and a primitive h-th root zeta in F_p. Such primes exist outside every finite set. For completeness, choose a large positive B divisible by h and the finite set of forbidden primes. The cyclotomic polynomial Phi_h has constant term 1 for h>1, so a prime p dividing Phi_h(B)>1 divides neither B nor h and is not forbidden. Since X^h-1 is squarefree mod p, its cyclotomic factors have disjoint roots; B mod p has order exactly h, so p=1 mod h. This also gives an elementary terminating search.

By CRT lift the chosen f mod M to one monic integral polynomial which modulo p is

    (X-1)(X-zeta)X^(d-2).

This is why d>=2 is required. Put N=Mp, take R and L for this lift, and use the order L+NR. Every finite gap g in G remains outside L+MR, hence outside L+NR. To exclude every n not divisible by h, reduce R modulo p and consider the difference of the two well-defined evaluations at 1 and zeta:

    ell(t^n)=1-zeta^n.

It vanishes on all t^s, s in S, because h divides s, and on NR; it is nonzero for every nonmultiple n, even arbitrarily large ones. Thus every gap is excluded. Multiplication by t in a Z-basis realizes S. The coefficients may additionally be lifted with c_0 nonzero, making the constructed operator invertible, if desired.

This proves the equivalence for all S and d>=2, with no restriction on the size of M or the denominators of a realizing matrix.

## 4. Decision algorithm

Derakhshan and Macintyre, *Decidability of the class of all the rings Z/mZ: A problem of Ax*, Forum Math. Sigma 11 (2023), e64, [DOI](https://doi.org/10.1017/fms.2023.62), Corollary 3.1, prove decidability of the full common first-order theory of Z/MZ for M>1. In particular we may decide whether NOT Phi_(S,d) belongs to that common theory. The answer is YES precisely when no modulus satisfies Phi, equivalently no dimension-d realization exists. The use of full first-order theory, not merely existential theory, is essential because the sentence contains negated existential span conditions.

When realization is possible, enumerate M=2,3,... and all d-tuples of coefficient residues; check the finite sentence directly (finite modules), until a witness is found. The preceding theorem guarantees termination of this second search on a positive answer. Lift as in Section 3, compute the finite columns E, adjoin N times the standard basis vectors, and find a Z-basis by Hermite normal form. Compute the rational multiplication matrix of t in that basis. This is an explicit effective construction.

Finally test d from 2 through the multiplicity m of a nontrivial S. For completeness the standard upper m has the following proof, also for non-cofinite S. Work in R=Z[z]/(z^m-1), t=2z. For each reachable residue r modulo m let w_r be the least member of S in that residue. The span L of all S-powers has coordinate subgroup 2^(w_r)Z in reachable residue r and 0 in unreachable ones. Choose K greater than every missing positive multiple of h (take K=1 if there are none) and N=3*2^K. A finite gap g has a reachable residue and g<w_r, g<K; its coordinate 2^g is not in 2^(w_r)Z+NZ. Any unreachable residue belongs to a nonmultiple of h and has coordinate 2^n not divisible by 3, hence outside L+NR. Conversely all S-powers belong. Thus the full-rank order realizes S in dimension m. The claimed upper was already proved in Chhabra–Garcia–O'Neill II; this elementary proof gives a constructive fallback.

Returning the first positive dimension and its constructed matrix solves Problem 8.1 in its full arbitrary-semigroup scope. This result is algorithmic and does not claim an efficient worst-case complexity. Finite-ring decidability is the external theorem; the reduction, CRT exclusion of the infinite gap set, and witness extraction are the new contributions. A bounded search found no prior use of this reduction for matricial dimension; two nonauthor reviews and external priority confirmation remain pending. The broad determination remark in Part IV is not a second original count.

## 5. Supplement: non-cofinite semigroups of multiplicity four

This completes the literal all-semigroup wording of CFGJ IV Problem 6.2 in addition to the numerical classification in [multiplicity-four-agent95.md](multiplicity-four-agent95.md). If m=4 and h>1 then h=2 or 4. For h=4, S=4N, realizable in dimension two by the single periodic prime witness with roots 1 and a primitive fourth root mod 5.

For h=2, let a be the least member congruent to 2 mod 4; it exists, and a>=6. Then S=2N intersect T(4,a), where T(4,a)=4N union [a,infinity). The finite-gap quadratic witness for T(4,a) at 5 is constructed in Lemma 3 of the multiplicity-four manuscript. The periodic witness for 2N at 3 has roots 1,-1. Combine the two quadratics by CRT, and use the full-rank order L+NR. Every S-power passes both tests and every gap fails at least one, so dimension two suffices; dimension one is impossible. Thus every non-cofinite multiplicity-four semigroup has dimension two. No separate original count for this supplement.
