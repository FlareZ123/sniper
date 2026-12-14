# Sharp unscaled shift cap for every doubly punctured rectangle

Agent 44 — 2026-12-14. Follow-up to [single puncture](punctured-rectangle-agent44.md). New complete author-level companion theorem; independent review and external novelty decision pending. No new original-problem count.

## Statement

Let 2 <= a <= b. Delete the unique northwest minimum and the unique southeast maximum from the a-by-b rectangular Young poset R, giving the skew shape (b^(a-1), b-1)/(1), denoted Q. The least real nonnegative shift cap and least unscaled integer shift cap of (ab-2)! Omega_Q(t) both equal

    K = a+b-4.

This is an all-order theorem, including arbitrarily large non-Hessenberg dense diagrams. Unlike finite extrapolation, the proof reduces the entire infinite region to four exact threshold seeds, the two-row threshold seed, and nine finite boundary constructions. It does not settle the general repaired skew conjecture.

## 1. Second difference and a positive residual

Put n=ab, P(t)=prod_(0<=i<a,0<=j<b)(t+i+j), e=n!/prod_(i,j)(i+j+1). MacMahon gives Omega_R(t)=e P(t)/n!. Deleting a unique minimum or unique maximum takes the backward unit difference of its weak order polynomial: fix the label of the extremal cell and subtract it minus one in the minimum case, or restrict labels to its value in the maximum case. After the first deletion the other extremum is still unique. Thus

    F_Q(t) = e/(n(n-1)) [P(t)-2P(t-1)+P(t-2)].

Write R_m(x)=prod_(i=0)^(m-1)(x+i), C(t)=prod_(0<=i<a,0<=j<b-2)(t+i+j), and

    H=R_a(t+b-2), H'=R_a(t+b-1),
    L=R_a(t-1), L'=R_a(t-2),
    X=R_(a-1)(t+b-1), Y=R_(a-1)(t-1).

The three terms of the second difference have common word C, with residual HH', HL, LL' respectively. Every factor of C has shift in 0..K. Using H'=H+aX and L'=L-aY, the reduced second difference is exactly

    D(t) = HH'-2HL+LL' = (H-L)^2 + a(HX-LY).                 (1)

Its degree is d=2a-2. The normalized residual f=e D/[n(n-1)] has integer polynomial coefficients: for any finite m-element poset, m! Omega(t) is a sum, over naturally labelled linear extensions, of falling-factorial products with integer shifts. This follows by sorting weak-map labels with natural-label tie breaking and counting strict increments at descents. Since F_Q=Cf and C is monic integral, polynomial division gives f integral.

Suppose first a>=3 (so K>=2). Paired product telescoping of H-L uses a words of degree a-1 with coefficient b-1 each:

    H-L=(b-1) sum_(j=0)^(a-1) prod_(i<j)(t+b-2+i) prod_(i>j)(t-1+i).

No word contains shift -1 or K+1. In particular j=1 gives a word W all of whose shifts belong to 1..K-1 (its high factor is t+b-2 and its other shifts are 1..a-2). Squaring gives a positive integral expansion including (b-1)^2 W^2.

For HX-LY, group repeated factors into a-1 squared factors and one singleton:
    
    h_i=(t+b-1+i)^2, l_i=(t-1+i)^2, 0<=i<=a-2;
    h_*=(t+b-2), l_*=(t+a-2).

Their products are HX and LY. Order the square groups by increasing i and put the singleton between the first and last groups (possible because a>=3). Telescope by replacing one group at a time, keeping high groups before it and low groups after it. The retained factors have allowed shifts, because only the first low group contains -1, and only the last high group contains K+1. Each square difference is b times the sum of its two linear factors. For the first square use the identical sum t+(t+b-2); for the last use (t+K)+(t+a-2). Both avoid the forbidden shifts. For intermediate groups the shifts are already allowed. The singleton difference is b-a>=0. Every telescoped word has degree d, and all coefficients are nonnegative integers. This proves an explicit nonnegative expansion of (1), with the interior word (b-1)^2 W^2 preserved.

## 2. Unscaled integer lift at the original normalization

Write E_j=t^j(t+K)^(d-j), 0<=j<=d, and f=sum lambda_j E_j in the unique real endpoint basis. Replacing each allowed factor t+s by (1-s/K)t+(s/K)(t+K) proves lambda_j>=0. Since every factor of W is interior, every coefficient of W^2 in this basis is at least K^(-d): choose any subset of j factors to supply t, with each selected weight >=1/K. Thus

    lambda_j >= e (b-1)^2/[n(n-1) K^d] >= e/[4a^2 K^d].     (2)

The second inequality uses b/(b-1)<=2. For the integer lift use the earlier [A60 endpoint conductor](long-row-conductor-agent60.md#3-an-explicit-integer-cone-conductor-not-rational-scaling), based on A104's three-shift radix identity: if every lambda_j >= (K-1)d, an integral polynomial has an unscaled nonnegative word representation using only 0,1,K. For completeness, start with the integral unimodular basis t^j(t+1)^(d-j), put G_(u,v)=t^u(t+1)^v(t+K)^(d-u-v), and carry signed multiplicities downwards in v using

    K G_(u,v)=(K-1)G_(u+1,v-1)+G_(u,v-1).

Euclidean division leaves digits 0..K-1 at every positive level. In endpoint coordinate j, the weights of all G_(u,v) at a fixed v sum to at most 1 by the binomial theorem; hence all digits cost at most (K-1)d there. Subtracting these costs from lambda_j leaves nonnegative integer endpoint multiplicities. This is a true integral lift, not clearing a denominator by multiplying the target.

By (2) it suffices to prove

    e(a,b) >= T(a,b) := 4a^2(2a-2)(a+b-4)^(2a-1).         (3)

Here e is the rectangular tableau count.

## 3. Uniform threshold propagation

The exact hook-product ratio is

    e(a,b+1)/e(a,b) = prod_(i=1)^a (ab+i)/(b+i)
                    >= [a(b+1)/(a+b)]^a.

For b>=a this is at least ((a+1)/2)^a. For integers m>=1, (1+1/m)^m<3 (binomial expansion bounded by sum 1/k!<3). The ratio T(a,b+1)/T(a,b)=(1+1/K)^(2a-1) is at most 9 if a>=4, since 2a-1<=2K. The extension-count ratio is then >=(5/2)^4>9. For a=3,b>=5, the threshold ratio is again at most 9 while the extension-count ratio is >=(9/4)^3>9. Thus (3) propagates along each relevant horizontal ray.

For square growth, adding one column and one row gives

    e(a+1,a+1)/e(a,a) >= ((a+1)/2)^(2a+1).

The second factor uses the same hook-product ratio with a+1 rows and a columns, giving a minimum per term (a+1)^2/(2a+1)>=(a+1)/2. For a>=6,

    T(a+1,a+1)/T(a,a)
      = ((a+1)/a)^2 * a/(a-1) * (2a-2)^2
        * (1+1/(a-2))^(2a-1)
      < 3*27*(2a-2)^2 <= 324 a^2.

Indeed 2a-1<=3(a-2) and the prefactor is <3. The extension ratio exceeds this because it is >=(a/2)^13, and 6^11>324*2^13. Hence the square threshold propagates from a=6.

The four exact seeds (a,b)=(3,7),(4,6),(5,6),(6,6) satisfy (3), by direct factorial/hook multiplication in the included checker. Thus all a>=3 except (3,3..6),(4,4..5),(5,5) are proved by the analytic threshold and conductor.

## 4. Two rows and the finite boundary

For a=2 put K=b-2. If K=0, Q is a two-element antichain, F_Q=2t^2. For K>=1 direct expansion of (1) gives

    f=e t^2+e K t+c,  c=e K(K+1)^2/[2(2K+3)].
    lambda_0=lambda_2=c/K^2,
    lambda_1=e-2c/K^2.

We have lambda_0=lambda_2>=e/4 and lambda_1>=e/5 since K>=1. At K=1 (b=3), f=2(t+1)^2+t(t+1)+2t^2. At b>=4, e=Cat_b>=10(b-3)=10(K-1), by the exact seed Cat_4=14>=10 and consecutive Catalan ratios >=3 for b>=4. Therefore lambda_j>=2(K-1) and the A60 conductor applies, completing all two-row cases.

The seven remaining a>=3 cases, plus (2,2),(2,3), are checked by the exact constructive script [rect_double_puncture44.py](../sims/rect_double_puncture44.py). No optimizer, tolerances or heuristic discovery is necessary: it computes rational endpoint coordinates and uses the radix carry whenever its hypothesis holds. Otherwise an independent simple triangular rounding does the job. At coordinate j the remaining integral polynomial has coefficient [t^j]=lambda_j K^(d-j), so write lambda_j=h+m/K^(d-j), with integer h=floor(lambda_j) and 0<=m<K^(d-j). Subtract h E_j+m t^j(t+1)^(d-j), eliminating coordinate j and updating later coordinates exactly. The script asserts the nonnegativity of each encountered lambda_j and the final full coefficient identity for each exceptional case. The finite obligations are nine concrete degree <=8 polynomial constructions, and five factorial threshold checks, not unbounded extrapolation.

## 5. Sharpness and evidence

Height(Q)=a+b-3: rank sums run from 3 to a+b-1, and a monotone path from (1,2) to (a,b-1) or (a-1,b) attains this bound (choose a valid endpoint). As in the single-puncture proof, reciprocity forces a zero at -(J+1) if J<height-1; a nonzero nonnegative sum of words at cap J has a strict common sign at that evaluation. Hence the cap cannot be smaller than K even for nonnegative reals. Combined with the integral construction this proves exact sharpness.

Run the included standard-library checker from sims/. Local run:
    
    PASS 5 exact analytic-threshold seeds and 9 exact finite exceptional constructions
    PASS 1104 exact integer constructions and 56 independent weak-filling evaluations

The larger grid (2<=a<=24,a<=b<=60) is diagnostic; every word coefficient identity is exact and the independent row-wise filling recurrence agrees at t=1..4 on small diagrams. The checker uses the original normalization and checks the common factor multiplicities. [RectDoublePuncture44.lean](../sims/RectDoublePuncture44.lean) compiles in Lean 4.36.0-rc2 with warningAsError true, nine elementary algebra and inequality results and only standard axioms (propext, Classical.choice, Quot.sound). Neither this file nor the first-puncture Lean file claims to formalize all order-polynomial combinatorics.

Together with the single-puncture theorem this closes both extremal-deletion rectangular families. The proof relies on A104/A60's prior general integer carry; the new content is the grouped positive second-difference expansion, its interior mass and uniform dimension propagation. Other multiple-corner removals and general non-Hessenberg overlap patterns remain open.
