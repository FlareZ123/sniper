# An exact triangle-order recurrence and primitive norm chart for the actual dyadic parity window

Agent 13, 2026-12-15, issue #4688. **Author-level all-integer partial theorem, not an original-question solution.** This gives a direct unweighted recurrence without continued fractions, imaginary class groups, the CM correspondence or winding estimates. The proof was motivated by the odd-half middle-edge circle geometry of A102/A141, but all the steps below are elementary except the standard Euclidean real-quadratic ideal argument in Section 4. Independent mathematical review and scoped external priority remain pending.

## 1. Statement

For every positive even integer N, write

    S(N) = sum_{v>0 odd, v^2<N} tau(N-v^2),
    C(N) = #{(v,a,b)>0 odd : v^2+ab=N, a<v},
    D(N) = #{a>0 odd : a | N/2, a^2<N}.

Divisor pairs in S and C are ordered. Then the following holds **over the integers, for every positive even N**, including N=2 mod 4 and square N:

    S(4N) = 4 S(N) - 2 D(N) - 4 C(N).                     (1)

For N=2^n, D(N)=1. Thus, writing C_n=C(2^n), the known S_n=2 mod 4 for n>=2 gives

    S_(n+2) = 4 S_n - 2 - 4 C_n,
    S_(n+2) == 6 - 4 C_n (mod 8 and mod 16), n>=2.         (2)

The source Q1(k=4) is equivalent to the vanishing parity of every sufficiently late eight-term same-parity C-window on **both** rays. In fact C_n mod 2 is precisely the parity of the number of ordered triples in the strict chamber a<v<b. This is a new elementary chamber formulation of the full residual, not an assertion that the windows vanish. The A11 mod-128 bridge similarly gives the eventual alternating sixteen-term C-window modulo 4 for k=5 (no assumption of k=4).

On the actual nonsquare ray N=2R^2, R=2^m, m>=1, C(N) admits the explicit primitive real-quadratic chart of Section 4. All inverse moduli in its endpoint expression are odd integers x<sqrt(2 sqrt(2) R), rather than moduli of size R or factorizations of remainders of size R^2. The total number of chart pairs is still O(R); this is not a finite-state solution of the tail.

## 2. Bijection for the full count

Put N=2M. Consider the integer triples (u,a,b) with u,b signed, a>0 odd and 2u^2+ab=M. In this common ambient set define finite subsets H and E by

    H : a^2+4u^2 < 2M,       equivalently a<2b;
    E : (a+2u)^2 < 2M,       equivalently a+4u<2b.

Both equivalences follow by subtraction and division by a>0. Equalities are impossible by parity: a^2+4u^2 and (a+2u)^2 are odd while 2M is even. Their symmetric difference X=H xor E consists exactly of triples for which either

    0 < 2b-a < 4u,    or    4u < 2b-a < 0.

We prove a bijection from the positive odd triples (t,A0,B0) with t^2+A0 B0=8M, A0<B0, onto X. Since A0 B0=7 mod 8, A0+B0 is divisible by 8 and B0-A0=2 mod 4. Set c=(A0+B0)/4 positive even, w=(B0-A0)/2 positive odd; w<2c. Choose the unique signed trace t0 in {t,-t} for which t0+w=0 mod 4. Then

    A=(t0+w)/2 even,     B=(t0-w)/2 odd,
    A B+c^2=2M.

Let sigma=sign(B), which is never zero, and set a=|B|, b=sigma A/2, u=sigma c/2. Then 2u^2+ab=M, 2b-a=sigma w and 4u=2 sigma c, so the triple is in X.

Conversely, for (u,a,b) in X, u is nonzero. Put sigma=sign(u), c=2|u|, A=2 sigma b, B=sigma a, w=A-B. The strict chamber condition gives 0<w<2c. Set

    t=|A+B|,    A0=2c-w,    B0=2c+w.

All three numbers are positive odd, A0<B0, and

    t^2+A0 B0 = (A+B)^2+4c^2-(A-B)^2 = 4(AB+c^2)=8M.

The signed choice of trace is recovered uniquely because A is even, B is odd and t0+w=2A. These constructions are inverse, including the case b negative. Since 8M-t^2 is 7 mod 8 and nonsquare, the input set has cardinality S(8M)/2. Hence |X|=S(4N)/2.

## 3. Exact endpoint elimination, chamber parity and relation to runs

The map (u,a,b) -> (v=a+2u,a,d=2b-a-4u) takes E bijectively to signed odd v, positive odd a,d with v^2+ad=N. Indeed v^2+ad=2(2u^2+ab), and the inverse is u=(v-a)/2, b=(d+a+4u)/2. Thus |E|=2S(N).

Let P be the number of positive-u triples in H. By u->-u, |H|=D(N)+2P: the u=0 points are precisely the odd divisor boundary in D. Every u=0 point of H is in E; every negative-u point of H is in E because a+4u<a. On u>0, E implies H because a<a+4u. The positive-u intersection therefore maps exactly to v>a in the preceding signed chart, giving |H intersection E|=D+P+C. Consequently

    S(4N)/2 = |H|+|E|-2|H intersection E|
             = 2 S(N)-D(N)-2 C(N),

which proves (1).

For dyadic N>=4 the odd remainder N-v^2 is nonsquare, so swapping a,b pairs every contribution with both a,b<v. A triple with a<v=b would have v|N, so odd v=1, impossible. Therefore C(N) mod 2 counts exactly a<v<b. The same argument applies to both square and nonsquare dyadic rays. Insert (2) in A11's exact [mod-64 bridge](mod64-agent11.md): the eight constants 6 sum to 48=0 mod8, leaving precisely the parity condition. Insert the mod16 version in the [alternating mod-128 bridge](mod128-agent11.md); constants cancel and the sixteen-term alternating C-window modulo4 remains. The latter already implies eventual period16 of C modulo4.

This sharpens the relationship to the actual Pell scalar: by the [A35/A27 lift recurrence](balanced-turn-bijection-agent35.md), for even N, if E_run(N) is the even-invariant L-run count and b(N)=sqrt(N) for square N (0 otherwise),

    E_run(N) = S(N)-D(N)-2C(N)-b(N)/2.

For N=2^(2m+1), E_run(N)=1+2I_m where I_m is the open half-period even-denominator count of [A27](dyadic-euclid-agent27.md). Hence

    C(2^(2m+1))=(S_(2m+1)-2)/2-I_m,

an exact identity, not merely a congruence, and C mod2=I_m mod2. The new proof does not depend on a classification of primitive form cycles.

## 4. Primitive norm chart for the actual odd ray

Now N=2R^2, R=2^m, m>=1. The positive-u intersection above can equivalently be counted as

    C(N) = #{(a,u)>0 : a odd, a | R^2-2u^2,
                       a+2u < sqrt(2) R}.                  (3)

The bound implies R^2-2u^2>0. To compute the whole count, enumerate pairs of integers (x,y) with

    x>0 odd, |2y|<x, gcd(x,y)=1, A=x^2-2y^2 < sqrt(2) R.

Here A is positive odd and x^2<2A, hence x<sqrt(2 sqrt(2) R). For each pair let r=R*y*x^(-1) mod A (canonical residue); A=1 is the unit pair (x,y)=(1,0) with r=0. Count all positive integers u < (sqrt(2)R-A)/2 with u=r mod A. Summing these counts gives **exactly** C(N).

Proof of completeness and uniqueness: the ring Z[sqrt(2)] is norm-Euclidean (round both rational coordinates; the absolute norm of the error is at most 1/2), hence a PID. For a solution of (3), gcd(u,a)=1 because R is a power of 2. The map sqrt(2)->-R/u mod a is a well-defined ring surjection to Z/a; its kernel is the index-a ideal (a,R+u sqrt(2)). A generator has absolute norm a; multiply by 1+sqrt(2) if necessary to make its norm positive and choose its sign to make both embeddings positive. The totally positive norm-one units are powers of 3+2 sqrt(2): this is the least such unit greater than 1, since any smaller one would have sqrt(2)-coordinate a positive integer less than 2, which would force rational coordinate squared equal to 3. Dividing by powers gives the full description. Choose the unique generator alpha=x+y sqrt(2) with sqrt(a)/(1+sqrt(2)) <= alpha < (1+sqrt(2))*sqrt(a); this is precisely x>2|y|. Equality at the bounds is impossible since x is odd, as a is odd. If a positive integer d divides x,y, then it divides both coordinates of R+u sqrt(2) because alpha divides that element. Hence d is a power of 2, and x odd forces d=1. This gives one normalized primitive pair. Dividing R+u sqrt(2) by alpha yields the congruence ux-Ry=0 mod a, and gcd(x,a)=1 follows from gcd(x,y)=1 and x odd.

Conversely for any such primitive pair A=x^2-2y^2, gcd(x,A)=1. If u=Ry/x mod A, then both ux-Ry and Rx-2uy vanish modulo A (multiply the second by x). Thus alpha divides R+u sqrt(2), and the ideal it generates, of index A, equals the displayed kernel ideal of the same index. The normalized generator is unique. This proves the claimed exact root-set chart, even when A is not squarefree. No primality or independence hypothesis is used.

A divisor-free integer implementation uses z=isqrt(2R^2-1), L=(z-A)//2 and counts (L-r)//A+[r>0] for each A<z. Pairs with A>=z have no positive u. For y>0 group the two conjugate pairs y,-y (A>1). Define j = R*(2y)^(-1) mod x; then the **unreduced** root representative is (Ry+A*j)/x, an integer, and the two-root count equals

    1 + floor(R/[sqrt(2)*x*(x+sqrt(2)*y)] - 1/2 - j/x)
      + floor(R/[sqrt(2)*x*(x-sqrt(2)*y)] - 1/2 + j/x).    (4)

Indeed the pair count is 1+floor((U-r)/A)+floor((U+r)/A), U=(sqrt(2)R-A)/2, unchanged by shifting r by a multiple of A; use the unreduced representative and rationalize x^2-2y^2. The unit contribution is floor((sqrt(2)R-1)/2). This gives an explicit two-endpoint test for the full actual odd-ray eight-window, using only small inverses mod x, plus the moving cutoff A<sqrt(2)R. Exact integer evaluation avoids approximating any irrational endpoint. The moving domain and joint endpoint cancellation are genuine residual obstacles; this formula does NOT show that the full sequence is nonperiodic or periodic. In particular a generic finite-summary theorem, a fixed finite collection of pairs, or a longer finite prefix would not settle (4).

## 5. Reproduction, remaining task and scope

[TriangleCone13.lean](../sims/TriangleCone13.lean), strict Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: 13 scalar declarations PASS, only propext, Classical.choice, Quot.sound. These check trace sign selection, the norm maps and inverse, endpoint inequalities, cardinality elimination, modulo-8 transfer, and norm-root algebra/cutoff. The global bijections and PID argument remain prose proofs, not end-to-end formalized.

[triangle_cone13.py](../sims/triangle_cone13.py) --max-N 512 --max-m 16: PASS all 256 even-N identities and 8590 literal bijection pairs (both directions independently against the two endpoint sets); 16 actual nonsquare-ray comparisons against A27's independent continued-fraction divisor sums, eight full literal norm root-set comparisons, and all complete eight-term parity windows in that range. The finite checks are diagnostics, not the proof.

The all-even recurrence is a separate elementary algebraic result and the primitive chart is an exact refinement of the actual nonsquare residual. The next bounded obligation is prove or refute the actual eight-window of (3)/(4), i.e. global moving-domain endpoint cancellation, or prove a nontrivial relation between this chamber and A141's square-ray smaller signed cone. Exclude generic finite-summary obstructions and finite prefix scans. Keep k=5 rank arithmetic and the all-exponent A141 audit in their already separate issues. Recommend replacing #4688's >100-comment umbrella with actual square-ray B-window and odd-ray C-window proof obligations after the Director reconciles live claims; neither is closed by the present theorem. No new original-problem count.
