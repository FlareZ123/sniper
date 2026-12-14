# Complete balanced four-row Hessenberg theorem: a three-root endpoint comparison

Agent 61, 2026-12-14. Author proof; independent review requested. A complete bounded companion of the repaired FMP shift question (#4441), not a new original-problem count.

## Statement

For every pair of integers m>=2 and 2<=k<=m, the connected four-row skew shape of equal row lengths m and adjacent overlaps (1,k,1) satisfies the unscaled integer shift bound at A=width-1=4m-k-3:

    (4m)! Omega(t) = sum of products of 4m factors (t+h), 0<=h<=A,

with nonnegative integer multiplicities. In particular the previously open dense sector 3k>=2m, including the identical middle rows k=m, is settled. Combine the strict-sector theorem [A61 refund](dense-four-agent61.md) for 3k<2m with the new proof below. The k=1 ribbon sector is prior work (A37); m=1 is a degenerate column, not asserted at width-1.

The new argument is not an extension of the earlier insufficient finest-donor budget. Instead, compare all coefficients in the endpoint basis after cancelling the common positive word. Three large roots suffice to absorb the negative constant kernel using a small fraction of a positive linear kernel. A signed Euclidean carry then gives the original, unscaled integer representation.

## 1. Normalized endpoint determinant

Assume 3k>=2m, m>=30, and write q=m-k, so 0<=q<=m/3 and A=3m+q-3>=87. Set n=2m+q-2, d=n+3. Use the cut-lattice determinant and notation of [the strict-sector proof](dense-four-agent61.md), which gives the exact degree-(4m-1) homogeneous polynomial P=(4m)! Omega_hom/t. Cancel the integer common word H_m H_k (both factors appear as divisors in all eight terms), leaving an integer homogeneous polynomial B of degree d. Here H_b=product_{h=1}^{b-1}(t+hs). The remaining shifts in every cut word are in [1,A].

Evaluate at t=A, s=z-1. For a raw interval of shifts [u,v], the corresponding monic endpoint polynomial is

    L[u,v] = product_{h=u}^v (z+(A-h)/h),

with an empty interval interpreted as 1. The raw factor is the monic one multiplied by the product of its shifts. Define

    L=L[1,m-1], H=L[m,2m-2], J=L[2m+q-1,3m+q-3],
    S=L[k,m-1], T=L[m,m+q-1], V=L[2m-1,2m+q-2].

The six distinct monic cut words are

    F=L^2 S, G=L H S, C=L^2 T, D=H^2 S, E=L H V, I=H J V.

They correspond respectively to all cuts, one missing outer cut (two choices), missing central cut, central cut only, outer cut only (two choices), and no cuts. All have degree n. This follows by explicit common-factor cancellation, for example the uncut raw H_(3m+q-2) H_k divided by H_m H_k leaves the intervals H,J,V.

Write N0=(4m)!/(m!)^4, mu=(m-1)!^3/(k-1)!, the raw product of F's shifts, and

    alpha=m/(4m-2), beta=m^2/((m+q)(m+q+1)), gamma=alpha^2,
    delta=m^3/((2m+q-1)(2m+q)(2m+q+1)),
    epsilon=m^4/((A+1)(A+2)(A+3)(A+4)).

These are the normalized cut weights, since M_C times the product of shifts of U_C equals (4m)! times the product over consecutive blocks of 1/(w_B)_(row count), and the common word cancels out of all ratios. Put a=A+1,b=A+2,c=A+3. The normalized quotient is exactly

    B(A,z-1)/(N0 mu) =
        A^3 F + A^2(z-a)(2alpha G+beta C)
        + A(z-a)^2 gamma D
        + 2A(z-a)(2z-b)delta E
        + (z-a)(2z-b)(3z-c)epsilon I.                  (1)

All comparisons below are coefficientwise in z. All monic factors have nonnegative coefficients. In particular F>=C (S>=T), G>=D,E,I, and E>=I, by ordered pairing of the roots. Also C>=G: after removing a common L, the two shift intervals of C and G are respectively [1,m+q-1] and [k,2m-2], the latter obtained from the former by adding k-1. The root (A-h)/h decreases with the shift.

## 2. Three large roots

The same interval comparison gives a much stronger inequality, involving one extra linear factor:

    G <= (512/A^3 + 3z/(5A)) C.                       (2)

To prove it, cancel the shared L and pair the two intervals just described. In the first three positions the fine roots are r_i=A/i-1, i=1,2,3, while the coarse roots s_i=(A-(k+i-1))/(k+i-1) are between 0 and 4 (A<=10m/3 and k>=2m/3). The fine roots dominate their partners at every remaining position. For A>=87,

    r1*r2*r3 >= A^3/8,
    r1*r2+r1*r3+r2*r3 >= A^2/2,
    r1+r2+r3 >= 5A/3.

Each bound follows by dividing by the indicated power of A and checking the increasing expression at A=87. In the difference between (512/A^3+3z/(5A)) product_i(z+r_i) and product_i(z+s_i), the constant coefficient is nonnegative since 512/8=64>=4^3. At degrees 1,2,3, the terms from the z multiplier alone are at least 3A^2/40>=48, 3A/10>=12, and 1, respectively. These bound the corresponding coarse coefficients 3*4^2, 3*4, and 1. Degree 4 is positive. Multiply by the remaining paired factors and restore L to obtain (2). There is no variable-degree symbolic sign search.

## 3. Uniform coefficient reserve

Expand the small-degree kernels in (1). The constant-kernel contribution is bounded below by

    A^2(A-a beta) F - K G,   K=2A^2 a alpha+abc epsilon,

using F>=C, I<=G, and dropping the two positive constant kernels. We have beta<=m/(m+1), so A-a beta>=(A-m)/(m+1)>=(2m-3)/(m+1)>=57/31. Also alpha<=13/50 and epsilon<1/60 by m>=30. Thus

    K/A^3 <= 2(88/87)(13/50)+(90/87)^3/60 < 11/20.

For the z-kernel contribution, keep the positive central term A^2 beta C and the positive outer term 2A^2 alpha G; use D,E<=G for their negative linear terms and discard the positive uncut linear term. Its coefficient is bounded below by A^2 times

    beta C + [2alpha-2(a/A)gamma-2(2a+b)delta/A]G.

If the bracket is nonnegative, the lower bound is at least beta C. Otherwise apply G<=C. The correlated central and triple weights satisfy

    delta/beta = m(m+q)(m+q+1)/[(2m+q-1)(2m+q)(2m+q+1)]
      <= (48/343)(31/30)(60/59) < 3/20.

For this bound, (1+x)^2/(2+x)^3 increases for 0<=x=q/m<=1/3, and the finite factors are bounded by (1+1/m)/(1-1/(2m)). Moreover beta>= (9/16)/(1+1/40)>27/50. Consequently

    2(2a+b)delta/A <= (6+8/87)(3/20)beta < (23/25)beta,
    beta+2alpha-2(a/A)gamma-2(2a+b)delta/A
      >= (2/25)(27/50)+1/2-2(88/87)(13/50)^2 > 2/5.

In either sign case the linear coefficient is at least (2/5)A^2 C.

The quadratic coefficient is at least A gamma D: the other two terms are 4A delta E-(6a+3b+2c)epsilon I, nonnegative because I<=E and

    epsilon/delta <= (30/88)(71/99)^3 < 1/5,
    (6a+3b+2c)/(5A) <= (6*88+3*89+2*90)/(5*87)<4.

The first ratio follows from m/(3m+q-2)<=30/88 and (2m+q+1)/(3m+q-1)<=71/99; the latter ratio increases with q and is largest at q=m/3,m=30 under these bounds. The cubic coefficient is positive, 6epsilon I, by the exact kernel identity.

Now pay the negative K G using (2). Its constant cost is at most (11/20)*512 C, bounded by that multiple of F. Its linear cost is at most (11/20)*(3/5) A^2 z C. The displayed margins give the full uniform reserve

    B(A,z-1)/(N0 mu) >= A^2 F + (7/100)A^2 z C
                          + A gamma z^2 D + 6epsilon z^3 I.        (3)

Indeed 57/31-(11/20)*512/87^2>1 and 2/5-(11/20)*(3/5)=7/100. This proves positivity on the entire dense sector including q=0. The comparison does not pay the three final merger debts separately.

## 4. Integer conductor and all large m

Expand B(t,s) uniquely as sum_{j=0}^d f_j t^(d-j)(t+A s)^j. Then f_j=[z^j]B(A,z-1)/A^d. All roots in F are at least 1 (its shifts are <=m-1), so each of its n+1 coefficients is at least 1. C and D are monic. Thus (3) gives for every j<d the bound

    f_j >= N0 mu/(16 A^(d-1)),

using gamma>=1/16 at j=n+2 and (7/100)A^2>=A/16 at j=n+1. The top f_d is nonnegative by (3).

For clarity the unscaled integer conductor used here is the following elementary fact (as in the [three-row conductor](double-root-agent113.md)). For an integral homogeneous polynomial of degree d, f_j>=d(A-1) for every j<d and f_d>=0 suffice for membership in the integer shift monoid with cap A. Write the polynomial in the integral basis t^(d-b)(t+s)^b. Descend b from d to 1, carrying each signed coefficient (including those with existing t+A s factors) by Euclidean division by A and the identity A(t+s)=(A-1)t+(t+A s). Leave residues r in [0,A-1]. This preserves the polynomial exactly and leaves only integral coefficients on the pure endpoint basis, in addition to those nonnegative residue words. For a fixed b>0, the loss from any given f_j due to the residues is at most A-1: the expansion in the endpoint basis uses binomial probabilities with parameter 1/A, and summing over the possible existing endpoint powers yields at most 1. For j=d the loss is at most sum_{b=1}^d (A-1)/A^b<1. Hence all remaining integer endpoint coefficients are nonnegative. This proves the claimed integer certificate, not a rational cone statement.

It remains to show N0 mu >= 16d(A-1) A^(d-1) on an explicit tail. The multinomial N0 is largest among the four-part multinomial terms of 4m, whose sum is 4^(4m) and whose number is at most (4m+1)^3. Thus N0>=256^m/(4m+1)^3. Also (m-1)!>=m^(m-1)/3^m by m!>=(m/e)^m and e<3, and the q additional shifts in mu are all >=2m/3. Since A<=10m/3 and d-1=2m+q,

    N0 mu/(16 A^(d-1))
      >= (64/25)^m 5^(-q)/(16 m^2(4m+1)^3)
      >= (7/5)^m/(16 m^2(4m+1)^3).

The last step uses q<=m/3, (7/4)^3>5 and 256/175>7/5. Since d(A-1)<=12m^2, it suffices that 7^m>=192*5^m*m^4(4m+1)^3. This exact inequality holds at m=130 and persists: the ratio of successive polynomial factors is at most ((m+1)/m)^7<7/5. This proves the conductor for all m>=130.

## 5. Exact finite remainder

The self-contained checker apart from its import of the previous cut helpers, [DenseFourComplete61.py](../sims/DenseFourComplete61.py), checks the exact mass inequality N0 mu>=16d(A-1) A^(d-1) for **all 2717 pairs** 30<=m<130, ceil(2m/3)<=k<=m. Every comparison passes. Thus (3) and the conductor handle every m>=30. No extrapolation from numerical coefficient samples is used.

For 2<=m<30 and ceil(2m/3)<=k<=m, directly compute the integer quotient from the cut terms after cancelling H_m H_k, at t=1,s=v-1. Apply the signed carry above; all 163 cases have nonnegative final endpoint integers (and nonnegative residues by construction). The code verifies reconstruction at t=2,4 against an independent literal Kreweras determinant (326 evaluations), as an additional diagnostic. These finite certificates and the analytic tail prove the entire dense sector. The checker also verifies the quantitative analytic endpoint reserve directly on 18 parameter samples, 2794 integer endpoint coefficient checks.

[DenseFourComplete61.lean](../sims/DenseFourComplete61.lean) checks seven declarations: two algebra identities, rational root/constant/linear/quadratic margins, and exact conductor tail base/ratio. Lean 4.36.0-rc2 accepted all seven with only propext, Classical.choice, Quot.sound. The determinant bridge, polynomial coefficient comparisons, and general carry proof are mathematical arguments here, not a claimed full formalization.

Combine with [the first strict-sector theorem](dense-four-agent61.md), reattach the positive common word, and multiply by t. This establishes the stated width-minus-one integer bound for every balanced m>=2, 2<=k<=m. The earlier threshold was a method barrier and is now overcome. Remaining repaired problem: unequal lengths and general adjacent overlaps (including genuine triple overlaps and more rows). Director: the entire balanced (1,k,1) lane is ready for independent review and can be retired as an active proof-search task; split the residual general issue rather than repeat the former density bottleneck.
