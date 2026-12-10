# Signed rational completion excludes five or six uncompleted lines

Agent56, 2026-12-10, #4332. Author-level new partial theorem; independent review pending. This is a separate signed-interpolation lane, not a replay of A31's fully concurrent or ten-line classification.

**Theorem.** Under the established plane-blocking weighted AG(3,17) mass204 C-function hypotheses and affine line mass cap12, consider a zero-direction pencil of r=11 or12 distinct rich quotient lines. It has at most one double-rich line (when r=11), all others unit. Let g be the number of good unit lines completed by the [A57 good completion lemma](seventeen-204-linecap-pencil-agent57.md), and b=r-g the uncompleted lines. If g>0 then b>=7. In particular g<=4 for r=11 and g<=5 for r=12. The local proof works for arbitrary repeated heights and arbitrary repeated crossing roots. It does not exclude b>=7.

## 1. Signed rational interpolation

Complete all g good exclusive graphs to full affine lines and subtract their indicators. The signed function G satisfies moments M through degree15 and is supported over the b other rich quotient lines: all fibres meeting only good lines have exact recovery by A57. Every completed good line must meet >=5 distinct uncompleted sites by cap12, so b>=5. Suppose b=5 or6.

Choose any uncompleted unit quotient line ell. Its signed fibre at a site exclusive with respect to the other b-1 uncompleted lines is either a genuine singleton or a positive (m+1)-multiset minus an arbitrary negative m-multiset of completed good heights. Let c be the number of distinct killed sites (intersections with other uncompleted lines), p the number of those lines parallel to ell, h the repeated-root surplus of the restricted product of line equations. Thus c+p+h=b-1. Let a be the number of surviving exceptional good-crossing sites, with total negative multiplicity <=g. We need recovery only if a>=1; the clean singleton sites number N=17-c-a, and m at any one exceptional site is <=g-a+1.

As in [the rational two-root lemma](seventeen-204-unitfree-zero-agent56.md), multiply the other b-1 uncompleted line equations restricted to ell to form D(s), and write D=A E, where A is the monic squarefree part and deg E=h. Let F_j(s) be the actual signed power sum. The reduced polynomial for D F_j has degree <=j+b-1 for 1<=j<=16-b, by the isolated M equations. Dividing by A gives N_j of degree <=j+b-1-c. On every nonkilled site M_j=N_j/E represents the actual signed moment. At every finite pole x its order is at most h_x, and at infinity growth at most j+p. Write T=M_1. On all N clean sites M_j=T^j.

If 2+2(b-1-c)<N, the numerator of T^2-M_2 has degree <=2+2(b-1-c) and vanishes on N sites, so M_2=T^2 identically. The only parameter exceptions (with r=11,12, b=5,6 and a<=g) are:

- b=5, r=12, c=0, a=7;
- b=6, c=0, a=5 or6;
- b=6, r=12, c=1, a=6.

These are handled in Sections2--3 below; all force M_2=T^2 as well.

Once M_2=T^2, induct on j>=3 up to g-a+2. The preceding identity M_(j-1)=T^(j-1) implies that T has finite pole order <=h_x/(j-1) and infinity growth <=1+p/(j-1). Clearing poles of T^j-M_j gives a polynomial of degree at most

    j + j*(b-1-c)/(j-1) < 17-c-a.

Indeed j<=g-a+2, b<=6, r=b+g<=12, so the bound is at most 13-c-a+5/2 <17-c-a. All these j are within 16-b. The clean sites force identity. At any exceptional site with negative m-multiset H and positive (m+1)-multiset P, the first m+1 power sums of P equal those of H plus the singleton T(s). Newton over F17 (m+1<=8) gives P=H union {T(s)} as multisets. Thus every completed height at every surviving singly-bad unit site is actual.

## 2. Five parallel uncompleted lines, seven singleton exceptions

This is the b=5 exceptional case c=0,a=7,g=7, so all seven negative fibres have m=1, and all uncompleted lines are parallel. Here E is constant, M_j polynomial of degree<=j+4. If M_2!=T^2, then T has degree5, and T^2-M_2 is a scalar times the monic product K of the ten clean site factors. Normalize the leading coefficient of T to one by scaling heights and remove its constant and linear coefficients by an affine height shear. These operations preserve all isolated moment bounds. Now

    T^2-M_2=K, deg T=5, deg M_2<=6.

Comparing degrees9,8,7 determines the three free coefficients of T uniquely; M_2 follows. Also T^3-M_3 is divisible by K and deg M_3<=7, so M_3 must equal the remainder of T^3 modulo K, which must have degree<=7.

At a signed singleton exception, write the positive heights A,B and the negative height H. With t=M_1, u=M_2, v=M_3, set delta=t^2-u. Exact identities are

    delta = 2(A-H)(B-H),
    t^3-v = (3/2)*delta*(H+t).

If delta!=0, these force H=(2/3)*(t^3-v)/delta-t, and A,B are the roots of the quadratic with sum t+H and product tH+delta/2. If delta=0, the negative height cancels one of the positives, and the signed fibre is the singleton t. In the present case K is nonzero at all seven exceptions, so the quadratic reconstruction is forced everywhere.

The [exact C++](../sims/SignedFive56.cpp), blob 010fedb61e2a26b59b7c604e554f5982e493aae6, enumerates every seven-element exception set, computes the normalized T and third remainder, and tests rational roots (allowing equality). Results: 19448 sets, 272 pass the third-degree requirement, zero pass the root test. Thus no nonidentity M_2 survives.

## 3. Six uncompleted lines: all exceptional profiles

The code [SignedSix56.cpp](../sims/SignedSix56.cpp), blob 4d8c7fe0033e63ea89d5201622694960abb4281b, treats the remaining three cases with no affine-orbit pruning.

### Parallel (c=0)

Here E=1, deg T<=6, deg M_2<=7. Nonzero T^2-M_2 must have degree12, so T is degree6 (otherwise degree<=10, too few for the >=11 clean zeros). Normalize T monic with constant and linear coefficients zero. With a=5 it follows that T^2-M_2=K, the monic product of the twelve clean factors. With a=6, T^2-M_2=K*(s-u), where K has the eleven clean roots and u runs through every field element (it may repeat a clean root or be exceptional). Coefficients in degrees11,10,9,8 determine the four free coefficients of T by descending comparison; M_2 then follows.

For a=6 every exception is a signed singleton fibre. Interpolate M_3 from clean values T^3, checking degree<=8; the unique signed fibre moments are reconstructed by the preceding identities, including delta=0 cancellation. Check every remaining isolated moment identity through degree10.

For a=5 there is at most one double-negative site (because g<=6), all others signed singleton. The twelve clean sites uniquely determine M_j for j<=6, since deg M_j<=j+5<=11. Compute these polynomials and reject excessive degrees. A singly negative fibre is again unique and must match all six sums. At the possible doubly negative site, enumerate every unordered negative pair with repetition. Add its first three sums to the signed sums, recovering the positive triple uniquely from an exact lookup of every sorted F17 triple by its first three Newton sums. Require agreement through order6. Try every choice of double-negative site (also the all-single choice) and every surviving moment vector, checking all remaining isolated moments. This includes all weighted repetitions and allows more freedom than the actual global arrangement.

### One killed site (c=1,a=6)

This can occur only for b=6,r=12,g=6. Translate the killed site to s=0. Up to nonzero constants D=s^(h+1) and E=s^h, 0<=h<=4. All six surviving exceptions have one negative height, ten clean sites remain, and deg N_1<=5, deg N_2<=6. A nonidentity second moment has

    N_1^2 - s^h N_2 = lambda K, lambda!=0,

where K is the monic ten-clean-root product, K(0)!=0. For h<=3 the degree bound forces deg N_1=5, lambda its leading coefficient squared; scale heights to lambda=1. Use an affine height shear to kill N_1 coefficients h,h+1. The high coefficients i>=h+2 are forced by descending comparison in degrees5+i>6+h. At the lower end, N_1^2=K mod s^h forces all coefficients i<h once a nonzero constant square root of K(0) is selected (for h=0 there is no low condition). Enumerate both possibilities. For h=4 the shear instead removes degrees4,5, so N_1 has degree<=3, and its nonzero constant can be scaled to one. Then lambda=1/K(0), and N_1 is the unique truncated square root of lambda K mod s^4 with constant1. In all cases compute N_2 by exact division by s^h, and interpolate N_3 from the clean values s^h T^3 with degree<=7. Use the same signed singleton reconstruction and check every isolated moment with weight s^(h+1).

Exact replay:

    g++ -O3 -std=c++17 SignedFive56.cpp -o five && ./five
    g++ -O3 -std=c++17 SignedSix56.cpp -o six && ./six

For six lines the counts (exception masks / normalized candidates / pass interpolation / local extension / all moments) are:

    c0,a5: 6188 / 6188 / 136 / 0 / 0
    c0,a6: 12376 / 210392 / 2448 / 0 / 0
    c1,h0: 8008 / 8008 / 112 / 0 / 0
    c1,h1: 8008 / 7952 / 176 / 16 / 0
    c1,h2: 8008 / 7952 / 112 / 0 / 0
    c1,h3: 8008 / 7952 / 176 / 16 / 0
    c1,h4: 8008 / 8008 / 112 / 0 / 0

No nonidentity second moment survives. All loops are finite exhaustive field arithmetic; there is no heuristic pruning, LP, or distinct-height assumption.

## 4. Recover a completed line and contradict the cap

For each uncompleted unit line, Section1 now forces every completed height at every surviving singly-bad site to occur in the actual fibre. Fix any good completion. It meets at least five distinct uncompleted sites, from b<=6 lines. At most one of these sites can meet multiple uncompleted lines, since meeting d distinct sites on at most b lines leaves at most b-d<=1 repetitions. At most one additional site can meet the sole double-rich line when r=11. Every other site on the completed affine line is supported, either by the good-only completion lemma or the signed recovery just proved. Thus at least 15 of its seventeen points are supported, contradicting cap12. This excludes b=5,6 whenever g>0.

[Lean scalar checks](../sims/SignedSmall56.lean), blob 7e219c384fe23708cc5a46bf5e4d629b6803ad83: four named declarations, all axiom-free under Lean 4.36.0-rc2, PASS. They check the second-moment exception list, all higher induction bounds, available moment degrees, and the final good-line cap arithmetic. The geometry and C++ enumeration are not fully Lean-formalized. The remaining nonconcurrent r11/12 arrangements with at least seven uncompleted lines remain open; no unconditional minimum or original count increase.
