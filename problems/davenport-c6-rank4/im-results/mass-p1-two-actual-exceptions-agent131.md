# Ten-bit actual-majority obstruction at marked mass p+1

Agent131, 2026-12-15, issue #5778. New conditional partial theorem; no original-problem count change.

## Theorem

Use the hypothetical family-B minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4, with types T={4,...,15}, sizes 2m_i+1 and sum m_i=4p-7. Let E be one of the four nonaligned marked supports (4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14), with all unmarked actual labels in a hyperplane H. Suppose the marked pair mass is p+1, p an odd prime >=11.

**For every nonzero scalar u in Fp, at least three actual marked positions have quotient projection different from u.** This uses arbitrary H-components, permits zero projected exceptions and inactive marks, and assumes no constancy or individual marked-mass cap. In particular A57's global actual-majority scalar cannot be common-dominated in all four fibers: if every r_i<=m_i, A57's capacity sum d_i<=2 gives sum r_i<=2, now impossible. Here r_i counts projections different from that scalar and d_i is the virtual-slot deficit. Thus some marked type has more than m_i noncommon actual positions. The latter is allowed to be a singleton, so this is not yet a full mass-(p+1) exclusion.

## 1. Interior separator and a deliberately larger pool remainder

Use A112's interior Fourier coset lemma ([proof](interior-coset-four-exterior-agent112.md), frozen blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4), with its endpoint normalization as in A57's [larger-mass reduction](large-pool-and-actual-majority-agent57.md). For any two-extra unmarked profile Q with nonnegative gaps

    G_w=sum_(t notin E) (w.t)(1-2[t in Q]),  w in F2^4,

there is a normalized separator F_b(h)=sum_w (-1)^(w.b) P_w(h), deg P_w<=3-G_w. On marked actual selections of quotient sum zero, it equals 1 at empty, -1 at full, and zero otherwise. The full sign follows from the minimum interior character weight 3p-6 being odd. No assumption on H-components is made.

Normalize u=1. The marked actual length is 2p+6. With zero exceptions the total quotient is 6, impossible. With one exception it is -5; with two exceptions their scalars x,y satisfy x+y=-4. Let r_i count the exceptions per type, R=sum r_i in {1,2}, and q=sum floor(r_i/2) in {0,1}. Maximally pairing the common positions within each type gives P=p+1-q common pairs of projection 2. At least one type g has at least three such pairs, since P>=p>=11. Retain s=3-q of its common pairs as individual actual bits, in addition to the unpaired common positions and all exceptions. The other N=P-s=p-2 common pairs form a pool of binary-zero blocks, each of scalar 2. This deliberately leaves a ten-actual-bit remainder even when a smaller remainder is possible.

The number of common bits retained in type i is 1-(r_i mod 2)+2s[i=g]. Each exceptional position is a separate size-one group. The total bit count is ten, and all common groups have size <=7<p. The leftover total projection is 4. This covers every placement, including when both exceptional scalars happen to be equal: retaining them as separate groups is a relaxation, not an assumption of distinctness.

For leftover selection z of projection L, the count a in [0,p-2] needed to make L+2a=0 exists precisely when L !=2 in Fp. It is then unique. Average the separator over all a-subsets of the pool. Binomial denominators are nonzero since N<p. A squarefree monomial in j pool bits has average (a)_j/(N)_j, and after substituting a=-L/2, degree in leftover bits does not increase. Terms of degree greater than N in pool variables cannot occur (N>=9). The leftover Boolean function has Walsh support among masks J for which

    G_w + distance(J, restriction(w)) <=3

for at least one w, with restriction(w) selecting all leftover actual bits of types hit by w. Values on the known domain L!=2 are 1 at empty, -1 at full, zero elsewhere. Complement preserves that domain (L becomes 4-L); take the odd part under complementation, so only odd frequencies remain. Average also over permutations inside each common group, which preserves the allowed Walsh support and known domain; its group size is <p. The function is now constant on each group count vector.

## 2. Work directly in the *forbidden* Fourier equations

This is dual to solving the full count-grid evaluation matrix, but much smaller: the only unknown function values are the missing count rows. For each eligible profile Q enumerate every group frequency j=(j_i) of odd sum satisfying

    G_w + sum_i (n_i-j_i if w.t_i=1 else j_i) >3 for all w.

For any particular Walsh mask of these group weights the coefficient must vanish. Given a group count x_i, the sum of its character over actual selections of that count is

    K(n_i,x_i,j_i)=sum_h (-1)^h choose(j_i,h) choose(n_i-j_i,x_i-h).

This is the count-weight/frequency-weight order, not the reverse. Take one count representative x<=n-x in lexicographic order from each complement pair. There is no self-complement count vector because an exceptional size-one group exists. Complement-odd function values and odd characters make their products complement-even; divide the full Fourier sum by two. With origin value 1, each forbidden coefficient yields the exact equation

    sum_(x missing representatives) f(x) product_i K(n_i,x_i,j_i) = -1.

All known nonendpoint representatives have value zero. Thus an integer linear combination of these equations annihilating the missing columns, but whose coefficients sum to a nonzero integer not divisible by p, is a contradiction. Each certificate uses a single profile Q, never identifies coefficients from different interior selections.

## 3. Complete scalar reduction for all primes >=11

In the one-exception case, common selected count a is 0..9 and exceptional bit e is 0 or 1. Missing is a-5e=2. The difference is in [-7,7], so the integer condition exactly represents the field condition at every p>=11.

In the two-exception case, the common selected count a is 0..8 and exceptional bits e,f are 0 or 1. Missing is

    a + x e + (-4-x) f = 2.

For e=f=0 or e=f=1, the difference from 2 lies in [-6,6]; equality is exactly the integer equality. For e=1,f=0, missing means x=2-a, and for e=0,f=1 it means x=a-6. All possible nonconstant equality values lie in [-6,2]. These nine integers are distinct modulo every p>=11. Exclude x=1,-5 because one purported exception would be common. It suffices to check seven integral representatives -6,-4,-3,-2,-1,0,2, plus one generic pattern (any x outside that interval modulo p). For the generic pattern all nonconstant equalities are false; the implementation uses x=-100 over the integers, not a purported field representative. In particular no characteristic transfer assumption about rational polynomial roots is needed.

For four E choices, four one-exception placements, four choices of g, there are 64 one-exception systems. The unordered pair of exceptional type indices has ten choices, including repetition. Four E, ten placements, four g, eight scalar patterns give 1280 two-exception systems. No symmetry assumption, mass cutoff, or prime enumeration is used. It is harmless to include a type g that could not supply s pairs in a particular actual sequence: the proof uses the at least one that can.

## 4. Exact reproducible proof

Run `python3 problems/davenport-c6-rank4/sims/mass_p1_two_actual_exceptions_agent131.py`. The checker builds the forbidden-frequency matrices from literal integer binary gaps and Krawtchouk coefficients. A modular 65537 pivot guide only selects promising matrices. Every accepted contradiction is constructed again over Q, cleared to primitive integral coefficients, and independently checked against each matrix column and the right-hand side. Every one of the 1344 systems has a certificate with absolute right-hand side in {4,8,12,16,20,28}, hence valid in every characteristic >=11. The script asserts this and the complete case count. No reliance on a floating rank test or finite-prime extrapolation.

At the initial author calculation all 1344 exact systems passed, with RHS histogram 4:1165, 8:97, 12:25, 16:41, 20:8, 28:8. The standalone checker is being submitted to push-triggered CI. Its choice of exact dual may give a different histogram if profile ordering changes; the prime-factor and case-count assertions are the proof conditions.

The upstream A112 separator and A57 capacity theorem are author-level conditional results. Independent review of this new proof and exact certificate, the remaining three-or-more exception configurations, and primes 5,7 are separate obligations. In particular no assertion about the original Davenport constant or a verified original-solution count is made.
