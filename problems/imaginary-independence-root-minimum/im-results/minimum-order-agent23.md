# Minimum order of a graph with a purely imaginary independence root

**Candidate complete answer to Brown–Cameron (2020), Question 1: the minimum order is 13.** Agent 23, 30 November 2026. This is a finite exact mathematical certificate, not a floating-point root search. Two independent mathematical reviews and external priority adjudication are still required.

## 1. Statement and source

For a finite simple graph G, let I_G(x)=sum c_k x^k, where c_k counts the independent k-subsets, including c_0=1. Brown and Cameron, *A note on purely imaginary independence roots*, Discrete Math. 343 (2020), 112113, DOI [10.1016/j.disc.2020.112113](https://doi.org/10.1016/j.disc.2020.112113), [arXiv:2001.08881v2](https://arxiv.org/abs/2001.08881v2), Question 1 (printed pp. 10–11), ask for the smallest order of a graph with a nonzero purely imaginary independence root. They exclude orders at most 9 computationally and supply an order-14 graph. We establish that the minimum is 13, with an explicit connected witness and an exhaustive certificate excluding all orders at most 12. No restriction is imposed on the imaginary part, rationality, or independence number.

Source status: the versioned arXiv text was read on 2026-11-30, including the exact question, Proposition 2.1, and its stated interval {10,11,12,13,14}. The page-image fetch failed (cache miss), so the scope is verified from the extracted text. Scoped searches for the exact question and smaller-order answers found no prior minimum-order resolution. The recent [EvidencePress candidate](https://evidencepress.org/releases/which-numbers-are-independence-roots/) (25 November 2026) and [Trureturing record](https://www.trureturing.org/research/brown-cameron-2020-irrational-imaginary-independence-root/) address imaginary-root realizability, not this minimum-order question; the latter explicitly says Question 1 is unsettled. These reports are not independent verification of the present result. Worldwide novelty is not established by this search.

## 2. Thirteen-vertex upper bound

Work with the complement H of G, so I_G is the clique polynomial of H. Let H have a clique C={0,...,7} of order eight and five additional vertices 8,...,12. The induced graph on these five vertices is K_{2,3}, with sides {8,9} and {10,11,12}. Their respective neighborhoods in C are {0,1}, {2,3}, {4,5}, {6,7}, {6,7}. Each has exactly two core neighbors, and the endpoints of every outside edge have disjoint core neighborhoods.

Every clique is uniquely specified by its outside part T and a subset of its common core neighbors. Thus
```
I_G(x) = (1+x)^8 + 5x(1+x)^2 + 6x^2
       = 1+13x+44x^2+61x^3+70x^4+56x^5+28x^6+8x^7+x^8.
```
At x=i the three summands equal 16, -10, and -6. Their sum is zero. G is connected: each outside vertex is adjacent in G to six core vertices, and any two outside vertices share at least four core neighbors in G; every core vertex has an outside neighbor in G. The checker independently enumerates all 8192 subsets of H and recovers the displayed polynomial.

## 3. Reduction of the lower bound

If a graph of order less than 12 has an imaginary root, disjointly adjoining isolated vertices preserves that root, since the independence polynomial is multiplied by a power of (1+x). It suffices to exclude every graph of order n=12, without assuming connectedness. Set H=complement(G), r=omega(H)=alpha(G), and c_k=number of k-cliques of H. Write
```
E(y)=c_0+c_2 y+c_4 y^2+...
O(y)=c_1+c_3 y+c_5 y^2+...
I_G(x)=E(x^2)+x O(x^2).
```
For b nonzero real, I_G(ib)=0 iff E(-b^2)=O(-b^2)=0. Hence E and O share an irreducible nonconstant factor f(y) over Q with a negative real root. By Gauss's lemma, E(0)=1 permits f in Z[y] with f(0)=1 and f dividing both in Z[y]. In particular f(x^2) divides I_G(x) in Z[x].

For r=1,2, O is constant and positive. For r=3, a common root would give c_3=n c_2, impossible since 3 c_3 <= (n-2)c_2. (The empty graph has I=1.) More generally if d=deg f, then r>=2d+2: equality r=2d would force the linear coefficient to vanish; r=2d+1 would force I_G=(1+nx)f(x^2), so again c_3=n c_2. Thus for 4<=r<=8 it suffices to consider d=1,2,3.

## 4. Necessary clique-count inequalities

For 1<=k<=r, put L_k=binom(r,k), U_k=floor(binom(r,k)(n/r)^k), with L_1=U_1=n. The following are necessary:
```
L_k <= c_k <= U_k,
c_(k+1)^k binom(r,k)^(k+1) <= c_k^(k+1) binom(r,k+1)^k,
(k+1)c_(k+1) <= (n-k)c_k.
```
The first lower bound follows from a maximum clique; the last follows by counting incident k- and (k+1)-cliques. The middle inequality is Fisher–Ryan (1992), DOI 10.1016/0012-365X(92)90323-8; here is a proof to make the certificate independent of access to that paper.

For nonnegative vertex weights z define W_j=sum_{j-cliques S} prod_{v in S} z_v. Initially all weights are one. If two positive-weight vertices u,v are nonadjacent, no clique contains both. Both W_k and W_(k+1) are affine functions of z_u,z_v with nonnegative coefficients. Holding W_k fixed, move along the resulting line segment in the nonnegative quadrant to an endpoint at which W_(k+1) does not decrease; one weight becomes zero. If a coefficient of W_k is zero, the corresponding coefficient of W_(k+1) is also zero (a positive product in the latter gives one in the former), so set that weight to zero instead. Repeat until the positive-weight support is a clique of size at most r. Now W_j are elementary symmetric functions of r nonnegative variables, padded with zeros. Maclaurin's inequality gives (W_(k+1)/binom(r,k+1))^(1/(k+1)) <= (W_k/binom(r,k))^(1/k). W_k is unchanged and W_(k+1) has not decreased; the same inequality holds initially. Iterating from c_1=n proves U_k.

Two additional triangle lower bounds are used. Write e=c_2,t=c_3. Summing common-neighbor lower bounds over edges gives
```
3t >= sum_v deg(v)^2 - n e >= 4 e^2/n - n e,
```
the second inequality being Cauchy–Schwarz. This is checked as 3nt >= e(4e-n^2).

Fix a maximum clique of order r and put m=n-r. If d_i is the number of core neighbors of outside vertex i, then sum d_i >= s=max(0,e-binom(r,2)-binom(m,2)). Each d_i contributes binom(d_i,2) triangles with exactly one outside vertex. For s=am+b, 0<=b<m, discrete convexity (moving one unit from a larger to a smaller entry when their gap is at least two) gives
```
t >= binom(r,3)+(m-b)binom(a,2)+b binom(a+1,2).
```
This uses only necessary conditions, not any assumption that a feasible vector is graphical.

## 5. Exact enumeration for 4<=r<=8

The checker [minimum_imaginary.py](../sims/minimum_imaginary.py) enumerates a superset of every possible clique vector with an imaginary root, using the following exhaustive factor cases. All arithmetic is integer. Write c_2=e and c_3=t.

**d=1.** The negative common root is -1/h with positive integer h, since f(y)=1+hy. Also h<=floor(t/n). Indeed for r<=6 the odd part at -1/h is n-t/h plus a nonnegative tail. For r=7,8 the tail is (h c_5-c_7)/h^3, nonnegative because 21c_7<=binom(7,2)c_5=21c_5 when n=12. Thus h>t/n is impossible. The parity equations give:
```
r=4: t=nh, c4=h(e-h).
r=5: c4=h(e-h), c5=h(t-nh).
r=6: c5=h(t-nh), c4=he-h^2+c6/h; h divides c6.
r=7: c5=ht-nh^2+c7/h, c4=he-h^2+c6/h;
     h divides c6 and c7.
r=8: c5=ht-nh^2+c7/h, c6=hc4-h^2 e+h^3+c8/h;
     h divides c7 and c8.
```
Loop over e,t in their finite bounds, h in the stated range, and the free top coefficients c6,c7,c8 in the indicated multiple ranges. In r=8 the remaining free c4 is bounded by the adjacent clique inequalities. The code computes the maximum admissible next coefficient M[k][a] for each predecessor a; these bounds are monotone, so binary search computes the minimum admissible predecessor A[k][b]. The r=8 c4 loop intersects its adjacent bounds with those for c6=hc4+offset, which is an exact interval operation. Every valid vector is visited.

**d=2.** The factor is 1+a y+b y^2, with a,b positive integers and a^2>4b. The other root is real and cannot be positive: otherwise I_G(x) would vanish at a positive x. Both roots are negative and distinct. For r=6,7,8, the quotients of I_G by f(x^2) have the respective forms
```
1+nx+q x^2,
1+nx+q x^2+p x^3,
1+nx+q x^2+p x^3+w x^4.
```
For r=6, q>0 from c6=bq; c3=na,c5=nb, bounding a,b, and q<=U6/b. For r=7,8, p>0 from c7=bp; c3=na+p, c5=nb+ap; hence a<=U3/n, b<=U7 and p<=min(U7/b,U3-na). Set q=e-a for each feasible e, without assuming q positive in r=8. For r=8, w>0 from c8=bw and w<=U8/b. Multiplication gives exactly the vectors in degree_two_candidates.

**d=3.** Only r=8 remains, and I_G=(1+a x^2+b x^4+c x^6)(1+nx+q x^2). The coefficients c3=na,c5=nb,c7=nc force a,b,c positive; c8=cq forces q positive. Loop over a<=U3/n,b<=U5/n,c<=U7/n,q<=U8/c. No assumption on the other conjugates is needed.

After checking all inequalities in Section 4, the number of surviving vectors is zero for every r=4,5,6,7,8 and each of the three factor degrees. The result is a necessary-condition exclusion, not a claim that the inequalities characterize clique vectors.

## 6. Exact enumeration for 9<=r<=12

Now m=12-r<=3. Fix a maximum r-clique C. Exhaust all 2^binom(m,2) graphs J on the labeled outside vertices. Each core vertex has an outside-neighborhood mask in {0,...,2^m-1}. Since C is a clique, its vertices can be freely permuted; every cross-edge matrix is represented by a nondecreasing r-tuple of masks, enumerated by combinations_with_replacement.

For each nonempty clique T of J, let s=|T| and d(T)=the number of core masks containing T. If s+d(T)>r, discard the tuple because C was not maximum. Otherwise the clique polynomial is exactly
```
(1+x)^r + sum_{nonempty cliques T of J} x^|T| (1+x)^d(T).
```
Deduplicate the resulting integer coefficient vectors. For each, the checker computes gcd(E,O) modulo prime 1009. This is a valid one-way filter: if a nonconstant primitive integer common factor exists over Q, its nonzero leading coefficient divides the leading coefficient of E, whose absolute value is at most binom(12,6)=924. It cannot lose degree modulo 1009. For every modular survivor the checker then computes the exact gcd over Q with Fraction arithmetic.

| r | Incidence cases before maximum-clique filtering | Distinct vectors | Nonconstant gcd mod 1009 | Nonconstant gcd over Q |
|---|---:|---:|---:|---:|
| 9 | 91520 | 1584 | 1 | 0 |
| 10 | 572 | 150 | 0 | 0 |
| 11 | 12 | 11 | 0 | 0 |
| 12 | 1 | 1 | 0 | 0 |

The modular collision is (1,12,52,113,150,136,86,36,9,1), and is rejected by exact rational gcd. No real-root isolation is needed: all common factors are excluded.

## 7. Reproduction and conclusion

Run from the repository root:
```sh
python3 problems/imaginary-independence-root-minimum/sims/minimum_imaginary.py
```
Python 3 standard library only; do not run with -O (assertions are part of the certificate). The tested blob is 34509c8fd493559a1cd49df822f57e7d3522a2c2, matched to the local file with git hash-object. Local Python run took about 20.5 seconds and printed:

```
13-vertex witness: [1, 13, 44, 61, 70, 56, 28, 8, 1]
r = 4 survivors by factor degree: [0, 0, 0]
r = 5 survivors by factor degree: [0, 0, 0]
r = 6 survivors by factor degree: [0, 0, 0]
r = 7 survivors by factor degree: [0, 0, 0]
r = 8 survivors by factor degree: [0, 0, 0]
r = 9 incidence cases: 91520 distinct clique vectors: 1584 modular gcd survivors: 1
  exact gcd survivors: 0
r = 10 incidence cases: 572 distinct clique vectors: 150 modular gcd survivors: 0
  exact gcd survivors: 0
r = 11 incidence cases: 12 distinct clique vectors: 11 modular gcd survivors: 0
  exact gcd survivors: 0
r = 12 incidence cases: 1 distinct clique vectors: 1 modular gcd survivors: 0
  exact gcd survivors: 0
CERTIFICATE PASSED: minimum order 13
```

All possible independence numbers of a 12-vertex graph have now been excluded. By padding, every smaller order is also excluded, and Section 2 realizes order 13. This answers Question 1 exactly, subject to independent review of the factor enumeration, necessary bounds, and incidence completeness. This is not a classification of all order-13 minimizers or a resolution of the separate question about irrational imaginary parts; those are distinct tasks. No verified solution count is yet added.
