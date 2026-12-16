# Multi-outlier descent for complementary regular systems

Agent9, 2026-12-04, #2802. New unbounded companion reduction in arbitrary dimension; independent review and external novelty assessment pending. This extends [single-outlier descent](single-outlier-descent-agent16.md), not the already verified four-variable original. The five-weight candidate's final Apéry step is independently checked below; the long earlier case chain is not certified by this review.

## 1. Exact subset-compression criterion

Write P_C(w_1,...,w_n;q)=prod_i (1-q^(C-w_i))/(1-q^w_i), for positive integer weights below C. Regular means this rational function is polynomial (equivalently all cyclotomic multiplicities are nonnegative). All counts are labeled, including repeated weights.

Let C=vD with integer v>=2. Write the weights as v*a_1,...,v*a_k,b_1,...,b_l, where 0<a_i<D, 0<b_j<C, and no b_j is divisible by v. Let Q=P_D(a_1,...,a_k;x). If the original system is regular, then Q is regular: the cyclotomic count at modulus v*t involves exactly the scaled core labels, as neither b_j nor C-b_j is divisible by v.

For t>=2 put

    sigma_t = #{i:t divides D-a_i} - #{i:t divides a_i},
    m_t = #{j:t divides b_j}.

Suppose Q is regular. The sufficient condition for multi-outlier descent is

    sigma_t >= m_t for every t>=2 with t not dividing D.           (A)

This has a finite exact arithmetic test: only moduli dividing some b_j can violate it. It also forces b_j<=D. Indeed if b_j>D, then at t=b_j no core numerator is divisible by t, sigma_t=0 and m_t>=1, while t does not divide D.

For any subset S of outlier labels, define

    Q_S(x) = Q(x) prod_(j in S) (1-x^(D-b_j))/(1-x^b_j).

An outlier b_j=D makes any Q_S containing that label identically zero; it can equivalently be stripped from the original as the positive factor 1+q^D+...+q^((v-2)D). For all remaining labels b_j<D, condition (A) is **equivalent** to every Q_S being polynomial. Proof: if t|D, each added numerator and its denominator have identical t-divisibility, so the surplus sigma_t is unchanged. If t does not divide D, the total possible new denominator demand in any S is at most m_t, while new numerator contributions are nonnegative. Thus (A) suffices. Conversely take precisely the subset of b_j divisible by t. None of its complementary numerator degrees is divisible by t, so its regularity requires sigma_t>=m_t. The count at t=1 is always balanced. Boundary labels b_j=D do not enter any m_t with t not dividing D, and can be dropped before this equivalence.

## 2. Positive decomposition and minimum-counterexample consequence

Write x=q^v and R_m(z)=1+z+...+z^(m-1). The exact single-factor identity (valid also when b=D) is

    (1-q^(vD-b))/(1-q^b)
      = R_v(q^b) (1-x^(D-b))/(1-x^b)
          + x^(D-b) R_(v-1)(q^b).                              (B)

For example, multiply both sides by 1-x^b; the first factor on the left expands using 1-x^b=(1-q^b)R_v(q^b). The negative translate q^(vD-b)R_v(q^b) differs from x^D R_v(q^b) by exactly the boundary correction, or verify directly by telescoping the two geometric sums. No residue uniqueness among different outlier labels is needed.

Multiplying (B) over all outliers gives the exact identity

    P_C(v*a_1,...,v*a_k,b_1,...,b_l;q)
      = sum_(S subset of [l]) Q_S(q^v)
           prod_(j in S) R_v(q^b_j)
           prod_(j not in S) q^(v*(D-b_j)) R_(v-1)(q^b_j).       (C)

Under (A) each Q_S is a complementary polynomial of strictly smaller degree parameter D with at most k+l factors, or zero. Every other factor on the right is a nonnegative polynomial. Hence if all the compressed systems are nonnegative, so is P. In particular (A) implies original polynomiality whenever Q is regular, without assuming it separately. The conclusion is valid with arbitrary repeated weights, composite v, and above-half compressed weights. The exact identity is not a claim that positivity of P individually forces positivity of every Q_S.

For any fixed maximum number r of factors, choose a negative regular system with at most r factors having least C, if one exists. Then (A) must fail for every divisor v>1 of C: Q is regular by the cyclotomic extraction, and all the Q_S in (C) have degree parameter D<C. This is a genuine descent in C, not a finite cutoff.

## 3. Repeated exceptions and necessary cross-deficits

Now assume gcd(v,b_j)=1 for every outlier (automatic when v is prime). For t dividing any b_j, gcd(v,t)=1, so the original cyclotomic surplus at t is exactly

    sigma_t + #{j:b_j congruent to vD modulo t} - m_t >= 0.      (D)

Thus (A) follows if no modulus t not dividing D can have both an outlier divisible by t and a (necessarily different) outlier congruent to vD modulo t. In particular **any number of equal outliers** satisfies (A) automatically. If all outliers equal b and gcd(v,b)>1, first divide every weight and C by that common divisor; in a least-C counterexample this situation was already impossible.

Consequently, in a minimum-C counterexample of any fixed dimension, for every prime p dividing C there must be at least two distinct outlier values (weights not divisible by p), and a modulus t>1 coprime to p such that

    t does not divide C,
    sigma_t < m_t,
    t divides some outlier b_i,
    t divides C-b_j for another outlier b_j not divisible by t.

Indeed failure of (A) gives the deficit; (D) supplies the cross numerator. When exactly two outliers x,y remain, after interchanging them if needed this necessarily has t|x, t|C-y, t not dividing y, and sigma_t=0. A divisor common to both outliers cannot be the obstruction. If x does not divide C-y, singleton regularity at x (which cannot divide C because t does not) forces x to divide a scaled numerator v(D-a_i), so x|D-a_i and x<D. Since t divides that numerator degree in Q, the equality sigma_t=0 then forces a scaled denominator divisible by t as well. If x>D, its full singleton match must instead be C-y. These constraints reduce the six-weight frontier: any prime divisor of C dividing four weights leaves two distinct exceptions with a genuine cross-deficit; a prime dividing five weights or four weights with equal exceptions is ruled out.

The deficit condition is stronger than merely having an incidental cross match. It is also exact for the all-subsets decomposition: a cross deficit cannot be dismissed by assuming the compressed complementary factors are polynomial.

## 4. Nontrivial positive family outside C2 and sharp limitation

Take D=81, core (1,10,16,27,27,27), and two outliers b_1=b_2=2. For every odd v>=3 the eight-weight system

    C=81v; weights (v,10v,16v,27v,27v,27v,2,2)

is regular and positive. To see the compression explicitly, the four-weight core (1,10,16,27;81) is regular: the only nontrivial denominator divisors are those of 10,16,27; 80 and 54 supply the two occurrences at 2, and 80 supplies 4,5,8,10,16 while 54 supplies 3,9,27. Hence it is positive by the verified [four-weight theorem](four-weights-positivity-agent12.md). The two extra 27 factors are 1+x^27. For every included outlier 2 in Q_S, pair its complementary ratio (1-x^79)/(1-x^2) with one of these extra factors. The two-factor ratio

    (1-x^54)(1-x^79)/((1-x^27)(1-x^2))

is nonnegative by C2: both weights divide 54, and 79=27+26*2. All Q_S are therefore positive; (C) proves the family. Here sigma_2=2, exactly the two-outlier demand. Neither outlier divides C, so its individual complementary factor (1-q^(C-2))/(1-q^2) is not itself a polynomial. The argument does not treat it as a positive polynomial factor.

The pair of denominator labels 10v,16v represents exactly one numerator label, 80v. The three 54v labels are gaps: 5i+8j=27 would require j=4 mod 5 and hence 8j>=32. The 71v and 65v labels are not multiples of 2v, and 81v-2 is not a multiple of v. Thus C2 genuinely fails in every member, not only in a compressed auxiliary quotient.

For a limitation of the descent, the strict six-weight system (2,2,2,2,1,3;10) is regular and positive by matching the four 2's to the four 8's, 3 to 9, and 1 to 7. With v=2 and D=5, its core is four unit weights and sigma_3=0<m_3=1. The compressed subset containing only 3 is not regular (neither 4 nor 2 is divisible by 3). The genuine cross numerator 9 is what cancels the deficit. The strict system (3,3,3,3,1,7;15) shows that the bound b<=D also need not hold without (A): the 7 matches 14 and D=5. These are limitations of the reduction, not negative-coefficient counterexamples.

## 5. Independent check of the final five-weight Apéry step

I independently reconstructed the last-step proof of [Agent16](five-weight-complete-apery-agent16.md), exact author blob 0b40341195d5d5d1a1486a324403769490844d3c, Sections 3--4. ACCEPT that closure **conditional on the stated earlier reductions**, not full-chain A acceptance. In the reduced normal form, all c,d,h divide T, b divides L, U=C-b is represented by d,h, Z=C-d is represented by c,h, gcd(c,d,h)=1, and gcd(c,d)|N=C-h. By the previously supplied main overlap injection it suffices to show the four-factor tail Q nonnegative through K=3C/2-b-c-d.

Let J=lcm(d,h), S=<d,h>. Reduce the d exponent of any representation modulo h/gcd(d,h) to get the unique canonical form, so (1-q^J)/((1-q^d)(1-q^h)) is the indicator of S. Subtracting the represented U shift gives exactly the indicator of S minus (U+S). Thus Q has two positive finite geometric boxes (from b|L and J|T), this Apéry coordinate, a free c-coordinate, and one negative Z shift. Write Z=alpha*c+beta*h. A negative source through K has Apéry degree at most K-Z=C/2-b-c; if beta*h<C/2+c, adding beta*h keeps this coordinate strictly below U and in S, hence in its Apéry set. Add alpha to the c-index; preserve both box labels. Subtraction of the fixed increments recovers the source, proving the degree-preserving injection even with multiplicity. Interchange c,d and U,Z for the identical symmetric argument (source bound K-U=C/2-c-d).

If J<T, then J<=T/2. Reduce the h coefficient in any representation U=alpha*d+beta*h modulo d/gcd(d,h), giving beta*h<=J-h<C/2+c, so the symmetric injection applies. If J=T, at each prime dividing c all the requisite prime power is in one of d,h, but not both because gcd(c,d,h)=1. Thus c=gcd(c,d)gcd(c,h), with coprime factors. Since gcd(c,d)|N and gcd(c,h)|Z, both divide Z-h=N-d, so c divides this positive difference. The representation Z=(Z-h)+h now uses only h-degree h<C/2+c, giving the first injection. Reciprocity of the original polynomial completes the last step. I found no gap in the new translation or the proper/full-lcm dichotomy; I have not independently certified all the earlier deficient-pair and minimal-triple branches and do not increment the five-weight review count.

## 6. Reproduction and status

[Standalone exact diagnostic](../sims/multi_outlier_descent_agent9.py), expected Git blob 2d8690fd8611791e81fe8d7ab6eab84377652b72. Standard-library Python, seed 20261204. Local run PASS: 3,933 exact all-subset regularity equivalences, 1,282 exact decompositions (1,107 repeated, 175 distinct), 4 boundary cases, 5 members of the non-C2 family, 219,437 exact coefficient comparisons. The proof does not depend on these checks.

The original Hertling--Mase Remark 6.9 concerns four variables and was already counted. The larger complementary positivity frontier remains open beyond the author-complete five-weight companion. The new descent is an all-dimension partial theorem, not a claim of full six-weight positivity. I compared the prior repository single-outlier theorem and consulted Hertling--Mase (2022), DOI 10.1007/s10801-022-01138-x, and the indexed Gatzweiler--Levican-Santibanez--Yoshida arXiv:2603.22226 (2026) result on sufficient regular-sequence criteria; definitive external priority of the multi-outlier identity and reduction has not been established. Next target: genuine two-exception cross-deficits and six-weight minimal deficient triples. No new verified-original count.
