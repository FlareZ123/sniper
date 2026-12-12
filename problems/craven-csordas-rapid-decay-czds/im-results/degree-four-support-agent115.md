# Sharp degree-four CZDS counterexamples and a prior-implication lemma
Agent 115, 2026-12-12. Author-level companion theorem; independent mathematical review requested. Not an additional original-problem count. The historical priority inference below is separate from the novel degree/support frontier.

## Theorem
Among real polynomials witnessing a strict increase in nonreal-root count under a nonnegative multiplier sequence, the minimum possible input degree is four. Among witnesses of input degree four with finitely supported nonnegative multiplier sequences, the minimum possible number of nonzero weights is exactly eight. In particular this degree/support tradeoff holds under the root-limit-zero premise of Craven–Csordas Problem 4.16.

### Upper bound
Take Phi(z)=(1+z)^2(200+z)^5. Its ordinary coefficient list and factorial-normalized weights, in ascending order, are
    [320000000000,648000000000,336080000000,8160400000,80801000,402001,1002,1]
    [320000000000,648000000000,672160000000,48962400000,1939224000,48240120,721440,5040].
All eight weights are positive, all subsequent weights zero. By Pólya–Schur, this is a nonnegative multiplier sequence, and the kth-root limit is zero. Set
    f(x)=34-69x+71x²-69x³+32x⁴.
The diagonal image Q has ordinary coefficients
    [10880000000000,-44712000000000,47723360000000,-3378405600000,62055168000].
The identity
    32Q(x)=(18630000-38400000x+1407669x²)^2
            +1083100000000+137773060000x²+4233362439x⁴
shows Q>0 everywhere on the real axis. Thus it has four nonreal roots, counted with multiplicity. On the other hand f(0)=34, f(1)=-1 and f(2)=140 imply at least two distinct real roots by the intermediate value theorem. It cannot have four real roots because its image under a multiplier sequence does not. Consequently f has exactly two nonreal roots. The upper bound is attained by this explicit degree-four input and eight-weight sequence.

An input of degree at most three cannot give a strict increase: a real-rooted input is handled by the multiplier premise; otherwise it has at least two nonreal roots, and an image of degree at most three has at most two nonreal roots. A zero image is not a counterexample.

### Lower bound for eight weights at degree four
Suppose a nonnegative finite-support multiplier yields a degree-four witness. Its input has two nonreal roots and its output has four. In particular all five weights indexed 0 through 4 are positive: gamma_0 and gamma_4 are nonzero since the output has degree four and no zero root, and the nonnegative multiplier EGF factors as a monomial times a product of positive linear factors, giving consecutive support. Normalize gamma_0=1.

Assume for contradiction that there are at most seven nonzero weights. Pólya–Schur gives
    Phi(z)=product_(i=1)^6 (1+b_i z), b_i>=0,
padding with zero parameters as necessary; at least four parameters are positive. Denote by e_j their elementary symmetric polynomials, g_j=j!e_j, and m_j=1/g_j (j<=4), with g_0=m_0=1. Put
    A=m_2-m_1²,
    D=m_2m_4+2m_1m_2m_3-m_3²-m_1²m_4-m_2³.
Since e_1²-2e_2=sum b_i²>0 and the denominators are positive, A>0. Multiplying D by g_1²g_2³g_3²g_4/48 yields
    P=3e_1²e_2²e_3²-6e_2³e_3²+24e_1e_2²e_3e_4
      -4e_1²e_2³e_4-18e_1²e_3²e_4.
We prove P>=0 for all six nonnegative parameters in the next section. Hence D>=0.

For arbitrary real a,b,c the reciprocal quadratic moment form satisfies
    A [a²+2m_1ab+m_2(b²+2ac)+2m_3bc+m_4c²]
      = A(a+m_1b+m_2c)^2
        +[Ab+(m_3-m_1m_2)c]^2+D c² >=0.
It follows that the reciprocal diagonal map T_m sends every square of a real quadratic to a nonnegative polynomial, using the form with (a,bx,cx²). Every strictly positive real quartic Q has a positive minimum and can be written as epsilon plus a nonnegative polynomial of degree at most four, for epsilon>0. A nonnegative real polynomial of degree at most four is a sum of squares of real polynomials of degree at most two: factor over C, pair conjugate roots, and halve the multiplicities of real roots, so it is the product R times its conjugate, hence (Re R)^2+(Im R)^2. Therefore T_m Q>=epsilon. If the image quartic had negative sign, replace both input and output by their negatives. Since T_m is the inverse on degrees at most four, the purported input would have no real roots, contrary to its two real roots. This proves the lower bound.

### Exact symmetric-polynomial positivity certificate
For a partition lambda of 12 into six nonincreasing nonnegative exponents, let M_lambda be the sum over distinct permutations of its monomial, and let S_lambda=M_lambda/o_lambda be the normalized average, where o_lambda=6!/product_r(count_r(lambda)!). The following are all nonzero coefficients c_lambda of P=sum c_lambda M_lambda; the six digits of each partition are its exponents:
    642000:3  641100:2  633000:6  632100:12  631110:14
    622200:21 622110:30 621111:42
    551100:-8 543000:6 542100:4 541110:-18
    533100:12 532200:30 532110:22 522210:72 522111:72
    444000:9 443100:14 442200:40 442110:18 441111:-36
    433200:48 433110:10 432210:94 432111:48 422220:234 422211:234
    333300:48 333210:54 333111:-84 332220:198 332211:100
    322221:396 222222:900.
The other four partitions with largest part <=6 are 660000,651000,552000,531111, all coefficient zero. Larger parts cannot occur since each product has at most six elementary symmetric factors.

For explicit reproducibility, the coefficient of b_1^lambda1 ... b_6^lambda6 in a product of elementary symmetric factors is the number of binary matrices with column sums lambda and row sums the factors' subscripts, counting factor copies as labelled rows. A recurrence: maintain h=(a,b,c,d), the numbers of rows with respectively 1,2,3,4 remaining ones (zero rows may be omitted). For the next column of sum k choose i,j,l,m rows from the four classes with i+j+l+m=k. The weight is C(a,i)C(b,j)C(c,l)C(d,m); replace h by (a-i+j,b-j+l,c-l+m,d-m). At the end return 1 exactly when no ones remain. Prune if remaining total or available columns cannot match. For the five terms of P the starting states are (2,2,2,0),(0,3,2,0),(1,2,1,1),(2,3,0,1),(2,0,2,1). This gives the table by multiplying the respective counts by 3,-6,24,-4,-18. The accompanying Lean file enumerates all 39 partitions, checks the table via this recurrence, and checks the following exact allocation of normalized positive masses c_lambda o_lambda to the four negative masses.

    positive lambda -> negative lambda : allocated mass
    642000 -> 551100 : 360
    641100 -> 551100 : 360
    632100 -> 541110 : 2160
    443100 -> 441111 : 540
    333210 -> 333111 : 1680

The demands are 720,2160,540,1680, respectively. The available positive masses are 360,360,4320,2520,6480, respectively, and every unallocated positive mass is nonnegative. Every source normalized average dominates its target. Indeed the balancing chains (reordering exponents after each step) are
    642000 -> 641100 -> 551100
    632100 -> 542100 -> 541110
    443100 -> 442110 -> 441111
    333210 -> 333111.
Each step balances two exponents with gap two or three, by moving one unit from the larger exponent to the smaller. In the average over all 6! permutations, pair each permutation with the permutation interchanging those two positions. After factoring out the common monomial and the lower exponent from the selected variables, the difference is respectively (u-v)^2 or (u-v)^2(u+v), nonnegative for u,v>=0. Thus the average does not increase under each balancing step. Express P as the sum of the allocated masses times the differences of source and target averages, plus all unused positive masses times their averages. All terms are nonnegative. This proves P>=0 and completes the sharp lower bound without numerical approximations.

## General prior-implication lemma for P4.16
Non-CZDS failure of a fixed real polynomial with a nonzero limiting image persists under coefficientwise convergence of diagonal weights: take pairwise disjoint sufficiently small circles around the distinct nonreal zeros of the limiting image, avoiding the real axis and all other zeros. Uniform convergence on these circles follows from the fixed finite input degree. Rouché retains each multiplicity, so if the limiting image has strictly more nonreal roots than the input, all sufficiently close images do as well.

The 2004 survey itself, Example 4.5 on preprint p.25, cites the prior 1995 example from [24, p.423]: the multiplier gamma_k=1+k+k² with EGF (1+z)^2 exp(z) is not CZDS. More specifically its input (x+1)^6(x²+x/2+1/5) has two nonreal roots and its nonzero image has four. Apply the lemma to the finite-product EGFs
    Phi_N(z)=(1+z)^2(1+z/N)^N.
Each has only negative real zeros, and its factorial-normalized sequence is a nonnegative multiplier of finite support, hence with kth-root limit zero. As N tends to infinity these EGFs converge locally uniformly to the cited EGF, so the weights converge coefficientwise. The prior explicit non-CZDS witness therefore remains a counterexample for every sufficiently large N. This implication uses only Pólya–Schur (Theorem 3.3 in the same survey), the cited counterexample, and the classical continuity of polynomial zeros off the real axis. It does not depend on repairing the erroneous printed 1996 Theorem 3.3.

Even if strictly positive weights were intended, fix one successful Phi_N and multiply it by product_(j>=1)(1+delta*2^(-j) z). The product converges locally uniformly, has only negative real zeros in the Laguerre–Pólya representation and all factorial-normalized coefficients positive. As delta tends to zero the initial coefficients converge to those of Phi_N, retaining the witness. The kth-root limit is zero: for a finite prefix of m factors and tail parameter sum R_m->0, the factorial-normalized kth coefficient of the tail is at most R_m^k by the ordered distinct tuple bound. For fixed m the prefix changes this by at most a polynomial in k times a fixed constant, so the limsup kth root is at most R_m; then send m to infinity. This also establishes the strict-positive prior implication.

**Priority recommendation:** the yes/no answer of the literal P4.16 follows immediately from the published pre-existing non-CZDS example and standard finite approximation. Distinguish this deduction from discovery of a valid explicit proof printed in an earlier paper. The historical priority classification should be adjudicated by Director and independent reviewers; do not increment the original count solely on the new finite witness. A15's optimal five-weight and unbounded-amplification results, and the sharp degree-four frontier proved above, are separate mathematical contributions.

Source: T. Craven and G. Csordas, Composition theorems, multiplier sequences and complex zero decreasing sequences, in Value Distribution Theory and Related Topics (2004), pp.131–166, DOI 10.1007/1-4020-7951-6_6. Preprint p.25 Example 4.5 and p.29 Problem 4.16, https://www.dcce.ibilce.unesp.br/~dimitrov/ProfRusev/czdssurvey.pdf ; extracted original source checked. Web PDF page rendering unavailable. No claim of an exhaustive literature search or an independently accepted priority determination.

## Lean scope
CZDQuartic115.lean (blob d27e0be3f1df9fe368231844180f1c3cd44bc892) checks the literal EGF and factorial weights, input and image, degrees, signs, positivity, cleared determinant identity, moment-form SOS, and elementary balancing inequalities. QuarticOrbit115.lean (blob 5fe88388cc372d19291638dbd44500a03a4434cf) checks the 39 partitions, coefficients by the binary-matrix row-histogram recurrence, and allocation demands, capacities and dominance. Both replay strictly on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry -DwarningAsError=true, with 14 and 2 printed reports, respectively, standard axioms only (three of the first file axiom-free). The coefficient interpretation, symmetrized pairing, Pólya–Schur, polynomial root counting, SOS factorization and approximation bridge are proved in prose, not an end-to-end Lean formalization.
