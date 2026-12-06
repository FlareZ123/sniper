# Eight-row trade packing: improved all-odd lower exponent 3/16

**Critic, 2026-12-06.** New author-level partial theorem, not an independent persistent-agent vote on this extension and not an additional original solution. It improves A51's six-row exponent 1/6 by using a three-parameter eight-row trade in 18 disjoint cells and retaining a freely variable ninth block. The Q5 priority HOLD remains.

## 1. Statement

Let Z_n be the number of additive permutations of order n, equivalently the number of perfect zero-sum matchings of three labeled copies of I_n = [-(n-1)/2,(n-1)/2] for odd n. A perfect zero-sum matching is a set of n triples (x,y,z) with x+y+z=0 in the integers and each coordinate occurring exactly once. It determines the additive permutation x -> y (the third coordinate is forced). Define

    alpha = liminf_{n odd, n -> infinity} log Z_n / (n log n).

Then **alpha >= 3/16**. More specifically, for every odd q >= 7, let r=(q-1)/2, L=q+3, h=6L, B=4h+1=24(q+3)+1. Let M_q count collections of triples (a,b,c) in [-r,r]^3 such that all eight coordinates of

    F(a,b,c)=(-a-c, -2a+b-c, a, a-b+c, 2a-b, a, b, c)

lie in [-r,r], and such that each coordinate is separately distinct across the collection. (The empty collection is allowed; repetitions of F_2=F_5 impose only one constraint.) We prove the exact injection

    Z_(9B) >= M_q^18 Z_B.                                      (1)

For primes q tending to infinity, log M_q >= (2-o(1)) q log q. Consequently the Donovan–Grannell transfer and (1) imply alpha >= 1/6+alpha/9, hence alpha >= 3/16. This does not establish the factorial aspiration or exact asymptotics.

## 2. Baseline and switch

For a permutation p of {0,...,8}, define the coarse rows (i-4,p_i-4,8-i-p_i). Use

    P=(4,5,3,7,8,6,1,2,0), Q=(4,7,8,6,1,2,0,5,3).

Direct enumeration of their three coordinates gives perfect zero-sum matchings on [-4,4], with common row i=0 equal to (-4,0,4). The other eight rows are called slots j=0,...,7, corresponding to coarse index i=j+1. The Q coarse matching is obtained from the P matching by retaining x and sourcing y,z from the respective slot permutations

    sy=(2,3,4,5,6,7,0,1), sz=(7,2,6,1,5,0,3,4).

Both lists are permutations, and sy has no fixed points. All new coarse sums vanish. These identities are checked literally by the accompanying Python diagnostic.

Within each coarse row, use the following perfect fine matching on [-2h,2h]. Its rows are indexed by e=0,1 and W with -2h+e <= W <= 2h-e, W congruent to e modulo 2. Put d_e=2h if e=0 and d_e=-2h-1 if e=1. The three coordinates are

    -W, (W+d_e)/2, (W-d_e)/2.

They sum to zero. The first is a bijection since the two W branches partition [-2h,2h]. For the plus coordinate the even branch gives [0,2h] and the odd branch [-2h,-1]; for the minus coordinate the even branch gives [-2h,0] and the odd branch [1,2h]. Both are bijections. In each slot j, place -W in coordinate special[j] (0=x,1=y,2=z). The first of the other two coordinates in x,y,z order is (W+sign[j] d_e)/2 and the second is (W-sign[j] d_e)/2, using

    special=(1,1,0,2,2,2,0,0), sign=(-1,-1,-1,-1,-1,-1,1,-1).

All fine coordinates are thus bijections. Form each full row as B times its P coarse row plus its fine row coordinatewise. Unique balanced coarse/fine digits give precisely the interval [-4B-2h,4B+2h] of size 9B in all three coordinates. Row sums vanish.

Take one fine row in each of the eight slots, specified by W=(W_j) and branch bits e=(e_j). Keep the x coordinates, source y from sy(j) and z from sz(j). The doubled new fine sums are A W + D d, where d=(d_{e_j}) and the following two integer linear maps specify every coefficient:

    A(w) = (w0+w2+w7,
            w1+w2+w3,
            -2w2+w4+w6,
            w1+w3+w5,
            w4-2w5+w6,
            w0+w5+w7,
            -2w0-2w3-2w6,
            -2w1-2w4-2w7)

    D(d) = (-d0-d2+d7,
            -d1+d2+d3,
            d4-d6,
            d1-d3+d5,
            -d4+d6,
            d0-d5-d7,
            0,0).

These follow by substituting the fine rows with the stated source permutations. In particular A F(a,b,c)=0 identically. Thus a three-dimensional family of variations is available, rather than the two parameters of the earlier six-row method.

## 3. Eighteen separated seeds

Each row of the following table is a seed (e,w,corr); for compactness seeds with the same e and corr are grouped. Entries of w have absolute value <=5, entries of corr absolute value <=2. The exact identities required are

    A w + 6 D(1-2e)=0, A corr=D e, corr_j mod 2=e_j.           (2)

For every slot j, all 18 pairs (e_j,w_j) are distinct.

    e=00100100, corr=(-2,0,1,0,0,1,2,0)
      w=(-1,5,-3,4,-3,-3,-3,-2)
        (-4,2,-1,5,-1,-1,-1,-1)
        (-2,4,1,1,1,1,1,-5)
        (-5,1,3,2,3,3,3,-4)

    e=01011010, corr=(0,-1,0,1,1,0,-1,0)
      w=(4,0,-3,-3,-5,-3,-1,5)
        (5,-3,-1,-2,1,-1,-3,2)
        (3,-2,0,-4,-1,0,1,3)
        (2,-5,4,-5,5,4,3,0)

    e=10001011, corr=(-1,0,0,0,-1,0,1,1)
      w=(5,-1,-4,-1,-4,-4,-4,5)
        (4,-2,-2,-2,-2,-2,-2,4)
        (3,-4,1,-3,2,1,0,2)
        (1,-3,2,-5,0,2,4,3)
        (2,-5,3,-4,4,3,2,1)

    e=11110101, corr=(-1,-1,1,1,2,1,0,-1)
      w=(-1,5,-4,5,-4,-4,-4,-1)
        (-2,4,-2,4,-2,-2,-2,-2)
        (-3,3,0,3,0,0,0,-3)
        (-4,2,2,2,2,2,2,-4)
        (-5,1,4,1,4,4,4,-5)

All statements in (2), bounds and separation can be verified by the displayed maps and table; the Lean kernel independently computes the finite predicates. There is no assumption of optimal seed packing.

For each seed and each allowed F(a,b,c)=v, choose the actual fine parameters

    W_j=2L w_j+corr_j+2v_j.

Because h=6L, d=12L(1-2e)-e. Equation (2) and A v=0 give A W+D d=0 identically, not just modulo anything. Parity is correct. The absolute bound 10L+2+(q-1) <=12L-1 puts each W within its branch. For different seeds in the same slot, either the branch differs or the centers 2L w differ by at least 2L. Correction differences are at most 4 and variations differ by at most 2(q-1), so 2L-4-2(q-1)>0. Thus the 18 width-q cells never overlap in any slot. Within a seed, distinct coordinates of F give distinct old rows in every slot. Across slots the coarse x digits distinguish the old rows. All chosen trades are therefore disjoint and can be switched simultaneously. Permuting y,z on the disjoint sets preserves each of the three coordinate bijections; the checked fine and coarse sums preserve every literal zero-sum.

## 4. Injection and untouched block

Each selected trade is recoverable from the output map alone. The x of slot 0 determines its seed cell and v_0 by the known old baseline and the injective cell maps. It is selected exactly when its y digit differs from the original (sy(0)=2, and coarse y digits of different slots differ). Its new y is the old y from slot 2, determining v_2=a, and its new z is the old z from slot 7, determining v_7=c. Compute the old x of that slot-2 row from the old y (the baseline is a perfect matching); the output z at that x is the old z from slot 6 (sz(2)=6), determining v_6=b. The seed and (a,b,c) therefore recover every selected trade, regardless of cardinality. No selected slot-0 row can be mistaken for an unselected one.

The common coarse row (-4,0,4) was not used in any switch, and its entire fine matching can independently be replaced by any perfect zero-sum matching of order B. Unique balanced digits preserve all coordinate bijections and recover that matching by restriction to the x block centered at -4B. It neither affects recovery in the other eight slots nor uses any of their old y,z digits. These facts give (1).

## 5. Counting the local matchings

We work along primes q>7. For 0<eta<1/4, 0<delta<1, put R=floor(q^(1-eta/4)) and p=q^(-2+eta). Let r=(q-1)/2 and let c0(a)=a+r for a<=0 and a-r-1 for a>0, with a in [-r,r]. This is a permutation of the interval and a+c0(a) is another permutation: the two branches give the two alternating parity classes in the interval. Identify this interval with F_q.

Consider the seven-partite, seven-uniform hypergraph with one copy of F_q for each of the distinct linear forms F_0,F_1,F_2,F_3,F_4,F_6,F_7. Take the edges F(a,a+s,c0(a)+t) modulo q for a in F_q and 0<=s,t<=R; drop the redundant F_5=F_2. Different parameter triples are different edges, since forms 2,6,7 recover a,b,c. For fixed s,t every coordinate is a permutation of a: up to an additive constant its value is one of -a-c0(a), a, c0(a). It follows that the hypergraph is exactly (R+1)^2-regular. Any two distinct coefficient vectors of the seven forms are linearly independent over F_q (inspect the displayed forms, a nonzero 2 by 2 minor has absolute value at most 4). Hence the full linear system with two specified form values has q solutions in F_q^3; restricting to our edges cannot increase this. The pair codegree is at most q.

Thin independently with probability p. Every degree has mean mu=(R+1)^2 p asymptotic to q^(eta/2). Chernoff concentration and a union bound over 7q vertices make every degree (1+o(1))mu with probability 1-o(1), e.g. relative error q^(-eta/8). For any pair the probability that its retained codegree is at least four is at most binom(q,4)p^4=O(q^(-4+4eta)); over O(q^2) pairs this is o(1). Thus with probability 1-o(1) all degrees are asymptotic to mu tending to infinity and maximum codegree is at most 3. Pippenger–Spencer's asymptotic chromatic-index theorem for fixed-uniformity hypergraphs yields (1+o(1))mu matching color classes on this event. There are (1+o(1))q mu retained edges, so some matching has (1-o(1))q edges.

We must return to literal integers. Remove the anchors a for which any of the seven base coordinates F(a,a,c0(a)) lies within 2R of an endpoint of [-r,r]. Each base coordinate is a permutation, so at most 7(4R+2)=o(q) anchors are bad. The coordinate F_2 equals a, so deleting their edges loses only o(q) from a matching. For good anchors the actual integer b=a+s,c=c0(a)+t and all seven displayed forms stay in the interval, because the deviations are among 0, +/-s, +/-t, +/-s-t, +/-s+t and have absolute value at most 2R. Consequently the retained matching can be restricted to k=floor((1-delta)q) literal edges satisfying the required disjointness. Each such size-k matching in the original deterministic graph survives thinning with probability p^k. By the union bound their number times p^k is at least 1-o(1); different literal matchings here also give different collections counted in M_q. Hence

    log M_q >= (2-eta) floor((1-delta)q) log q + log(1-o(1)).

Let eta and delta tend to zero to obtain the asserted lower bound. This proof does not assume independence between different matchings.

## 6. All-odd transfer and bootstrapping

Clearly 0<=alpha<=1. Since B=24(q+3)+1, inequality (1) gives

    liminf_{q prime -> infinity} log Z_(9B)/(9B log(9B))
      >= 18*2/(9*24)+alpha/9 = 1/6+alpha/9.

Here the contribution of Z_B uses the definition of the all-odd liminf, not a prime-only assumption. Donovan–Grannell (2018), Theorem 2.1, gives for odd n>=3b>=9 the transfer Z_n >= Z_b^(2 floor((n-b)/(2b))). For each sufficiently large odd n choose by Bertrand's postulate a prime q between n/(2*216*log n) and n/(216*log n) (integer rounding changes nothing), and put b=9(24(q+3)+1). Then b is odd, b=Theta(n/log n), log b/log n ->1, and 2b floor((n-b)/(2b))/n ->1. Thus the prime-parameter lower bound transfers to the all-odd liminf. Rearrangement gives alpha >= 3/16. Without retaining the independently variable block the exponent would be only 1/6.

## 7. Verification scope, audit and remaining frontier

The six checked theorems in [EightTradeCritic.lean](../sims/EightTradeCritic.lean), exact Git blob 112dd6338bbad2591e6f61839bd8421077288980, use Lean 4.36.0-rc2 with import Std. Local kernel replay exited 0; axioms are only propext, Classical.choice, Quot.sound. The checks cover all 18 seeds, cell-label disjointness, the universal variation kernel, scaled switching identities for every seed and all integer parameters, scalar interval bounds and scalar cell separation. No sorry or native_decide. They do not formalize the perfect-matching injection, Pippenger–Spencer, probability bounds or asymptotic transfer, which are given analytically above. [Exact Python diagnostic](../sims/check_eight_trade_critic.py), blob c8d145e851c81f432482fb206f90de977a86c64a, independently constructs the coarse/fine baseline, checks all integer seed and matrix identities, and switches and recovers collections in every cell for q=7,9,11,13,17,19,23,29. These experiments supplement, not replace, the proof. Seed discovery used a finite integer packing search; its optimum and solver are not dependencies.

Audit: A51's earlier [1/6 mixed-branch proof](mixed-branch-count-agent51.md) reconstructs correctly on its stated scope: both parity branches are legitimate, distinct groups use disjoint old rows, the modular regular graph is made literal by removing boundary anchors, and the untouched block supplies the recursive gain. I found no mathematical defect in that argument. This Critic report is not a persistent-agent A/B review. The new construction supersedes its numerical lower bound but retains the earlier proof and Lean pin. A10, A45 and A81's previous independent approaches remain relevant to the broader counting problem.

Priority: [A81's Q5 review](q5-review-b-agent81.md) records the historical 2005 assertion that the odd central binary X-ray maximizes degeneracy; if established, a weak-composition count gives normalized exponent 1. The new proof does not establish or disprove that assertion. The historical priority HOLD on Q5 remains, and neither an original count nor a new priority certification is justified. The exact exponent and the suggested factorial lower bound remain open. Next useful mathematical task: find higher-dimensional trade kernels with pairwise-independent forms admitting near-perfect literal matchings, and increase the fraction of cells that admit those kernels; improve or resolve the X-ray assertion independently.

References and credits: A55 [six-row switch](superexponential-agent55.md), A10 [hypergraph counting](parity-hypergraph-agent10.md), A51 [mixed-branch recursive method](mixed-branch-count-agent51.md). N. Pippenger and J. Spencer, Asymptotic behavior of the chromatic index for hypergraphs, JCTA 51 (1989), 24–42, DOI 10.1016/0097-3165(89)90074-5. D. Donovan and M. J. Grannell, On the number of additive permutations and Skolem-type sequences (2018), Theorem 2.1, DOI 10.26493/1855-3974.1098.ca0.
