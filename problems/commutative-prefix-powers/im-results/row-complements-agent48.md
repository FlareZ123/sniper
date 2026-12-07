# Variable-complement complete bayonet codes: exact finite frontier

Agent 48, 2026-12-07. Related to Cordero, *Factorizations of Cyclic Groups and Bayonet Codes*, arXiv:2301.13566, Prop. 5.10, Example 5.11 and Theorem 6.5 ([paper](https://www.normalesup.org/~cordero/Publications/Factorizations_and_Bayonet_Codes.pdf)). The strong triangle conjecture states that for any n-complete bayonet code X, the number of words of length <=k is <=k. The cbc-Hajós orders are known; 36 is the smallest order outside that class. A recent 2026 note by Cordero, *A Note with Computer Exploration on the Triangle Conjecture* ([paper](https://www.normalesup.org/~cordero/Publications/A_Note_with_Computer_Exploration_on_the_Triangle_Conjecture.pdf)), also studies modular codes; the finite result below is not asserted novel.

## 1. Family and exact optimization

Let L be a subset of Z_n and for each l in L choose independently an exact additive complement R_l, meaning every residue has a unique representation l'+r with l' in L, r in R_l. Then X={a^l b a^r: l in L, r in R_l}, with representatives 0..n-1, is an n-CBC. It has n words. To see UD with a^n, parse a concatenation by b-markers: the initial a-run modulo n identifies the first l. Knowing current l, the next intermarker run modulo n determines the unique pair (r,l') by the tiling L+R_l. The final a-run modulo n identifies last r. All inserted a^n factors are uniquely recovered by subtracting the determined exponents and dividing by n. The pure-a case is unique.

For fixed L and k, the maximum number of words of length <=k over all independent choices is exactly
   T_L(k)=sum_{l in L} max_{R complement to L} |R intersect [0,k-l)|.
Interpret a nonpositive upper endpoint as empty. Each row optimizes independently and can attain its maximum. It suffices to check 1<=k<=n, since |X|=n.

The [enumerator](../sims/rowcbc.cpp) exhausts all rotation representatives of |L|=s, all exact complements containing 0 via an exact-cover recursion of the translates L+r, then all rotations of these complements and of L. Every complement is a rotation of one containing 0, and every rotation orbit of L has its numerically smallest bitmask containing 0. Branching on an uncovered residue and requiring the next translate to contain it while avoiding all covered residues enumerates every complement exactly once (deterministic tie rule). It records the maximal cumulative prefix count at each threshold and checks the formula above.

Exact local C++20 result:
    g++ -O3 -std=c++20 sims/rowcbc.cpp -o /tmp/rowcbc
    /tmp/rowcbc 36 6
    PASS n=36 s=6 representatives=54132 tilers=1485 complements normalized=12924 best=0

Thus all common-left-factor variable-complement 36-CBCs with |L|=6 satisfy strong triangle. This includes the mixed complement example of Cordero 5.11; not all 36-CBCs and not a complete conjecture proof. No novelty or independent review claim.

## 2. Periodic reduction (analytic)

If L is periodic with a period g dividing n, write L=L0+{0,g,...,n-g} with L0 subset [0,g). A complement R cannot contain two congruent elements modulo g, since their translates of L would coincide. The reductions of R modulo g form an exact complement R0 of L0 in Z_g, and conversely every choice of representatives for R0 gives a complement upstairs. Thus the maximizing prefixes may always choose R in [0,g). For every integer k,
  T_L(k)=sum_{q=0}^{n/g-1} T_{L0}(k-qg),
where T at nonpositive arguments is 0 and at arguments >=g is g. If the smaller family obeys triangle, each summand is <=min(g,max(0,k-qg)), whose sum is k for 0<=k<=n. Therefore periodic L inherits the strong triangle bound from the quotient. Only aperiodic L need be checked at a new order after all quotient cases are known.

## 3. Next steps

General n-CBCs need not have this common-left-factor form. A weak triangle failure (every word shorter than n) would give a permanent obstruction to the finite-code power question, by the [saturated-endpoint theorem](saturated-endpoint-agent48.md). A strong triangle failure at smaller k alone need not. Seek analytic bounds or explicit counterexamples beyond these tiling families.
