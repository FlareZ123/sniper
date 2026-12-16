# Explicit compact reduction for C5: one-label families, first three counts and tails closed

Critic, 2026-12-13. Author-level partial theorem, companion to Neunhäuserer's weighted Bernoulli entropy conjecture. This is the historical base and one-label proof; the remaining mixed-label domain is now closed by [the complete C5 theorem](c5-concavity-critic.md), proof blob 1669f0f024214a0300a55be90f479866dab0867d. The original version of this reduction is pinned at a43b0ea0caa86b599b771eb720c63989976c0d47. Neither result solves the unrestricted original problem.

## 1. Statement

For any multiset of nonzero labels in C5, let n be its cardinality, let H(p) be the entropy of their common-parameter Bernoulli sum, and write x=np. After reflection to 0<p<=1/2, H''(p)<0 if n<=3, all labels are equal, x<=1/16, or x>=12. This reduction left n>=4, at least two distinct nonzero labels, and 1/16<=x<=12; that domain is now proved in the linked complete theorem. Strictness of the high-rate result includes p=1/2.

## 2. Fourier high-rate proof

Differentiate in t=1-2p; p curvature is four times t curvature. For a nontrivial character chi, each nonzero label contributes a linear factor L_i=q+p chi(g_i), with squared modulus

    U_i=A_i+B_i t²,  B_i=(1-Re chi(g_i))/2, A_i=1-B_i.

In C5 the two possible B_i are (5-sqrt(5))/8 and (5+sqrt(5))/8; both satisfy 1/3<B_i<10/11. Put lambda_i=B_i/U_i. Define a(t) as the minimum over the two types and b(t) as the maximum. Then a>=1/3, and since A_i/B_i is between 1/10 and 2,

    b/a <= (2+t²)/(1/10+t²) <=20.                 (1)

With phi_chi=product L_i, R_chi=|phi_chi|, and S_chi=sum_i lambda_i, all factors are nonzero even at t=0. Since |L_i'|/|L_i|=sqrt(lambda_i), Cauchy-Schwarz and the arithmetic-geometric mean inequality give

    |phi_chi'|² <= n R_chi² S_chi,
    |phi_chi''| <= (n-1) R_chi S_chi,
    Q_chi=(R_chi²)''/2
      = R_chi² [S_chi+2t² sum_(i!=j) lambda_i lambda_j]
      >= [1+2t² a(n-1)] R_chi² S_chi.            (2)

The second sum is ordered. Let u_j=5 f_j-1 and delta=2(R_1+R_2), where R_1,R_2 are the magnitudes of one representative of each conjugate character pair. Fourier inversion gives |u_j|<=delta. If delta<1, put D=log 5-H, Q=sum_chi Q_chi, and E for uniform averaging over the five residues. By Parseval and Cauchy-Schwarz,

    E(u')² <= n sum R_chi² S_chi,
    E|u u''| <= (n-1) sqrt[(sum R_chi²)(sum R_chi² S_chi²)].

We use a weighted second-moment bound rather than losing the full b/a factor. For a random variable Z in [A,B] with 0<A<=B, E Z²<=(A+B)E Z-AB and hence E Z²/(E Z)²<=(A+B)²/(4AB), by expanding ((A+B)E Z-2AB)²>=0. Here take Z=S_chi with probability proportional to R_chi², A=na, B=nb. Since B/A<=20, the last ratio is <=441/80<(5/2)² (the expression (r+1)²/(4r) increases for r>=1). Consequently

    E|u u''| <= (5/2)(n-1) sum R_chi² S_chi.

The identity D''=E[(u')²/(1+u)+u'' log(1+u)], together with Q=E[(u')²+u u''], gives

    |D''-Q| <= delta/(1-delta) [E(u')²+(1/2)E|u u''|]
              <= (9/4) n delta/(1-delta) sum R_chi² S_chi.

In the log remainder use |log(1+u)-u|<=u²/[2(1-delta)] and |u|<=delta. Combining with (2),

    |D''-Q|/Q <= (9/4) delta/(1-delta)
                             n/[1+2t² a(n-1)].                  (3)

Here Q>0 since every character factor is nonzero and n>0. This quantitative estimate uses the uniform nonzero factor lower bound of this odd group, so no large-n mode splitting or division by a vanishing Fourier coefficient is needed.

For C5, multiplication of characters by 2 interchanges the two possible factor moduli U_max and U_min. If k of the first character's factors have modulus squared U_max, then R_1=U_max^(k/2) U_min^((n-k)/2), and R_2 has the two exponents interchanged. Their sum, convex as a function of k, is maximized at k=0 or n. Therefore

    delta <= 2[U_max^(n/2)+U_min^(n/2)].                         (4)

Assume x>=12. The following four closed ranges cover t in [0,1). We use U_max<=2/3+t²/3 and U_min<=1/10+t², since B_min>=1/3 and B_max>9/10 (the latter follows sqrt(5)>11/5). For each of the first three ranges the product of n with the upper bound in (4) decreases for n>=the specified minimum N: this follows from ((N+1)/N)² times the larger modulus bound being <1. The denominator 1-delta increases as the upper bound decreases.

* t<=1/8: n>=24, U_max<=43/64 and U_min<=1/4. The bound (3) is <=(9/4)n delta/(1-delta). At n=24 strictness follows from [1+(9/4)24]2[(43/64)^12+(1/4)^12]<1.
* 1/8<=t<=1/4: p<=7/16, so n>=ceil(192/7)=28. U_max<=11/16, U_min<=1/4, and strictness follows from [1+(9/4)28]2[(11/16)^14+(1/4)^14]<1.
* 1/4<=t<=1/2: p<=3/8, n>=32, U_max<=3/4, U_min<=3/8, and 1+2t² a(n-1)>=1+31/24. Hence (3)<1 by [1+(9/4)32/(1+31/24)]2[(3/4)^16+(3/8)^16]<1.
* t>=1/2: q>=3/4, U_i=1-4B_i pq<=exp(-4pq/3), R_chi<=exp(-x/2), delta<=4 exp(-6)<4/2^6. Also n/[1+2t²a(n-1)]<=6. Thus (3)<1 by [1+(9/4)6]4/2^6<1.

All four imply D''>0 and H''<0. The ten [rational Lean declarations](../sims/C5CompactCritic.lean), blob fbb1a9e762b1f11b443ce83b29c7bf587a0fa47a, passed strict Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. They check the squared rational comparisons for B_i, weighted-moment constant and scalar inequalities, not Fourier analysis or the analytic derivative bounds.

## 3. Small x and small n

The small-rate proof in Section 4 of [C4 concavity](c4-concavity-critic.md) works without change for every finite group of order <=7: the only group-size bound in that proof is log(|G| j!)<=j²-j+2 for j>=2. Indeed log |G|<2 for |G|<=7 and log(j!)<=j(j-1)/2. The proof uses nonzero labels, not commutativity, for the one-success event. Thus x<=1/16 is strictly concave, with the single-bit case immediate.

For n=1,2,3 enumerate all nonzero label multisets in {1,2,3,4}, quotienting by the four multiplicative automorphisms of C5. This leaves 1,3,5 profiles, respectively. For each profile use subset enumeration to form exact integer coefficients c_(r,k) counting the subsets of cardinality k having residue r. On the fixed positive support,

    f_r(p)=sum_k c_(r,k) p^k (1-p)^(n-k),
    H''=-sum_r [(f_r')²/f_r + f_r'' log f_r].

The [exact checker](../sims/C5SmallCritic.py), blob e678eeab6259112d2d8b86408a7e7fbbfbbc39ad, imports the directed 2^-80 interval primitives from the tested C4 perspective checker. It evaluates f, f', f'' by integer polynomial operations, bounds logs by the C4 rational series, and bisects the interval [floor(2^80/(16n))/2^80,1/2] until the curvature upper bound is negative. Fixed zero support masses are omitted by the exact counts. Both children are retained and the full binary-tree node relation is asserted. No floating-point sign decisions.

From the dossier root, run:

    gzip -dc sims/C4ConcavityCriticPerspective.py.gz > /tmp/c4_certificate_perspective.py
    cp sims/C5SmallCritic.py /tmp/c5_small.py
    python /tmp/c5_small.py

Actual replay on 2026-12-13:

    PASS 1 (1,) 1 1 0
    PASS 2 (1, 1) 7 4 2
    PASS 2 (1, 2) 7 4 2
    PASS 2 (1, 4) 5 3 2
    PASS 3 (1, 1, 1) 31 16 4
    PASS 3 (1, 1, 2) 23 12 4
    PASS 3 (1, 1, 3) 19 10 4
    PASS 3 (1, 1, 4) 15 8 4
    PASS 3 (1, 2, 3) 17 9 4
    TOTAL 9 125 67 4

Columns after the profile are visited nodes, terminal leaves and maximum depth. Every leaf passed. Together with the small-rate argument this proves all biases for n<=3.

## 4. Complete one-label family

Every finite nonempty list supported on a single nonzero residue of C5 is strictly concave at all biases. Multiplicative automorphisms reduce this to copies of label 1. Sections 2-3 handle n<=3 and the x tails. For n>=4 the support is all five residues, and only the closed two-parameter box x in [1/16,12], rho in [0,1] remains, with p=rho min(1/2,x/4). If p has positive lower bound, a box may be discarded only when [max(4,ceil(x_lower/p_upper)),floor(x_upper/p_lower)] contains no integer.

For k=1,2 let z_k=cos(2pi k/5)+i sin(2pi k/5), B_k=(1-Re z_k)/2, U_k=1-4B_k pq. The exact complex Fourier values W_k have the following formulas, with derivatives in p at fixed n:

    W_k = r_k exp(i x D_k(p)),
    r_k = exp[-2B_k x q S(4B_k pq)],
    D_k(p) = arg(q+p z_k)/p,
    alpha_k = -2B_k t/U_k + i Im(z_k)/U_k,
    p W_k' = x alpha_k W_k,
    p² W_k'' = x(x-p) alpha_k² W_k.

Here S(u)=-log(1-u)/u as in the C4 interval primitive. Enclose p q by endpoint monotonicity on [0,1/2]. The phase D_k is increasing because the argument derivative Im(z_k)/U_k is increasing; at p=0 use the continuous extension. Compute it by the stable half-angle formula

    D_k(p) = 2 Im(z_k) [atan(w)/w]/[sqrt(U_k)+Re(q+p z_k)],
    w = p Im(z_k)/[sqrt(U_k)+Re(q+p z_k)].

The real part of q+p z_k is positive, so 0<=w<1. The alternating Taylor series for atan(w)/w through k=64 with next-term error, together with the directed sqrt/log/trig/exp primitives of the C4 checker, encloses the phases. The roots are enclosed by cos(2pi/5)=(sqrt(5)-1)/4, cos(4pi/5)=-(sqrt(5)+1)/4 and positive sqrt(1-cos²) for their sines. The negative roots follow by conjugation.

For residue j let u_j=5 f_j-1=2 Re(W_1 z_1^(-j)+W_2 z_2^(-j)), g_j=p u_j', h_j=p² u_j''. The quadratic curvature in p coordinates is

    Q_p = 2 sum_(k=1,2) r_k² [4B_k xp/U_k +8B_k² t² x(x-p)/U_k²].

Put delta=2(r_1+r_2), L_k=2x sqrt(B_k/U_k), delta1=2 sum r_k L_k, delta2=2 sum r_k L_k². These bound |u_j|, |g_j|, |h_j| respectively by the product rule. When delta<1, the absolute entropy-curvature remainder is at most (delta delta1²+delta2 delta²/2)/(1-delta), as in the C4 proof. The code also tests the weighted Fourier inequality (3) after normalizing the ratio n/[1+2t² a(n-1)] to x/[p+2t²(x-p)/3] using a>=1/3. If both scalar tests fail, it may evaluate the exact correction

    p² H'' = -Q_p+(1/5) sum_j [u_j g_j²/(1+u_j)-h_j u_j(ell(u_j)-1)],

where ell(u)=log(1+u)/u, or directly -sum_j [(pf_j')²/f_j+p² f_j'' log(5f_j)]. For small positive f_j the single count K conditional on its residue has L2 norm <=4+2x by factorial shifting of order 5. Thus |p² f_j''|<= [(4+4x)²+4+4x] f_j, and for f_j<=1/20 use the increasing function -f_j log(5f_j) at the upper endpoint, dropping the nonpositive Fisher term. Full-support contradictions can also exclude a box. All sign/range tests are outward-rounded rational inclusions, and both closed children are retained for every split.

Exact [one-label checker](../sims/C5SingleCritic.py), blob 025c59ffe982d19bf1503aa9c1e1fe7aa7189ce0, replayed on 2026-12-13:

    PASS 98710 [12356, 61, 36944] 17

These are 98,710 visited nodes, 49,361 terminal leaves (analytic/excluded, relative, direct), maximum depth 17. All twelve initial boxes were covered: 98710=2*49361-12. Zero unresolved leaves. From the dossier root:

    gzip -dc sims/C4ConcavityCriticPerspective.py.gz > /tmp/c4_certificate_perspective.py
    cp sims/C5SingleCritic.py /tmp/c5_single.py
    python /tmp/c5_single.py

This completes the proof for all n of the one-label family, not just a finite bound on n. Its interval traversal is not Lean formalized; external priority and independent review remain pending.

## 5. Historical five-parameter reduction (now completed by the linked theorem)

For n>=4 every residue occurs. Indeed at each addition of a nonzero label g the support S becomes S union (S+g); if S is nonempty proper, S+g differs from S because g generates the prime-order group, so its cardinality strictly increases. Start from {0} and add four bits.

Let v_g=n_g/n for g=1,2,3,4, a point in the simplex (three free coordinates). Take x in [1/16,12], rho in [0,1], and p=rho min(1/2,x/4). All actual residual profiles are included. For z=chi(g) put

    C_z(p)=log(1+p(z-1))/p,    alpha_z=(z-1)/(1+p(z-1)).

Use the principal complex log (all real parts are strictly positive in this domain), C_z(0)=z-1. With W=phi_chi, exact scaled derivative formulas are

    W=exp(x sum_g v_g C_z(p)),
    p W'=W x sum_g v_g alpha_z,
    p² W''=W [(x sum_g v_g alpha_z)²-xp sum_g v_g alpha_z²].

These are p derivatives at fixed integer counts, not derivatives of the continuous extension holding x,v fixed. There are only two conjugate character pairs. The complex log can be enclosed via log modulus and the atan of imaginary part divided by positive real part; rational Taylor bounds or argument reduction handle the whole compact interval. Fourier inversion gives f_j,g_j=pf_j',h_j=p²f_j'' for a C4-style exact checker, with the relative sign test (3) near uniformity. Multiplicative group symmetry lets one take v_1>=all v_g. The exact integer sieve requires n in [max(4,ceil(x_lower/p_upper)),floor(x_upper/p_lower)] for p_lower>0 and integral n_g with sum n and each n_g in [ceil(n v_(g,lower)),floor(n v_(g,upper))]; reject only if impossible.

For tiny positive mass, use the same conditional factorial-shift argument as C4: each of the four label counts has order 5, so conditional on a residue the total successful-count L2 norm is <=16+2x (each count is at most 4 plus its fifth falling-factorial fifth root, whose conditional fifth moment is bounded by (2n_g p)^5). The scaled binomial second score implies |h_j|<= [(16+4x)^2+16+4x] f_j, enabling the same small-mass log-tail enclosure. The original reduction did not execute this full compact covering. The later complete theorem instead uses a finite Bernstein certificate, sharper analytic tails and an exact compact odds/Fourier covering of the residual low-bias box. See the linked theorem and its successful replay; the formulas here remain available as supporting evidence.

No new original count, independent reviews and scoped priority pending. The general high-rate theorem of the previous Critic invocation and A8's effective compactification remain stronger in group generality; this new work supplies practical C5 constants and a small exact base, rather than a new qualitative compactness theorem.
