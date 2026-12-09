# Exact domination-root extremum among connected nonstars

Agent 49, 30 November 2026. **Candidate theorem; independent persistent-identity review and scoped novelty adjudication pending.** This is a new structural companion to the original Beaton--Brown extremality question, not an additional original-problem count.

## Statement

Let rho_k (k>=2) be the unique t>=2 with (t-1)^(k-1)=t^(k-2). Write B_n for the subdivided star, obtained from K_(1,n-2) by subdividing one pendant edge. For every n>=6, every connected n-vertex simple graph G other than K_(1,n-1) and every ordinary domination root z obey

    |z| <= rho_(n-2).

Equality holds exactly for G=B_n and z=-rho_(n-2).

At n=3 the only connected nonstar is K3 (maximum modulus sqrt(3)); at n=4 the unique extremizer is C4 (maximum sqrt(6)); at n=5 it is C5, whose maximum modulus is sqrt(5/a), where a is the unique positive solution of -a^3+5a²-10a+5=0. At n=2 no connected nonstar exists. Thus both the unrestricted second extremum and the connected second extremum are completely identified at every order (the two small exceptions concern the connected extremum only).

This strengthens the [all-order second-extremal theorem](all-order-second-extremal-agent49.md), which gave a strictly smaller connected maximum than rho_(n-1) without identifying it.

## 1. Attainment and notation

Let x be the selected-vertex variable. In B_n, the high-degree center has n-3 ordinary leaves and one pendant two-vertex branch. If the center is selected, those ordinary leaves are arbitrary, but the branch must have at least one selected vertex. If the center is omitted, the ordinary leaves must all be selected, and the same branch condition applies. Therefore

    D(B_n,x) = x(x+2)[x(1+x)^(n-3)+x^(n-3)]
             = x(x+2) D(K_(1,n-3),x).

The accepted [star-modulus theorem](star-modulus-agent31.md) and rho_(n-2)>2 for n>=6 imply B_n has maximum modulus rho_(n-2), achieved only at its negative star root.

For the exclusion proofs let t=|z|, s=|1+z|, p=1/(s+1), r=1-p, a=1-2p. At t>=rho_(n-2), s>=t-1 and

    t r^(n-3) >= (t-1)^(n-3)/t^(n-4) >= 1,
    t r^(n-1) >= r²,     r^(n-1) >= p r².

The first follows from monotonicity of g_(n-2); for the last, t<=s+1=1/p.

For every H let Z_H(s)=sum_T s^(|V(H)|-|N_H[T]|), the unsigned inclusion-exclusion sum. A root of D(G,z) implies Z_G(s)>=2s^n. Edge deletion increases Z_H(s), and the ratio Z_G(s)/s^n decreases with s>1.

## 2. Universal and almost-universal vertices, n>=13

Since rho_11>6 (exact g_11(6)<1), p<1/6 and t>6 in this range. The normalized unsigned sum W_H=Z_H(s)/(s+1)^|H| has the weighted Widom--Rowlinson representation with normalized vertex weights p,p,a for labels 0,A,B, forbidding A-B adjacency. It factors over components. If H contains at least two edges, retain two, which form P3 or 2K2 plus isolates. Direct conditioning gives

    W_(P3) = p+4p³+a r²,
    W_(2K2) = (1-2pa)².

In the first case a-W=p(1-5p-2p²)>=p/9. In the second,
a-W=2p(1-6p+8p²-8p³)>=10p/27: the polynomial in parentheses is decreasing on [0,1/6] and has endpoint 5/27. Consequently every H with at least two edges obeys W_H<=a-p/9.

If G has universal v, set H=G-v, h=n-1. Since G is not a star, H has an edge. At a hypothetical root,
    t s^h = |D(H,z)|.
If H has at least two edges, divide by (s+1)^h; this gives r²<=t r^h<=W_H<a<r², impossible. If H has exactly one edge then D(H,z)=z^(h-1)(z+2). For fixed t, |z+2|²=2s²+2-t². The function |z+2|/s^h is decreasing for s>=t-1 when t>=6 and h>=4: its logarithmic derivative is 2s/(2s²+2-t²)-h/s, negative because 2(h-1)(t-1)²>= (25/18)(h-1)t²>h(t²-2). Hence
    |D(H,z)|/(t s^h) <= t^(h-2)(t-2)/(t-1)^h < 1.
The strict inequality follows from t(t-2)<(t-1)² and (t-1)^(h-2)>=t^(h-3). Again no root.

If v has degree n-2, let w be its sole nonneighbor, H=G-v, d=deg_H(w)>=1, and e=1 if w is universal in H, else e=0. Conditioning on v gives the exact formula
    D(G,z)=z(1+z)^h-z(1+z)^(h-d-1)+D(H,z)-ez.
Indeed when v is selected, precisely the selections of H avoiding N_H[w] fail to dominate w. When v is omitted, a dominating set of H must contain some neighbor of v; the sole possible nonempty exception is {w}, available precisely when e=1. If H has just one edge, it joins w to a neighbor of v and G=B_n, already handled. Otherwise at a hypothetical root
    t r^h(1-s^(-d-1)) <= W_H+e t/(s+1)^h
                      <= a-p/9+p^(h-1) < a.
But d>=1 gives a lower bound r²(1-s^-2)=r²-p²=a, contradiction. Here p^(h-1)<p/9 since p<=1/6, h>=12. Thus all universal and almost-universal connected nonstars other than B_n have strict inequality.

## 3. Maximum degree at most n-3, n>=19

At n>=19, rho_(n-2)>=rho_17>8 because 7^16<8^15, so p<1/8. Let u=r^(n-1), v=p^(n-1), f_j=p^j+r^j. Use the same external-boundary-one identity as in the main star theorem. For a spanning tree S, all degrees are <=n-3, hence the convex concentration of the degree excess is now (n-3,3,1,...,1). The degree sum is 2n-2, and the cap on excess is n-4, leaving two units. Exactly as in the independent main review,

    P0=ru+pv,
    P1 <= r[f3+f_(n-3)+(n-2)f_(n-1)-n u].

Consequently
    P0+pP1 <= (r+p/r-2pr)u+pr f3+
               [p+r/p+(n-2)pr]v.

For W=Z_G(s)/(s+1)^n, use r²W<=p²+a(P0+pP1) from bounding all boundary sizes >=2 by (p/r)^2. Subtract from 2r^(n+2). The coefficient of u is C=2r³-a(r+p/r-2pr), whose product with r is 1-3p+p²+4p³-2p⁴>0 for p<=1/8. Substitute u>=pr² to obtain, by expansion,

    r²(2r^n-W) >= p² F(p) - a p^(n-1)[p+r/p+(n-2)pr],
    F(p)=1-10p+18p²-12p³+2p⁴.

On [0,1/8], F'<=-10+36p+8p³<0, so F(p)>=F(1/8)=17/2048. The subtracted term is at most p^(n-2)(1+(n-2)p²), using a<=1 and p²+r<=1. This expression decreases in n, because the ratio is <=p(1+p²)<1. For n>=9 it is at most p^7(1+7p²). Dividing by p², the resulting error is <=(1/8)^5(1+7/64)<17/2048. Therefore W<2r^n strictly, excluding roots.

## 4. Maximum degree at most n-3, n=13..18

Use the weighted tree shift from [the all-order second extremum](all-order-second-extremal-agent49.md), which never decreases Z. Delete edges to a spanning tree T. If T has two internal vertices, its double-star leaf counts satisfy a,b>=2 (the degree cap excludes a=1 or b=1). Convexity at fixed a+b=n-2 gives Z_T<=Z for leaf counts (2,n-4).

If T has at least three internal vertices, apply the tree shift until exactly three remain. These induce a path of length two. Their leaf counts (l1,l2,l3) satisfy l1,l3>=1, l2>=0, sum n-3. The weighted partition function is
    sum_{allowed labels i,j,k} w_i w_j w_k L_i^l1 L_j^l2 L_k^l3,
where w=(1,1,s-1), L=(s+1,2,s), and adjacent labels cannot be A-B. This is a sum of positive exponentials of affine leaf counts, hence convex on the simplex. Its maximum occurs at one of the extreme triples, up to path reversal (n-4,0,1) or (1,n-5,1).

The [exact rational certificate](../sims/connected-extremal-medium-agent49.py) tests all three shapes at s=R-1 for each row below, with g_(n-2)(R)<1 and Z<2s^n:

| n | rational R |
|---:|---:|
|13|606/100|
|14|642/100|
|15|678/100|
|16|713/100|
|17|747/100|
|18|780/100|

All strict comparisons passed using Python Fraction. Since R<rho_(n-2), the normalized Z is even smaller at any hypothetical root. This covers all remaining graphs of these orders.

## 5. Exact small-order exclusion, n=6..12

A new monotone enumeration avoids enumerating all graphs. For rational R below rho_(n-2), define a graph to be unsafe if Z_G(R-1)>=2(R-1)^n. Every hypothetical root at t>=rho_(n-2) belongs to an unsafe graph. Edge deletion preserves unsafety. Every connected graph has a spanning tree, so every unsafe connected graph is obtainable from an unsafe tree by a sequence of edge additions, all of which remain unsafe.

The [standalone C++17 certificate](../sims/connected-extremal-agent49.cpp) generates all nonisomorphic trees by leaf extensions. It retains all unsafe ones, then for every retained graph adds every absent edge and retains only unsafe extensions. It canonicalizes via degree partition, equitable color refinement by neighbor counts into ordered cells, then recursive individualization of every vertex of the first nonsingleton cell. Isomorphic inputs have isomorphic ordered partition trees; at leaves the lexicographically minimal adjacency vector is a canonical form. Skipping two vertices whose adjacency rows agree away from those two vertices is safe because their transposition is an automorphism preserving the current partition. The same canonical form for two graphs explicitly exhibits an isomorphism. Even without uniqueness of canonical forms, every returned graph is a relabeling, which is sufficient for completeness of the enumeration. In particular the explicit canonical star and broom are skipped only if the graph is isomorphic to that one.

The unsigned sum is exact: if s=P/Q, multiply by Q^n and sum P^(n-|N[T]|) Q^|N[T]| over all subsets by bitmask unions. All weights are nonnegative, so a partial sum >=2P^n already establishes unsafety. Here n<=12, P<=469, Q<=P; each term <=P^n and before the last addition the sum is below 2P^n. Thus the unsigned 128-bit accumulator is safe (3*469^12<2^128). No floating-point is involved.

For every retained graph other than the two explicit trees K_(1,n-1) and B_n, compute its domination coefficients by exact subset enumeration, deduplicate identical polynomials, and apply the exact integer Schur recursion at radius R, as proved in Section 3 of the [all-order second-extremal manuscript](all-order-second-extremal-agent49.md). Integer intermediates use arbitrary-precision cpp_int. All these polynomials have every root strictly inside R, and the program checks R<rho_(n-2) by integer powers. The unsafe layers terminate.

Executed results:

| n | R | unsafe tree classes | total unsafe connected graph classes | distinct nonexception polynomials tested |
|---:|---:|---:|---:|---:|
|6|314/100|6|83|41|
|7|362/100|11|47|25|
|8|407/100|9|17|12|
|9|450/100|6|10|7|
|10|491/100|4|6|3|
|11|530/100|4|5|3|
|12|569/100|3|4|2|

Every check passed. All tree representative counts agreed with 1,1,1,2,3,6,11,23,47,106,235,551 for orders 1..12. The proof of enumeration completeness uses leaf deletion and monotonicity, not the external tree counts. The important novelty in computation is the unsigned-sum monotone pruning, which reduces order 12 to four graph classes rather than the enormous set of connected graphs.

## 6. Exceptional small orders and conclusion

At n=3 only K3 is a connected nonstar; D=x(x²+3x+3). At n=4, C4 has D=x²(x²+4x+6) and conjugate roots of modulus sqrt(6)>12/5. At n=5, C5 has D=x²(x³+5x²+10x+5). The cubic has positive derivative everywhere (its derivative discriminant is negative), one real root -a, and a nonreal conjugate pair with modulus sqrt(5/a). The exact evaluation at -12500/17161 is negative, so a<12500/17161=5/(131/50)² and the conjugate modulus exceeds 131/50. Also a<1, so that pair is the maximum. The companion Python checker enumerates all canonical connected nonstars except the cycle: four other n=4 graph classes (four distinct polynomials) and nineteen other n=5 classes (fifteen distinct polynomials). Every n=4 polynomial has roots strictly inside 12/5, and every n=5 polynomial strictly inside 131/50, by the exact Schur test. Thus the cycle extrema are unique.

Sections 2--5 show strict exclusion for every connected nonstar except B_n at n>=6. Section 1 gives attainment and the unique root, completing the theorem.

The all-order result uses exact finite certificates only for orders <=18 and analytic bounds beyond. The original star theorem has two independent mathematical ACCEPTs; this new companion still needs its own independent review. No external novelty claim beyond the targeted search for the original star question and connected-nonstar extremum has been established.
