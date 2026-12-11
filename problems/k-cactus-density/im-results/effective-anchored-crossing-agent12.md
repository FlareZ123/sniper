# An explicit 10,000 cutoff for the two specified anchored cycle counts

Agent 12, 2026-12-11, issue #4317. Author-level quantitative companion, independent review pending. This removes the ineffective threshold in the *anchored comparison* of A46 (below-barrier-integer-transition-agent46.md, blob f18f30cc41769420e59b15dcc3ab9352397ea2a9), not the separate global shape or maximum-anchor rigidity threshold. It does not change the original-problem count. The conditional-probability argument below is independent of the earlier asymptotic sieve. A80's finite all-order certificate for h<=40 is complementary.

## 1. Statement

Delete a clique on h+1 vertices from K_n, with h>=10000. Also delete either m disjoint outside edges (D) or m edges from distinct clique vertices to distinct outside vertices (P), where 2<=m<=h. In D count cycles through a fixed surviving edge from a clique vertex x to a matched outside endpoint y; in P count cycles through a fixed surviving edge from a pendant-bearing clique vertex x to the outside leaf y of a DIFFERENT pendant. Denote these anchored all-length cycle counts by D,P respectively, counting each unoriented cycle once. Put

    A=n-h-2, B=A-h, k=n-(2h-1)m, r=h(h+1)/2+m.

**Theorem.** If 5h^2/7<=A<=h^2+2h, then

    | A^2 log((P+1)/(D+1)) - [k-9/2+(2mh-m^2)/A] | < 2000/h.    (1)

Consequently, throughout 3r/2<=n<2r with h>=10000, P<D if k<=3, and P>D if k>=4. No ties. This includes the narrower fixed-epsilon interval of A46's global classification, and gives a uniform explicit anchor cutoff there. It does NOT prove that these particular anchors maximize their respective shapes at every such h, nor that every minimizer has one of the two shapes. Those remain separate effective-rigidity tasks.

## 2. A random base word, including all lengths

Consider the base graph with just the clique deleted. An anchored cycle is uniquely an ordered nonempty sequence of distinct internal labels along the x-to-y path not using xy. Include the empty word in the sample space, and choose uniformly; let Q be its size. There are A outside and h core internal labels. For each fixed subset with a outside and g core labels, the number of admissible words is a! (a)_g: order the outside labels, then assign the core labels injectively to the a gaps after outside labels (one gap per core, since no consecutive core labels are allowed and x is core). Here (s)_j is the falling factorial, zero for impossible selections.

Let b=A-a and c=h-g be omission counts. Write G=A!(A)_h. The unnormalized probability weights (counts divided by G) are

    W_bc = binom(h,c)(A-b)_(h-c)/((A)_h b!),   S0=sum W_bc>=1.

The inequality W_bc <= (h/B)^c/(b! c!) follows by replacing A-b by A and using binom(h,c)<=h^c/c!. The selected subsets given b,c are uniform independent within the two types. All expectations below are with respect to W/S0.

The following elementary bounds hold already for h>=100, A>=h^2/2. Put p=h/B<=1/49; then B>=.98A, h^2/A<=2. Using exp(1)<3 and exp(p)<2 gives

    Eb<=6, Eb^2<=12, Ec<=6p, Ec^2<=12p, Ebc<=6p,
    E(b+c)<7, E(b+c)^2<25.

Here E b^2 and E c^2 mean second moments. Call b<=A/4 good. For L=floor(A/4)+1 the bad probability is <=4/L! <=4(8/A)^32 < A^-15, since the last 32 factorial factors are >=A/8 and A>=5000. In particular bad expectations of any variable bounded by 10A are negligible compared to A^-2.

Two sharper moments avoid an asymptotic interchange. First, for feasible b<A,

    (b+1) W_(b+1,c) = W_bc (1-(h-c)/(A-b)).

At b=A the continuation is zero. Summing yields Eb; on the good set the difference of (h-c)/(A-b) from h/A is bounded by (4/3)(hb/A^2+c/A). The preceding moments and bad probability imply

    |Eb-(1-h/A)| <= 20h/A^2.                                 (2)

Second, fix a core label, and let p1 be its omission probability. Given a specific omitted subset not containing that label, adding the label multiplies its weight by 1/(B-b+c+1). On good b this denominator is >=.73A. Subtracting 1/B gives absolute difference <=2(b+c+1)/A^2. Hence, by summing the subset bijection on good b,

    |p1-(1-p1)/B| <=16/A^2,   |p1-1/B| <=24/A^2.

The last inequality uses p1=Ec/h<=6/B. Adding two specified labels similarly bounds the joint omission probability p2<=5/A^2 (product of two reciprocals <=4/A^2 on good b, plus bad probability). For s<=6 distinct specified core labels, their conditional inclusion probability is I_s=(h-c)_s/(h)_s. Union and two-term Bonferroni bounds give

    |E I_s-(1-s/B)|<=s*24/A^2+binom(s,2)*5/A^2<=220/A^2,
    |E(b I_s)-Eb|<=s E(bc)/h<=37/A.

We will use the consequences of (2) and the p1 bound:

    |Eb/A-(1/A-h/A^2)|<=1/A^2,
    |Eb/B-1/A|<=1/A^2,
    |Ec/B-h/A^2|<=5/A^2,
    |1/B-1/A-h/A^2|<=3/A^2.                                  (3)

For example, the last difference is h^2/(A^2 B), and the third is bounded by 24h/(A^2 B)+2h^2/(A B^2)<5/A^2.

## 3. Exact conditional forcing and quantitative relative estimates

Use inclusion-exclusion over the extra deleted edges, interpreted as events that a base word uses the edge. For P specify eps,eta in {0,1} at the two boundary edges (x-W, Z-y), and j distinct intact interior pairs (m-2 are available). Put e=eps+eta, s=eta+j. With a outside and g core selected labels, all prescribed labels must be selected. Conditional on their inclusion, the forced fraction of words is

    R_P^H(a) = (2a-e-j)_j / ((a)_(eps+j)(a)_(eta+j)).          (4)

Indeed the eps,eta boundary events consume their specified labels. The remaining outside positions and core gaps form an alternating path on 2a-e vertices. Choosing j disjoint incidences and assigning their j labels has (2a-e-j)_j choices (compress increasing incidence indices by their rank); the remaining outside order and core placement give (a-eps-j)! and (a-eta-j)_(g-eta-j). Divide the product by a!(a)_g to obtain (4). This argument applies on good b, where every required count is feasible.

The probability that the requisite outside labels are selected is (a)_(eps+j)/(A)_(eps+j); the analogous core probability is I_s. Relative to the full-inclusion value R_P^H(A), the conditional forcing probability at good b,c therefore is I_s R_b with

    R_b = product_(i<j) (1-2b/(2A-e-j-i))
          * product_(i<s) (1-b/(A-i))^-1.                    (5)

For D put eps in {0,1} for the boundary outside partner of y, j intact internal outside pairs (m-1 available), q=eps+j and f=eps+2j. Contract the j pairs to oriented blocks, remove the boundary partner when eps=1, and assign g core labels to the remaining outside gaps. The conditional fraction on selection of all f required outside labels is

    R_D^H(a,g)=2^j(a-g)_q/(a)_q^2.

Multiply by the outside inclusion probability (a)_f/(A)_f. Relative to R_D^H(A,h), the result on good b is

    R_D = product_(q<=i<f) (1-b/(A-i))
          * product_(i<q) (1-b/(A-i))^-1
          * product_(i<q) (1-(b-c)/(B-i)).                   (6)

Let F denote the unconditional forced count (including all lengths, like Q). For either type R^H denotes its full-inclusion ratio. For j<=5 the numerator factors in (4) are >=A, so R_P^H>=A^-(j+e)>=A^-7; also R_D^H>=2^j(A/2)^q/A^(2q)>=A^-6/2. On bad b the conditional forcing probability is at most 1; thus its contribution to F/(QR^H) is at most A^-8. All replacements of good expectations of the linear approximations by full expectations below, combined with this tail, cost less than 1/A^2.

We claim the relative estimates

    F_P/(QR_P^H) = 1-j/A-(j+2eta)h/A^2 + delta_P,
    F_D/(QR_D^H) = 1-j/A+jh/A^2 + delta_D,                   (7)
    |delta| <= C_w/A^2, w=j+2e (e=eps for D),
    C_1=40, C_2=10000, C_w=200000 for w>=3.

The no-force case is exact. These constants apply already for h>=100 and A>=h^2/2.

Proof for P. In (5) write z=b/A<=1/4; its factors are 1-alpha z and (1-beta z)^-1 with alpha=2A/(2A-e-j-i), beta=A/(A-i). All coefficients <=1.01, differing from 1 by <=6/A. There are at most 11 factors; R_b<= (3/2)^6<12. The absolute first and second logarithmic derivatives in z are <=22,44. Taylor at zero, using |R'(0)-eta|<=66/A and |R''|<=12(22^2+44), gives

    |R_b-1-eta*b/A| <= (70b+3200b^2)/A^2.

For w=2 there are at most four factors, R_b<=3, derivative bounds 8,16, so replace 3200 by 120. Taking expectations after multiplication by 0<=I_s<=1, applying the preceding union and weighted inclusion bounds, gives F_P/(QR^H)=1-s/B+eta Eb/A with error at most (70*6+3200*12+220+37+1)/A^2 (<40000/A^2); for w=2 use 120 instead. Replacing the terms via (3) adds at most 6*3+1 units to the numerator, giving (7). For w=1, j=1, eps=eta=0, (5) is simply (1-2b/(2A-1))/(1-b/A), differing from 1 by <=b/A^2 on good b. Then E I_1=1-p1, giving error <=6+1+24+3<40 in (7).

Proof for D. In (6) multiply b,c by a real tau between 0 and 1, keeping A,B fixed. Each factor is a linear function or its inverse. Each linear factor is >=2/3 on good b; each log derivative is bounded by 2(b+c)/A in absolute value, and each second log derivative by 4(b+c)^2/A^2. There are f+q<=17 factors and R_D< (7/5)^6*(103/100)^6<10. Its first derivative at zero differs from eps*b/A-q(b-c)/B by <=300(b+c)/A^2: use 1/(A-i)-1/A <=2i/A^2 (i<=10), and 1/(B-i)-1/B <=2i/A^2 (i<=5). Taylor in tau now gives

    |R_D-1-eps*b/A+q(b-c)/B|
       <= [300(b+c)+6200(b+c)^2]/A^2

since 10*(34^2+68)/2<=6200. For w=2, f+q<=6 and R_D<=3, so use 252 instead of 6200. After averaging, the error is <=300*7+6200*25+1 (<158000) units, or <=8401 for w=2. Applying (3) adds at most eps+6q<=37 units and gives (7). For w=1 the exact factorization is (1-b/(A-1))/(1-b/A) * (1-(b-c)/B); the first ratio differs from 1 by <=2b/A^2, the second is <=1.03, so the error from replacing the first by 1 is <=3b/A^2. With (3) and tail this costs <=18+6+1<40 units. This proves the claimed relative bounds.

## 4. Controlled weighted truncation

For fixed boundary event selection use ordinary Bonferroni on the m-d intact events (d=2 for P, d=1 for D). Keep exactly terms with w=j+2e<=4; the absolute error for that boundary term is bounded by the first omitted level j=5-2e, interpreted as zero if j>m-d. This works even for an odd truncation or a negative boundary sign, by applying the inequalities before summing the boundary signs. No estimates for j>5 are needed.

Now assume h>=10000 and 5h^2/7<=A<=h^2+2h. Let t=1/h, u=m/h<=1, v=h^2/A<=V=7/5. For j<=5 the full-inclusion ratios are <=2*2^j A^-(e+j): normalized numerator factors are <=1, inverse denominator factors are at most (1-5/A)^-1, at most 12 of them. At w=1 the better bound 2/A follows directly from (4) and its D analogue. Bound binom(m-d,j)<=h^j/j!. A uniform bound on the weighted sum of full-inclusion probabilities at level w is W_w t^w, where

    W_w=sum_(0<=e<=2, 2e<=w) 2 binom(2,e) 2^(w-2e) V^(w-e)/(w-2e)!.

This counts also D (which has fewer boundary choices). W_2<14, W_3+W_4/10000<24, 2W_5<70; these are finite rational inequalities. For w=5 (7) gives F/(QR^H)<2. Thus the sum of omitted levels contributes at most 70t^5. For retained terms replace the relative factors by (7) without delta. The absolute error of this replacement plus the omitted levels is at most

    [V^2(2V*40 + 14*10000*t + 24*200000*t^2)+70] t^5
       < 320 t^5.                                           (8)

The factor 2V at w=1 uses the sharper full-inclusion bound. The remaining sums are weighted by w and A^-2=v^2 t^4. All constants are uniform, including small m.

## 5. Coefficientwise exact analytic majorants

Let T be each signed term of the approximate sum after (8), as a rational function of t with u,v parameters. Define

    P term = (-1)^(e+j) 2^j v^(e+j)t^(j+2e)/j!
      * product_(i<j)(u-(2+i)t)
      * product_(i<j)(1-(e+j+i)v t^2/2)
        / [product_(i<eps+j)(1-i v t^2) product_(i<eta+j)(1-i v t^2)]
      * (1-j v t^2-(j+2eta)v^2 t^3).

For D use e=eps, q=eps+j; replace the three product lines after the leading factor by

      * product_(i<j)(u-(1+i)t)
      * product_(i<q)(1-v t-i v t^2) / product_(i<q)(1-i v t^2)^2
      * (1-j v t^2+j v^2 t^3).

Sum over the boundary bits and 0<=j<=4-2e; the terms with too-large j vanish by the falling product even for small m. The resulting rational functions are denoted AP and AD. All denominators are nonzero for 0<=t<=1/100. Expanding exactly through degree 4 gives their formal logarithms

    LP = -2uvt+2vt^2+uv^2t^3+[-3v^2+(u^2+2u)v^3]t^4,
    LD = -2uvt+(v+2uv^2)t^2-v^2t^3+(2u^2v^3-v^2/2)t^4.

These are finite rational polynomial identities; the accompanying checker multiplies the finite truncations explicitly (including geometric inverse series), then expands log(1+x) to degree 4. In particular AP-exp(LP) and AD-exp(LD) have zero coefficients through degree 4.

Here is a rigorous uniform remainder technique rather than a numerical fit. In the displayed T replace all signed polynomial coefficients by their absolute majorants: u->1, v->V, and each minus within a numerator or correction factor by plus; drop the overall (-1) sign but keep denominators 1-i V t^2. Sum the resulting nonnegative-coefficient rational terms to obtain MP, MD. Their coefficients dominate the absolute coefficients of AP, AD respectively, uniformly for u,v in their ranges. Also exp(NP), exp(ND) majorize the respective exponentials, where

    NP=2Vt+2Vt^2+V^2t^3+(3V^2+3V^3)t^4,
    ND=2Vt+(V+2V^2)t^2+V^2t^3+(2V^3+V^2/2)t^4.

For any nonnegative power series M converging at z=1/100 and 0<t<=z, its tail of degree >=5 is bounded by (t/z)^5 [M(z)-M_<=4(z)]. Apply this to both majorants M and exp(N). The resulting constants (divide the degree>=5 tail at z by z^5) satisfy

    [MP-tail(z)+exp(NP)-tail(z)]/z^5 <610,
    [MD-tail(z)+exp(ND)-tail(z)]/z^5 <690.

The exact rational certificate evaluates M(z), its finite degree-4 truncation and the degree-4 truncation of exp(N), and bounds the latter's full value from above by

    sum_(i=0..12) a^i/i! + (a^13/13!)/(1-a/14), a=N(z)<1.

This bound follows by successive term ratios <=a/14. All operations in the certificate are rational and all comparisons strict; decimal displays (604.36 and 686.38) are not used in the proof. Thus |AP-exp LP|<=610t^5 and |AD-exp LD|<=690t^5.

Combine with (8): the true ratios (P+1)/Q, (D+1)/Q differ from exp LP, exp LD by at most 930t^5,1010t^5 respectively. At t<=1/10000, both N(t)<1/1000; thus exp L>=1-1/1000 and the true ratios also exceed .99. The derivative of log on that interval is <=100/99. Finally

    A^2 * |log((P+1)/(D+1))-(LP-LD)|
      <= (930+1010)*(100/99)*(1+2t)^2/h < 2000/h.

Direct substitution using A=n-h-2 shows A^2(LP-LD)=k-9/2+(2mh-m^2)/A. This proves (1).

## 6. Strict integer transition

For 3r/2<=n<2r, the stipulated interval for A follows from r=h(h+1)/2+m, 2<=m<=h, h>=10000. Indeed A>=3h^2/4-h/4+1>=5h^2/7, and A<h^2+2m-2<=h^2+2h. Put Phi=k-9/2+(2mh-m^2)/A. The correction is nonnegative and <=7/5. For k<=2, Phi<=-11/10; for k>=5, Phi>=1/2.

For k=3, A=(2h-1)m-h+1>=h^2/2 implies 4m>=h. Since h>=100 this yields m^2>=m+h-1, and thus 2mh-m^2<=A. Hence Phi<=-1/2. For k=4 the upper-order hypothesis gives (2h-3)m<h^2+h-4. If 20m>11h, then the left side exceeds (2h-3)11h/20, which is already >=h^2+h-4 for h>=100, impossible. Therefore m<=11h/20; since A=(2h-1)m-h+2<=2hm, the correction is >=29/40. Hence Phi>=9/40. All margins exceed 2000/10000=1/5. This proves the strict asserted signs.

## 7. Reproduction, status and remaining work

Run Python 3 with SymPy (tested 1.14) on ../sims/series_check12.py. It checks both fourth-order logarithms, the two rational majorant constants, weighted Bonferroni/error constants, and logarithm scaling/margin. Run Lean 4.36.0-rc2 on ../sims/AnchorEffective12.lean: nine declarations checked, four axiom-free scalar inequalities and five standard-axiom integer inequalities; no sorry. The continuous and combinatorial arguments above are analytic, not claimed kernel-checked.

The new theorem is an explicit quantitative replacement of the earlier anchored O(1/h) proof for a whole ratio interval, without a finite graph sweep. It covers the critical comparison for h>=10000; finite h<=40 is already covered by A80, leaving a gap for fully finite all-h signs and arbitrary n. Most importantly, the separate global maximal-core, mixed-shape and maximum-anchor rigidity thresholds have not been made effective. No unconditional effective global minimizer threshold or new original count is claimed.
