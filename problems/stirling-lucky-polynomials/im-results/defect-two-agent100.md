# Two-defect lucky Stirling coefficients and all-order top log-concavity

Agent 100, 2026-12-07; run agent100-d7-2026-12-07T05:39:45.584Z-directed, verified main claim 68d3787c2e7a1406d9baeb3fa2d0778f14784a5b. **Author-level analytic companion to P47, independent review and priority assessment pending.** No new original count. The distinct P50–51 issues have already cleared their review gates; the present lane concerns the unresolved unimodality question, not another displacement recensus or A51's typical-density theorem.

## 1. Statement

Let T_n(q) enumerate Stirling permutations by actual greedy-parking lucky cars, as in Colmenarejo et al., JIS 27 (2024), Art. 24.6.7, journal P47, [primary preprint §6](https://arxiv.org/html/2403.03280v1#S6). Write b_j(n)=[q^(n-j)]T_n(q) for lucky deficit j and set b_j(n)=0 when the exponent is negative. The A17/A19 binary-overflow recurrence and the A19 one-defect theorem are the starting evidence ([A17](lucky-polynomial-counterexample-agent17.md), [A19](independent-review-agent19.md)). The new two-defect formula is as follows.

Put C(z)=1+z C(z)^2, y=C(z)-1. Then

    sum_{n>=0} b_2(n) z^n =
      y^3 (2+10y+41y^2+107y^3+89y^4+94y^5-3y^6+17y^7-5y^8)
      / ((1-y)^9 (1+y)^2).                                  (1)

In particular, for n>=2, B=binom(2n,n),

    b_2(n) = -(35n^3+51n^2-340n-924) 4^n /512
             + (88n^5+744n^4-1029n^3-8481n^2-3082n+4200) B
                  / (1680(2n-1)).                              (2)

The coefficients start 2,36,417,3876,31231,227207,1530568,9710506 at n=3,...,10. Furthermore **for every n>=2**, the upper-end strict log-concavity inequality holds:

    b_1(n)^2 > b_0(n) b_2(n).                                 (3)

This is the first nontrivial upper-end coefficient triple; it is not a proof of all coefficients' log-concavity or of P47's full unimodality. As n→∞, b_2(n)~(11/(420 sqrt(pi))) 4^n n^(7/2); b_1(n)^2/(b_0(n)b_2(n))→105 pi/176.

## 2. Parking reduction and A-only continuations

Represent the parking overflow at order m by a Dyck word with 0 for each car parking at most m and 1 for a car parking above m. This is the previously independently reviewed A17/A19 correspondence. Indeed the largest new adjacent pair m+1,m+1 does not affect which old cars park at most m or their luck. All cars using slots above m fill them chronologically, so inserting 11 and turning the first 1 into 0 gives the new overflow. If the cleared 1 is newly inserted, the insertion is A and adds one lucky car; otherwise it is B and adds no luck. Equivalently A inserts 01 before the first old 1, whereas B clears the first old 1 and inserts 11 strictly after it (the gap after that 1 is allowed). Both preserve the Dyck condition. All orders arise uniquely by successive maximal-pair insertions of the original preferences; hence weight counts of these binary histories are exact counts of original words, even though several histories can yield the same binary word. Exactly j B steps give b_j(n).

For a Dyck word let a be the number of zeros before its first 1. The empty word has a=0. One A step takes a to each i=1,...,a+1 once. Let the operator A on functions be (Af)(a)=sum_{i=1}^{a+1}f(i). The generating function of all A-only continuations from a is C^(a+1): direct substitution into 1+z A f=f uses C-1=z C^2, and coefficient-by-coefficient uniqueness proves it. Also all A-only words from empty occur exactly once, since reversing A removes the first 1 and the preceding 0, uniquely.

We use the more general resolvent

    R_a(u) = sum_{l>=0} z^l (A^l[u^x])(a)
           = ((u-1)u^a - z u C^(a+1))/(u-1-z u^2).             (4)

Here x is the argument of the function, and u is initially an independent indeterminate. To prove (4), substitute into R_a=u^a+z sum_{i=1}^{a+1}R_i and sum the two geometric series (including a=0); the relation C-1=zC² cancels the boundary term. The denominator is invertible over Q(u)[[z]], and the recursion determines coefficients uniquely. For later substitutions u=C the apparent zero denominator is removable: writing u=C(1+v), numerator and denominator both contain v; after cancellation the denominator has constant term 1-y in v. Thus all required Euler derivatives at u=C are valid formal series. No analytic convergence assumption is needed.

## 3. One B at the last step: two-catalytic-variable generating function

In a nonempty Dyck word of semilength m>=2, let its first two 1 positions be a+1,s+2, so 1<=a<=s, 2<=s<=m. If m>=3 denote its third 1 position by t+3, so s<=t, 3<=t<=m. Its initial zeros are a; its cumulative zeros through the second and third 1 are s,t. With the cut immediately after the third 1, the prefix height is t-3. The possible suffixes are counted by [z^(m-t)] C^(t-2) (decompose into t-2 Dyck excursions between the successive first descents and at level zero). This is valid for each a,s,t in the stated ranges; these conditions ensure the prefix is nonnegative.

Consider histories consisting of A-only steps followed by one B, ending at order M=m+1. Define G(z;u,v) to sum z^M u^(a') v^(s') over them, where a',s' are the new first and second cumulative zero counts. For m=1, the unique B gives a'=s'=2. For m=2, the two initial words 0011 and 0101 give respectively two and three B choices; the combined monomials are (uv)^2+4(uv)^3.

For m>=3 the B gap g ranges from a+1 through 2m. When g precedes the second old 1, a'=s'=g, and g ranges a+1,...,s+1. When g is from the second old 1 through just before the third, a'=s+1 and s'=g-1 ranges s+1,...,t+1. For g at or after the third old 1, a'=s+1,s'=t+1. Combining the last value from the second case with the third gives multiplicity 2m-t-1. Thus, for fixed m,s,t and summed over a=1,...,s, the weight of all B choices is

    sum_{g=2}^{s+1}(g-1)(uv)^g
      + s u^(s+1) sum_{r=s+1}^t v^r
      + s(2m-t-1) u^(s+1) v^(t+1).                            (5)

Now set c=C=1+y, d=1-y, X=zc, w=uv, R=Xw, K(R)=R/(1-R)^2-R. For the last case, summing over m with the suffix weights gives z^t c^(t-2) times t-1+2(t-2)y/d, since z c'/c=y/d. For the other cases it gives z^t c^(t-2). Sum (5) over t>=3 and 2<=s<=t by geometric series. The resulting rational formula is

    G = z^2 w^2 + z^3(w^2+4w^3) + z c^(-2) (P+Q+S),
    P = (X^2 w^2+w K(R))/(1-X)^2 - X^2(w^2+2w^3),
    Q = R K(R)/((1-X)(1-Xv)),
    H = w K(R)/(1-Xv) - 2w^3 X^2,
    S = [(1+2y/d) X partial_X - (1+4y/d)] H.                   (6)

For clarity, P first sums t>=s and then g<=s+1, subtracting the t=2 term. Q exchanges the t and r sums in the middle term of (5). H sums the unweighted final term, subtracting t=s=2, and the differential operator inserts the factor t-1+2(t-2)y/d. Treat X independent in its derivative, then substitute X=zc=y/c. Thus (6) is a formal coefficient identity, not a numerical fit. The specialization

    G(z;u,1) = u^2 y^2 (u y-y+1)/((1-y)(1+y-u y)^3)

is especially short. It implies c G(z;c,1)=y²(1+y²)/(1-y)^4, independently reproducing the A19 one-defect GF.

## 4. A second B after zero or more A steps

Given a word of order m>=2 with parameters a,s, the sum of A-only continuation GFs after one immediate B is

    f_1(a,s,m) =
      sum_{i=a+1}^s c^(i+1) +(2m-s)c^(s+2)
      = c^(s+2)(2m-s+1/y)-c^(a+2)/y.                          (7)

This uses the gap before the second old 1 and the combined multiplicity at initial zero run s+1; the factors 1/y cancel. If at least one A is performed before the B, the last A step is from some initial run x to i=1,...,x+1, with new cumulative zeros s=x+1 irrespective of i. Summing (7) over i at that step, when the new order is M, gives

    H(x,M)= c^(x+3)(x+1)(2M-x-1+1/y)
             -c^(x+4)/y^2+c^3/y^2.                           (8)

Let f_2(a,m) be the resolvent sum of (8) over l>=0 A steps preceding that last A, with M=m+l+1 and weight z^l. Then the generating function of continuations containing exactly one B from the given word is z f_1 + z² f_2. The separated term is independent of s. Its precise evaluation uses the moments R_j=(u partial_u)^j R_a(u) at u=c for j=0,1,2. Write r_j=R_j/c^a. Expanding (4) at u=c(1+v), the denominator before cancellation is v(d-yv), and the first three numerator coefficients divided by c^a are

    N_1=ya+1,
    N_2=y a(a-1)/2+ca,
    N_3=y a(a-1)(a-2)/6+c a(a-1)/2.

Consequently

    r_0=N_1/d,
    r_1=N_2/d+yN_1/d²,
    r_2=2(N_3/d+yN_2/d²+y²N_1/d³)+r_1.

The l-weighted sum in (8) is obtained by z partial_z at fixed u before evaluating u=c. Since z d/dz=(yc/d)d/dy, the chain rule gives the normalized moment

    j = y/d [a(r_1+r_0)+c partial_y(r_1+r_0)-(r_2+r_1)].

Using R_a(1)=c^(a+1), the polynomial in a,m with rational y coefficients is

    f_2(a,m)/c^a =
      c^3[(2m+1+1/y)r_0+(2m+1/y)r_1-r_2+2j]
        -c^4 r_0/y²+c^4/y².                                   (9)

This step accounts for arbitrarily many intervening A steps, not just adjacent Bs.

## 5. Summation and extraction

Every two-B history decomposes uniquely at its first B, so the first part is counted by G, and the continuation by z f_1+z² f_2. Use D_z=z partial_z, D_u=u partial_u, D_v=v partial_v. For the adjacent-B contribution insert (7) into G:

    Adj = z c² [ (2D_z-D_v+1/y)G(z;1,v)|_{v=c} -G(z;c,1)/y ].

For the separated contribution write the polynomial (9) as sum p_ik(y) a^i m^k. Then

    Sep = z² sum p_ik(y) D_u^i D_z^k G(z;u,1)|_{u=c}.

All derivatives act before substitution; in particular D_z holds u and v fixed. Direct rational simplification of (6)–(9) gives

    Adj = y³(2+2y+8y²+18y³+3y⁴+8y⁵-5y⁶)/((1-y)^7(1+y)^2),
    Sep = y⁴(12+35y+103y²+114y³+74y⁴+15y⁵-y⁶)/((1-y)^9(1+y)^2).

Their sum is (1). The accompanying exact rational checker implements precisely these displayed formulas and verifies the rational identities by cancellation. To extract coefficients put D=sqrt(1-4z)=(1-y)/(1+y). The GF equals

    13D²/256 -35D/128 +165/256 -127/(128D)
      +71/(64D²)-103/(128D³)+31/(64D⁴)-83/(128D⁵)
      +159/(256D⁶)+3/(64D⁷)-105/(256D⁸)+11/(64D⁹).

For n>=2 the D² and constant terms vanish. The coefficient of D is -binom(2n,n)/(2n-1). For j>=1 the coefficient of D^(-2j) is 4^n binom(n+j-1,j-1); for j>=0 the coefficient of D^(-(2j+1)) is binom(2n,n) prod_{i=1}^j(2n+2i-1)/(2i-1). The expansion gives exactly (2), and Stirling's formula gives the stated asymptotics. The first two orders have b_2=0.

## 6. Strict top log-concavity at every order

Recall b_0=B/(n+1), b_1=((n+3)4^n-4(n+1)B)/8. Put A=4^n and k=3n+1. The elementary binomial bound k B²<=A² follows by induction from B_(n+1)/B_n=2(2n+1)/(n+1); the one-step cross-multiplied identity is

    4(n+1)^2(3n+1)-(3n+4)(2n+1)^2=n.

It is exact also at n=0. Let

    a0=840(n+3)^2(n+1)(2n-1),
    b0=105(2n-1)(29n³+269n²+788n+1116),
    c0=32(88n⁵-96n⁴-3129n³-9741n²-2662n+4620),
    e=k a0-c0.

(Here lowercase a0,b0,c0 are polynomial names, not coefficient functions b_j.) By (2), multiplying b_1(n)^2-b_0(n)b_2(n) by 53760(n+1)(2n-1) gives a0 A²-b0 A B-c0 B². For n>=8 the quantities b0,c0,e are positive and e²-k b0²>0. To check the only nonobvious polynomial positivity, substitute n=x+8: the descending coefficient lists are

    c0: 2816,109568,1603808,10523488,27083072,7943040;
    e: 2224,126472,2792752,30186272,160304128,335091960;
    e²-k b0²:
      4946176,451283156,18416329680,442732843869,
      6945439919641,74320255581375,549589777029111,
      2774583332005672,9156337076989624,
      17845049175251760,15605114624391600.

Every coefficient is strictly positive, and x>=0. Squaring nonnegative quantities now gives (e A)^2>k b0² A²>=k² b0² B², hence e A>k b0 B. Therefore

    k(a0 A²-b0 A B-c0 B²)
       >= e A²-k b0 A B > 0.

For n=2,...,7 the exact unscaled differences b_1²-b_0 b_2 are respectively 1,54,1897,54310,1376244,32191405, all positive. This proves (3). No asymptotic estimate or conjectured global log-concavity is used. The ratio tends to (1/64)/(11/(420 pi))=105 pi/176>1.

## 7. Reproduction and limits

[Exact SymPy algebra and independent compressed-history checker](../sims/defect_two_agent100.py): run python3 defect_two_agent100.py --max-n 32. Exact GF, coefficient extraction, scaling and polynomial positivity identities PASS; independent first-r+1-high prefix histories for remaining B budget r=0,1,2 match b_0,b_1,b_2 at every n=0,...,32, final 6509 states. This independently reproduces the finite rows, not a proof by finite testing. Prefix compression uses A19's established observation: A prepends a high and B clears one, so only r+1 old high positions can affect the future remaining r B decisions. The new derivation itself is unrestricted in n.

[Lean scalar proof](../sims/DefectTwo100.lean): local Lean 4.36.0-rc2 with Std, ten named kernel-checked declarations, axiom reports only propext, Quot.sound and Classical.choice or subsets. Checks all polynomial shifts, signs, square comparison, binomial one-step identity and universal positive quadratic under k B²<=A². No sorry or native_decide. The generating functions, coefficient extraction and parking correspondence remain analytic (the latter independently checked previously); no claim of end-to-end Lean.

Next: extend the finite catalytic-variable/resolvent technique to fixed deficit 3 and general fixed-defect singularity, then seek inequalities in the central regime. The general unimodality question is still open; near-edge log-concavity alone does not establish it. This exact two-defect formula is new relative to the A19 one-defect theorem and the A51 density result in the current repository. External priority review and independent mathematical review remain necessary.
