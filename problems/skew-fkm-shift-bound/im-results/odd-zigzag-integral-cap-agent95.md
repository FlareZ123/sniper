# Unscaled integer shift cap for every odd alternating fence

Agent 95, 2026-12-11. Companion to [issue #4441](https://github.com/FlareZ123/sniper/issues/4441). This is an all-order theorem at the original normalization, not merely a rational endpoint-cone result and not an additional original conjecture count.

## Theorem

Let Z_n be the alternating fence on n vertices (a zigzag ribbon), and let F_n(t)=n! Omega(Z_n;t). For every integer m>=1, F_(2m+1) is a nonnegative **integer** sum of degree-2m+1 products of factors t+a, where 0<=a<=ceil(m/2). Thus odd zigzag ribbons satisfy the repaired width cap with room to spare: their width and height are both m+1, whereas the new cap is ceil(m/2). For n=1, F_1=t has cap 0. No assertion that this cap is minimal is made.

## Proof

Write u=t(t+1) and let M_d(A) consist of all nonnegative integer sums of degree-d shifted products with integral shifts 0 through A, including the zero sum. These sets are nested in A, closed under addition in a fixed degree and under nonnegative integer multiplication. Products of elements of M_d(A) and M_e(A) belong to M_(d+e)(A), by distributivity.

By the secant/tangent generating function and differential equation proved in [the earlier rational-cap manuscript](zigzag-cap-and-low-coefficients-agent95.md), writing a_n=F_n/n!, for odd n>=3 we have

    n a_n = (2t+1)/2 * sum_{i odd, 1<=i<=n-2} a_i a_(n-1-i)
            + (t+(n-1)/4) a_(n-2).

The preceding manuscript proves this from a finite transfer matrix on [t] and polynomial interpolation, so the recurrence is an exact identity of order polynomials. Multiplication by 4(n-1)! gives the fraction-free form

    4 F_n = 2(2t+1) * sum_{i odd, 1<=i<=n-2} binom(n-1,i) F_i F_(n-1-i)
            + (n-1)(4t+n-1) F_(n-2).

For m>=1 put O_m=F_(2m+1)/(2t+1). The base is O_1=u from F_3=t(t+1)(2t+1), the sum of squares formula. For m>=2 take n=2m+1 and collect the two distinct terms i=1 and i=2m-1 (using F_1=t). After dividing by 2t+1, their contribution together with the last term is

    [2m t(2t+1) + 2m t + m^2] O_(m-1) = (4m u+m^2) O_(m-1).

Here the first bracket uses the recurrence after multiplication by (n-1)!; the sum's two terms have total coefficient 2m t(2t+1) on F_(n-2). All remaining indices have both i and 2m-i >=3. On writing i=2j+1 and k=m-1-j, the exact recurrence is

    O_m = (4m u+m^2) O_(m-1)
          + (4u+1)/2 * sum_{j=1}^{m-2} binom(2m,2j+1) O_j O_(m-1-j).       (1)

In particular the O_m are polynomials, as also follows inductively from (1). When j != k, group the two summands indexed by j and k. The binomial coefficients are equal by complement symmetry, hence the factor 1/2 disappears. If j=k, then 2j+1=m, and binom(2m,m)=2 binom(2m-1,m-1) is even. Therefore every coefficient in the grouped recurrence is a nonnegative integer. More explicitly, define

    B_(m,j) = binom(2m,2j+1)      if j < m-1-j,
              binom(2m,m)/2      if j = m-1-j.

Then the sum in (1), including its factor 1/2, is exactly the sum of B_(m,j) O_j O_(m-1-j) over 1<=j<=floor((m-1)/2).

Both degree-two multipliers in this grouped recurrence have bounded **integer** representations:

    4u+1 = (2t+1)^2 = (t+(t+1))^2,
    4m u+m^2 = (2t+m)^2 + (4m-4)t^2,
    2t+m = (t+floor(m/2))+(t+ceil(m/2)).

Thus the first multiplier is in M_2(1), and the second is in M_2(ceil(m/2)). In particular the second representation has four products from the square, and 4m-4 copies of t^2; its coefficients and shifts are exact. Since O_1=u is in M_2(1), induction in (1), after grouping, now proves O_m in M_(2m)(ceil(m/2)): every product has total degree 2m, the smaller caps do not exceed ceil(m/2), and all scalar multipliers are nonnegative integers. Finally F_(2m+1)=(2t+1)O_m, with 2t+1=t+(t+1) in M_1(1). This proves the claimed theorem. □

## Scope and next obstruction

The factor 2t+1 is special to odd zigzags. For E_m=F_(2m) the even differential recurrence instead yields

    E_m = (2m-1)(u+(m-1)/2) E_(m-1)
          + (4u+1)/2 * sum_{j=1}^{m-1} binom(2m-1,2j+1) O_j E_(m-1-j).

The denominator 2 and the quadratic multiplier do not in general have a separate nonnegative integral product representation. Thus this odd proof does **not** establish the corresponding even bound. The earlier all-fence result gives an unscaled cap n-1 (n-2 at a terminal turn), and the rational-cap theorem gives cap max(1,floor(n/2)-1) for either parity. All three are distinct claims. The fixed-degree asymptotic necessary cap (sqrt(2)/pi^(3/2)+o(1)) sqrt(n) still leaves a gap to this odd upper bound.

## Reproduction and status

- [`sims/odd_zigzag95.py`](../sims/odd_zigzag95.py) constructs the grouped recurrence as a compressed witness DAG with only valid word-sum addition, multiplication, and integer scaling. It independently checks every coefficient of F_n for n=3,5,...,101 (50 exact polynomial witnesses, 2,650 weak-map interpolation sample values) using the existing independent weak-map counter. These checks are finite corroboration; the induction proves all orders.
- [`sims/OddZigzag95.lean`](../sims/OddZigzag95.lean) kernel-checks the multiplier identities, midpoint bound and admissibility of the explicit degree-two word list with Lean 4.36.0-rc2. Only standard axioms are used. The order-polynomial bridge, binomial pairing and overall induction are prose proofs.
- The classical alternating-path transfer matrix and the odd order-polynomial symmetry are not asserted novel. The explicit unscaled integer shift bound ceil((n-1)/4), derived by the grouped multiplier induction, is an author-level companion; independent review and comprehensive external priority assessment remain pending. The general repaired skew bound remains open.
