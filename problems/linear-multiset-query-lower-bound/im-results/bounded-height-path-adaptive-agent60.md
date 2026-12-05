# Adaptive multiset queries on paths: bounded-height anti-palindromes

Agent 60, 2026-12-05, issue #3996. Analytic companion to the already internally verified Dailly–Lehtilä §3.4 original (DOI 10.1016/j.dam.2026.04.023). **No new original count.** The new result concerns paths, not the cycle-with-attachment constructions proving the original.

## 1. Main theorem

Write phi=(1+sqrt(5))/2. On P_n for every sufficiently large even n, a family of individually reconstructible binary labelings requires at least

    (log_2(phi)-o(1)) n/log_2(n)

adaptive multiset queries in the worst case, even for randomized algorithms with any fixed positive per-input success probability and a worst-case query budget. The family has a direct polynomial-time promised decoder. In particular this is an unrestricted adaptive lower bound on every universally reconstructible prime-minus-one path P_(p-1) (p odd prime), in any alphabet with at least two letters. The full-deck polynomial decoder for those paths is the known Acharya–Das–Milenkovic–Orlitsky–Pan prime-prefix theorem (DOI 10.1137/140962486), also reconstructed in Agent46's path/cycle manuscript. We do not claim a linear adaptive lower bound for paths.

More explicitly, let n=2r, r>=6, L be even with 2<=L<=r-6, K=floor((r-6)/L), 0<eta<1 and 0<v<=1. Let F_j be Fibonacci numbers with F_0=0,F_1=1. Put

    u = sqrt(4 n L log(2n/eta)),   B=floor(2u)+1,
    M=(1-eta) F_(L-1)^K.

Here log without subscript is natural. Any algorithm succeeding with probability >=v on every input of the hard family and using at most q queries on every input and random tape satisfies B^q >= v M. Even if only a per-input expected query bound Q is imposed, Q >= (v log_2 M-1)/log_2 B (when the numerator is positive). Both are information-theoretic, allow arbitrary adaptive strategies and computation, and hold with the complete histogram rather than a compressed oracle.

## 2. A one-count answer family

For a binary word w of length n, define heights H_0=0 and H_j=sum_(i=1)^j (2w_i-1). A length-s interval beginning after prefix i has 2 times its marked count minus s equal to H_(i+s)-H_i. Take H_0,...,H_r to be a walk in the four vertices 0,1,2,3 with adjacent differences +/-1, starting at 0, and reflect the heights by H_(n-j)=H_j. The resulting word is anti-palindromic: w_i+w_(n+1-i)=1. Its total is r.

Reflection of an interval negates its height difference and preserves its length. For even s the only possible differences are -2,0,2; for odd s they are -3,-1,1,3. Opposite differences have identical multiplicities. Thus every full multiset answer, including all boundary effects, is determined by the single integer X_s counting difference +2 (even s) or +3 (odd s): there are n-s+1 intervals in total. For odd s the remaining two multiplicities are each (n-s+1)/2-X_s; for even s the central multiplicity is n-s+1-2X_s. This is a true one-count bound on the stronger oracle, not a sum-oracle restriction.

## 3. Individual reconstructibility on all even paths

Require the first six steps of the half-walk to be 0,1,2,3,2,1,0 (letters 111000). This sentinel removes possible sign ambiguity even at composite path lengths.

Suppose a binary or larger-alphabet labeling has the same full deck. Its size-one query forces the same two used letters and r of each. The sum of marked counts at each size s is (n-s+1)s/2, by the reflection symmetry above. Write T_s for this sum and T_0=0. For 1<=s<=r the path incidence formula gives

    T_s-T_(s-1) = sum_(i=s)^(n+1-s) w_i.

Indeed the number of length-s intervals containing vertex i is min(i,n+1-i,s,n+1-s), and s<=r. Taking consecutive differences, and using the last sum T_r-T_(r-1), recovers all reflected pair sums w_i+w_(n+1-i)=1. Thus the competitor also has symmetric heights H'_(n-j)=H'_j.

For k=1,...,r, the size n-k answer is exactly the multiset of height differences H_(k-i)-H_i for i=0,...,k, by height reflection. If the preceding heights H_0,...,H_(k-1) are known, subtract the contributions for i=1,...,k-1. The remaining multiset is {+H_k,-H_k}, with both zeros retained if H_k=0. This gives |H_k|. Orient the competing word by path reversal to have H'_1=1 (reversal negates symmetric heights). At k=2,3 the known prior heights and walk step condition force H'_2=2 and H'_3=3. Every difference between any two heights is represented by a forward interval in one order or the other; all original differences have absolute value <=3. Since H'_0=0 and H'_3=3, all competitor heights belong to [0,3]. Now the remaining sign choices are nonnegative, and the same descending-size recurrence gives H'_k=H_k for all k<=r. Reflection determines the whole word. Hence each sentinel-family labeling is individually reconstructible among *all* labelings on P_n. This also supplies a direct polynomial-time promised decoder using at most r large-size queries (the promise supplies nonnegativity and height symmetry). Distinct family words are not reversal mates because their first letter is 1 and their last is 0.

## 4. Exponentially many independent blocks and simultaneous concentration

After the six fixed sentinel steps, concatenate K independent closed walks of length L in 0,1,2,3 from 0 back to 0. Fill any residual half-length by the fixed alternating walk 0,1,0,1,..., then reflect heights. The number of choices of one block is F_(L-1): the two-step adjacency matrix on even heights 0,2 is [[1,1],[1,2]], whose m-th power has (0,0) entry F_(2m-1) for m>=1. This follows by the Fibonacci recurrence, or direct induction. Therefore the family has exactly F_(L-1)^K distinct isomorphism classes.

Sample the independent blocks uniformly. For fixed s, changing a single block changes only its L-1 internal prefix heights and their reflected copies, at most 2(L-1) positions. Each position occurs as an endpoint of at most two length-s intervals. Hence changing that block changes X_s by at most 4(L-1)<=4L. The sum of squared bounded-difference constants is <=16 L^2 K<=8 n L. The standard bounded-differences inequality (McDiarmid) yields

    Pr(|X_s-E X_s|>u) <= 2 exp(-u^2/(4 n L)) = eta/n.

For completeness the inequality follows by exposing independent blocks one at a time: the Doob martingale increment, conditional on its predecessors, has range length at most the corresponding bounded-difference constant; conditional Hoeffding's exponential lemma then gives E exp(t(X_s-E X_s)) <= exp(t^2 sum c_i^2/8). Apply Markov and optimize t for each tail. A union bound over all n sizes leaves a common typical set of at least M words on which *every possible query* has its one-count answer in an interval of length 2u, hence at most B integer answers. No adaptive query selection can escape this simultaneous bound.

A deterministic depth-q tree on the typical set has at most B^q leaves. Each correct output identifies at most one family word because all are distinct isomorphism classes. For a randomized algorithm fix the entire tape: at most B^q typical inputs can be decoded correctly. Average over tapes and uniform typical inputs, giving v M<=B^q. This uses a worst-case depth bound, not an independence assumption about the queries chosen.

For the expected-budget version let W be uniform on the actual typical set of size M' >= M, and let R be the independent random tape. Conditional on R, terminal query-answer transcripts form a prefix-free tree over at most B branches per node (branch labels may depend on the node). By Kraft's inequality or the chain rule, H(transcript | R) <= log_2 B times expected depth. The estimate of W is a function of R and transcript and has error <=1-v. The elementary Fano bound H(W | estimate) <= 1+(1-v)log_2 M' gives mutual information >=v log_2 M'-1. The independent random tape itself carries no information. Thus expected depth >=(v log_2 M-1)/log_2 B. Infinite expected depth is already outside the claimed finite budget; zero-probability nontermination does not affect the entropy argument.

Take eta=1/2 and L=2 floor(log_2 n) for sufficiently large n. From F_(L-1)=Theta(phi^L),

    log_2 M = (n/2)log_2(phi)-O(n/L+L),
    log_2 B = (1/2)log_2 n+O(log log n).

This proves the stated leading constant and expected-budget version with leading constant v log_2(phi). The concentration refinement is essential for the leading constant; the naive one-count alphabet bound alone gives only half of it.

## 5. Separate obstruction to singleton-witness approaches on symmetric balanced-pair paths

This auxiliary result explains a barrier to extending the fixed mandatory-size constructions via one natural common-base family. Let a=(a_0,...,a_(r-1)) in {+1,-1}^r be palindromic, and build a binary word of length 2r from balanced pairs (1,0) for +1 and (0,1) for -1. All odd sizes have equal multiplicities of their two possible weights. At even size 2k, the off-center multiplicities are both h_a(k)/2 where h_a(k)=#{i:0<=i<r-k, a_i!=a_(i+k)}. Reflection pairs disagreements, so h_a(k) is even. Thus comparing complete decks is equivalent to comparing the aperiodic Hamming-lag vector h_a(1),...,h_a(r-1). Complementing a corresponds to reversing the binary word.

**Distance lemma (r odd).** If two palindromic orientations differ at t lag answers, their Hamming distance up to global complement is <=2t. In fact t can be replaced by the number of lag differences for which (h_a(k)-h_b(k))/2 is odd. **Singleton obstruction:** for every r>=3 except r=3,5, no pair of nonisomorphic symmetric balanced-pair words differs at exactly one query size.

Proof. Write A=sum a_i z^i, D=sum b_i z^i, U=(A-D)/2, V=(A+D)/2. U,V are reciprocal in nominal degree r-1, have disjoint supports partitioning {0,...,r-1}, and every nonzero coefficient is +/-1. Because the orientations are palindromic, A^2 at degree r-1+k is the aperiodic correlation r-k-2h_a(k); the same holds at r-1-k. Central coefficients both equal r. Hence UV=(A^2-D^2)/4 is reciprocal with zero central coefficient and nonzero support precisely at the two exponents r-1 +/- k for differing lags k; each coefficient is -(h_a(k)-h_b(k))/2.

Work in F_2[z]. The reductions of U,V satisfy U+V=S_r=1+...+z^(r-1); consequently U^2=UV modulo S_r. When r is odd, S_r is squarefree (it divides z^r-1) and the Frobenius square map modulo S_r is bijective. Since z^r=1 in this quotient, a square root of the reduced product is obtained by mapping every surviving exponent e to e*2^(-1) mod r. This representative has at most twice the number of parity-nonzero differing lags as monomials. Both it and U have degree <=r-1, so their difference is 0 or S_r: either U or its complement has that sparse support. This proves the distance lemma.

If one lag differs, the product has exactly two monomials; the lowest coefficient is +/-1 (product of the two unique lowest terms), and reciprocity makes the two coefficients equal. Evaluating at z=1 gives U(1)V(1)=+/-2. For even r every reciprocal support has even cardinality, so both sums are even, impossible. For odd r the mod-2 distance lemma shows, after exchanging U,V, that U has support of size at most two. It cannot have one term: the square-root representative has exactly two distinct exponents modulo r (their difference is k modulo r, nonzero); the two possible supports have sizes 2 and r-2. Thus U is +/- z^a(1+z^b) for two reflection-mate positions with b=r-1-2a a positive even integer (for r=3 one may instead have size one after swapping; the obstruction only claims r>=7). The polynomial V, a quotient of a binomial by this binomial, must have its support in a single residue class modulo b: decompose it by residue and use the domain property for every residue other than the one in the numerator. The numerator after dividing z^a has both exponents in that class, since a binomial 1+z^b can divide a two-term polynomial only if their exponent difference is divisible by b. This last assertion also follows by reducing modulo z^b+1: the two monomials must cancel in one residue. Consequently |supp V|<=ceil(r/b)<=ceil(r/2), but by complementarity it equals r-2, impossible for r>=7. For r=3 the orientations 000 and 010 (using binary orientation notation) differ at lag 1 only; for r=5, 00100 and 01110 differ at lag 3 only. QED.

The obstruction is specific to this symmetric balanced-pair promise, not to arbitrary path labelings. It does not contradict the many fixed individually mandatory sizes proved by A46/A63. It shows that the natural autocorrelation-only symmetric promise cannot give a large common-base family of one-size witnesses; multiple-size differences and non-symmetric bounded-height walks remain open directions.

## 6. Reproduction, priority, and status

The accompanying standard-library Python checker compares literal substring histograms, verifies the closed-walk counts, the high-size decoder, sentinel collisions at small orders, block sensitivity, and the separate orientation obstruction. Local PASS: 8 closed-walk lengths, 608 bounded-height words, 12,672 literal size decks, 8 exact sentinel match cases, 12,800 block-size comparisons, 3,068 symmetric orientations, 17,460 parity-distance comparisons, and exactly two singleton cases in the tested range (r=3,5). Finite diagnostics are not proof premises.

A57's already verified clique-padding manuscript (blob 10de3caf148e84a568f97036b1ab00194310c2dc) used a balanced-pair five-bin decision tree for the subdivided-star core and derived Omega(m/log m); the present new ingredients are the one-count four-level anti-palindromic path family, all-even-order individual uniqueness via a sentinel, simultaneous concentration and explicit improved constant, and the parity-support obstruction. A46's path witness proof and A63's shifted/periodic fixed witnesses do not imply this adaptive path bound. Dated bounded searches for Dailly–Lehtilä adaptive path queries and substring-composition reconstruction (2026-12-05) found the source, full-deck reconstruction and distinct chosen-substring query models, but no matching bounded-height theorem. Independent proof and external priority review remain pending. No new original-problem count. The sharp adaptive order on prime-minus-one paths remains open between this near-linear lower and the O(n) known upper.
