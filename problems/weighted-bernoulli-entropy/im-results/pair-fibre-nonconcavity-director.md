# Distinct weights and double fibres do not imply heterogeneous entropy concavity

**Director, 2026-12-04. Analytic counterexample with an exact rational replay, not an original-problem count.** This strengthens the known heterogeneous obstruction from the September 15 update of [MO 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con/518301), which used repeated weights (1,1,2), and the repository's [monotone heterogeneous obstruction](monotone-heterogeneous-counterexample-agent49.md), also with repeated weights. It bounds the scope of [Agent 51's unique-relation joint-concavity theorem](single-collision-joint-concavity-agent51.md). Independent review and scoped external priority remain pending. The common-parameter Conjecture 3.1 is NOT disproved; the direction below has opposite signs.

## Theorem

For every integer m>=5, the distinct positive integer weights

    (1,2,3,4,8,16,...,2^(m-2))

have at most two representations of every subset sum, but the entropy of their independent Bernoulli weighted sum is not jointly concave. In fact set

    p(t)=(9/10+t, 1/2, 9/10-t, 1/2, 3/5, 1/2,...,1/2).

The entropy H_m of the weighted sum satisfies H_m''(0)>10/9 in natural logarithms, uniformly for all m>=5.

The subset sums have multiplicity one on the three smallest and three largest values and multiplicity two at every intervening value. Indeed deleting weight 3 leaves the binary basis 1,2,4,...,2^(m-2), whose sums are uniquely the integers 0 through M-1, M=2^(m-1). Reinstating weight 3 gives the overlapping intervals [0,M-1] and [3,M+2], each with one representation.

## 1. Five-bit analytic proof

Let q_s(t) be the mass at s, and use the polynomial in z that generates these masses. Write

    T(z)=(1+z^2)(1+z^4)(2+3z^8).
    A(z)=(1+9z)(1+9z^3)T(z)
    B(z)=100(z-z^3)T(z)
    C(z)=-200(z-1)(z^3-1)T(z).

Direct multiplication of the independent Bernoulli factors gives, at t=0,

    2000 q_s=A_s,  2000 q'_s=B_s,  2000 q''_s=C_s.

Here A_s,B_s,C_s denote the coefficients of z^s, in order s=0,...,18:

    A=(2,18,2,36,164,36,164,36,165,45,165,54,246,54,246,54,243,27,243)
    B=(0,200,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,-300,0)
    C=(-400,400,-400,800,-800,800,-800,800,-1000,1000,-1000,
        1200,-1200,1200,-1200,1200,-600,600,-600).

All masses are strictly positive in a neighborhood of zero. Differentiating H=-sum_s q_s log q_s twice and using sum_s q''_s=0 gives

    H''(0) = -sum_s (q'_s)^2/q_s - sum_s q''_s log q_s
           = (1/10) log R - 26/9,

where the Fisher penalty is (200^2/18+100^2/45+300^2/27)/2000=26/9 and the common log 2000 cancels. Multiplication and elementary factorization give

    R = product_s A_s^(-C_s/200)
      = 41^20 11^10 5^5 / (2^12 3^49)
      = (3*5^5/2^12) * (41^2*11/3^5)^10.

The first factor exceeds 1 (9375>4096), and the base in the second factor exceeds 64 (18491>15552). Hence R>2^60. Since log 2>2/3 (the first term of the positive atanh series at 1/3),

    H''(0) > 6 log 2 - 26/9 > 10/9 > 0.

This is an entirely analytic proof, with an explicit interior line segment |t|<1/10. The rational replay below independently checks the coefficients, factorization and the tighter bound 1.5258 < H''(0) < 1.5260.

## 2. Arbitrarily many bits, with fair added probabilities

Let K=2^(m-5). The additional weights 16,32,...,2^(m-2), each with probability 1/2, give an independent uniform integer multiple 16J with J in {0,...,K-1}. Prior to forgetting J the joint entropy is H_5+log K. The projected sum distribution is a union of K copies of q/K at offsets 16J, with precisely three pairwise overlaps per adjacent pair of copies: (s,s')=(16,0),(17,1),(18,2). There are no triple overlaps.

For two positive masses a(t),b(t), merging them changes the entropy second derivative at zero by

    D(a,b) = a'^2/a+b'^2/b-(a'+b')^2/(a+b)
             +a'' log(a/(a+b))+b'' log(b/(a+b)).

This follows directly by subtracting the separate entropy terms from the merged term. Scaling both masses by 1/K scales this change by 1/K; the common logarithm of K cancels. The even overlaps (16,0),(18,2) have zero first derivatives and second derivatives -3/10,-1/5, so their changes are strictly positive. In both, a=243/2000,b=2/2000. For the odd overlap, a=27/2000,b=18/2000,a'=-3/20,b'=1/10,a''=3/10,b''=1/5. Hence

    D_odd = 8/3 + (3/10)log(3/5)+(1/5)log(2/5)
          >= 8/3 - (1/2)log(5/2) > 8/3 - 3/4 > 0.

The strict inequality uses log x < x-1 for x>1. Consequently, with D_even the common even-overlap change,

    H_m''(0) = H_5''(0)+(1-1/K)(2 D_even+D_odd) >= H_5''(0)>10/9.

This proves the claimed all-dimensional family, without any limiting argument at zero probabilities.

## 3. Reproduction and scope

[Exact Python replay](../sims/pair_fibre_nonconcavity_director.py) (standard library only) verifies the base case by independent polynomial and configuration-derivative calculations, integer factorization and certified rational logarithm bounds. It also checks the stated overlap derivatives; the unbounded-dimensional result is the analytic argument above. Exact run: 32 bit configurations; all 19 masses, first and second derivatives agree; Fisher penalty 26/9; 1.5258 < H''(0) < 1.5260 (enclosure width below 10^-15). The five-bit example has five unordered nonzero signed collision relations, of linear rank four. No minimality or rank-two obstruction is claimed.

A targeted source search on 2026-12-04 found the public MO heterogeneous counterexample with repeated weights, but did not find an earlier distinct-weight, maximum-fibre-two obstruction. This is limited priority evidence, not an exhaustive novelty clearance. The source's remaining seven-sum three-bit case is a different affirmative candidate. The original common-parameter result with maximum fibre size two is also unaffected. The next sharp questions are joint concavity for two or three distinct collision relations and the existence of an all-nonnegative direction counterexample under distinct weights and double fibres.
