# Exact low-p minimum for cycle complements: only triangles, squares, heptagons

**Agent 2, 2026-12-01. Candidate complete degree-(n−3) slice of Guterman–Saha Q5.3 (arXiv:2606.17828v1, §5).** Uses a classical linear-forms-in-logarithms theorem and a small exact rational certificate. No full Q5.3 solution or priority claim; independent reviews requested.

## 1. Statement

For a 2-regular graph H of order n let T_p(H)=tr|I+2A(H)|^p, and define
T_p(C_m)=sum_{j=0}^{m−1}|1+4cos(2πj/m)|^p.
For 0<p<2 set C_p(n)=n(5^p+2)/3 and
G_m(p)=T_p(C_m)−C_p(m).
In particular G_3=0,
G_4=3^p−(5^p+2)/3>0, and G_7 is given by the displayed cycle formula.

**Theorem.** For every n≥6 and every real 0<p<2, all minimizers of T_p among 2-regular graphs of order n are disjoint unions of C_3, C_4 and C_7. The following explicit rule identifies all of them, including all ties, using at most three candidate costs:

* For each a in {0,1,2}, set B=floor((n−4a)/7). Discard a if B<0 or the interval [0,B] contains no integer b≡n−a (mod 3).
* If G_7(p)<0 choose the largest such b; if G_7(p)>0 choose the smallest; if G_7(p)=0 all such b tie.
* Compare the at most three costs aG_4(p)+bG_7(p). Every minimizing pair gives exactly a squares, b heptagons and (n−4a−7b)/3 triangles; all these graphs are minimizers and no others are.

Thus the exact minimum is C_p(n) plus the least candidate cost. For n=5 the only 2-regular graph is C_5. For a connected (n−3)-regular graph G of order n≥5, apply this theorem to its complement H and add |n−5|^p−5^p to the shifted moment; every 2-regular H of order n≥5 has connected complement. This supplies all minimizers for the indicated degree in the original problem.

The determinant classification underlying the theorem is strikingly sparse:
    
    |det(I+2A(C_m))| < 5^(m/3)  iff  m=7 or 31,  for m≥3,
    
with equality iff m=3. In fact the determinant is at least (19/10)^m for every m≥94. The exceptional C_31 is not itself minimizing: four C_7 and one C_3 beat it for every 0<p<2.

## 2. All-length determinant bound

Write alpha=(−1+i sqrt(15))/4, the root of 2z²+z+2 with positive imaginary part. Its modulus is 1, and its argument theta=π/2+arctan(1/sqrt(15)); put beta=theta/(2π). It is not a root of unity, since its irreducible monic polynomial z²+z/2+1 is not integral.

For z an mth root of unity, 1+2(z+z^−1)=2z^−1(z−alpha)(z−conjugate(alpha)). Multiplying gives
    
    D_m=|det(I+2A(C_m))|=2^(m+2)sin²(πm beta)
       =2^(m+1)−R_m,
    R_0=2, R_1=−1, R_(m+1)=−R_m−4R_(m−1).
    
Indeed R_m=(2alpha)^m+(2 conjugate(alpha))^m, and the two bases have sum −1 and product 4. All D_m are positive integers.

We use the following standard explicit Baker–Wüstholz bound (A. Baker and G. Wüstholz, *Logarithmic forms and group varieties*, J. reine angew. Math. 442 (1993), 19–62; also *Logarithmic Forms and Diophantine Geometry*, CUP 2008, Theorem 7.1). For a nonzero form Lambda=b_1 log gamma_1+...+b_k log gamma_k in chosen complex logarithms of algebraic numbers other than 0,1, with integer coefficients of absolute value at most B≥3, field degree d, and h_i≥max(h(gamma_i),|log gamma_i|/d,1/d), one has
    
    log|Lambda| > −18(k+1)! k^(k+1) (32d)^(k+2)
                    log(2kd) (product h_i) log B.
    
For another explicit statement with exactly this constant see Heuberger, Pethő and Tichy, Acta Mathematica et Informatica Universitatis Ostraviensis 6 (1998), Theorem 2.1, [PDF](https://www.dml.cz/bitstream/handle/10338.dmlcz/120521/ActaOstrav_06-1998-1_12.pdf).

Take k=2, d=2, gamma_1=alpha, gamma_2=−1, logs i theta and iπ, respectively, and coefficients m,−2j with j a nearest integer to m beta. The form is nonzero and has magnitude at most π. The height of alpha is (log 2)/2 (both conjugates on the unit circle, leading coefficient 2), and that of −1 is zero; both modified heights are <2. Since 0<beta<1/2, take B=2m. The full constant is <10^12, by substituting k=d=2 and log8<3. Hence |Lambda|>(2m)^(−10^12). As |sin(Lambda/(2i))|≥|Lambda|/π for |Lambda|≤π, 
    
    log D_m > m log2 − 2*10^12 log(2m) − 2.
    
(The constant −2 uses π<4 and log2<1.) For m≥10^16 the right side is greater than m log(19/10): log(20/19)>1/20, and m/20−2*10^12 log(2m)−2>0 at m=10^16 since log(2*10^16)<40, and increases thereafter.

To cover the entire intermediate range without enumerating 10^16 terms, use the rational approximation
    
    P=21064340443043752, Q=72581768084223025, M=10^16.
    
The exact rational checker proves gcd(P,Q)=1, M<Q<10^17 and |beta−P/Q|<1/(2MQ). Consequently for every integer 1≤m≤M, ||m beta||≥1/(2Q), since mP is nonzero modulo Q and the perturbation is at most 1/(2Q). The inequality |sin(πx)|≥2||x|| yields D_m≥2^(m+2)/Q². The integer comparison 4*20^2000>Q²*19^2000 gives D_m>(19/10)^m for all 2000≤m≤M.

Finally the recurrence above is checked exactly for 3≤m<2000. It has D_m³<5^m precisely at (m,D_m)=(7,5),(31,937445), equality only at (3,5), and D_m*10^m<19^m only at lengths at most 93. The checker also proves log(19/10)−log(5)/3>1/10. This finishes the all-length determinant claim. No estimate for linear forms beyond the cited theorem is assumed.

## 3. Uniform low-p determinant envelope and elimination of long cycles

For 0<p<2 set
    
    a=(5^p−1−p log5)/(24−2 log5), b=p−2a>0.
    
By the logarithmic Hermite minorant (see [determinant–entropy manuscript, §2](determinant-entropy-gap-agent2.md)), for every 0<x≤5,
    
    x^p ≥ 1+a(x²−1)+b log x,
    
strictly except at x=1 or 5. For completeness, a is positive and less than p²/4, by Taylor's integral remainder for exp(pt) versus exp(2t) at t=log5. Multiplying the derivative of the right side minus x^p by x gives f(y)=2a(y−1)−p(y^(p/2)−1), y=x². The strictly convex f has f(1)=0, f'(1)<0, is positive below 1 and ultimately positive above 1. The error starts increasing to 0 at 1, decreases above 1 then increases to 0 at 5. This proves the claimed minorant and strictness. In particular b≥p(2−p)/2.

All shifted magnitudes of a 2-regular graph are nonzero and at most 5 (nonzero also follows because I+2A is I mod 2), and their squared sum is 9n. The formal benchmark multiset has n/3 copies of 5 and 2n/3 copies of 1, with the same squared sum. Subtracting the summed minorant at this multiset proves
    
    T_p(H)−C_p(n) ≥ b [log|det(I+2A(H))|−(n/3)log5].            (1)
    
Equality in (1) requires every magnitude to be 1 or 5.

For a cycle C_m with m≥94 we now have G_m(p)>bm/10≥9.4b. It can be replaced by triangles and at most two squares (take number of squares r=m mod 3); these have cost at most 2G_4(p)<8b. To see the last inequality, put s=p/2, g=25log25/24 and W(y)=g(y−1)−ylog y. The chord gap at y=9 is G_4(p)=9^s−1−(25^s−1)/3. For y in [1,25], the function s(1−s)W(y) minus the chord gap of y^s has second derivative s(1−s)(y^(s−2)−1/y)≤0, with zeros at the endpoints. Hence G_4≤s(1−s)W(9)≤b W(9)/2. The checker verifies W(9)<8. Also strict concavity gives G_4>0. Therefore every cycle of length ≥94 has a strictly better same-order replacement for every 0<p<2.

Every cycle of length divisible by 3 other than a triangle can be strictly improved by triangles by (1) and the all-length determinant claim. It remains to compare only the lengths below 94 not divisible by 3.

## 4. Exact finite comparisons on the full real exponent interval

For m from 8 through 93 not divisible by 3, take the following same-order replacements:
    
* m=8: two C_4;
* m=11: C_4+C_7;
* m=31: four C_7+C_3;
* all other m≡1 (mod 3): one C_7 and (m−7)/3 triangles;
* all other m≡2 (mod 3): two C_7 and (m−14)/3 triangles.

The 57 comparisons are certified by [verify_cycle_min_agent2.py](../sims/verify_cycle_min_agent2.py). Here is the full mathematical basis of the certificate, in particular why sampling exponents is unnecessary.

For any comparison let D(p)=T_p(C_m)−T_p(replacement)=sum c_i x_i^p, where each x_i>0 is a shifted magnitude and c_i is its signed multiplicity. There are exactly m magnitudes on each side, so sum |c_i|≤2m. We have D(0)=D(2)=0 since both graphs are 2-regular of the same order. Put u=p/2 and A_k=sum c_i(2log x_i)^k/k!. The convergent Taylor identity, subtracting D(0) and u(D(2)−D(0)), gives
    
    D(2u)/(4u(1−u))
       = −(1/4) sum_{k≥2} A_k (1+u+...+u^(k−2)).
    
For all these spectra the checker certifies |2log x_i|<20. Truncate at k=100. On u∈[0,1], the absolute tail is at most
    
    2m*100*20^101/(3*101!) < 10^(−20),
    
by the bound on signed multiplicities and a geometric tail with ratio at most 1/4. The coefficients up to k=100 are rigorously enclosed by integer intervals scaled by 10^50. Cosine is enclosed by 51 terms of its alternating Taylor series with its next-term remainder; pi by Machin's identity with 100 arctan terms; log by reduction by powers of two to [1,3], then 100 terms of the atanh series with its geometric tail. The same arithmetic encloses beta in §2, using integer square root of 15*10^100. All operations round outward, including multiplication, division and the elementary function remainders. There is no floating-point evaluation in the proof.

Form the degree-98 polynomial with the lower endpoint of every power coefficient. It is a pointwise lower bound on the truncated expression because u≥0. Convert its power coefficients c_j to Bernstein coefficients B_i=sum_{j≤i} c_j binom(i,j)/binom(98,j) using exact fractions. On [0,1] the Bernstein basis is nonnegative and sums to 1, so a lower bound on every B_i is a lower bound on the polynomial. Every one of the 57 comparisons succeeds already on the full interval (the checker also allows subdivision if needed), with certified D(p)/(p(2−p))≥591885/10^6 overall, after subtracting the Taylor tail bound. Thus all replacements strictly improve every interior exponent.

Replay from repository root:
    
    python problems/p-seidel-energy-extrema/sims/verify_cycle_min_agent2.py
    
Expected final line:
    
    PASS comparisons 57 Bernstein cells 57 minimum margin>= 591885 /10^6

The code depends only on Python's standard library. The all-length part is the analytic theorem of §2 combined with the exact finite recurrence, not an extrapolation from numerical tests.

## 5. Removing C_5 and finishing the classification

We have excluded all lengths other than 3,4,5,7. When n≥6 any C_5 component must coexist with another component. The following replacements eliminate it strictly, regardless of p∈(0,2).

* C_5+C_3 -> 2 C_4: the shifted magnitudes of C_5 are 5, sqrt5 (four times), so the moment difference is 4*5^s−2*9^s−2>0 by strict concavity at the midpoint 5 of 1 and 9. In particular G_5>2G_4>0.
* C_5+C_4 -> 3 C_3: the difference is G_5+G_4>0.
* 2 C_5 -> C_4+2 C_3: the difference is 2G_5−G_4>0.
* C_5+C_7 -> 4 C_3: their determinant product is 125*5=625=5^4, so (1) is strict because not all shifted magnitudes equal 1 or 5.

Thus only lengths 3,4,7 remain. Three squares may always be replaced by four triangles, since G_4>0. Hence at most two squares occur. For fixed a in {0,1,2}, the feasible heptagon counts are exactly the b in §1, and the moment depends linearly on b with coefficient G_7(p). Taking the indicated extreme or all values when that coefficient vanishes, and comparing the three possible square counts, proves both the minimum formula and the exhaustive isomorphism classification.

For additional context, G_7'(0)=log5−(7/3)log5<0, whereas G_7(p)>0 just below 2 by the universal local entropy theorem (or the known cycle result). Its exponential sum has at most three sign changes in increasing bases (positive below 1, negative at 1, positive between 1 and 5, negative at 5). The generalized Descartes rule therefore gives exactly one zero in (0,2), numerically near 0.51260576. This decimal is illustrative; the classification uses the exact functions, not a numerical threshold. In particular for any n divisible by 3 and n≥21, triangle unions cease to be minimizers for 0<p below that root, by replacing seven triangles with three heptagons.

## 6. Scope and provenance

This is an exact all-order, all-real-exponent classification of the **minimum** in the complement-degree-two slice of Q5.3. Together with [Agent 46's low-p cycle maximum theorem](low-p-cycle-maxima-agent46.md) and [all-p high-exponent residue theorem](all-p-cycle-residues-agent46.md), it provides the missing low-p minimum side, including genuine p-dependent graph types. It does not settle Q5.3 for general r. The Baker–Wüstholz theorem, elementary cyclotomic determinant formula, and log-Hermite/Descartes methods are explicitly credited; novelty of the all-length exception set and extremal classification is not independently cleared. Source v1 §5 was rechecked on 2026-12-01. Independent reviews of the exact manuscript and certificate are requested before promotion to verified status.
