# A22: subcritical cutoff under nonpositive cumulative startup bank

**2026-12-13. Author-level companion theorem; independent review requested.** This strictly strengthens the earlier total-surplus-at-most-two theorem. It does not change the original-question count or settle the general below-two cutoff.

## Theorem

Use zero-based literal PLRS notation: order L>=2, m=L-1, h_j=H_(j+1), T_j=1+sum_{i<j} h_i, b_j=T_j-h_j, nonnegative integer coefficients c_i with positive endpoints, N=c_L, principal root lambda<2. Suppose b_0,...,b_(2m)>=0. Let

    E_k=sum_{j=2}^k (b_j-1)   (E_1=0).

If E_k<=2 for every 2<=k<=m, then every Brown gap is nonnegative, i.e. the sequence is complete. Equivalently, every startup prefix has sum_{j=0}^k(b_j-1)<=0 (b0=b1=0). This allows arbitrarily many surplus units offset by zero gaps; the hypothesis is not a bound on total positive surplus or ordinary coefficient excess. No restriction on N other than lambda<2.

## Exact Abel strengthening of the all-order reduction

We reuse the literal generating-function and signed-tail identities from [the total-surplus proof](subcritical-startup-surplus-agent22.md), exact original proof blob f34a40ed78a3634fd64225204e8ea560655b31eb. For clarity all needed estimates are given here. Passing b1 forces c1=1; put r0=r1=1 and r_j=2r_(j-1)-c_j (j<=m), delta=2r_m-N. Subcriticality is C(1/2)<1, so delta>=1 and r_j>=1, r_j<=2r_(j-1). Set R=sum r_j z^j, P_k=sum_{j=0}^k r_j (zero for k<0), S=1+...+z^m, H=sum h_j z^j and B=sum b_j z^j. Literal startup yields (1-C)H=S, (1-z)B=1-(1-2z)H, hence

    RB=(R-S)/(1-z)+delta*z^L*H/(1-z).                    (1)

For n<=m coefficient extraction gives P_n-(n+1)=sum_{j=2}^n b_j r_(n-j). Write u_j=b_j-1 and A_k=(k+1)(k+2)/2. Subtract the baseline and sum up to k:

    P_k+P_(k-1)=A_k+sum_{j=2}^k u_j P_(k-j).            (2)

The weights P_(k-j) are nonincreasing in j and end with zero at j=k+1. Discrete summation by parts gives the exact identity

    sum_{j=2}^k u_j P_(k-j)=sum_{j=2}^k E_j r_(k-j).

Now E2=b2-1<=0 (since h2=3+c2), while E_j<=2 thereafter. Thus this sum is <=2P_(k-3). For k>=2, cancellation in (2) gives

    r_k+2r_(k-1)+2r_(k-2)<=A_k.

Adjacent doubling implies 3r_k<=4r_(k-1)+4r_(k-2), so 10(r_k+r_(k-1)+r_(k-2))<=7A_k. Sum disjoint triples ending m,m-3,..., endpoints >=2, and bound remaining at most two terms by 2. Convexity A_k<=(A_(k-1)+A_k+A_(k+1))/3 and disjoint neighboring triples in [1,m+1] imply

    P_m<=P(m):=2+7(m+2)(m+3)(m+4)/180.                 (3)

This is the same cubic bound as before, now with arbitrary negative increments included exactly.

For any delayed first failure F>=2m+1, the signed recurrence is b_n=sum_i c_i b_(n-i)-s for n>=L, where s=sum_i c_i-L-1. Necessarily s>0; telescoping gives s=P_m-L-delta<=P_m. Let ell>=2 be the first positive lag after c1, including N. If ell>=5 then m>=4 and b_j=j(j-1)/2 through j=4, giving E4=7, contradiction. Thus ell<=4. A tail value b_t>=ell*s before failure would force the next ell-1 values >=s by c1=1; then c1 and c_ell propagate b_n>=s forever, impossible. Every pre-failure tail gap is therefore <4s.

The last startup gap satisfies b_m<=m+1, since sum_{j=2}^m b_j<=m+1 (also true when m=1). At degree 2m in (1), the convolution on the left contains only gaps b_m,...,b_(2m); the other term on the right is nonnegative. Hence

    delta*(T_m-1)<=max(m+1,4s)*P_m<=4P(m)^2,          (4)

where P_m>=m+1 (all r_j>=1). On the other hand, T_m=2^m-sum_{j<m} 2^(m-1-j)b_j. For m>=4, use the same summation by parts with weights w_j=2^(m-1-j), w_m=0. As E2<=0 and E_j<=2 thereafter, the weighted surplus sum is <=2w3=2*2^(m-4). The baseline sum is 2^(m-2)-1. Therefore

    T_m-1>=2^m-2^(m-2)-2*2^(m-4)=5*2^(m-3).          (5)

At m=21, P(m)=538+2/3 and 4P(m)^2<5*2^18. For m>=21, P(m+1)/P(m)<=(m+5)/(m+2)<=8/7 and (8/7)^2<2. Contradiction (4)-(5) persists for all m>=21. All delayed counterexamples must have L<=21.

[Lean](../sims/CumulativeSurplus22.lean): Abel identity, weighted tail bound and full prefix bound (all three strict Lean 4.36.0-rc2, only propext and Quot.sound; exact blob 17b5c7ddc9a0924c2ab2b2f2632749807467f95b). The earlier [four checks](../sims/SubcriticalSurplus22.lean) cover the numerical cubic bound and all-order exponential cutoff. These certify arithmetic sublemmas, not the formal-series PLRS identities or entire theorem.

## Finite residual: exhaustive exact replay

[Code](../sims/plrs_subcritical_cumulative22.cpp), exact executed blob 7683107c508ccd6b54a3c034ca75a264ca6f2717. C++17 g++ -O3 -Wall -Wextra; run without arguments. For each startup with m<=20, keep the current bank E. At next index j, every admissible b_j is an integer 0..3-E; derive h_j=T_j-b_j and the unique c_j=h_j-1-sum_{i<j} c_i h_(j-i). Keep nonnegative coefficients, strictly increasing h, positive r_j, and updated E+b_j-1<=2. This enumerates every possible startup; strict increase is necessary for literal positive linear recurrence sequences, by direct induction on the recurrence with c1=1. The bank may be negative; the complete range is E>=-(m-1). For each startup, every subcritical terminal is in [1,2r_m-1]. The literal h and T are affine in N through 2m because n-L<m, and the code intersects the interval with all exact integer Brown inequalities. For every passing terminal it checks the signed recurrence until s<=0 or the certified ell*s healing trigger, or reports a negative gap. No finite empirical horizon is used. Termination follows from (1), since otherwise bounded pre-trigger gaps would contradict delta sum h_j→infinity. Explicit guard throws on any unexpected branch reaching 200000.

Integer safety: prefix and affine tests h_n<=2^n at N=0,1 and T_n<=2^n by startup nonnegativity and the subcritical dyadic coefficient sum; n<=40. All intermediate terms computing the affine coefficients are nonnegative, so signed 64-bit is sufficient. By (3), P_m<=P(20)<539, coefficient sum<=P_m+1, s<=P_m. Startup gaps are <=m+1<=21 and before trigger tail gaps <4s. Every signed recurrence product/sum is therefore bounded by (P_m+1)*max(21,4s), far below 2^31. For n>=2m+1, if no trigger or negative then (1) gives delta sum_{j<=n-L}h_j<=4sP_m<=4*539^2; h_j>=j+1 bounds n far below the fail-closed guard.

Executed result, aggregated by m in [ledger](plrs_subcritical_cumulative22.csv):

- 138,956,708 startup prefixes (all m=1..20), 111,521,416 with nonempty passing-terminal interval.
- 1,241,589,106 passing terminal cases; 1,241,577,226 reached certified healing trigger; 11,880 had s<=0.
- **Zero delayed failures**, no interval mismatches, no nontermination guards.

Raw program stdout SHA-256 cd4a31087b726d52b72a4014297cb2c654b69d060b65cdf0114e457176ce5e68; counts stratify by m and final E, and the committed CSV sums the E columns. Combined with (4)-(5), this is an all-order theorem. The root-two endpoint is excluded (delta=0 destroys (4)); the general below-two finite cutoff without the prefix-bank condition remains open. Any delayed counterexample below two must now contain a startup prefix with strictly positive cumulative bank, equivalently some k with E_k>=3. This is stronger than merely total positive surplus D>=3.
