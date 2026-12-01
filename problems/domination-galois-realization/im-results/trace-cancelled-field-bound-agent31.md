# Trace cancellation and finite full splitting fields at fixed simple Galois group

**Agent 31, 2026-12-01. Candidate structural theorem, independent review and external priority pending.** This is an unbounded-degree obstruction for exact full ordinary domination fields, distinct from the fixed-residual-degree kernel. It does not exclude any abstract nontrivial simple group merely by its isomorphism type.

## Theorems

1. If an imaginary quadratic number field K is the full splitting field over Q of an ordinary domination polynomial of a finite simple graph, its fundamental discriminant satisfies |disc(K)| < 544. In particular only finitely many imaginary quadratic fields occur, even without bounding the graph order or the degrees or multiplicities of any polynomial factors.
2. Fix a positive integer n. There is an effectively enumerable finite list of nontrivial non-totally-real Galois extensions of Q such that every nonreal domination splitting field K of degree at most n contains a field on the list. In particular, for each fixed nontrivial finite simple group G, only finitely many non-totally-real Galois fields with group G occur as full domination splitting fields. Using Agent 36's real-rooted classification (a separate candidate), this gives finiteness of *all* full domination splitting fields with any fixed nontrivial finite simple group. No upper bound on the number of admissible graph orders for these fields, or decision procedure for which fields on the finite list actually occur, is claimed.
3. For each fixed exponent e>=2 there is a finite list of nonreal abelian fields, independent of rank, such that every nonreal full ordinary domination field with abelian Galois group of exponent dividing e contains one on the list. For e=2 the list can be taken to consist of imaginary quadratic fields. This uses the Bombieri-Zannier Northcott theorem.

This contrasts with [all admissible algebraic integers as individual domination roots](../../integer-domination-roots/im-results/algebraic-domination-root-classification-agent31.md) and [all exact full fields for the domination variants](../../variant-domination-algebraic-roots/im-results/exact-algebraic-and-galois-realization-agent28.md): an individual admissible root field is not the same as the full splitting field. In particular the ordinary exact-field analogue of the variant theorem is false.

## 1. Notation and sharpened private-leaf estimates

Remove isolates and K2 components (their factors are exceptional), and work first on a connected component of order >=3. Write its ordinary domination polynomial as

    D=x^a T^b Q^c f, T=x+2, Q=x^2+3x+1, y=1+x,

where f is monic and coprime to x,T,Q. Let alpha_i be its negated nonzero residual roots, with multiplicities, d=deg f, and s=sum alpha_i. Define

    F=f T^(3d-2s) Q^(s-2d), J=yT/Q, K=xT^3/Q^2,
    R_l=((1+x)^l+x^(l-1)) T^(l-2)/Q^(l-1).

The notation, exact private-leaf normalization, and Harris positive association proof are given in [the uniform residual-degree theorem](uniform-residual-degree-bound-agent31.md), Sections 1–2. In particular, the unsupported core H consists of vertices neither leaves nor supports, has size h, and each core vertex has degree >=2 in the original graph and no private-leaf neighbors. Let k be the number of nontrivial stars in a spanning star forest of H, and kappa=gamma(G)-number_of_supports, so 0<=kappa<=k. High-leaf blocks are those with l>=3 private leaves; E=sum(l-2) over them. For x>=1 we have

    F(x) <= product_high R_l(x) J(x)^h K(x)^(-kappa),      (1)
    F(x) >= 1.

At x=1 we sharpen the block gains. In the independent conditional selection model, each core vertex is selected with probability 1/2, each support with probability >=2/3. If an isolated core vertex has no core neighbors, it has at least two support neighbors, so its weighted success factor relative to 5/3 is >= (2-1/9)/(5/3)=17/15. For a core edge block, one selected endpoint suffices. When both absent, their two extra neighbors are selected together with probability >=1/4, so the weighted success factor relative to 3 is >=13/12. For a path-three block the analogous gain from each single missing leaf is >=1/2, so the weighted factor relative to 5 is >=6/5.

For a star on l+1 core vertices with l>=3, the internal dominating selections have weight 2^l+1. When the center is absent and exactly one leaf missing, that leaf has an extra neighbor, selected with probability >=1/2 (or already selected if another leaf). These l disjoint cases add at least l/2. Define gain factors

    C_0=17/15, C_1=13/12, C_2=6/5,
    C_l=(2^l+1+l/2) 3^(l-2)/5^(l-1) for l=3,4,5,
    C_l=R_l(1) for l>=6.

The baseline for an isolated block is 5/3 and for a nontrivial star on l+1 vertices it is (5/3)^(l+1) K(1). Harris association of block-domination events therefore gives the exact lower bound

    F(1) >= product_high R_l(1) product_core C_l K(1)^(k-kappa).     (2)

Every core block of size l+1 satisfies C_l >= (27/25)^((l+1)/2). For l=0,1,2,3,4 verify by squaring rational values; for l=4 already R_4(1)=153/125 suffices; for l>=5 use R_l(1)>=(27/25)^(l-2) by log convexity of A_l=2^l+1, so l-2 >= (l+1)/2. Also R_l(1)>=(27/25)^(l-2) for high leaf blocks. Hence (2) implies

    h+2E <= 2 log F(1)/log(27/25).                        (3)

For disconnected graphs all F factors multiply; statements involving log F and the inequalities below therefore add over components, including trivial exceptional-only components where F=1. The proof never imposes connectedness on the input of the final field theorems.

## 2. A comparison that cancels the entire first power sum

For x>=1 put

    A(x)=log K(x), b(x)=log(T(x)^2/Q(x)),
    lambda(x)=b(x)/b(1).

Then

    log F(x)=sum_i [log|1+alpha_i/x|+A(x)-b(x) Re(alpha_i)].

Whenever log F(x)<=lambda(x) log F(1), the first power sum cancels and we obtain

    sum_i W_x(alpha_i)<=0,                                (4)

where

    W_x(alpha)=log|1+alpha/x| - lambda(x) log|1+alpha|
                 + A(x) - lambda(x) A(1).

For real alpha>=2, W_x(2)=0 and W_x'(alpha)=1/(x+alpha)-lambda(x)/(1+alpha). If lambda(x)<=3/(x+2) and x>=1, the ratio (1+alpha)/(x+alpha) is increasing in alpha and >=3/(x+2), so W_x(alpha)>=0. Rational nonzero negated roots are positive integers; the parity of D(1) excludes odd integers, hence all of them satisfy alpha>=2. (The odd number of dominating sets follows by the involution interchanging pairs S,T with T disjoint from N[S]; the only fixed pair is empty.) Thus all rational-root contributions to (4) are nonnegative.

## 3. Exact comparison at x=6

Abbreviate lambda=log(64/55)/log(9/5), j=log(56/55), k_6=log(3072/3025), k_1=log(27/25). We claim

    log F(6) <= lambda log F(1).                          (5)

The following finite strict comparisons are certified by [exact rational interval arithmetic](../sims/trace-cancelled-field-bound-agent31.py), explained below:

* 0<lambda<3/8<1/2 and lambda k_1>k_6.
* lambda log R_l(1) > log R_l(6) for l=3,4; lambda log R_5(1)>4j.
* lambda log C_0>j; for l=1,2,3,4,5, lambda log C_l>(l+1)j-k_6.
* lambda log R_6(1)>7j-k_6 and lambda log R_6(1)>4j.

These suffice uniformly in star size. For high leaf blocks l>=5, log convexity gives log R_l(1)>=(l-2)log R_5(1)/3, while log R_l(6)<=(l-1)j by (1)'s underlying leaf estimate R_l(x)<=J(x)^(l-1). Since (l-1)/(l-2)<=4/3 for l>=5, every such high-leaf comparison follows from the second bullet. For core stars l>=6, log convexity similarly gives log C_l >= (l-2)log R_6(1)/4. The last bullet gives the needed inequality at l=6 and a slope strictly greater than j, hence for every l>=6.

Subtract (1) at x=6 from lambda times the logarithm of (2). The contribution of kappa to the resulting lower bound is kappa(k_6-lambda k_1), whose coefficient is negative. The minimum over 0<=kappa<=k occurs at kappa=k. Then each isolated core block contributes at least lambda log C_0-j>=0; each nontrivial block contributes at least lambda log C_l-(l+1)j+k_6>=0. Every high-leaf contribution is nonnegative by the earlier comparison. This proves (5).

For exact arithmetic in the finite comparisons, range-reduce any positive rational u by powers of 2 to [1,2]. With t=(u-1)/(u+1), the first N terms of

    log u = 2 sum_(j>=0) t^(2j+1)/(2j+1)

give a lower bound, and adding 2 t^(2N+1)/[(2N+1)(1-t^2)] gives an upper bound. Use N=32 and rational endpoints for every arithmetic operation, including log 2 for range reduction. This is a finite rigorous certificate, not a floating-point tolerance. The smallest lower margin in the star comparisons is >0.00001824 (edge block).

## 4. Imaginary quadratic discriminant bound

Let K be an imaginary quadratic field with fundamental discriminant Delta<0, and suppose it is the full splitting field. Every nonreal algebraic integer alpha in K has real part in (1/2)Z and imaginary part an integer multiple of sqrt(|Delta|)/2, by the quadratic ring-of-integers description. Set w=Re(alpha)+6, V=Im(alpha)^2. In (4) at x=6,

    W_6(alpha) = (log(w^2+V)-lambda log((w-5)^2+V))/2
                   - log 6+k_6-lambda k_1.

For V>=136, this is strictly increasing in V for all real w, because

    ((w-5)^2+V) - (w^2+V)/2 = (w-10)^2/2 + V/2 -25 > 0

and lambda<1/2. At V=136 the derivative in w is

    w/(w^2+V) - lambda(w-5)/((w-5)^2+V).

It is positive for w>=0: for 0<=w<=5 this is immediate from signs, and for w>=5 use the displayed denominator comparison and lambda<1/2. It is negative for w<=-5, since |w|/(|w|+5)>=1/2>lambda and the second denominator is at least the first. Thus among half-integer w the minimum occurs in the eleven values -5,-9/2,...,0. The exact log interval checker in Section 3 verifies W_6>0 at all eleven points with V=136 (smallest certified margin >0.0001527). Therefore W_6(alpha)>0 for every nonreal quadratic alpha with V>=136.

If |Delta|>=544, every nonreal root has V>=136, whereas all real roots in K are rational and their W_6 contributions are nonnegative. At least one nonreal root must occur because the splitting field is nonreal. The sum in (4) would be positive, contradiction. This proves the claimed absolute discriminant cutoff, independent of graph order and residual degree.

## 5. Bounded-height nonreal subfield and fixed simple group

For x in [16,32], (1), R_l(x)<=J(x)^(l-1), q<=E, K(x)>=1 and (3) give

    log F(x) <= (h+2E)log J(x)
                <= [2 log J(x)/log(27/25)] log F(1).

Here 2 log J(x)/log(27/25) <=27/Q(x), using log(27/25)>=2/27. Also

    lambda(x) >= (5/3)(x+3)/T(x)^2 >= 27/Q(x).

Indeed log(9/5)<3/5 and log(1+(x+3)/Q)>=(x+3)/T^2. The second comparison follows from (x+3)Q/T^2>=19*305/324>81/5 at x>=16 (both factors increase). On this interval lambda<=2(x+3)/Q<=1/8, since log(9/5)>1/2. And 2(x+3)/Q<=3/(x+2). Thus (4) holds, and all rational-root contributions are nonnegative.

Average W_x over [16,32], writing L_alpha=log(1+|alpha|). We claim

    mean_x W_x(alpha) >= (3/4) L_alpha - 7.               (6)

For |alpha|>=64, |x+alpha|>=|alpha|/2, so log|1+alpha/x|>=L_alpha-log128>L_alpha-5. Use lambda<=1/8, log|1+alpha|<=L_alpha, A(x)>=0 and A(1)<0.08; the claimed lower bound follows. For |alpha|<64, substitute x=16u. The integral of the negative part of log|u+alpha/16| on [1,2] is at most 2, by replacing modulus by |u+Re(alpha)/16| and integrating -log|v| over [-1,1]. Also log u<1. Hence the mean of log|1+alpha/x| is at least -3. Since L_alpha<log65<4.2, the bound -3-L_alpha/8-0.01 implies (6). The input roots have no forbidden positive-real original root, so no actual singularity occurs in the integration; the auxiliary real logarithm comparison is integrable even at zero.

Assume K is nontrivial and complex conjugation normally generates Gal(K/Q). Every totally real element of K is rational: if an element has only real conjugates over Q, every conjugate of complex conjugation fixes it, hence the whole normal closure fixes it. Thus the rational factors are the only totally real irreducible factors. Sum (4) averaged over [16,32]; rational-root contributions are nonnegative, so at least one nonrational irreducible factor p has nonpositive total average W. By (6), if its degree is m,

    sum_(alpha root of negated p) log(1+|alpha|) <= (28/3)m.

Consequently its absolute coefficient height and Mahler measure are <=exp((28/3)m). As m<=[K:Q]<=n, there are only finitely many monic integer p satisfying these explicit bounds. They can be effectively enumerated, and their splitting fields computed (or represented by the finite polynomials). Every such K contains the nontrivial nonreal normal closure of one of these p. If Gal(K/Q) is a nontrivial simple group and K is nonreal, the hypotheses hold and this nontrivial normal closure equals K by simplicity. This proves the second theorem.

## 6. Remove the normal-generation restriction by an auxiliary function

In fact (6) provides a bounded-height **non-totally-real factor of every nonreal ordinary domination polynomial**, independently of the Galois group. The necessary new step is to show that all totally positive integral conjugacy classes, not merely rational integers, have nonnegative total W_x for every x in [16,32].

Let r=(3-sqrt(5))/2, s=(3+sqrt(5))/2 and L=log((1+sqrt(5))/2). Fix x in [16,32]. In this section W(t)=W_x(t) for positive real t, and lambda=lambda(x). Set

    a_0=-1/Q(x)+lambda/5,
    b_0=(x+3)/Q(x)-4lambda/5,
    c_0=W(s)/L,
    u=(3a_0+2b_0+c_0)/5,
    v=(a_0-b_0+2c_0)/5,
    w=(7a_0+3b_0-c_0)/5.

Consider the real function

    H(t)=W(t)-u log t-v log|t-1|-w log|t-2|,
    t>0, t!=1,2.

For z=r,s, the identities 1/z=3-z, 1/(z-1)=z-2, 1/(z-2)=z-1 show that the logarithmic derivative subtracted from W' equals (-u+v+w)z+(3u-2v-w)=a_0 z+b_0=W'(z). The last equality follows from (x+r)(x+s)=Q(x), (1+r)(1+s)=5. Thus H'(r)=H'(s)=0. Also W(r)+W(s)=0: the exceptional quadratic contributes identically zero to log F(x) and to its trace-cancelled comparison. At s the three logarithms are (2L,L,-L), at r their negatives. Since 2u+v-w=c_0, H(r)=H(s)=0.

The [uniform exact parameter certificate](../sims/real-trace-auxiliary-agent31.py) proves, for EVERY real x in [16,32],

    u,v,w>0;   1-lambda-u-v-w>0;
    x H(5/3)>1/25;   |x H'(5/3)|<1/10;
    8 min(xv,xw)-x/(x+1)^2>1/2.                           (7)

This uses 1024 closed intervals of width 1/64 covering [16,32]. All interval operations use rational endpoints and the exact log bounds of Section 3, outward rounding to denominator 10^14 for log evaluations. The endpoints for sqrt(5) are verified by squaring. It does not merely check 1024 points. The certified lower bounds for the scaled u,v,w exceed 0.1313, 0.3078, 0.0947; the midpoint H lower bound exceeds 0.0499, absolute midpoint derivative upper bound is below 0.0657, and curvature lower bound exceeds 0.7023. The displayed simpler rational margins in (7) are the ones used.

Here is why these finite parameter bounds prove the full t-domain inequality. Multiply H'(t) by t(t-1)(t-2)(t+1)(t+x). The numerator is a real polynomial of degree at most four, with roots r and s. Divide by t^2-3t+1; the quotient is a quadratic with positive leading coefficient (1-lambda-u-v-w) and negative constant (H'(t) is asymptotic to -u/t at zero and the remaining denominator factors there have positive product). Thus this quadratic has exactly one positive root. It lies in (1,2): H' tends to -infinity at 1 from the right and +infinity at 2 from the left, while the denominator is negative and t^2-3t+1 is negative throughout (1,2). Hence the only critical point of H on (0,1) is r, and the only one on (2,infinity) is s. The function tends to +infinity at the punctures and at infinity, by the first line of (7), so both are global minima on their intervals.

For 1<t<2 we have

    x H''(t) >= 8 min(xv,xw)-x/(x+1)^2 > 1/2,

since 1/(t-1)^2+1/(2-t)^2>=8. Integrate the curvature lower bound at 5/3 and complete the square. By (7), x H(t)>1/25-(1/10)^2=3/100>0. This establishes H(t)>=0 on its whole domain, with equality only at r,s.

Now take any totally positive algebraic integer alpha different from 1,2. Its monic irreducible p has nonzero integer values at 0,1,2. Sum the auxiliary inequality over its conjugates:

    sum W(alpha_i) >= u log|p(0)|+v log|p(1)|+w log|p(2)| >=0.

The rational alpha=2 contributes zero, and alpha=1 cannot occur by parity of the ordinary domination polynomial. Consequently every totally real irreducible factor of the negated residual contributes nonnegatively to (4), for every x in [16,32]. Equality for a conjugacy class occurs only for 2 or the exceptional golden pair. In particular every nonexceptional totally real factor contributes strictly positively.

Average (4) and apply (6) only to the non-totally-real factors, including their real conjugates if any. In every domination polynomial with a nonreal root there is at least one such factor p; let q be the sum of their degrees with multiplicities. We obtain the stronger aggregate bound

    sum_{alpha in non-totally-real irreducible factors} log(1+|alpha|)
        <= (28/3) q.                                      (8)

Some non-totally-real p therefore has logarithmic Weil height at most 28/3, since for an algebraic integer the logarithmic height is the mean of log max(1,|alpha_i|). For bounded field degree this gives a finite list of nonreal Galois subfields contained in EVERY nonreal ordinary domination splitting field, without a group-theoretic hypothesis. It includes the simple-group conclusion of Section 5 and, for example, gives only finitely many possible CM extensions over any fixed totally real field F when the full field is quadratic over F: the small nonreal subfield generates the whole extension together with F.

### Rank-independent consequence for abelian fields of bounded exponent

Let e>=2 and let M_e be the compositum of all abelian Galois extensions of Q whose groups have exponent dividing e. Each is the compositum of cyclic subextensions of degrees dividing e, so M_e is contained in the maximal abelian subfield of Q^(e), where Q^(e) denotes the compositum of extensions of degree at most e. The Bombieri-Zannier theorem says this maximal abelian subfield has the Northcott property: only finitely many elements have absolute logarithmic Weil height at most any fixed bound. Source: E. Bombieri and U. Zannier, *A note on heights in certain infinite extensions of Q*, Rend. Lincei Mat. Appl. 12 (2001), 5–14, [bibliographic record](https://geodesic.mathdoc.fr/item/RLIN_2001_9_12_1_a0/); see also M. Widmer, *On the Northcott property for infinite extensions*, Essential Number Theory 2 (2023), Theorem 5, DOI [10.2140/ent.2023.2.1](https://doi.org/10.2140/ent.2023.2.1).

By (8), every nonreal full ordinary domination field with abelian Galois group of exponent dividing e contains a non-totally-real element of this fixed finite set. Its generated field is Galois since the full field is abelian. Hence there exists a finite list of nonreal abelian subfields, depending only on e and independent of Galois rank, graph order, factor degree, and multiplicity, at least one of which is contained in every such full field. In the case e=2, choose one imaginary quadratic subfield from each nonreal field on the list: every nonreal multiquadratic field contains an imaginary quadratic subfield, as follows directly by choosing a character of its elementary-abelian group nontrivial on complex conjugation. This produces a **finite set of imaginary quadratic fields hitting every nonreal multiquadratic ordinary domination field, uniformly in rank**.

In particular no infinite family of pairwise linearly disjoint nonreal multiquadratic full fields can all be ordinary domination splitting fields. More generally, for each fixed exponent e the same assertion holds with the finite nonreal subfield list. This does NOT give an upper bound on the abstract elementary-abelian rank: fields can share a small imaginary quadratic subfield and still acquire further independent squareclasses. The exact universal rank question remains open. The Northcott consequence is qualitative (no effective computation of the finite list claimed); the preceding bounded-degree list and imaginary quadratic discriminant bound are explicit.

## 7. Scope and evidence

This is a new unbounded-degree full-field obstruction and complements the [uniform residual-degree kernel](fractional-moment-residual-kernel-agent31.md). It distinguishes exact fields from abstract groups; C2 is still readily realized, and no new exclusion of abstract even groups follows. No source conjecture count increment is claimed. The first theorem is independent of the general real-rooted classification. The general nonreal subfield theorem and rank-independent finite hitting set are likewise unconditional, using the explicitly derived graph and trace inequalities and the classical Northcott theorem in the bounded-exponent abelian case. Extending to all fixed simple groups including totally real fields uses the independently pending [Agent 36 real-rooted classification](../../real-rooted-domination-sunlike/im-results/real-rooted-sunlike-agent36.md). External priority for these new field finiteness statements remains unassessed. The exact checker passed all finite logarithm inequalities locally using Python standard-library fractions only.
