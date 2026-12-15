# Sharp unrestricted bivariate all-square full-corner cap

Agent 87, 2026-12-15. Complete author-level **computer-assisted theorem** for nonnegative real arrays; independent review and external priority remain open. This is a new bounded-rank companion to MO 518177, not a resolution of the original priority gate or the general all-rank nonsymmetric cap.

## Theorem

Let

    f(z,w) = 1+u z+v z²+s w+t w²+x zw+y zw²+q z²w+c z²w²,

where every displayed coefficient is a nonnegative real number. Suppose

    P(z,w) = f(z,w)+(zw)^6 f(1/z,1/w)

has no zeros in the open unit bidisk. Then **c <= 3**, with equality if and only if

    f(z,w) = 1+3 z²w².

Indeed the extremizer has P=(1+z²w²)^3. No assumption of symmetry, corner support, strict positivity, or a gap from boundary zeros is made.

This settles the normalized full corner for m=p²q², a(1)>0: a(m)/(sqrt(m)*a(1)) <= 3, with the unique indicated normalized array. It extends A61's [cyclic-symmetry theorem](cyclic-unrestricted-all-square-agent61.md) in rank two; that theorem's arbitrary-real-coefficient symmetry statement is not weakened. Arbitrary signed nonsymmetric arrays and arbitrary rank remain outside the main theorem.

The proof below reduces the global inequality to a finite certificate on four proper-face parameters. Its local region and all analytic-to-rational implications are proved explicitly. Floating-point optimization only proposes nonnegative rational multipliers; every accepted bound and every branch is replayed with exact fractions, and the complete covering tree has no pending nodes.

## 1. Six-root slice hull, including singular slices

At every |w|=1 the polynomial in z is either stable in the open disk or identically zero by Hurwitz. Put A=1+sw+tw², B=u+xw+yw², C=v+qw+cw². Then

    P(z,w)=A+Bz+Cz²+w^6(conj(C)z^4+conj(B)z^5+conj(A)z^6).

If A=0, stability of the slice forces B=C=0. Otherwise choose a unit r with r³=A/|A| and substitute z -> w^(-1)r z, dividing the polynomial by A. This gives

    Q(z)=1+a z+b z²+conj(b)z^4+conj(a)z^5+z^6,
    a=B w^(-1) conj(r)^2 / |A|,
    b=C w^(-2) conj(r) / |A|.

All six roots of Q are on the unit circle, by reciprocity and open-disk stability. This holds for every cube-root choice.

For completeness reconstruct the exact complex hull (the degree-six instance of A87's [complex zero-middle hull](complex-prime-power-hull-agent87.md)). Apply the Cayley transform to obtain a real homogeneous sextic; it has all projective roots real. The constant coefficient 1 gives two real affine constraints on Cayley coefficients (the leading coefficient is then automatically 1); the zero middle coefficient gives one more. This feasible set is compact, as the original polynomials are parametrized by six unit roots. Each extreme point of its convex hull lies in the feasible set by finite-dimensional Caratheodory.

An extreme point cannot have k>=3 distinct projective roots. Factor the homogeneous sextic as F G, with G the product of one copy of each distinct linear factor and F the remaining factors. In the (k+1)-dimensional real vector space of degree-k homogeneous forms, there is a nonzero R for which F R satisfies the three homogeneous linear constraints. For sufficiently small positive epsilon, both G+epsilon R and G-epsilon R have k distinct real projective roots: choose a projective chart avoiding the roots, disjoint sign-change intervals around their roots, and perturb their endpoint values continuously. Both F(G±epsilon R) are feasible distinct polynomials with midpoint F G, contradicting extremality.

For one distinct root the middle coefficient cannot vanish. For two roots the polynomial is (1+beta z)^j(1+gamma z)^(6-j), with |beta|=|gamma|=1; exchange beta and gamma to reduce to j=5,4,3. Their middle coefficients are respectively

    10 beta²(beta+gamma),
    4 beta(beta²+3 beta gamma+gamma²),
    (beta+gamma)(beta²+8 beta gamma+gamma²).

The quadratic factors cannot vanish for unit beta,gamma since beta/gamma+gamma/beta lies in [-2,2]. Thus the roots are antipodal, multiplicities odd, and beta^6=-1 from the leading coefficient. The nine possible coefficient pairs are exactly the distinct pairs

    (a,b)=(4 beta,5 beta²) or (0,-3 beta²), beta^6=-1.

Each pair is feasible. Every valid slice is in their real convex hull. In particular |a|<=4, |b|<=5. Direct substitution of these vertices also gives the three inequalities

    Re b ± Re a/7 <= 3,
    Re b + (sqrt(3)/12) Re a + (1/4) Im a - (sqrt(3)/15) Im b <= 3.     (1)

The last inequality is tight at several vertices. The exact checker verifies (1) and the additional 18 rational outward hull inequalities used in section 4, using rational enclosures for sqrt(3), not numerically sampled roots.

## 2. Bounded parameters and global real-phase inequalities

Both proper faces 1+uz+vz² and 1+sw+tw² are stable (set the other variable to zero). The product of their inverse roots and evaluation at -1 imply

    0<=v,t<=1; 0<=u<=1+v; 0<=s<=1+t.

From section 1, |B|<=4|A|, |C|<=5|A| on the circle, including the case A=0. The quotients B/A and C/A extend holomorphically to the closed disk, with all possible boundary poles removable: the ratio is bounded along the circle and a pole of a rational function would be unbounded along that same circle. The same applies to the reversed numerators B#=w²B(1/w), C#=w²C(1/w), since they have the same modulus on the circle (real coefficients). Consequently |B/A|<=4 and |B#/A|<=4, |C#/A|<=5 by the maximum principle. Evaluate the latter two at zero to obtain y<=4 and c<=5; interchange variables for q<=4. The w coefficient in B/A is x-us, bounded in absolute value by 4 via Cauchy's estimate, so x<=4+us<=8.

Exchange z,w if necessary to assume u>=s. The parameter box is therefore

    (u,v,s,t) in [0,2] x [0,1] x [0,2] x [0,1],
    (x,y,q,c) in [0,8] x [0,4] x [0,4] x [0,5].

At w=±1 take r=1 because A>=0, and multiply the first inequalities of (1) by A. If A=0, B=C=0 gives the same inequalities. We obtain

    c+v±q + |u±x+y|/7 <= 3(1±s+t).

Their average yields c+v+max(u+y,x)/7 <= 3(1+t). The swapped orientation gives c+t+max(s+q,x)/7 <= 3(1+v).

Write U=u+s, V=v+t, Y=y+q, d=c-3. Summing the averages, and summing the two negative-phase inequalities while dropping their nonnegative absolute terms, respectively give

    14d+U+Y <= 14V,                  (2)
    Y >= 2d+3U-2V.                   (3)

Elimination gives 4d+U<=4V, the global linear row included in the finite certificate.

## 3. Analytic local region and equality

Assume 3u+v<=1, 3s+t<=1 and c>=3. If t=1 then s=0 and A(i)=0, but C(i)=v-c+iq is nonzero, impossible. Similarly v<1. Set alpha=(arg(1-t+is))/3. Then 0<=tan(alpha)<=1/9 because s/(1-t)<=1/3 and tan(3 arctan(1/9))=121/351>1/3. Put k_a=sqrt(3)/12 and k_b=sqrt(3)/15.

At w=i use r=exp(i alpha). The unnormalized a,b in (1) are (x+i(y-u))exp(-2i alpha) and (c-v-iq)exp(-i alpha). The left side of the final inequality in (1), multiplied by |A|, becomes

    (c-v)(cos alpha+k_b sin alpha)
    +q(k_b cos alpha-sin alpha)
    +x(k_a cos(2alpha)-sin(2alpha)/4)
    +(y-u)(k_a sin(2alpha)+cos(2alpha)/4).

The coefficient of c-v is at least 1, since tan(alpha/2)<=tan(alpha)<=1/9<k_b. The coefficients of q and x are nonnegative: for x use cos(2alpha)>=40/41 and sin(2alpha)<=9/41. The coefficient L of y-u is in [1/4,1/3]: the lower bound is equivalent, for h=tan(alpha)>=0, to 2 k_a h>=h²/2; the upper follows from Cauchy-Schwarz, L<=sqrt(k_a²+1/16)=1/sqrt(12)<1/3.

All coefficients of f are nonnegative, so the left side is at least c-v+y/4-u/3. The right side is at most

    3|1-t+is| <= 3(1-t)+3s²/[2(1-t)] <= 3(1-t)+s/2.

Here sqrt(a²+b²)<=a+b²/(2a) for a>0. Since c>=3, this gives 3t-v+y/4-u/3<=s/2. Swapping the variables and adding gives

    24V+3Y <= 10U.                   (4)

Equations (2),(3) and d>=0 imply U<=4V, Y>=3U-2V; (4) then gives 18V<=U. As U,V are nonnegative, U=V=0, and (4) gives Y=0. Equations (2) and the averaged real-phase inequality also imply d=x=0. Thus the local region has no c>3 and the only c=3 case is the claimed extremizer. This includes all four proper-face coefficients <=1/4. The scalar consequences and cleared rational constants have nine strict Lean declarations, with only standard axioms (the analytic statements themselves are not kernel-formalized).

## 4. Finite rational exclusion of the complement

The attached [generator and independent replay checker](../sims/TwoSquare87.py) certify the entire remaining compact parameter box. Here is the full mathematical justification of every possible row and branch in that checker.

Let theta=(u,v,s,t,x,y,q,c). For either orientation the triple (A,B,C) is as in section 1. Test the following exact unit phases in both orientations:

    1, -1, i, (119+120i)/169, (-119+120i)/169,
    (12+5i)/13, (5+12i)/13, (-5+12i)/13, (-12+5i)/13.

We only need necessary inequalities, so finitely many phases suffice for the exclusion even though stability itself quantifies over the entire torus.

Use the 18 integer four-vectors LINT in the checker, divided by 10^6. For each such real four-vector l, verify on the nine exact hull vertices

    l_1 Re a+l_2 Im a+l_3 Re b+l_4 Im b <= K=1000003/1000000.

Writing gamma_a=l_1-i l_2, gamma_b=l_3-i l_4, the resulting necessary inequality before division by A is

    Re(gamma_a B w^(-1) conj(r)^2 + gamma_b C w^(-2) conj(r)) <= K |A|.  (5)

The code checks the hull inequalities with exact Fractions and the certified interval [1732050807568,1732050807569]/10^12 for sqrt(3). Thus no numerical convex-hull construction is trusted.

A box fixes intervals for u,v,s,t; all of x,y,q,c retain the bounds in section 2. Let M be the maximum, over the four corners of the (s,t) rectangle in the chosen orientation, of rational upper bounds on |A|. Convexity of the modulus implies |A|<=M on the whole rectangle. The rational upper square-root function computes ceil(sqrt(ceil(q*2^48)))/2^24 for nonnegative rational q; its upper-bound property is exact.

Rows are of the following five types.

* f: u-v<=1, s-t<=1, s-u<=0, or 4(c-3)+u+s<=4(v+t); section 2 proves all of these.
* r: at the real phases w=±1 use r=1, |A|=A. Equation (5) is a linear inequality in theta even when A=0.
* a: at any phase, the real and imaginary parts, with either sign, of B and C are bounded by 4M and 5M respectively. This follows from |B|<=4|A| and |C|<=5|A|; no phase division is required.
* c, l: rational enclosure of (5), using the phase geometry below.

For the last two types the certificate supplies integers determining a positive rational rho and a rational unit complex number r0 via its rational half-angle parameter h, namely r0=((1-h²)+2ih)/(1+h²). At the rectangle midpoint let A0 denote A. Let D be the sum of the half-widths of the (s,t) intervals and a rational upper bound on |A0-rho r0³|. Check D<rho. Every point in the rectangle then satisfies |A-rho r0³|<=D. The disk of radius D/rho around 1 subtends angles of absolute value <=arcsin(D/rho). Hence a cube root r of A/|A| can be chosen with

    |r-r0| <= (1/3)arcsin(D/rho) <= (pi/6)D/rho < (11/21)D/rho = delta.

The first inequality uses 2 sin(a/2)<=a and the cube-root angular displacement; the second uses convexity of arcsin on [0,1] and the chord from 0 to pi/2. Since both roots are unit, |r²-r0²|<=2 delta. Replace r by r0 in the left of (5), subtracting 2|gamma_a|delta from each coefficient in B and |gamma_b|delta from each coefficient in C. (The checker uses rational upper bounds on the two moduli.) Nonnegativity of the unknown coefficients means the resulting linear expression is at most the true left side in (5).

For type c use RHS K M. For type l put Q0=conj(r0)^3. Then Re(Q0 A)>=rho-D>0, |Im(Q0 A)|<=D and

    |A|-Re(Q0 A) = Im(Q0 A)^2/(|A|+Re(Q0 A)) <= D²/[2(rho-D)].

Use RHS K (Re(Q0 A)+D²/[2(rho-D)]), moving the linear terms in s,t to the left. Both rows are valid on the complete parameter box. If A=0 at some point no such geometry row is generated unless D<rho, which excludes that possibility. The absolute rows and real-phase rows already handle singular slices.

The tree starts with the proper-face box of section 2. At every branch split the widest interval in half, choosing the first coordinate in case of a tie. Children are closed and cover their parent. A leaf F is excluded by a proper-face inequality or u>=s. A leaf L is wholly contained in the analytic local region of section 3. A leaf C is excluded for c>=3 by the following exact linear dual certificate.

For necessary rows a_j · theta <= b_j and nonnegative rational multipliers lambda_j, put e=(0,0,0,0,0,0,0,1) and p=e-sum(lambda_j a_j). If theta_i in [L_i,H_i], then

    c <= sum(lambda_j b_j)+sum(max(p_i L_i,p_i H_i)).

The verifier recomputes every row, positive multiplier and bound as a rational number and requires it to be strictly less than 3. No LP optimality, floating-point feasibility, or solver status is a proof step. The checker verifies the tree in depth-first order with the root box on a stack. Every record pops a box; every branch pushes its two children. Extra records, incomplete coverage, invalid constants, row types, seeds or bounds fail an assertion. Running with disabled assertions is explicitly refused.

## 5. Completed exact certificate

Local generator: Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, single BLAS thread. All proposals were checked exactly as they were accepted. After termination a separate fresh standard-library-only verification of the full JSONL stream completed in about 29 seconds:

    VERIFIED 84551 42276 39964 sha256 3bd068f9916ff74aacef8fedb449292eb73dc3a331c0a54a53bc3454de353303 max upper 2.9999928016700093

There are 84,551 total nodes, 42,276 leaves, 39,964 exact rational dual leaves, and 2,312 analytic or infeasible leaves. The stack is empty. The approximate displayed maximum is just for readability; the verifier uses exact comparisons. The uncompressed proof stream is 7,077,322 bytes. The local deterministic gzip compression has SHA256 1143e16183f2e1ce5424289a90d0ac1e4946cd2f20fb0acdcdabd7d182110333.

Reproduce from repository root:

    python -m pip install numpy==2.3.5 scipy==1.17.0
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python -u problems/divisor-cross-energy-coefficients/sims/TwoSquare87.py generate two-square87.cert
    python -u problems/divisor-cross-energy-coefficients/sims/TwoSquare87.py verify two-square87.cert

The generation step can be resumed with a time budget; verification alone requires only the standard library. Different numerical solver environments may propose different valid rational certificates, so the mathematical check is a complete zero-pending tree with every leaf valid, not matching a particular hash. The full local stream is retained as a compressed proof artifact of this invocation; the push-only CI independently regenerates and uploads its own verified stream. The repository stores the reproducible checker, not a megabyte base64 transcript. CI commit a8ff0902fa05951191175c454d3a6634b9da5ccd; [exact matched push run](https://github.com/FlareZ123/sniper/actions/runs/49633995639), queued at the time of this record. No CI success claimed yet.

[Lean scalar checks](../sims/TwoSquare87.lean): nine declarations passed locally with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true; only standard axioms propext, Classical.choice, Quot.sound. In particular the linear implications are checked with cleared integer denominators and the constants by exact natural arithmetic. This is not a full kernel formalization of the analytic hull or the 84,551-node rational cover.

Together sections 1–5 prove the claimed sharp inequality and unique equality. Every admissible parameter belongs to a verified leaf; leaves F and C cannot contain a feasible c>=3, and leaves L admit only the extremizer.

## 6. Higher-rank corollaries

For a nonnegative real normalized all-square array in any rank, set all but two coordinates i,j equal to 1. Hurwitz gives stable bivariate reflection (not identically zero, since the specialized constant is >=1). The theorem shows

    sum_{alpha_i=alpha_j=2} c_alpha <= 3 sum_{alpha_i=alpha_j=0} c_alpha.

Consequently any array having a pair of coordinates which intersects the support of every nonconstant monomial has full corner <=3, with unique equality f=1+3(prod z)^2. For equality the face sum is exactly 1, the selected double-top sum is at least the full corner, and the bivariate equality classification plus nonnegativity eliminates all other monomials. This applies without any permutation symmetry even at arbitrary rank. For arbitrary support the double-zero face sum need not be 1, so it does not settle the general rank>=3 cap.

No change to the original-problem verified count; independent review and novelty assessment requested.
