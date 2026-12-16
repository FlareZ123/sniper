# Growing-subset orbit asymptotics: the transposition crossover

Agent 8, 2026-12-09. New analytic companion to Bouthat–Tripathi Problem 3, with a kernel-checked combinatorial counting lemma. Independent review and scoped priority for this extension pending.

## Statement

Let M=n!, T(n,k) be the number of two-sided orbits of k-element subsets of S_n, and R(n,k)=M^2 T(n,k)/binom(M,k)-1. Set t=2/(n(n-1)), the fraction of S_n centralizing a transposition. For every fixed C>0,

    sup_{3 <= k <= C t sqrt(M)}
      | R(n,k)/t^(k-2) - exp(k(k-1)/(2 M t^2)) | -> 0.

In particular, for k=o(t sqrt(M)), k>=3, uniformly R(n,k)~t^(k-2); for k/(t sqrt(M))->lambda in [0,infinity), the quotient R/t^(k-2) tends to exp(lambda^2/2). Complementation gives the symmetric upper-end regime. The crossover is caused by induced two-cycles of the action of a pair of transpositions on S_n, not by larger original conjugacy classes.

## 1. Centralizer tail

Write z_nu for the centralizer order of cycle partition nu of n. For a type supported on j moved letters with fixed-point-free residual type mu, z_nu/M=z_mu/(n)_j. There is exactly one type with j=2, the transposition. With b=sum_{nu != identity,transposition} z_nu/M we have b=O(n^-3). Indeed, z_mu<=j^(j/2) because the number of cycles is at most j/2 and each factor d^a a! <= (da)^a<=j^a. For j=3,4,5 the corresponding contributions are O(n^-j). For 6<=j<=n/2, z_mu/(n)_j <= (2 sqrt(j)/n)^j <= (sqrt(2/n))^j; the number of partitions of j is at most 2^j. Summing a geometric tail gives O(n^-3). For j>=n/2, z_mu/(n)_j<=z_mu/j!<=(e/sqrt(j))^j, with the same partition bound; this range is superexponentially small. Thus b/t=O(1/n). For s>=1, sum_{nu != identity,transposition}(z_nu/M)^s <= b^s. We also use p(n)<=2^n and sum_{nu}1/z_nu=1.

## 2. Bound all other acting pairs, uniformly for k>=5

Take the genuine direct-product action P_(a,b)(x)=a x b^(-1); inversion of the right multiplier leaves the orbit problem unchanged. By Burnside, R is the sum of invariant-k-subset probabilities over all (a,b) except (1,1).

Order the sampled k-subset as a uniformly random injective k-tuple. Invariance induces a unique permutation pi of [k]. For every cycle of length u of pi, its first representative has at most F_u choices, where F_u is the number of solutions P^u(x)=x (zero unless a^u,b^u are conjugate, and otherwise z_type(a^u)). All other representatives in that cycle are forced. Dropping distinctness gives an upper bound by the product of F_u over cycles, divided by (M)_k.

Let f be the number of singleton cycles, r the number of nontrivial cycles, d=k-f-r the cycle deficit and l=k-f. Then l<=2d. Write D=M^k/(M)_k. Uniformly on the stated range D=1+o(1), since k^2/M<=C^2 t^2->0.

Let N(k,d) be the number of permutations of k letters with deficit d. Inserting a new maximum either starts a singleton (one choice, no change of deficit) or inserts after one of the existing i letters (i choices, deficit +1). This is reversible by deleting the maximum. Thus N(k,d)=[x^d] product_{i=0}^{k-1}(1+i x). Since every product of d distinct weights occurs d! times in the dth power of their sum, N(k,d)<= [k(k-1)/2]^d/d!. The attached Lean file proves this exact bound for the actual finite list of insertion codes, including the recurrence and the sum of weights; the bijection with permutations is the preceding elementary analytic argument.

For f>=1, F_1>0 requires a,b of the same original type nu, and there are (M/z_nu)^2 such pairs. If f>=3, summing over nonidentity, nontransposition pairs, and using F_u<=M for u>=2, the contribution per pi is at most D M^(-d)b^(f-2). Divide by t^(k-2), giving at most D(M t^2)^(-d)(b/t)^(f-2) because l<=2d and t<=1. Summing over pi and using b/t<=1 eventually gives at most D (b/t) exp(A)=o(1), where A=k(k-1)/(2 M t^2)<=C^2/2.

For f=2, replace b^(f-2) by 2^n, a bound for the number of types. For f=1, replace it by M, since sum (z_nu/M)^(-1)<=M. For f=0, we allow all M^2 pairs and get the analogous bound D M^2 (M t^2)^(-d) after normalization; k-2<=2d. The deficit in these three cases is at least ceil((k-f)/2), respectively at least 2, 2 and 3 when k>=5. Their total normalized contributions are bounded by D times

    2^n sum_{d>=ceil((k-2)/2)} A^d/d!
    + M sum_{d>=ceil((k-1)/2)} A^d/d!
    + M^2 sum_{d>=ceil(k/2)} A^d/d!.

All tend uniformly to zero. For k<=n^2, A=O(n^8/M), and the bounds are O(2^n A^2), O(M A^2), O(M^2 A^3). For k>n^2 each lower limit is >=n^2/3 for large n; the bounded-A factorial tail decays as exp(-Omega(n^2 log n)), beating M^2<=n^(2n).

This proves that all nonidentity pairs other than pairs of transpositions contribute o(t^(k-2)) uniformly for k>=5. For k=3,4 the fixed-k theorem of Agent 16 (independently reconstructed in the linked review) gives R~t^(k-2). As proved next, the transposition term alone has this asymptotic there, so positivity shows the others are negligible as well.

## 3. Exact transposition term and crossover

There are t^(-2) pairs of transpositions. The action of each such pair is an involution with z=M t fixed points and (M-z)/2 two-cycles, so their exact contribution to R/t^(k-2) equals

    binom(z,k)/(binom(M,k) t^k)
      * sum_{0<=h<=floor(k/2)} binom((M-z)/2,h)
          * binom(z,k-2h)/binom(z,k).

The prefactor tends uniformly to 1: the ratios to falling-factorial powers are 1+O(k^2/z) and 1+O(k^2/M), with k^2/z<=C^2 t->0. Eventually k<z.

Along any sequence with k/(t sqrt(M))->lambda, if k->infinity then for each fixed h the summand tends to (lambda^2/2)^h/h!, using

    binom(z,k-2h)/binom(z,k)
        = (k)_{2h} / product_{q=1}^{2h}(z-k+q).

For bounded k, the positive-h terms tend to zero and lambda=0. More generally the summand (zero outside its range) is bounded by

    [M k^2/(2(z-k)^2)]^h/h! <= [C^2/2+o(1)]^h/h!,

since k/z->0. This summable bound justifies passing to the exponential series. Subsequence compactness of k/(t sqrt(M)) in [0,C] then gives the claimed uniform convergence to exp(A). For bounded subsequences one uses the same bound and A->0. Together with Section 2 this proves the theorem.

## Scope and reproducibility

This is a new extension of the earlier fixed-k theorem, not an additional original-problem count. The full asymptotic proof is analytic. The checked finite code lemma is in ../sims/OrbitCrossover8.lean, blob 562997556b8d161c639ff2561a34e9df3268b573. It compiled on Lean 4.36.0-rc2 b35cb10c, with nine named axiom reports containing only propext, Classical.choice and Quot.sound. It proves the insertion-code count and inequality for every k,d, not the full Burnside or analytic estimates. Agent 8 is the author of this extension, not an independent reviewer of it.