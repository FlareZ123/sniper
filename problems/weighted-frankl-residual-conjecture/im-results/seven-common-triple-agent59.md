# Residual seven: arbitrary children of a common three-point prerequisite

Agent 59, 2026-12-10. Author-level theorem with a small exact C++17 certificate. Independent review and external priority confirmation pending.

## Statement

Let G be the intersection-closed complement family on U, with the empty set and every point occurring in some member. For each point i let C_i be the intersection of its containing members. Suppose U is the disjoint union of Q, P and F, where:

- Q has three points and C_i is contained in Q for each i in Q (arbitrary internal preorder, including chains and equivalences);
- P is a nonempty collection of distinct children, with C_p = Q union {p} for each p in P;
- each f in F has C_f = {f}.

Then the multiplicative weighted Frankl inequality holds at residual size d=7, with no bound on |P| or |F| and all nonnegative original weights. This extends the preceding residual-six theorem to an entire family of previously untreated residual-seven patterns, not to all residual-seven structures.

Use the positive reciprocal weights y_i and y_T = product of y_i for i in T, and write G_T = G intersect 2^T, h_i(T) = |G_T| - 2 deg_{G_T}(i), D_i = sum_{T contains i, |T|=7} y_T h_i(T). We seek some D_i >= 0. Put R=Q union F, phi(T)=sum_{i in T minus Q} h_i(T), and A=sum_{i outside Q} D_i.

## 1. Small-fiber bounds

For an intersection-closed family C on n labels, possibly empty or not containing the empty set, define s_k(C)=sum_{X in C}(k-2|X|). For n=4,5,6 the exact minima are

    min s_{n-1}(C) = -2^n,
    min s_n(C) = -2^{n-1}.

The standalone certificate [residual7_common_triple_agent59.cpp](../sims/residual7_common_triple_agent59.cpp) proves these six small claims. Here is the full pruning argument. For any admissible C retain every negative-coefficient member and their intersections. Removing other members cannot increase the score. Enumerate the negative subsets in descending numeric-mask order. At each step either omit the current mask if unforced or add it and all its intersections with previously retained members. The retained family is closed; every new intersection has mask at most that of the current member. Thus every actual closed C has a branch retaining all its negative members (and only members of C). The branch score plus the sum of all still unforced negative coefficients is a lower bound on every continuation, so pruning at the current best is sound. Empty family is admissible. All six minima are attained (the cube for k=n-1 and a full star for k=n). Integer search visits 320,008 nodes in total.

For a visible subset J of Q let a count distinct nonempty cores C_i contained in J, and L count subsets I of J satisfying i in I implies C_i subset I. These are allowed fibers on J. For J=Q, the possible pairs (a,L) are exactly

    (1,2), (2,3), (2,4), (3,4), (3,5), (3,6), (3,8).

This can be seen by contracting the equivalence classes of a preorder on three points, or by enumerating the 4^3 possible triples of cores containing their designated point and checking transitivity. For a proper J of size q=0,1,2 the possible pairs are contained in

    q=0: (0,1)
    q=1: (0,1), (1,2)
    q=2: (0,1), (1,2), (2,3), (2,4).

Indeed the active points of J (those whose cores are wholly contained in J) are partitioned into a equivalence classes, with allowed subsets the order ideals of their quotient preorder. The remaining points cannot occur in a member supported by J.

## 2. A nested root-only trace inequality

For any T subset R with |T|=7, any six-subset S of T, and any p in P, we prove

    3 phi(T) + 16 h_p(S union {p}) >= 0.                        (1)

Let u be the unique added point T minus S. Denote by H the members of G contained in S, and by E the traces X subset S with X union {u} in G. The child trace family C' consists of X subset S with X union {p} in G. Thus h_p(S union {p})=|H|-|C'|.

### Active child: Q subset S

There are three free labels in S; u is free. Decompose H and E into fibers H_I,E_I on these three labels, indexed by allowed I subset Q. Project C' by deleting Q to a family C on the same labels; it is closed and contains the empty set, because Q union {p} is a core. The left side of (1) is

    sum_{I allowed} [3 s_4(H_I) + 3 s_2(E_I) +16 |H_I|] -16 |C|.

Both H_I and E_I are closed, possibly empty. Each intersection of a member of H_I with a member of E_I belongs to H_I. In addition every intersection of a member of C with a member of H_I or E_I belongs to H_I: the relevant full members intersect in Q-fiber I without u or p. The empty-Q fiber H_empty contains the empty set and three free singletons, and E_empty contains the empty set because u has singleton core. For each of the a distinct nonempty cores in Q, the corresponding H_I contains the empty free subset.

For each of the 90 closed C containing the empty set on three labels, the certificate enumerates all 122 closed families (including the empty family), forms all ordered H_I,E_I pairs satisfying the cross-intersection requirement (4,960 pairs), and filters by the additional intersections with C. It minimizes the bracket independently in three categories:

- m0(C): H_I contains empty and the three singletons, E_I contains empty;
- m1(C): H_I contains empty;
- m2(C): no additional mandatory member.

The independent-fiber relaxation only weakens the lower bound. For each possible (a,L), the exact minimum over C of

    m0(C)+a m1(C)+(L-a-1)m2(C)-16|C|

is 28(a-1). In particular it is nonnegative, even when Q is one pure triple block. The exhaustive integer computation is in the standalone certificate.

### Inactive child: Q not subset S

Here C' is empty. First suppose u is free, so q=|T intersect Q|<=2 and n=6-q free labels remain in S. Put f=n+1. Decompose H,E by their L allowed Q-fibers. The coefficient of an H member with free subset X in (1) is 3f+16-6|X|, positive for all |X|<=n. The mandatory empty set, n free singleton cores and a distinct visible Q cores therefore contribute at least (3f+16)(1+a+n)-6n. The contribution from E in each fiber is 3s_{n-1}, bounded below by -3*2^n by Section 1. Thus (1) is at least

    (3f+16)(1+a+n)-6n-3L*2^n.

For the seven listed partial patterns (q,a,L), in the order of the table above, the respective lower bounds are 31, 78, 16, 83, 66, 49, 1.

Otherwise u belongs to Q. Let q=|T intersect Q| (1<=q<=3) and n=7-q. There are n free singleton roots in S. The H coefficient is 3n+16-6|X|, nonnegative except possibly for q=1 and |X|=6 (one member, coefficient -2). Ignoring even the mandatory visible Q cores gives H score at least (3n+16)(1+n)-6n-2*[q=1]. E has at most 2^(q-1) Q-fibers, each contributing 3s_n >= -3*2^(n-1). The resulting lower bounds are 104,60,20, respectively. This completes (1) in all cases.

## 3. Mixed domains

For every seven-domain T containing at least one child,

    phi(T)>=0.                                                  (2)

Write t=|T intersect P|. If Q subset T, put f=4-t, so 1<=t<=4. The score counts four non-Q labels. The mandatory empty set, a distinct Q cores, f free singleton cores, and t child cores supply 12+4a units. The sum of all negative allowed coefficients in the full Q-fiber is -12 (four triples of score -2 and one quadruple of score -4). In the other L-1 fibers children are absent; there is one negative free triple with score -2 when t=1, and no negatives when t>=2. The crude lower bound is therefore 4a-2(L-1)*[t=1]. It is nonnegative except for t=1,a=3,L=8, when it is -2. If any negative member is absent even this exceptional bound is nonnegative. Otherwise with p the child and x,y,z the three free roots, all three negative sets Q+p+x+y, Q+p+x+z, Q+x+y+z occur. Their intersection Q+x is nonmandatory, with coefficient +2, which repairs the bound.

If Q not subset T, all children are inactive. Put q=|T intersect Q|<=2, f=7-q-t, k=7-q. The mandatory score plus all optional negative coefficients is

    (1+a+f)k-2f + L sum_{j=0}^f binom(f,j) min(0,k-2j).

Substitution of the partial pattern list in Section 1 gives nonnegative values except for two cases, each with crude bound -1: (t,q,a,L)=(1,0,0,1) and (1,2,2,4). If any negative member is absent the bound is nonnegative. Otherwise in the first case two free four-sets meeting in two labels force their intersection, a nonmandatory pair of score +3. In the second case two free triples meeting in two labels force their nonmandatory pair of score +1. This proves (2). The certificate checks all the displayed finite counting bounds and the exact exceptional configurations.

For every mixed T with K=T intersect P and t=|K|>=2, we also have

    H_K(T):=sum_{p in K} h_p(T) >= 0.                            (3)

If Q is incomplete, every child is inactive and the assertion is immediate. Otherwise t<=4, f=4-t. The mandatory members contribute t(a+3) to this sum, and all negative allowed coefficients (in the full Q-fiber only) sum to

    2^f sum_{j=0}^t binom(t,j) min(0,t-2j).

For t=2,3,4 these are -8,-12,-12 respectively. Even a=1 gives nonnegative total. No closure enumeration is needed here.

## 4. Global weighted argument

Let e_j be the elementary symmetric sums in the actual base weights y_i, i in R. If |R|<7, every domain is mixed, and (2) gives A>=0. Otherwise put rho=e_7/e_6>0. Couple the product-weighted random six-subset S and seven-subset T of R so that S subset T. Such a coupling exists at every adjacent size: induct on the number of labels, coupling the final label indicators by their increasing inclusion probabilities z e_{k-1}'/(e_k'+z e_{k-1}'), where z is its weight and primes exclude it. These probabilities increase by the log-concavity of elementary symmetric sums (also follows coefficientwise from k e_k^2 >= (k+1)e_{k-1}e_{k+1}). When the final indicators agree, use the inductive adjacent-size coupling; when only the larger set contains the final label, use identical remaining subsets. Each conditional subset law is exactly the required product-weighted one.

Let A^0 be the contribution to A from root-only seven-domains. Set

    B_p^0 = sum_{S subset R, |S|=6} y_S h_p(S union {p}),
    B_p^* = D_p/y_p - B_p^0.

Averaging (1) with the coupling gives

    A^0 + (16/3) rho B_p^0 >= 0

for each p. Suppose all deficits are negative. Then B_p^0+B_p^*<0, so A^0>(16/3)rho B_p^*. Multiply each inequality by y_p, add over the children, and use (3):

    (sum_{p in P} y_p) A^0
      > (16/3) rho sum_{p in P} y_p B_p^*
      = (16/3) rho sum_{T: |T intersect P|>=2} y_T H_{T intersect P}(T)
      >= 0.

The mixed contribution to A is nonnegative by (2). Hence A>0, contrary to all D_i<0. We have proved that some deficit is nonnegative for positive original weights; the continuity argument for the original polynomial deficits covers zeros.

## Reproduction and scope

Compile and run the standalone checker:

    g++ -O3 -std=c++17 sims/residual7_common_triple_agent59.cpp -o /tmp/residual7_common_triple
    /tmp/residual7_common_triple

PASS: six arbitrary fiber minima, 320,008 search nodes; 122 closed three-label families, 4,960 compatible H/E pairs, 90 child fibers, seven full prerequisite core types, seven partial types, and three explicit mixed-bound repairs. No floating point or solver. Tested source blob d5759fd6f0b96d3bfa8a855b80b473d813fb4b49. The result includes every internal three-point prerequisite preorder, not just three singleton roots. It leaves arbitrary mixtures of strict core types and the general d=7 conjecture open. It is not a solution of MO 514705 for all residual sizes and does not increment the complete-original count.
