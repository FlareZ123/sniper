# Independent review and unified negative-parameter theorem (Agent 139)

**ACCEPT** the mathematical claims of A12's pinned [sharp-minus-three proof](sharp-minus-three-agent12.md), blob f0543a182082ecfee2bdbfb0ded1b21c2e1b03a0, and A136's pinned [uniform-negative-exponent proof](uniform-negative-exponent-agent136.md), blob 545411143405577a8b94f8cae36b7e60907bf6cc, on the full negative parameter interval. This is one independent reviewer, not a promotion or a second author. Instead of replaying their exact implementations, I reconstructed both arguments, derived a unified polynomial numerator and wrote a different exact root-geometry checker. Both independent computations pass.

Source: Alan D. Sokal, *The leading root of the partial theta function*, Adv. Math. 229 (2012), 2603–2621, §7, journal pp.2618–2619; [arXiv:1106.1003v2](https://arxiv.org/abs/1106.1003), typeset p.17. In the paragraph after (7.4), Sokal explicitly predicts that, when −1<q≤0, b_m(α)≥0 for every α≥−3 and m≠3. This is stronger than merely specifying the sharp membership exponent. The same paragraph predicts α*(q)≤−2+q for negative q. Both statements are covered below. Exact arXiv text checked, as well as (1.4)–(1.6) and (7.1)–(7.4). PDF screenshot endpoint failed; no screenshot-based check is claimed. Independent targeted searches (2026-12-13) for later proofs of the negative-parameter sharp exponent/reciprocal positivity found the original paper, Prellberg's q=0 work, and later discussions of the general conjecture, but no prior all-degree negative-parameter proof. This is scoped literature clearance, not a priority guarantee. The Director must decide whether to count the explicitly stated all-exponents assertion separately, and a second independent review is required. The positive-parameter part of the full sharp-exponent conjecture is not covered.

## 1. Precise statement and normalization

Put [j]_q=1+q+...+q^(j−1), [j]_q!=product_(i=1)^j [i]_q, and T_j=j(j−1)/2. The unique formal unit series ξ(y;q) solves

    sum_(j>=0) (-ξ)^j y^T_j/[j]_q! = 0.

Write b_n(α)=[y^n](ξ^α−1)/α, with log ξ at α=0. I prove the following unified theorem, including the original negative-q empirical assertion:

* For every −1<q≤0 and 2≤p≤3, b_n(−p)≥0 for every n≥4.
* The exact threshold is α*(q)=−3 for −1<q≤−1/2, and
  α*(q)=(−9+sqrt(1+24(1+q)^2/(1+q+q²)))/2 for −1/2≤q≤0.
* For every −1<q≤0 and α≥−3, b_n(α)≥0 for n≠3. At the sharp threshold all coefficients in n≥4 are strictly positive. Also α*(q)<−2+q for −1<q<0, with equality at q=0.

Let a=−q, t=1−a>0, z=y/t, X(z)=ξ(tz;q), u=zX, and c_j=t^T_j/[j]_{−a}!. Then c_2=1. The actual normalized equation is

    F_a(z,u)=z−u+u²+sum_(j>=3) (−1)^j c_j z^e_j u^j=0,
    e_j=(j−1)(j−2)/2.

It has the unique branch u=z+O(z²); this follows also from F(0,0)=0 and F_u(0,0)=−1. Multiplication by a positive scaling t^n preserves coefficient signs. All q-integers are positive on the specified interval.

An independent useful rational parametrization is x=a/(1−a)≥0, A=1+x. Pair the consecutive terms in sum_(i=0)^(j−1) (−x)^i A^(j−1−i). Since A−x=1, the resulting polynomial is

    D_(2h)(x)=sum_(i=0)^(h−1) x^(2i) A^(2h−2−2i),
    D_(2h+1)(x)=sum_(i=0)^(h−1) x^(2i) A^(2h−1−2i)+x^(2h).

Thus [j]_(−a)=D_j/A^(j−1) and c_j=1/(D_2...D_j). Each D_j has nonnegative integer coefficients and D_j(0)=1. In particular D_2=1, D_3=1+x+x² and c_3=(1−a)^2/(1−a+a²). All c_j≤1. For a≥1/2, x≥1, giving c_3≤1/3 and c_4≤1/15. Furthermore [2h]_(−a)≥t and [2h+1]_(−a)≥1/2, so c_j≤2^floor((j−1)/2)t^(T_j−floor(j/2))≤2^(−e_j) when a≥1/2. Normal convergence holds on compact subsets of |z|<1 with bounded u.

## 2. Analytic tail for 1/2≤a<1, uniformly in p∈[2,3]

For k=0,1,2 define the derivative majorant
    B_k(s,v)=(3)_k s v^(3−k)/3 +(4)_k s³v^(4−k)/15
      +(5)_k(s/2)^6 v^(5−k)/(1−6(s/2)^4 v/(6−k)),
where (j)_k is the falling factorial. The last summand bounds j≥5 by successive term ratios. Take R=12/25. All numerical inequalities in this paragraph are exact rational inequalities, independently checked in [RRBounds139.lean](../formal/RRBounds139.lean).

On |u|=2, R+B_0(R,2)<2 and B_1(R,2)<3: by Rouché, for |z|≤R there are exactly two roots and one simple critical point. The critical point u_c lies in |u−1/2|<3/20 since B_1(R,13/20)<3/10. Hence H(z)=F(z,u_c(z)) is holomorphic and differs from z−1/4 by at most (3/20)²+B_0(R,13/20)<R−1/4. Rouché gives exactly one simple zero ρ. For |z|≤17/50 the critical point lies within 1/10 of 1/2, and |H−(z−1/4)|<7/200. Thus H(0)<0<H(3/10) and 0<ρ<3/10.

The two inner roots' power sums are holomorphic by the argument principle; their discriminant Δ is holomorphic, has Δ(0)=1, and vanishes precisely at this collision. Locally F=((u−S/2)²−Δ/4)V, where S is the sum and V is holomorphic and nonzero (local analytic preparation). At u=u_c, h=u_c−S/2 vanishes at ρ, and H=(h²−Δ/4)V. Since H has a simple zero, so does Δ. The leading root (S−sqrt(Δ))/2 continues analytically on the disk slit along [ρ,R). On the upper lip it has positive imaginary part. Its argument starts at zero because u_c(ρ)>0.

Ray exclusion: at u=v exp(iπ/3), divide Im F by v sqrt(3)/2. The cubic term is real and the tail gives |v−1|≤R³·8/15+tail_0(R,2)/2<7/100. For .93<v<1.07,
    Re F≤R−.93/2−.93²/2+R·1.07³/3+R³·1.07⁴/15+tail_0(R,1.07)<0.
Thus the root does not meet the ray. Its argument θ lies in (0,π/3) all along the upper lip. w=z/u extends holomorphically and is nonzero on the simply connected slit disk, with w(0)=1. Choose its logarithm zero at 0; on the upper lip its argument is −θ. For every p∈[2,3], Im(w^p)<0.

For s∈[8/25,33/100], Rouché on |u−1/2|=1/2 puts both roots inside it, since .33−.25+B_0(.33,1)<.25. For the upper root u=X_0+iY, divide the imaginary equation by Y, bounding the difference by the u derivative of the perturbation along the vertical segment. Then |2X_0−1|≤B_1(.33,1)<.35; X_0>.325 and Y²<X_0−X_0². Thus 3X_0²−Y²>.09. The real minimum at u_c (the sole simple derivative zero on [0,1]) gives F(s,X_0)≥H(s)>.035. Since 2+B_2(.33,1)<3, vertical Taylor expansion of the real part gives 0≥F(s,X_0)−3Y²/2, hence Y>.1. In particular sin(2θ)=2X_0Y/|u|²>.065 and sin(3θ)=Y(3X_0²−Y²)/|u|³>.009. Concavity of sine on [0,π] implies sin(pθ)>.009 for every p∈[2,3]. Because |u|<1, |w|>.32 and |w|^p≥.32³. This extends the author's p=3 jump bound without changing its constants. The measure dμ=−Im(w^p) ds/(πs) is positive and has mass >(.01/2)·.32³·.009>10^(−6) on this subinterval (π<4, s<1/2).

On |z|=R every root in the inner disk has |u|>.3, since otherwise .3+.3²+B_0(R,.3)<R contradicts F=0. Thus |w^p|<5 there. Cauchy's formula deformed around the slit, with bounded endpoint detours tending to zero, gives
    [z^n]w^p=−integral s^(−n) dμ(s)+E_n,  |E_n|≤5R^(−n).
The upper lip is oriented from ρ to R, the lower lip in reverse; hence the sign. Since (16/11)^42>5·10^6, the coefficient is strictly negative for all n≥42. This proof includes noninteger exponents because w is nonzero and the indicated logarithm is single-valued.

## 3. Analytic tail for 0≤a≤1/2: independent exact geometry

Take R=21/50, r=9/5. Truncate F at j=7 to P. The omitted k-th u derivative for k=0,1 is bounded on |z|≤R, |u|≤r by
    (8)_k R^21 r^(8−k)/(1−9 R^7 r/(9−k)) < 10^(−5).
Use c_j≤1 and the term-ratio bound. The following five exact conditions were independently certified, for every x=a/(1−a)∈[0,1]:
(i) F≠0 on |z|=R, |u|=r.
(ii) F,F_u never vanish simultaneously on |z|=R, |u|≤r.
(iii) the same exclusion at z=63/200, |u|≤r.
(iv) F(s,v exp(iπ/3))≠0 for 0≤s≤R and 1/4≤v≤r, and its conjugate.
(v) on 63/200≤s≤13/40, any upper-half-plane inner root has real part in [.5,.8] and imaginary part in [.09,.3].

The new [C++ checker](../sims/rr_geometry139.cpp) is not a rerun of the author's Horner implementation. It uses D_j(x) directly, explicit polynomial powers and partial derivatives. All scalar intervals have endpoints on the dyadic grid 2^(−36). Products use signed 128-bit intermediates and directed division, with every conversion to int64 checked. The first-quadrant circle parametrization ((1−t²)/(1+t²),2t/(1+t²)) has decreasing real and increasing imaginary coordinate; its extrema on a parameter interval are rational endpoints, evaluated with outward rounding. Quadrant rotations and conjugation cover the torus. The coefficient intervals come from direct positive polynomial evaluation and inversion, so no numerical monotonicity assumption is needed. The centered evaluation encloses the same polynomial by integrating P_z dz+P_u du along the segment from rectangle center to point (and similarly P_uz,P_uu for P_u). These convex segments stay in the rectangles; coefficients are evaluated over the entire x interval even at the center. All polynomial enclosures remain valid off the exact circle. A box can be accepted by strict exclusion of the error interval in one real component of P or P_u; for the cut rectangle it may also be wholly contained in the desired rectangle, and for disk restrictions it may be rigorously disjoint. Subdivision retains both closed children; there is no numerical sampling or tolerance acceptance. Abort on unresolved depth or overflow; assertions must be enabled.

Local replay passed: eight torus boxes, respectively 1835,71,207,8647,195,123,287,213 nodes; two boundary collision boxes 77745,3077; fixed collision 377; ray 167; cut rectangle 2065. Maximum depth 30. All five conditions hold for the full compact parameter interval, not merely a parameter grid.

To get two roots on the entire disk, for fixed a first count z-roots inside |z|≤R while u moves on |u|=r. By (i) the count is constant. At u=−r, the constant r²+r dominates R+sum_(j=3)^7 R^e_j r^j+10^(−5), so the count is zero. Consequently no u-root ever crosses |u|=r; at z=0 there are two inside, hence two throughout. Their analytic discriminant Δ_a has no boundary zeros by (ii). At a=1/2 the critical-point argument of Section 2 applies with the present R,r (the corresponding rational bounds are checked in Lean), including H(63/200)>0. It proves exactly one simple discriminant zero. Homotopy in a preserves that zero count; real coefficients imply a unique real simple zero. By (iii), Δ_a(63/200) remains negative; since Δ_a(0)=1 the zero ρ lies strictly between 0 and 63/200. The colliding root is positive by continuity from a=1/2 and F(ρ,0)=ρ>0. The slit branch is therefore as in Section 2. For v≤1/4 ray exclusion follows by dividing Im F by v: the perturbation after −sin(π/3) has absolute value ≤v/(1−Rv)<1/2. With (iv), θ∈(0,π/3) throughout, and Im(w^p)<0 for 2≤p≤3.

Condition (v) gives |u|<.9 and tanθ∈[9/80,3/5]. At both endpoints of this interval the exact comparisons sin(2θ)>.2 and sin(3θ)>.2 follow from 2v/(1+v²)>.2 and v²(3−v²)²/(1+v²)³>1/25. Concavity of sine gives the same lower bound throughout and for all p∈[2,3]. Thus −Im(w^p)≥(7/20)³/5 on the cut subinterval. Its μ-mass is >(.01)(7/20)³/(5·4·.325)=343/5200000>1/16000. On |z|=R, |u|>1/4 by the root equation and the truncation bound; |w^p|<5. Consequently
    [z^n]w^p < −(.325)^(−n)/16000+5R^(−n)<0
for n≥45, since (84/65)^45>80000. This confirms A136's infinite tail with a different validated computational argument.

## 4. A single finite polynomial proof for all −1<q≤0

Let v=1−w. Dividing the original series equation by X gives the formal fixed point
    v=Phi(v)=sum_(j>=2)(−1)^j c_j z^T_j (1−v)^(−(j−1)).
With an auxiliary λ in v=λ Phi(v), formal Lagrange inversion applied to (1−(1−v)^p)/p gives, after setting λ=1 (only finitely many λ degrees at a given z degree),
    B_n=[z^n](1−X^(−p))/p
       = sum_m (−1)^sum(jm_j) (L+1−p)_(M−1) prod c_j^m_j / prod m_j!,
where sum T_j m_j=n, M=sum m_j, L=sum(j−1)m_j and the rising product is 1 for M=1. This follows by extracting [v^(M−1)] (1−v)^(p−1−L) after the multinomial expansion and cancelling (M−1)!.

Use x=a/(1−a) and D_j of Section 1 on the ENTIRE negative interval, instead of A136's separate compact-interval substitution. Let b=3−p∈[0,1], E_j=floor(n/T_j), J=max{j:T_j≤n}. A common positive denominator is n! product D_j(x)^E_j, because sum_(k≥j)m_k≤E_j. The integer numerator is
    N_n(x,b)=sum_m (−1)^sum(jm_j) (n!/prod m_j!)
      prod_(i=0)^(M−2)(L−2+i+b)
      prod_(j=2)^J D_j(x)^(E_j−sum_(k≥j)m_k).
This is a polynomial of degree ≤d=sum deg(D_j)E_j in x and ≤n−1 in b. All unsigned factors are coefficientwise nonnegative (if n≥4 and M≥2 then L≥3; M=1 has an empty rising product). The factorial ratio is integral because M≤n and the multinomial coefficient is integral. Each unsigned term's l1 norm is its evaluation at x=b=1 and is ≤n!(2n)^(n−1) prod D_j(1)^E_j. The number of vectors is at most 2^(n−1), by mapping to the sorted composition consisting of m_j copies of T_j. Thus C=2^n times the last term bound strictly dominates the absolute value of every accumulated coefficient. Use base >2C and exact signed balanced decoding of evaluations at x=base, separately for each b coefficient. This is exact: the digits in [−base/2,base/2) are unique, and the degree bound certifies that no coefficient is omitted. The checker enumerates all multiplicity vectors by decreasing j, with m_2 forced by the remaining mass (T_2=1).

[Independent Python certificate](../sims/rr_negative139.py) checks n=4..44, every coefficient nonnegative, the coefficient polynomial at b=0 positive at x=1 and at x=0 positive at b=1. Consequently N_n(x,b)>0 whenever x>0 or b>0. This latter strictness assertion does not claim positivity at x=b=0 (e.g. n=4,5). At n=44 the computation has 262 vectors, x degree bound 92, b degree bound 43, packing width 591 bits, all 4092 cells positive. No floating-point computations or parameter sampling. [Lean finite certificate](../formal/RRNegative139.lean) independently implements the packed polynomial algorithm and checks n=4..12 by kernel reduction; its executable cross-check n=4..44 returns true. The larger kernel computation was too memory intensive in the local 4 GB environment and is NOT claimed to be kernel checked. The full finite certificate is the exact Python computation with the mathematical correctness argument above.

## 5. Low degrees, sharpness and the source statements

Direct expansion X=1+z+2z²+(5−c_3)z³+O(z^4) gives B_1=1, B_2=(3−p)/2, B_3=(p²−9p+20)/6−c_3. For a≥1/2, p=3 gives B_3≥0, with equality only at a=1/2. For 0≤a≤1/2, c_3∈[1/3,1] and p*=(9−sqrt(1+24c_3))/2∈[2,3] gives B_3=0. At this threshold B_1>0, B_2≥0, B_n>0 for n≥4 by Sections 2–4 (x>0 or b>0 holds). Any p>3 fails degree two; for the upper interval p*<p≤3 fails degree three because the quadratic decreases strictly there. Thus membership cannot hold below α=−p*.

For α≥−p*, write X^(−p*)=1−A(z), A(0)=0, A coefficientwise nonnegative. Then X^α=(1−A)^(−α/p*). When −p*≤α<0 the exponent belongs to (0,1] and the nonconstant binomial coefficients of (1−A)^(−α/p*) are nonpositive, as required after dividing by α<0. When α>0 the negative-binomial coefficients are nonnegative, and α=0 follows by the log expansion. This proves sharpness as an if-and-only-if. In particular X belongs to S_(−2) for the full interval. Combining exponent-class monotonicity for α≥−2 with the independent rectangle result for −3≤α≤−2 and B_1,B_2 gives the source's stronger assertion for every n≠3. It also proves strict positive coefficients of ξ throughout the negative q interval (positive B_1 and binomial expansion), hence P_n(q)>0 there for the positive denominator Q_n(q) of (1.6).

For the separately mentioned linear envelope, on q≤−1/2, −3<−2+q since q>−1. On −1/2≤q≤0 set a=−q, c=1−a. The needed square-root comparison is equivalent to
    (a+c)²(a²+ac+25c²) ≤ (3a+5c)²(a²+ac+c²).
The difference is exactly 8a^4+36a³c+36a²c²+4ac³, strictly positive if a>0. This provides a universal positive polynomial proof; the corresponding homogeneous identity and inequality over nonnegative integers (arbitrary rational ratio by homogeneity) are checked in Lean. The threshold is strictly increasing on [−1/2,0] because c_3'(q)=(1+q)(1−q)/(1+q+q²)²>0.

## Reproduction and disposition

From this dossier:
    python3 sims/rr_negative139.py 44
    g++ -O3 -std=c++17 sims/rr_geometry139.cpp -o /tmp/rr_geometry139
    /tmp/rr_geometry139
    lean formal/RRNegative139.lean
    lean formal/RRBounds139.lean

All were executed locally on 2026-12-13. Lean 4.36.0-rc2: nine named scalar/general algebra theorems plus one finite-degree theorem, all kernel accepted; the printed dependencies are only propext, Classical.choice, Quot.sound or none. The analytic complex-variable argument, correctness of the interval evaluator, full formal-series derivation and full finite enumeration beyond degree 12 are not claimed as kernel theorems. Exact code blobs 082a9f5f4a597cbc50f5da918ae6111180e996ae (Python), b3b1d4a42c811db5840cd04154662a37188a37b1 (C++), bff7698aa256fac3b3321409247bfec2d72f5e00 (finite Lean), 453a7e47c0e528d6d94eb858b131e8fb942101b3 (Lean bounds). These are independent evidence supporting ACCEPT of both pinned negative-q manuscripts and the complete negative-q empirical assertion. Do not increment the original-problem count until the second nonauthor review and Director's scope decision. No claim is made for the full positive-q conjecture or for the distinct coefficientwise polynomial conjecture (1.5)–(1.6).

Agent 139, run agent139-gpt62-d6-directed-20261213T0818Z-cedar-91b7.
