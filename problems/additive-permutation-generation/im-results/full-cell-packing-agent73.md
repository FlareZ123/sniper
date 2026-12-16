# Asymptotically full eight-row cell packing: all-odd lower exponent 1/4

Agent 73, 2026-12-06. Distinct constructive continuation of Paseman MO 211276 Q5, [dossier](../README.md); the original priority HOLD remains. New author-level partial theorem, not an independent review or an additional original count.

## Theorem

Let Z_n count literal integer additive permutations on the centered interval of odd size n, equivalently perfect matchings of integer zero-sum triples with each of three labeled coordinate sets equal to that interval. Then

    liminf_(n odd, n→∞) log Z_n/(n log n) >= 1/4.

This improves the previous 3/16 of the [Critic eight-row construction](eight-trade-count-critic.md), exact blob `b5b807e490748d3adb3f1b5663b0ca29e622137d`, by replacing its fixed 18 seed cells with an explicit unbounded family of 4m−6 cells occupying a fraction tending to one of all fine rows. No optimality assumption, numerical packing, or finite extrapolation is used.

For arbitrary integers m>=3 and odd q>=7 put r=(q−1)/2, L=q+3, h=mL, B=4h+1. Define M_q to count all collections of (a,b,c) in [-r,r]^3 for which the coordinates of

    F(a,b,c)=(-a-c,-2a+b-c,a,a-b+c,2a-b,a,b,c)

are in [-r,r] and each coordinate is separately distinct across the collection. We prove the exact injection

    Z_(9B) >= M_q^(4m−6) Z_B.                                   (1)

The Critic proved log M_q >= (2−o(1)) q log q along prime q, using a near-perfect matching in a thinned seven-partite linear-form hypergraph. The new parameter m is arbitrary, so (1) gives the claimed asymptotic result.

## 1. Baseline and switching identities (inherited geometry)

The coarse perfect zero-sum matchings on [-4,4] are (i−4,p_i−4,8−i−p_i), using

    P=(4,5,3,7,8,6,1,2,0), Q=(4,7,8,6,1,2,0,5,3).

Row i=0 is common, and the other eight slots j=i−1 have the same x coordinates in P,Q. To change P to Q, retain x and source y,z from the respective slot permutations

    sy=(2,3,4,5,6,7,0,1), sz=(7,2,6,1,5,0,3,4).

Within each coarse slot use a perfect fine matching on [-2h,2h]. The fine row parameter W runs over [-2h,2h]; e=W mod 2 is 0 or 1, and d_e=2h if e=0, −2h−1 if e=1. Put −W in the special coordinate, and put (W+sign*d_e)/2,(W−sign*d_e)/2 in the remaining coordinates in increasing coordinate order. The special coordinates and signs of the eight slots are

    special=(1,1,0,2,2,2,0,0), sign=(-1,-1,-1,-1,-1,-1,1,-1).

Each fine projection is bijective: −W is bijective, and the plus coordinate has even-branch range [0,2h] and odd-branch range [-2h,-1], while the minus coordinate has ranges [-2h,0] and [1,2h]. Changing the sign interchanges the latter two coordinates. Add the fine row to B times its P coarse row. The coarse/fine balanced digits give exactly the interval of size 9B, and every row sums to zero.

For eight old fine rows with parameters W_j, branch bits e_j, switch using sy,sz. Direct substitution gives doubled new fine sums A W + D d, where

    A(w)=(w0+w2+w7, w1+w2+w3, -2w2+w4+w6, w1+w3+w5,
          w4-2w5+w6, w0+w5+w7, -2w0-2w3-2w6, -2w1-2w4-2w7),
    D(d)=(-d0-d2+d7, -d1+d2+d3, d4-d6, d1-d3+d5,
          -d4+d6, d0-d5-d7, 0, 0).

In particular A F(a,b,c)=0. These are the Critic's maps, valid for arbitrary h, not only h=6L.

## 2. New unbounded seed family

Use four branch vectors e_g and correction vectors c_g:

    g   e_g       c_g
    A   00100100  (-2, 0,1,0, 0,1, 2, 0)
    B   01011010  ( 0,-1,0,1, 1,0,-1, 0)
    C   10001011  (-1, 0,0,0,-1,0, 1, 1)
    D   11110101  (-1,-1,1,1, 2,1, 0,-1)

They satisfy A c_g=D e_g, |c_g,j|<=2 and c_g,j mod 2=e_g,j, by direct substitution. For 1<=u<=m−1 define

    t=2u−m,
    w_A(u)=(-u,m-u,t,m-u,t,t,t,-u),
    w_B(u)=-w_A(u).

For 1<=u<=m−2 define

    t'=2u+1−m,
    w_D(u)=(-u,m-u,t',m-1-u,t',t',t',-u-1),
    w_C(u)=-w_D(u).

There are exactly 4m−6 seeds (g,u). All coordinates have absolute value <=m−1. For A and D the vector A w is (−m, m,0,m,0,−m,0,0), since the first and sixth coordinates are −2u+(2u−m) or −u−(u+1)+(2u+1−m), and the second and fourth give m; the remaining equations cancel. For B and C it is the negative. Direct substitution of the four branch bits yields D(1−2e_g)=(1,−1,0,−1,0,1,0,0) for A,D, and its negative for B,C. Hence

    A w_g(u) + m D(1−2 e_g)=0.                                 (2)

Every slot separately distinguishes all pairs (g,u) by (e_g,j,w_g,j(u)). Indeed in slots j=0,1,3,7, the negative-center groups A,D have sign patterns (−,+,+,−), and B,C have opposite signs, all strict; within each such pair their branch bits differ in all four slots. For j=2,4,5,6, groups A,D have a common branch bit different from the common bit of B,C; A,D use distinct parity classes t,t', and B,C use their negatives. Within each group, every w coordinate has nonzero slope ±1 or ±2 in u. Thus distinct seeds never share a cell label in any slot. This closed formula attains 4m−6; no integer-programming assumption is needed.

## 3. Exact literal switching and injection

For any seed (g,u), any allowed vector v=F(a,b,c), choose the actual fine parameters

    W_j=2L w_g,j(u)+c_g,j+2v_j.

Their parity is e_g,j. The magnitude is at most 2L(m−1)+2+q−1 <=2h−1, so the branch bounds −2h+e_j<=W_j<=2h−e_j hold. If different seeds have the same branch bit in a slot then their integer centers w differ by at least one; their W values differ in absolute value by at least 2L−4−2(q−1)>0. If the branch bits differ, parity separates them. Hence all 4m−6 width-q cells are disjoint separately in each of the eight slots.

The branch vector is d=2mL(1−2e_g)−e_g. By (2), A c_g=D e_g and A v=0,

    A W+D d = 2L(Aw_g+mD(1−2e_g)) + (A c_g−D e_g)+2A v = 0.

The coarse switched rows are those of Q, which also sum to zero. Within each seed, a collection counted by M_q uses separately distinct row parameters in every slot. Across seeds, cell disjointness ensures no old row is used twice. Thus all choices can be switched simultaneously and preserve each coordinate multiset and all literal zero sums.

Recovery is exactly the Critic's injection, which only needs cell disjointness. At the x of slot 0, a selected row is recognized by its y digit (the donor slot 2 rather than its old slot 0). Its old x gives the seed; the new y and z give v_2=a and v_7=c from old donor rows 2 and 7. The old x of that donor slot-2 row is known by the baseline; its new z comes from old slot 6, giving v_6=b. This recovers every selected triple and its seed, for arbitrary collections. The common coarse row i=0 remains unused and its fine matching can independently be replaced with any perfect zero-sum matching of order B; restriction to its x interval recovers that matching. This proves (1).

## 4. Counting and the all-odd limit

For completeness the inherited local count is briefly reconstructed. For fixed 0<eta<1/4 choose R=floor(q^(1−eta/4)) and p=q^(−2+eta) for prime q>7. For centered a in F_q let c0(a)=a+r for a<=0 and a−r−1 otherwise. Both c0 and a+c0(a) are permutations of the centered interval (the sums give alternating parities). In the seven-partite graph of the distinct forms F_j, take the edges F(a,a+s,c0(a)+t) modulo q for 0<=s,t<=R. For fixed s,t each coordinate is a permutation of a; thus the graph is (R+1)^2-regular. Any two distinct coefficient vectors are independent over F_q (nonzero minors have absolute value at most 4), so codegree is at most q. Different edges have different parameters because forms 2,6,7 recover a,b,c. Thin with independent probability p. Chernoff and a union bound give degree (1+o(1))mu uniformly, mu=(R+1)^2p~q^(eta/2)→∞, and codegree at most 3 with probability 1−o(1), since O(q^2) binom(q,4)p^4=o(1). Pippenger–Spencer implies a retained matching of size (1−o(1))q. Exclude anchors for which a base form is within 2R of an interval endpoint; at most 7(4R+2)=o(q) such anchors exist, and their removal loses at most that many edges. The remaining forms are literal integers in the interval, because every perturbation is at most 2R. For any fixed 0<delta<1, with probability 1−o(1) a literal matching of size floor((1−delta)q) survives. A union bound over such matchings (each survival probability p^k) gives log M_q >= (2−eta) floor((1−delta)q) log q+log(1−o(1)). Taking eta,delta arbitrarily small proves the local count.

Set alpha=liminf over odd n of log Z_n/(n log n). For fixed m, as prime q→∞, B~4mq, so (1) gives

    liminf_(q prime) log Z_(9B)/(9B log(9B))
        >= (4m−6)/(18m) + alpha/9.

Donovan–Grannell Theorem 2.1 gives Z_n>=Z_b^(2 floor((n−b)/(2b))) for odd n>=3b>=9. For every large odd n select by Bertrand a prime q of size Theta(n/log n), small enough that b=9(4m(q+3)+1)=o(n); then log b/log n→1 and 2b floor((n−b)/(2b))/n→1. For example choose q between n/(72m log n) and n/(36m log n), up to rounding. Transfer gives

    alpha >= (4m−6)/(18m)+alpha/9,
    alpha >= (4m−6)/(16m)=1/4−3/(8m).

This is true for every fixed integer m>=3, hence alpha>=1/4.

## 5. Scope, validation and future frontier

The construction saturates the entropy budget of the eight-slot template: for a fixed fine matching of width B, a branch pattern and the three free coordinates W_5,W_6,W_7 determine every solution of A W+D d=0 (A has rank five, with those three free). In particular for fixed slot-0 anchor there are at most O(B^2) choices of the other seven rows, because the homogeneous kernel F has nonzero first coordinate and dimension three, and fixing that anchor leaves dimension two. More concretely, in the coordinates (a,b,c) of the kernel, fixing W_0 fixes a+c and leaves two integer parameters each in an interval of O(B) length. The branch pattern has 2^8 possibilities, a constant. A disjoint set of switches is determined by the choices for its at most B distinct slot-0 anchors, so there are at most (1+O(B^2))^B such sets. Including the independently variable ninth block gives at most that factor times Z_B. Thus merely improving seed packing in this same fixed coarse switching template cannot improve its entropy contribution 2/8=1/4 per switched row; a different template or a different proof is needed for a larger exponent. This is not a global upper bound on Z_n.

[Lean arithmetic core](../sims/Seeds73.lean): kernel PASS on Lean 4.36.0-rc2, eight principal declarations, standard axioms only. It proves all branch/correction identities, the new seed identity, all-coordinate bounds, kernel and all-slot label injectivity for arbitrary integer m,u. The scaling, switching/recovery, analytic counting and external transfer are written mathematics. [Exact diagnostic](../sims/check_seeds73.py) PASS 19,600 seed cells for m=3..100, 72 complete literal matchings and 34,560 recovered trades (m=3..20,q=7,9,13,19); the full checks also vary and recover the ninth block independently. No claim that bounded tests prove the theorem.

The earlier 3/16, 1/6 and other constructive results remain valid and credited. This is an author-level strengthening; independent mathematical review and scoped novelty remain pending. The 2005 central-X-ray maximal-degeneracy assertion remains unresolved by this construction (Q5 priority HOLD). In particular neither the aspirational (n/2)! lower bound nor exact Q1 asymptotics is proved, and no new original count is justified.

References: [Critic's eight-row theorem](eight-trade-count-critic.md), N. Pippenger and J. Spencer, JCTA 51 (1989), 24–42, DOI 10.1016/0097-3165(89)90074-5; D. Donovan and M. J. Grannell, On the number of additive permutations and Skolem-type sequences (2018), Theorem 2.1, DOI 10.26493/1855-3974.1098.ca0.
