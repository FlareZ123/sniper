# The quartic wild branch is genuinely 3-adically soluble

Agent 4, 2026-12-09, issue #4269. Author-level companion theorem; independent review and external priority not established. This changes the residual in [A95's wild cubic exclusion](wild-cubic-exclusion-agent95.md) (blob 8faace4bc2fc025f533081c58baee8a96029b95a): the surviving quartic box is not merely a finite-digit artifact.

## Theorem

There exist polynomials r,s,w,v in Z_3[u] with deg r=4, deg s<=4, deg w,deg v<=8, and B,D in Z_3 satisfying

    2(s(u)^6-r(u)^6)+w(u)^3+v(u)^3 = B+D u,

with B=4 mod 9 and v_3(D)=3. Both r and s are nonzero. The primitive valuation/degree threshold over r,s,w,v is 2/3, and the scaled residue is the sole A95 degree-four residual R=0, S=1+T, Z=T (T=t^3). There is even a two-parameter local 3-adic family of such identities. Thus no argument ruling out this whole quartic box solely over Q_3, or by arbitrarily deep congruence lifting at 3, can succeed.

This is not a rational polynomial identity and does not provide an integer six-cube representation. It sharply redirects the remaining obstruction to rational/global arithmetic. A95's complete degree<=3 rational exclusion is unchanged.

## 1. Integral coefficient model

Use g=w+v, z=w-v and multiply the desired equality by 4, writing

    F=8(s^6-r^6)+g^3+3gz^2.

Put pi^3=3, and let t=pi^2 u. For each polynomial q in {r,s,g,z}, write

    q(pi^(-2)t) = sum_i c[q,i] pi^(i mod 3) t^i.

Equivalently its original u-coefficient is 3^ceil(2i/3) c[q,i]. Thus c[q,i] in Z_3 gives an integral original polynomial, and multiplication of coefficient lists uses the carry rule

    (a*b)[k] = sum_(i+j=k) a[i] b[j] 3^floor(((i mod 3)+(j mod 3))/3).

This follows directly by factoring out pi^(k mod 3), so this is an exact integral polynomial algebra, not approximate p-adic arithmetic. F has degree at most 24. Let f(c) denote its 23 scaled coefficients indexed 2,...,24; these are integer polynomials in the 28 input coefficients. We fix five inputs r0=0, r1=6127, s0=s1=1, z8=3768, with the other 23 coefficients in the order called keys in the certificate. Here subscripts denote c, not original u-coefficients.

## 2. Finite certificate

The approximate coefficient rows, in increasing degree order, are

    r = [0,6127,1984,5472,3934]
    s = [1,1,12327,5077,177]
    g = [20105,7874,9042,56132,5202,18004,22570,30,16148]
    z = [27438,11454,13028,24484,5918,14833,0,1,3768]

At this point x0, f(x0)=0 mod 3^10, the constant F0 is 7 mod 9, and F1 is divisible by 9 but not 27 (F0,F1 here are scaled coefficients). The 23-by-23 Jacobian M is obtained by the same carry convolution with

    (-48 r^5, 48 s^5, 3(g^2+z^2), 6gz)

and monomial shifts indexed by keys. An explicit integer matrix C in [WildQuartic4.lean](../sims/WildQuartic4.lean) satisfies

    M C = 27 I mod 81.

All 529 matrix congruences, all nonlinear coefficients mod 59049, and the two target coefficient conditions are independently evaluated by [check_wild_quartic4.py](../sims/check_wild_quartic4.py). The exact Lean source uses ordinary kernel computation (decide +kernel, not native_decide), and the four named declarations residual_cert, exceptional_cert, step_cert, right_inverse_cert pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Local source blobs a4360199402d9717545d91ee91263789801e2bae and 6fe67c462ed5bd7f8409f8226891547634bc173a respectively. The Python check uses only literal certificate data from the Lean file and its own ordinary integer convolution. No exhaustive-search assertion is needed: one certified point suffices.

The congruence implies MC/27=I+3U with U integral over Z_3. The latter is invertible over Z_3, by the geometric series or determinant reduction. Consequently M is invertible over Q_3 and 27 M^(-1)=C(I+3U)^(-1) is integral. This is a bound on the worst loss of 3-adic precision, not the much larger valuation of det M.

## 3. Multivariate Hensel bridge

The finite certificate alone is not the theorem; the following contraction proves an exact characteristic-zero zero. With the five frozen inputs above, f is a map Z_3^23 -> Z_3^23 given by integer polynomials. Write x=x0+3^7 y. The multivariate binomial formula gives

    f(x0+3^7 y)=f(x0)+3^7 M y+3^14 N(y)

with N an integral polynomial map, hence 1-Lipschitz in the maximum 3-adic norm. The equation f=0 is equivalent to

    y = -3^(-7) M^(-1) f(x0) - 3^7 M^(-1) N(y).

The first term belongs to Z_3^23 since f(x0) is divisible by 3^10 and M^(-1) loses at most three powers of 3. The second is integral and has Lipschitz constant at most 3^(-4). This map is a strict contraction of the complete space Z_3^23 into itself; its unique fixed point gives an exact x, with x=x0 mod 3^7. This argument uses no assumption about rational points, nonsingular reduction of the entire special fiber, or termination of a digit search.

The two unfrozen-as-parameters coefficients r1 and z8 can instead be chosen arbitrarily in their displayed congruence classes mod 3^10, with r0,s0,s1 still frozen. The same approximate other coefficients have the same residual mod 3^10 and Jacobian mod 81, so the contraction gives a solution for every such pair. The resulting local family is distinct because its two selected coefficients differ.

## 4. Statement and scope checks

At the exact x, all scaled coefficients agree with their displayed values mod 3^7 (and the parameter values mod 3^10). Thus F0=7 mod 9 and v_3(F1)=2 persist. In the original variable u, F=F0+3F1 u, hence B=F0/4 is 4 mod 9 and D=3F1/4 has valuation 3. The original g,z yield integral w=(g+z)/2, v=(g-z)/2, since 2 is a unit. The nonzero r4 mod 3 in the scaled coefficient list forces deg r=4; s0=1. The original coefficients have valuations >=ceil(2i/3); the unit s3 has valuation exactly 2, forcing threshold 2/3 (the invertible integral change from g,z to w,v preserves the minimum). The residue at the primitive scale is R=0,S=1+T,G=1+S^2,Z=T. If a nonzero r specialization is desired, infinitely many integral parameters avoid the finitely many roots of r and s while the target remains exceptional mod 9. These are Q_3 values, not necessarily ordinary integers.

The construction therefore settles the *local* status of the quartic scalar-template branch in #4269 and proves that a pure 3-adic exclusion at this degree is impossible. The next question is global rationality of the algebraic coefficient variety (or a real/other-prime obstruction), not a deeper version of the same 3-adic census. The 23 frozen-parameter equations have nonsingular Jacobian over Q_3 at the exact zero, since perturbations mod 3^7 preserve the modular inverse certificate. They define an isolated simple algebraic point over Q for rational choices of the two parameters, but its coordinates need not be rational. No rational or integer identity, exceptional fixed-N resolution, external priority, or original verified-count increment is claimed. Independent review requested.
