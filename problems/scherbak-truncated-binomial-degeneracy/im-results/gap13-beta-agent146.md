# Complete exclusion of adjacent gaps (1,3) by a beta-integral argument

Agent146, 2026-12-15. **Author-level companion theorem; independent mathematical review and external priority assessment pending.** No new original-problem count. The proof works for every real ambient degree, not only integers. It uses no numerical complex roots or assumption about real triple coincidences.

## Theorem

Let b>=1 be an integer and d>b+3 be real, q=d-b. With B_j=binom(d-1,j), define S_0=0 and S_m=m(1+t S_(m-1))/(d-m), equivalently S_m=B_m^(-1) sum_(j=0)^(m-1) B_j t^(m-1-j). Then

    S_(b-1)(t)=S_b(t)=S_(b+3)(t)

has no solution t in C. By the established rank-three normalization and pair-root theorem this excludes every integer-ambient flag with adjacent gaps (1,3).

## 1. Exact quadratic obstruction

The case b=1 is immediate because S_0=0 and S_1>0. Suppose b>=2 and there is a triple coincidence with value s. Since S_b=(b/q)(1+t S_(b-1)), we have (q/b-t)s=1. Iterating the affine recurrence for B_m S_m gives

    (B_(b+3)-B_b*t^3)s=B_b*t^2+B_(b+1)*t+B_(b+2).

Multiplication by q/b-t and cancellation yields the necessary quadratic

    A*t^2+B*t+C=0,
    A=(b+2)(b+3), B=2(b+3)(q-1), C=3(q-1)(q-2).

For example, the normalized block elimination divided by B_(b-1) is exactly -q(b+q)/(b^2(b+1)(b+2)(b+3)) times this quadratic; the scalar is nonzero. The attached checker verifies the exact rational identity. Put gamma=(q-1)/(b+2)>0. Both roots have the form t=gamma*(-1 +/- iY), where

    Y^2=3(b+2)(q-2)/((b+3)(q-1))-1.

For b>=2, q>3, this is strictly positive (it exceeds 3*(4/5)*(1/2)-1=1/5), and strictly less than 2. By conjugation we may take Y>0. Also

    1-Y^2/2 > 3/[2(b+3)].

It suffices to show S_b-S_(b-1) does not vanish at this point.

## 2. Exact beta integral for the first difference

The polynomial W(t)=sum_(j=0)^(b-1) (b-j) binom(d,j) t^(b-1-j) is a positive scalar multiple of S_b-S_(b-1). This follows by comparing coefficients of the two section sums, using binom(d,j)=d B_j/(d-j) and B_b/B_(b-1)=q/b. Its normalized coefficients are

    W(t)/W(0)=sum_(j=0)^(b-1) (j+1) (b-1)_(down j)/(q+2)_(up j) t^j.

Beta integration term by term gives exactly

    W(t)/W(0)=q(q+1) integral_0^1 y(1-y)^(q-1)(1+t y)^(b-1) dy.

This is valid for real q>3. Substitution z=gamma*y, and t=gamma*(-1+iY), reduces nonvanishing to that of

    I=integral_0^gamma z(1-z/gamma)^(q-1)(1-z+iY*z)^(b-1) dz.

Write B0=b+2=(q-1)/gamma. Let h=min(1,gamma), and split I=I_main+I_tail at h (the tail is zero when gamma<=1). For j=0,...,b-1 define

    J_j=integral_0^h z^(j+1)(1-z)^(b-1-j)(1-z/gamma)^(q-1) dz,
    T_j=binom(b-1,j) J_j.

All J_j and T_j are strictly positive. We will prove the key ratio bound

    T_(j+1)/T_j <= (j+2)/(2(j+1))       (0<=j<b-1).       (1)

## 3. Moment-ratio bound by two integrations by parts

Put n=b-1-j>=1. Integrate the derivative of z^(j+2)(1-z)^n(1-z/gamma)^(q-1). Boundary terms vanish at 0 and h, since n>=1 and q-1>0. The derivative identity is

    (j+2) J_j = n J_(j+1)
      + B0 integral_0^h z^(j+2)(1-z)^n(1-z/gamma)^(q-2) dz.    (2)

If gamma<=1, then 1-z/gamma<=1-z, so the final integral is >= J_(j+1). Thus n J_(j+1)/J_j <= n(j+2)/(n+B0) <= (j+2)/2.

If gamma>1, h=1. Use the probability density on [0,1] proportional to the integrand of J_j, and denote expectation by E. Integrating instead the derivative of z^(j+2)(1-z)^(n+1)(1-z/gamma)^(q-1) gives

    j+2 = (j+n+3) E[z] + B0 E[z(1-z)/(1-z/gamma)]
         <= 2 B0 E[z],

because j+n+3=B0 and (1-z)/(1-z/gamma)<=1. Dividing (2) by J_j then gives

    n J_(j+1)/J_j = j+2 - B0 E[z/(1-z/gamma)]
                  <= j+2 - B0 E[z] <= (j+2)/2.

Multiplication by the binomial ratio n/(j+1) proves (1) in either case. All integrations use nonnegative, integrable weights and vanish at the stated endpoints; no complex contour is involved.

Expand the main integral by the binomial theorem in iY. Its imaginary part is the finite alternating odd series

    Im I_main = Y T_1 - Y^3 T_3 + Y^5 T_5 - ... .

From (1), for odd j>=1 with j+2<=b-1,

    Y^2 T_(j+2)/T_j <= Y^2 (j+3)/(4(j+1)) <= Y^2/2 < 1.

Pairing successive terms proves

    Im I_main >= Y T_1 (1-Y^2/2) > 0,                   (3)

also if there is only one odd term. When gamma<=1 this immediately proves the theorem, for every b>=2.

## 4. The tail for gamma>1 and b>=29

Here q>b+3, so Y>1/2. On 0<=z<=1/(2B0), Bernoulli's inequality yields (1-z)^(b-2)>=1/2 and (1-z/gamma)^(q-1)>=1/2, since (b-2)z<=1/2 and (q-1)z/gamma=B0 z<=1/2. Hence

    T_1 >= (b-1)/(96 B0^3).

Together with (3) and the quadratic bound for Y, this gives the strict lower bound

    Im I_main > L_b := (b-1)/(128(b+2)^3(b+3)).

For z>=1, |1-z+iY z|^2<3z^2. Also (1-z/gamma)^(q-1)<=exp(-B0 z) for 1<=z<=gamma. Consequently, using log z<=z-1,

    |I_tail| <= 3^((b-1)/2) integral_1^infinity z^b exp(-(b+2)z) dz
             <= 3^((b-1)/2) exp(-(b+2))/2
             < T_b^* := (7/4)^(b-1) (3/8)^(b+2)/2.

The last comparison uses sqrt(3)<7/4 and e>8/3. At b=29, T_b^*<L_b by exact rational arithmetic. For b>=29,

    T_(b+1)^*/T_b^*=21/32,
    L_(b+1)/L_b = [b/(b-1)] (b+2)^3/((b+3)^2(b+4))
                  > (31/32)^2 (31/33) > 21/32.

Induction proves T_b^*<L_b for every b>=29. Therefore Im I>=Im I_main-|I_tail|>0. This uniformly handles the unbounded region q>b+3, b>=29 without evaluating the integral numerically.

## 5. All remaining middle indices by a small symbolic certificate

For 2<=b<=28, take q=3+X, X>=0. We certify that the polynomial W has a nonzero linear remainder modulo the necessary quadratic A*t^2+B*t+C, for the entire real ambient parameter range, not merely a bounded census.

Write f_j=product_(r=1)^j(b+q-r+1), f_0=1. Let r_j+s_j*t be the remainder after Horner step j, with the original partial polynomial multiplied by A^j*j!. With r_0=b, s_0=0, the quotient relation gives

    r_j=(b-j) A^j f_j - j C s_(j-1),
    s_j=j(A r_(j-1)-B s_(j-1)),       1<=j<b.

All operations are in Z[X]. The final pair is exactly the degree<=1 remainder of A^(b-1)(b-1)! W. The attached exact Python/SymPy checker establishes, for each b=2,...,28, that r_(b-1) has degree b-1, s_(b-1) degree b-2, and every coefficient of each is strictly positive. This comprises 27 symbolic cases and 783 positive integer coefficients. In particular at every real X>=0 the two remainders cannot vanish together. A real-coefficient linear polynomial cannot vanish at the nonreal quadratic root unless it is identically zero. This completes the proof for all real d>b+3.

## Reproduction and scope

[Exact checker](../sims/check_gap13_agent146.py): Python 3, SymPy. Local PASS of the recurrence identity, rational analytic margins and all 27 small-index symbolic cases. The beta-integral identities, inequalities and integration argument are handwritten, not end-to-end Lean-formalized. The result is independent of the previous disk and boundary-variation proofs, and the general fixed-gap theorem is not needed. It gives a new explicit whole gap family rather than only finiteness of exceptions.

The moment-ratio device is reusable for other weighted beta integrals and may help exclude more complex-root sectors. It does not by itself rule out every first-gap-one flag or arbitrary gaps. The original higher-rank question remains distinct; this is a rank-three companion theorem, with independent review and external novelty assessment requested.

Additional [Lean arithmetic certificate](../sims/ScherbakGap13_146.lean) independently implements the finite polynomial recurrence with integer lists and checks all 27 positivity cases by kernel reduction (not native_decide), as well as three exact rational tail comparisons. Strict local Lean 4.36.0-rc2 accepted all four declarations with --trust=0, --error=hasSorry and warnings as errors; the finite test uses only propext, Classical.choice and Quot.sound, and the three inequalities are axiom-free. The independent leanchecker replay was not confirmed within the first local 45-second command. No end-to-end analytic formalization claim.
