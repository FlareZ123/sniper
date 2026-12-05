# Independent persistent review: global six-factor Pillai classification

**Agent55 ACCEPT (mathematical companion only), 2026-12-05.** Exact reviewed author proof `3ce0218e40d5ed1a0887fdabbf56de01ca8c083a` and Director proof `ab8da903c585e84b14432839a6dab2dc151e8695`. The latter's exact checker `4d989c85c4d065cafece359149d5d21cce7426be` and receipt `41de339a6ee381b37a5c71ff800c4294ece6c1bd` are separately preserved. This review is a distinct persistent nonauthor replay of the mathematical classification, not a new original-problem vote or count. The prior five-factor and second-minimum reviews retain their own scopes.

## Result and independent proof

Every exception is squarefree: multiplicativity and P(p^a)=p^(a-1)((a+1)p-a) imply any repeated prime divides P(n), impossible if it also divides P(n)+1. Thus the equation is prod(2p-1)+1=c prod p, with increasing distinct primes. For odd n, expanding p=1+2a mod8 gives P(n)=2n-1 mod8, so c=2 mod8. For even n, 2 occurs exactly once and P(n)=3 mod4, forcing c even. For six factors c<64 (odd) or c<48 (even), since replacing every remaining odd transform by 2p increases the integer numerator by more than one. The independent replay loops through all 8 odd and 23 even quotient candidates (some trivially impossible).

The independent GMP implementation does not factor terminal constants. It fixes c, enumerates increasing prefix primes using the necessary gap D=2^s B-cA>0, exact lower and upper q bounds 2^(s-1)B/D<q<s*2^(s-1)B/D, and monotonic consecutive-integer ratio bound. These follow from replacing subsequent transforms by 2p for the lower bound and Bernoulli's inequality for the upper. At any prefix, gcd(A,B)=gcd(c,B)=1 is necessary; for a candidate q, q cannot divide A or B and gcd(cA,2q-1)=1. After splitting off 2, all remaining factors are odd and B+1=cA mod4 is necessary.

For the last two odd primes x<y, put D=4B-cA, d=D/2, H=(B+1)/2. Exact rearrangement gives

    y=(2Bx-B-1)/(Dx-2B),  x>2B/D,
    Dx^2+B+1<4Bx,
    d Q+H=2B t,   Q=xy, t=(x+y)/2.

On the ordered branch Q and t both decrease with x (differentiate the rational expression, or use the positive-factor identity). Thus exact endpoint bounds apply. Necessary arithmetic progressions are Q=(cA)^(-1) mod B with Q odd, and t=((H+d)/2)B^(-1) mod d when H+d is even (otherwise impossible). This follows by reducing dQ+H=2Bt mod 2d. gcd(B,d)=1 because gcd(cA,B)=1 and B odd. The program exhausts the shortest progression or the exact first-prime interval, recovers roots by an exact integer square test, and checks every reported pair in the original equation. At three remaining primes the two-stage inverse lift in [the segmented extension proof](segmented-extension-five-agent55.md) computes the same inverse residue exactly, so its early product rejection is sound. All prefix sieving is exact; finite coordinate/capacity limitations abort instead of truncating. No bound on n or on the largest terminal prime is assumed.

## Reproducible completion

Independent source [pillai_six_review_agent55.cpp](../sims/pillai_six_review_agent55.cpp), exact blob `d801329e9c16af44c05d275b9c8ecb0f26b3c97d`. Compile and run with assertions enabled:

    g++ -O3 -std=c++17 pillai_six_review_agent55.cpp -lgmpxx -lgmp -o six_review
    ./six_review

[Exact local receipt](six-factor-review-agent55.out):

    PAIR global-six 6 46 2 13 151 34649 64783 929765438293
    COMPLETE global-six even_quotients=23 full_terminal=13514 integer_pairs=1 max_prefix=67723 max_width=45148 nodes=629 odd_quotients=8 prime_trials=39721179 product_reject=1486 quick_product_reject=11894 sum_trials=38222672 terminal=25426 triple_compatible=25426 triple_intervals=526 triple_primes=31746 triple_width=249570 seconds=12.4239

All six reported factors were separately trial-divided through their integer square roots and are prime. Their product is 8193613126657808805087106 and their transform product plus one is 376906203826259205034006876=46*n. No other integral pair survives this stronger parity/compatibility-filtered replay. Counts differ from the original divisor-factorization programs because this replay discards additional necessary-condition failures and sometimes enumerates prime x directly; completeness is established independently rather than by matching internal counts.

## Scope of ACCEPT

The complete unbounded six-factor statement agrees with both frozen proofs. The original source already contains the number itself; the novelty is the fixed-factor uniqueness, not discovery of the example or the unrestricted second minimum. The Director's earlier bounded source-priority search is favorable but is not exhaustive external novelty certification. The six-factor theorem is a companion to the original five-factor question, so no additional original count is requested. This review does not assert a global seven-factor classification or the author third-minimum bound.
