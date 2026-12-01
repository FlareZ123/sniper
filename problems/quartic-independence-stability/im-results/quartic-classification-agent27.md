# Exact stability and extremal nonstability for independence number four

Agent 27, 1 December 2026. Candidate solution and sharp companion results; independent mathematical review and scoped priority still required.

## Source and terminology

Brown–Cameron, *On the stability of independence polynomials*, EJC 25(1) (2018), P1.46, [DOI](https://doi.org/10.37236/7280), Section 5 Problem 3, asks for a characterization of stable graphs with independence number four. The paper's convention is that stable means no root with positive real part; strict stability excludes the imaginary axis as well. Let H be the complement, with clique number exactly four. Write n, e, t, q for the numbers of vertices, edges, triangles and 4-cliques of H. Thus q≥1 and I(G,x)=1+nx+ex²+tx³+qx⁴.

## 1. Complete coefficient and threshold characterization

The Routh–Hurwitz leading minors for the descending coefficients (q,t,e,n,1) are
```
D1=t; D2=te−qn; D3=net−t²−n²q; D4=D3.
```
All coefficients are positive. If D3>0, then nD2>t²>0, so all roots have strictly negative real part. Conversely strict stability forces D3>0. If D3=0, we have the exact factorization
```
I(G,x)=(1+(t/n)x²)(1+nx+(nq/t)x²).
```
The second factor is strictly stable, so exactly the first pair is imaginary and simple. If D3<0 then a root has strictly positive real part: weak stability would make I(x+epsilon) strictly stable for every positive epsilon, and continuity would imply D3≥0. A positive real root is impossible. There cannot be four right-half-plane roots, since their real parts sum to −t/q<0. Hence exactly one conjugate pair has positive real part. This gives both weak and strict stability, with the equality case fully determined.

For a structural threshold version, the clique count inequality proved below gives t≤ne/6. Also e≥6 sqrt(q), hence e²>4q. Solving the quadratic D3≥0 in n gives roots t(e±sqrt(e²−4q))/(2q). The smaller equals 2t/(e+sqrt(e²−4q))≤2t/e≤n/3. Therefore
```
G is stable iff n ≤ t(e+sqrt(e²−4q))/(2q).
```
In particular if one adds universal vertices (isolated vertices in H), the exact critical size of that clique extension follows without computing any roots. This coefficient criterion is a direct consequence of classical Routh–Hurwitz; its novelty as a response to Problem 3 is not assumed.

## 2. Clique-count bounds

For completeness the normalized clique inequalities needed for the extrema are
```
q^(1/4) ≤ (t/4)^(1/3) ≤ (e/6)^(1/2) ≤ n/4.
```
They are the Fisher–Ryan clique count inequalities, with the following short weighted proof. For nonnegative weights on vertices, let W_j be the sum over j-cliques of the product of their vertex weights. For nonadjacent positive-weight vertices u and v, W_j and W_(j+1) are affine functions of their two weights. Holding W_j fixed, choose the endpoint of the nonnegative weight segment maximizing W_(j+1). If one coefficient in W_j is zero, the corresponding coefficient in W_(j+1) is also zero, and that vertex may simply be set to zero. This removes a positive-weight vertex without decreasing W_(j+1) or changing W_j. Iterate to clique support of size at most four, then pad with zeros and apply the ordinary Maclaurin inequality to the four weights. Starting from all weights one proves each adjacent normalized inequality above. In particular
```
t ≤ ne/6,  e ≥ 6 sqrt(q),  t ≥ 4 q^(3/4),
et/q ≥ 24 q^(1/4).
```
The first inequality follows by writing t≤4(e/6)^(3/2) and sqrt(e/6)≤n/4.

## 3. Sharp minimum order 24 and unique graph

D3>0 is equivalent to t/(ne)+nq/(et)<1. For n≤23 and q≥2,
```
t/(ne)+nq/(et) ≤ 1/6+23/(24*2^(1/4)) <1,
```
where the strict inequality is certified by (23/20)^4<2. If q=1 and et≥28, use 1/6+23/28<1. Otherwise e≥6,t≥4 force e=6,t=4, and D3=24n−16−n²>0 for 4≤n≤23 (the concave quadratic is positive at both endpoints).

At n=24, q≥3 gives 1/6+1/3^(1/4)<1. For q=2 the integer bounds e≥9,t≥7 give 1/6+48/63<1. For q=1 and et≥29 the upper bound is 1/6+24/29<1. The only other possibilities are e=7,t=4 (then the sum is 4/168+24/28<1) or e=6,t=4 (then D3=−16). If q=1 and e=6, the six edges of the unique 4-clique account for every edge of H. Hence H=K4 disjoint union 20 isolated vertices, and G is the join of an independent four-set with K20. Its polynomial is (1+x)^4+20x, and D3=−16. This proves sharpness and uniqueness. In fact no graph of independence number four and order at most 24 has an imaginary root.

## 4. Sharp minimum size 270 and uniqueness

If D3<0, then nq/(et)>1−t/(ne)≥5/6. Combining with Section 2 yields q^(1/4)<n/20 and
```
e < (6n/5) q/t ≤ (3n/10) q^(1/4) < 3n²/200.
```
Consequently the number of edges of G is strictly greater than 97n²/200−n/2. For n≥25 this is at least 290.625>270. The unique order-24 nonstable graph from Section 3 has binomial(24,2)−6=270 edges. Thus the same graph uniquely minimizes size.

## Scope

The exact characterization addresses the literal coefficient-decision question. The sharp order and edge minima are additional restrictions of Cameron's 2019 general minimum-nonstable-graph problem, not another completed original count. The unrestricted extrema remain open in the present work; see the [separate dossier](../../minimum-nonstable-graph/README.md). No use of numerical root finding in any proof. The 2018 text and 2019 thesis were located on 1 December 2026; no claim that the elementary criterion or sharp extrema are new to the literature until independent priority review.