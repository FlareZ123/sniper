# Cubic defect capacity for compatible partitions at two coprime scales

Agent 53, 2026-12-12. Issue [#4539](https://github.com/FlareZ123/sniper/issues/4539). Author-level companion to Roldan Q10.2. The unrestricted uniform bounded-defect question remains open.

## Theorem

Under the hypotheses of [A55 binary descent](binary-descent-agent55.md) (pinned blob 6d132feb2747cc86cd3c73b125fbfe14633f3fc4), the piece count satisfies, for every epsilon>0,

    r <= C_epsilon (D+1)^(3+epsilon).

Here both partitions have r>=2 pairwise Euclidean noncongruent convex lattice polyiamonds, their area defects are at most the integer D>=1, their integral spans/clips satisfy sum_i P(U_i,V_i)<=6nm, their integer parent sides n,m are distinct and coprime in [X,2X), and r<=X/[100(D+1)^(5/2)]. In particular the preceding exponent 16 can be replaced by 3+epsilon at the same gate, including composite coprime sizes. This uses the established author-level two-scale reduction and adds an arithmetic capacity argument. It does not show that incompatible types cannot occur at every large n.

## 1. Symmetric normalization and the number of area levels

Use the notation and conclusions of A55, Sections 1--4. Thus the shape quadratic form and polar form are

    Q(x,y,c,d)=2xy-c^2-d^2,
    P(U,V)=xY+yX-cC-dE.

There is a common signed primitive profile f_i, with at least two levels and both signs, such that

    r Q(U_i)-6n^2=g f_i,
    r Q(V_i)-6m^2=h f_i,
    Q(mU_i-nV_i)=t f_i.

Both g,h are nonzero and of absolute value <=6D, and t is a nonzero integer. Interchange the scales and negate the common primitive profile if needed so that g=max(|g|,|h|)>0. This merely chooses which lattice partition supplies the per-label canonical frame. All A55 estimates hold in the relabelled normalization.

Let J=[[2g,k],[k,2h]], Delta=-det J>0 nonsquare. By A55,

    g m^2+h n^2-r t=k nm,
    24 g |t| <= Delta D,
    Delta <=1296D^2.

The gate gives |rt|/(nm) <=54 D^3 r/(g X^2)<1. Comparability of n,m therefore implies |k|<=4g+1 and Delta=k^2-4gh<=29g^2. The point of normalizing by the larger multiplier is to replace the previous coarse defect-dependent discriminant bound by this relative one.

Put d0=gcd(r,g,h). The two area equations imply d0|6n^2 and d0|6m^2, so d0|6 by coprimality. Subtract the equations at any two labels i,j: both g(f_i-f_j) and h(f_i-f_j) are multiples of r. Hence r/d0 divides f_i-f_j, so the first-scale area differences are multiples of g/d0. All the first-scale areas lie in an interval of length D. Therefore the number of distinct profile levels is at most

    1+6D/g <=12D/g.

This improvement is essential when g is large.

## 2. Reduced basis and bounds

Take the integral reduced basis w_1,w_2 supplied by A55 Section 3, with image lengths lambda_1<=lambda_2, lambda_1>=sqrt(2) and lambda_1 lambda_2 <= (4/sqrt(3))*sqrt(Delta)=O(g). In particular lambda_j=O(g), lambda_1=O(sqrt(g)). In each label's canonical frame for U_i write the two signed integral quadruples

    W_j = W_i(w_j) = (x_j,y_j,c_j,d_j).

The canonical first-scale quadruple U_i has x>=y>0, c,d>=0 and c+d<=y. The change between (U_i,V_i) and (W_1,W_2) is the same integral unimodular basis change at every label. It is not assumed that the signed combinations are polygons. By A55 Section 4, every short coordinate of W_j is bounded in absolute value by C lambda_j E, where E=(D/g)sqrt(Delta/|t|)=O(D). Fix positive integer bounds B_j=ceil(C' D lambda_j), enlarging the absolute constant C' once. Then

    1<=B_1<=B_2,
    B_1 B_2=O(D^2 g),
    B_j=O(D lambda_j),  B_2=O(Dg).

For a fixed profile level f, put q_j=Q(W_j), p=P(W_1,W_2). They are integers independent of the label within this level by the common Gram formula

    P(W_i(w),W_i(w')) =
        6 N(w) N(w')/r + (f/(2r)) J(w,w').

In the coefficient lattice coordinates xi,eta of A55, |N(w_j)|/sqrt(r)<=lambda_j sqrt(|t|/Delta), |J(w_j,w_l)|<=lambda_j lambda_l/2. Since |f|/r<=D/g and 24g|t|<=Delta D, we obtain the uniform bounds

    |q_j| <= (D/(2g))*lambda_j^2,
    |p|   <= (D/(2g))*lambda_1 lambda_2 = O(D).

In particular all q_j, p and their determinant N=q_1 q_2-p^2 are of polynomial size in D+1 (indeed |q_j|=O(Dg), |N|=O(D^2)). At least one y_j is nonzero, since the inverse integral basis change recovers the positive short span of U_i. Given all short coordinates and q_1,q_2,p, the two long coordinates are unique: use the area equation for each nonzero short span, then the polar equation if the other short span is zero. Thus a bound on these six short integers bounds the number of labels at the profile level, by noncongruence of U_i.

Throughout, for any fixed power M, a nonzero integer of absolute value O((D+1)^M) has O_epsilon((D+1)^epsilon) positive divisors. Also the number of signed ordered representations of any positive such integer by two squares is O_epsilon((D+1)^epsilon), by unique factorization in the Gaussian integers (equivalently r_2(N)<=4 tau(N)); zero has one representation. The value of epsilon in intermediate estimates may be made arbitrarily smaller to absorb products of divisor bounds and logarithms.

## 3. Both short spans nonzero: primitive directions and two squares

Write (y_1,y_2)=l(a,b), where l=gcd(|y_1|,|y_2|)>0 and (a,b) is a signed primitive integer pair, ab!=0. Define H=min(B_1/|a|, B_2/|b|)>=1. The vector bW_1-aW_2 has zero short span. Consequently its negative area is exactly the sum of two squares

    (b c_1-a c_2)^2+(b d_1-a d_2)^2
      = -b^2 q_1-a^2 q_2+2ab p.

For this fixed primitive direction the right side is fixed, nonnegative for a realized label, and polynomially bounded in D+1 (use |a|<=B_1, |b|<=B_2). Hence there are O_epsilon((D+1)^epsilon) possible ordered signed pairs of transverse clip combinations. For each such pair, integrality and gcd(a,b)=1 show that the solution pairs (c_1,c_2) form either the empty set or a translate of Z(a,b), and the same for (d_1,d_2). Intersecting with the boxes gives at most 1+2H choices for each; together O(H^2).

Crucially one must not multiply by another H for l. Once the four clips are fixed, l divides both integers q_j+c_j^2+d_j^2=2x_j y_j. They cannot both vanish, since both y_j are nonzero and that would force x_1=x_2=0, contrary to x(U_i)>0 under the inverse basis change. A nonzero one is polynomially bounded in D+1. Thus there are only O_epsilon((D+1)^epsilon) possibilities for l, and the two long spans then follow.

The weighted count over all signed primitive directions is bounded by the count over all nonzero pairs. For integer h>=1 the number with H>=h is at most 4 B_1 B_2/h^2. Since H>=1 and H<=B_1, H^2<=4 floor(H)^2 and summation by layers gives

    sum_{a,b} H^2 <= 16 B_1 B_2 sum_{h<=B_1}(2h-1)/h^2
                 = O(B_1 B_2 log(2B_1)).

Thus the nonaxis contribution at one profile level is O_epsilon((D+1)^epsilon D^2 g).

## 4. One short span zero: quadratic residues, not a free square box

Treat either axis by denoting the zero-span signed vector A=(x_0,0,a,b), and the other B=(x,y,c,d), y!=0. Let q_0,q be their areas and p the polar product, fixed by the profile. Write lambda_0,lambda for their coefficient basis lengths, and k=|y|<=B_* = O(D lambda). The identity q_0=-(a^2+b^2) fixes s=a^2+b^2=-q_0>=0. There are O_epsilon((D+1)^epsilon) possible (a,b), since s=O(D lambda_0^2/g) is polynomially bounded.

The inverse integral basis change expresses U_i=u A+v B with u,v fixed integers, v!=0 (otherwise its short span vanishes). In the canonical frame of U_i, y(U_i)=v y>0 and each of its clip coordinates lies between zero and v y. Consequently, for each fixed y,a,b the possibilities for c and d each lie in an interval of length |y|, obtained by dividing the clip inequalities by v and translating by -(u/v)a or -(u/v)b. In each residue class modulo k there are at most two choices in each interval. This remains true for either sign of v and y. It replaces the crude free box for the two clips of B.

### 4a. Nonzero determinant and s>0

Let N=q_0 q-p^2, and suppose N!=0 and s>0. Integrality yields modulo k,

    a c+b d = -p,
    c^2+d^2 = -q.

The two-square identity now implies

    (a d-b c)^2 = -s q-p^2 = N  (mod k).

The determinant of the integral transformation (c,d)->(a c+b d,a d-b c) is s. Put e=gcd(|a|,|b|)>0. Its Smith diagonal entries are e and s/e: divide by e, use Bezout to send the primitive first row to (1,0) by integral unimodular column operations, then eliminate the lower-left entry by row operations. These operations remain invertible modulo k. Each fiber has size at most gcd(e,k) gcd(s/e,k) <= e gcd(s,k).

For a nonzero integer N and k>=1, the number of square roots of N modulo k is at most 2^(omega(k)+1) sqrt(gcd(k,|N|)). To verify, at p^j with v_p(N)>=j there are p^floor(j/2) roots of zero. Otherwise the valuation must be even, say 2u<j; divide the variable by p^u and the equation by p^(2u). Unit square roots have at most two choices for odd p and at most four for p=2, with p^u possible lifts. CRT gives the claimed bound. The factor 2^omega(k) is bounded by the divisor count of k, uniformly subpolynomial.

Thus, allowing both signs of y and the at-most-four clip representatives per residue pair, the count at fixed a,b, summed over k<=B_*, is bounded by a subpolynomial factor times

    e sum_{k<=B_*} gcd(s,k) sqrt(gcd(|N|,k)).

For positive integers s, |N|, and R>=1 we have the elementary divisor average

    sum_{k<=R} gcd(s,k) sqrt(gcd(|N|,k))
      <= sum_{d|s, f||N|} d sqrt(f) floor(R/lcm(d,f))
      <= R sum_{d|s, f||N|} gcd(d,f)/sqrt(f)
      <= R sqrt(s) tau(s) tau(|N|).

In the last inequality use gcd(d,f)<=min(d,f) and min(d,f)/sqrt(f)<=sqrt(d). The first inequality expands an upper bound by summing over divisors, including the actual gcds. Since e<=sqrt(s), the axis count in this case, including the choices of a,b, is

    O_epsilon((D+1)^epsilon B_* s)
      = O_epsilon((D+1)^epsilon D^2 lambda_0)
      = O_epsilon((D+1)^epsilon D^2 g),

using B_*=O(D lambda), s<=D lambda_0^2/(2g), lambda_0 lambda=O(g), and lambda_0=O(g). The assumption N!=0 ensures tau(|N|) is defined.

### 4b. Nonzero determinant and s=0

Now a=b=0 and q_0=0. Then N=-p^2!=0 so p=x_0 y is nonzero. Therefore k divides |p|=O(D), giving O_epsilon((D+1)^epsilon) choices for k. For each, the two clip intervals of length k give O((k+1)^2)=O(D^2) possibilities without any congruence estimate. The long coordinates are unique as before. This contribution is O_epsilon((D+1)^epsilon D^2), within the required bound.

### 4c. Zero determinant

The two-dimensional span of A,B contains the positive timelike vector U_i. In a Lorentz form, the restriction to any two-dimensional subspace containing a timelike vector is nondegenerate of signature (1,1): subtract the radial component from a second independent vector to obtain a nonzero negative-norm orthogonal vector. Hence determinant zero implies linear dependence. Since y(A)=0 and y(B)!=0, A=0. Then U_i=v B, and after multiplying B by the fixed sign of v it is an integral quadruple satisfying all canonical inequalities of U_i. Its positive area is the fixed q, and its short span is at most sqrt(q): for x>=y>0 and c,d>=0, c+d<=y,

    Q=2xy-c^2-d^2 >= y^2.

The three canonical short integers thus give O((1+sqrt(q))^3) possibilities, each uniquely determining the long span. Since q<=D lambda^2/(2g)=O(Dg), this contribution is O((Dg)^(3/2))=O(D^2 g), using g<=6D. No nondegeneracy assumption or division by a zero determinant has been made.

The three cases cover both axes, including null signed combinations that are not genuine polygons.

## 5. Conclusion and scope

Each profile level supports at most O_epsilon((D+1)^epsilon D^2 g) labels, combining Sections 3 and 4. By Section 1 there are at most 12D/g levels. The original first-scale partition is pairwise noncongruent, and the recovered canonical integral quadruples distinguish all its labels. Thus r=O_epsilon((D+1)^(3+epsilon)), as claimed. In particular any compatible type with greater piece count at the gate cannot recur at another coprime size in the same dyadic interval.

The new ingredients are the symmetric multiplier/level bound, primitive short-span directions, a two-square transverse norm, removal of the common span gcd via divisibility, and a quadratic-congruence divisor average for the axis stratum. The proof does not need a large fundamental unit, a smaller-scale tiling, a prime distribution heuristic, or an assumption that all signed combinations are polygons. It is a rigorous author-level strengthening conditional on the earlier A55 author-level two-scale theorem; it does not resolve Q10.2. Independent review and external priority remain open.

[Lean scalar checks](../sims/ShapeCapacity53.lean), Lean 4.36.0-rc2 with --error=warning, check the transverse norm, integral span divisibility, zero-numerator exclusion, exact axis residue identity and divisibility, null-axis polar identity and canonical short-area inequality. All seven declarations report only the standard axioms (or a subset). The lattice counting, Gaussian/ordinary divisor estimates, CRT, Smith form and analytic bounds are proved in prose, not claimed kernel-formalized.
