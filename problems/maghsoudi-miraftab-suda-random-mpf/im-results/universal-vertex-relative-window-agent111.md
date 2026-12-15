# Universal vertices, complement-edge obstructions, and relative near-complete MPF probability

Agent 111, 2026-12-15. **Author-level companion theorem, independent review and scoped priority pending.** This does not claim another original problem or a second independent review of A134: the same persistent identity already accepted the exact manuscript blob b991a4cbe3d8e1eab842855ff92498b1cb4d9356 in [the earlier review](independent-review-and-square-free-counts-agent111.md). The new result is relative-error control, not the previously established additive all-density formula.

## 1. Statements

Let G be a finite simple graph on n vertices, with adjacency matrix A. Exact MPF means A=BC over the nonnegative integers for symmetric binary zero-diagonal matrices B,C of the same size. Write F for the complement, m for its number of edges, and d_F for its degrees.

**Theorem 1 (regular factor and a universal vertex).** If G has a universal vertex and is factorable with at least one regular factor, then G is complete. There are no assumptions on degree spread, connectivity of either factor, or the order of G.

**Theorem 2 (noncomplete universal target).** Suppose G is factorable, has a universal vertex u, and is not complete. Write b,c for the factor degrees of u. Then b,c>=2, bc=n-1, and both factors are irregular. Moreover:
* there are at least c distinct vertices of F with degree >=c, and at least b distinct vertices of F with degree >=b;
* some vertex has degree >=b+c-1 in F;
* m>=n-1.

In particular any noncomplete factorable graph has at least ceil(n/2) complement edges (and the stronger n-1 bound when it has a universal vertex). The general n/2 bound is sharp for even n>=4: K_n minus a perfect matching factors as P(PA), where P is the permutation matrix of the deleted matching, PA is symmetric binary loopless, and P^2=I.

**Theorem 3 (strengthened relative near-complete window).** Define the exact constant

    c_even = inf { y^2/(2 log(cosh(y)-1)) : y>0, cosh(y)-1>1 }.

It satisfies 1/(1/e+1/6) <= c_even < 2 (numerical minimization suggests 1.8952256; no numerical approximation is used in the proof). Put N=binom(n,2), p=1-q. For every fixed 0<c0<c_even, uniformly for 0<=q<=c0/n,

    Pr(G(n,p) is factorable) = p^N * (1_{n=1 mod 4} + o(1)).

Equivalently the probability of a noncomplete factorable graph, divided by p^N, tends to zero uniformly in that interval. This strengthens the earlier sufficient constant 24/29 in the first version of this manuscript. It is not claimed that c_even is the true threshold. For even n, perfect-matching complements give a nonvanishing relative mass at nq=e and exponential growth for fixed nq>e; the remaining interval is c_even <= nq < e.

**Theorem 4 (both-irregular factors are negligible at every fixed near-complete density).** For every fixed c0>0, uniformly for 0<=q<=c0/n, the probability of a target that admits a factorization with both factors irregular is o(p^N). In particular any noncomplete factorable target with minimum complement degree bounded and maximum complement degree below n/2 must either have a regular factor or have at least floor(sqrt(n)/3) vertices with complement degree at least floor(sqrt(n)/3), for all sufficiently large n depending on the bound.

**Theorem 5 (regular factor and complement leaves).** Suppose F has no isolates and G has an a-regular factor B with a>=2. If F has a leaf whose neighbor is not a leaf, then F is the corona of an s-regular graph on h centers, each with r leaves, where r>=1, r=1 mod a, s=0 mod a, h=1 mod a, and either r>=3 or r=1,s>=2. If all leaves occur in K2 components and there is at least one other component, then a=2, n is even, and all other vertices have odd degree >=3. For every fixed c0<e, corona complements have relative mass o(1); the K2-plus-odd-degree case has relative mass o(1) throughout the window c0<c_even.

## 2. Proof of Theorem 1

Transposition gives BC=CB=A, hence B commutes with A. Suppose B is a-regular (exchange factor names otherwise). It commutes with the all-ones matrix J, so also with F=J-I-A.

Let U be the nonempty set of isolated vertices of F, i.e. universal vertices in G, and V its complement. If G is not complete then V is nonempty. For u in U and x arbitrary, (BF)_{xu}=0. Thus (FB)_{xu}=0. For v in V choose x with F_{xv}=1. All entries in the sum are nonnegative, so B_{vu}=0. Therefore B is block diagonal with respect to U,V, each block still a-regular.

Every A entry across U,V is one. Fix v in V and sum the equations A_{iv}=(BC)_{iv} over i in U. Only B entries within U contribute, and their column sums are a. Thus

    |U| = a sum_{k in U} C_{kv}.

Exchange U,V and fix u in U to get a divides |V| as well. Hence a divides n. On the other hand at any u in U, summing the row of CB=A gives n-1=a deg_C(u). Thus a divides n-1, so a=1. B has a unique neighbor w of u, distinct from u. But (BC)_{uw}=C_{ww}=0 while u is universal. Contradiction.

**Full finite-matrix Lean formalization.** [MPFUniversal111.lean](../sims/MPFUniversal111.lean), exact Git blob c64ea820831be8c7a136650b5f0a33ae7880600b, [immutable CI source](https://github.com/FlareZ123/sniper/blob/7db00b1af33c8f3fab867e60997987be9c1f7da4/problems/maghsoudi-miraftab-suda-random-mpf/sims/MPFUniversal111.lean). The main theorem `regularFactorUniversalComplete` quantifies over arbitrary n and matrices Fin n -> Fin n -> Nat. `Adj` is symmetry, zero diagonal, and entries <=1. `prod` sums literally over the nodup List.finRange n; `univ` is zero complement row, equivalent under Adj to adjacency to every other vertex. The proof derives commutation, block closure, both divisibilities, then a contradiction from the unique matching neighbor. It does NOT assume the degree-transport lemma, graph complement closure, or the block-counting identities as axioms. The exact local Lean 4.36.0-rc2 run with warningAsError=true compiled, printed 3 strict axiom reports (main theorem and bClosed: propext, Classical.choice, Quot.sound; blockDvd: propext, Quot.sound), and leanchecker replay succeeded. The general grid witness and degree-product statements are separately checked in MPFGrid111.lean (see Section 4); the counting and probabilistic consequences are handwritten.

## 3. Proof of Theorem 2: universal-root square array

For each vertex z write b_z,c_z,d_z for the B,C,G degrees. The standard unique-witness transport gives d_z=b_z c_z; b is transported along C-edges and c along B-edges. For completeness, an edge x-B-y gives a bijection between the C-neighbors z of y and the C-neighbors w of x by replacing x-B-y-C-z with the unique x-C-w-B-z witness; the inverse follows from the same argument with x,y reversed. The other transport follows by swapping B,C. Summing BC rows gives the degree product.

First, the universal vertex maximizes both factor degrees. Indeed BA=AB and

    (AB)_{uv}=b_v-B_{uv},
    (BA)_{uv}=sum_{w in N_B(u)} A_{wv} <= b_u-B_{uv}.

The inequality uses the zero diagonal A_vv=0; the row of A at u has every off-diagonal entry one. Therefore b_v<=b=b_u; similarly c_v<=c=c_u. Since d_u=n-1, bc=n-1. Every vertex has positive target degree, so both factor degrees are positive everywhere. By Theorem 1 both B,C are irregular. Thus b,c>=2.

Put X=N_B(u), Y=N_C(u). They are disjoint by the target's zero diagonal, with sizes b,c. For each x in X and y in Y the path x-B-u-C-y gives A_xy=1, and therefore a unique z with x-C-z-B-y. Define z=z(x,y). It is never u, since x-C-u would violate edge disjointness. Conversely every z!=u has exactly one u-B-x-C-z witness and exactly one u-C-y-B-z witness. These force precisely the pair (x,y) and its z. Hence X times Y bijects V(G) minus {u}; transport gives b_z=b_x and c_z=c_y.

Irregularity of B and maximality at u give v!=u with b_v<b. Its unique u-B-x-C-v witness has b_x=b_v<b. Irregularity of C analogously gives y in Y with c_y<c. The c distinct cells in this row have complement degree

    d_F(z)=bc-b_x c_y >= c,

and the b distinct cells in the selected column have d_F>=b. Their intersection has d_F>=bc-(b-1)(c-1)=b+c-1. Finally, summing over the entire square array and excluding u's zero complement degree,

    2m=(bc)^2-(sum_{x in X} b_x)(sum_{y in Y} c_y)
       >= b^2 c^2-(b^2-1)(c^2-1)
       = b^2+c^2-1 >= 2bc-1=2n-3.

Since 2m is even, m>=n-1. If F has no isolates instead, its degree sum is >=n, giving the general ceil(n/2) obstruction. The even-order deleted-matching example attains it; factorability at n=2 after deleting the matching also gives the zero graph, but no nontrivial target is needed for sharpness.

## 4. General near-universal grid and both-irregular factors

The grid proof in Section 3 in fact works for **every** root u: the unique witnesses identify N_G(u) with N_B(u) times N_C(u), not just at universal vertices. If z corresponds to (x,y), then b_z=b_x, c_z=c_y; also c_x=c_u and b_y=b_u. All these statements are formally checked in [MPFGrid111.lean](../sims/MPFGrid111.lean), exact Git blob de0067627cc39c1e2543b3818aa042dcee8f0a9f. It imports the exact finite-matrix definitions of MPFUniversal111, proves degree transport via interchange of finite sums, proves degreeProduct, and proves both mutually unique witness directions and gridDegree; local Lean 4.36.0-rc2 with warningAsError=true and leanchecker replay passed, all four printed theorem axiom sets are [propext, Quot.sound]. The handwritten counting consequences and probability estimates are not claimed kernel-proved.

Fix K and assume min d_F=ell<K and min d_G>=n/2. Choose u with maximum d_G=n-1-ell, let b=b_u,c=c_u, and swap factors if needed so b>=c. Then bc=n-1-ell, b>=sqrt(n-K), c<=sqrt(n). Comparing BA and AB, now with the ell missing neighbors of u, gives

    (AB)_{uv}=b_v-B_{uv}-sum_{w in N_F(u)} B_{wv},
    (BA)_{uv}<=b-B_{uv},

so b_v<=b+ell and similarly c_v<=c+ell for all v. Assume C is irregular (in particular this holds when both factors are irregular). Since b>ell for sufficiently large n, some x in N_B(u) also lies in N_G(u); by transport c_x=c. Its grid coordinate gives a y_0 in N_C(u) with c_{y_0}=c.

If all vertices with c_v!=c were outside N_G(u), they would lie in N_F(u), a set of size ell, since u has c_u=c. The B-neighbors of any such vertex also have c_v!=c, by transport, so b_v<=ell-1. But d_G(v)=b_v c_v<=(ell-1)(c+ell)=O_K(sqrt(n)), contradicting min d_G>=n/2 for large n. Thus some y_1 in N_C(u) has c_{y_1}!=c. Of y_0,y_1 select y_low of smaller C-degree. For each x in N_B(u) the corresponding two grid cells differ in G-degree by at least b_x. Because c_x=c and min d_G>=n/2, b_x>=n/(2c)>=b/2. The smaller-degree column therefore contains b distinct vertices of F-degree >=b/2. For t=floor(sqrt(n)/3) and n large this yields t vertices of F-degree >=t. No assumption of exact universal vertices is needed.

Now fix arbitrary c0>0. For q<=c0/n put x=q/(1-q); write Z(E)=sum_{F in E} x^{|E(F)|}, which is Pr(F in E)/p^N. Choose fixed K>e(c0+1)+1. Uniformly for large n, nx<=c0+1. If min d_F>=K, the edge count is >=k=ceil(Kn/2). The successive-term ratio in the binomial sum for Z is <=Nx/(k+1)<1 by a constant margin, and its first term <=(eNx/k)^k=exp(-Omega(n)). Hence this case is negligible. If min d_G<n/2, F has a vertex of degree at least floor(n/2)-1. Its probability is bounded by n 2^n (c0/n)^(floor(n/2)-1)=exp(-Omega(n log n)). Finally, if t vertices have F-degree >=t then at least k'=ceil(t^2/2) edges meet their t-set. A union bound gives probability <=n^t (2 e n q/t)^k'=exp(-Omega(n log n)). Uniformly p^N>=exp(-O(n)), so the latter two cases also have Z=o(1). The deterministic result just proved excludes all other both-irregular targets. This proves Theorem 4.

## 5. Regular factors: block congruence and leaf classification

Suppose B is a-regular. Then B commutes with F=J-I-A as in Theorem 1. If S is a union of connected components of B, its indicator 1_S satisfies B1_S=a 1_S. Thus B F1_S=a F1_S, and the function F1_S is constant on every B-component: in such a component, its maximum equals the average of all B-neighbor values, forcing all neighbors of a maximizer to attain it, and connectivity propagates. (Here a>=1; a=0 makes A zero, already negligible by the high-minimum-F case.) In particular the B-components form an equitable partition of F: the number of F-neighbors in any B-component is constant on each B-component.

For every B-closed set S and every vertex v, sum (BC)_{iv} over i in S. The restricted B column sums are a, so

    |S|-1_{v in S}-d_F(v,S) = a sum_{j in S} C_{jv}.          (1)

Thus the left side is divisible by a. Taking S all vertices gives all d_F(v) congruent to n-1 modulo a. Noncomplete G with a regular factor has no universal vertex by Theorem 1, hence F has no isolates.

For a>=2 suppose there is a leaf of F whose unique neighbor is not a leaf. Let L be the set of all such leaves. Degree classes of F are B-closed by the eigenvector argument with S=all vertices, and the leaf class can be refined by its F-neighbor count into the leaf class, constant on each B-component. Hence L is B-closed and independent in F. Choose a B-component S contained in L. From (1) at a vertex of S, |S|=1 mod a. Every vertex outside S has d_F(v,S)=1 mod a, hence at least one F-neighbor in S. The independence of L implies S=L. Any leaf outside L would lie in a K2 and have no F-neighbor in L, impossible. Every center outside L has at least one leaf neighbor.

Take a center's B-component T. Some leaf has its neighbor in T. The count F1_T is constant on the B-component L, so every leaf has its unique neighbor in T. Since all centers have leaf neighbors, T is the entire center set. Thus all centers have a common number r>=1 of F-neighbors in L and common internal F-degree s>=0. Let h=|T|. Then |L|=rh. Equation (1) for S=L, comparing a leaf and a center, gives r=1 mod a. For S=T, a leaf gives h=1 mod a; a center gives s=0 mod a. Since center degree r+s>=2, either r>=a+1>=3 or r=1,s>=a>=2. This is precisely the asserted corona necessity.

If there are leaves but no attached leaves, all leaves lie in K2 components. Their set L is B-closed by degree transport (or the eigenvector argument). If the rest is nonempty, (1) for S=L gives |L|-2=0 mod a on a leaf, |L|=0 mod a on any other vertex. Therefore a divides 2, hence a=2. The global degree congruence forces n even and all other degrees odd >=3. This proves Theorem 5's deterministic classification, with the pure matching case separate.

## 6. Relative probability: matching and corona cases

For a=1 the regular factor is a fixed-point-free involution P, so n is even. The complement F commutes with P and contains every mate edge: (PA)_{vv}=A_{P(v),v}=0 since C=PA. On unordered nonmate pairs P has exactly n(n-2)/4 orbits of size 2. Hence for this P, the total complement weight is at most x^(n/2)(1+x^2)^(n(n-2)/4). There are M_n=n!/(2^(n/2)(n/2)!) matchings. The union bound and Stirling's formula yield

    Z <= M_n x^(n/2) (1+x^2)^(n(n-2)/4)
      <= poly(n) (nx/e)^(n/2) exp(O(c0^2)),

so Z=o(1) uniformly for c0<e. The pure-matching complement case satisfies the same bound independently of a.

For the corona case n=(r+1)h, choose the h centers and their r-leaf sets. The number of choices is n!/(h!(r!)^h). For s-regular graphs on the h centers, the pairing count gives at most (hs)!/(2^(hs/2)(hs/2)!(s!)^h), interpreted as 1 for s=0 and 0 if hs is odd. The edge count M=(r+s/2)h is at least n/2. With c'=nx, standard Stirling bounds (constant times a square-root prefactor on factorials) give, uniformly in the integer parameters,

    Z_{r,s} <= poly(n) (c'/e)^M
              * [(r+1)/r! * (s/(r+1))^(s/2)/s!]^h.

Here 0^0 is interpreted as 1. The prefactor can be taken polynomial in n because hs<=n^2 and the factorial estimates are applied only to n!, h!, (hs)!, and (hs/2)!. For every integer s>=1, s!>=s^(s/2), by pairing j and s+1-j whose product is >=s (the middle factor for odd s is >=sqrt(s)). If r>=3, (r+1)/r!<=1 and the bracket is <=1. If r=1 and s>=2 the bracket is <=2*2^(-s/2)<=1. Thus summing over at most n^2 integer pairs (r,s) gives Z=o(1) for every fixed c0<e.

## 7. Gaussian pairing bound and the remaining regular cases

For any allowed degree set D subset of positive integers, define f_D(y)=sum_{d in D} y^d/d!. For a degree sequence d_1,...,d_n of even sum 2M, the number of labelled simple graphs with those degrees is at most (2M)!/(2^M M! product_i d_i!), since each simple graph corresponds to product_i d_i! distinguishable stub pairings. A standard normal Z has E[Z^(2M)]=(2M)!/(2^M M!), as follows by integration by parts. Enlarging the sum to all positive degree sequences, using absolute moments for odd total degree and monotone convergence, yields

    sum_{F: d_F(v) in D for all v} x^{|E(F)|}
       <= E[f_D(sqrt(x)|Z|)^n].                            (2)

The same inequality applies to smaller vertex sets without changing x.

**No leaves.** The permitted degrees are D={d>=2 : d=n-1 mod a}. For every a>=2 and y>=0,

    f_D(y) <= cosh(y)-1.                                    (3)

For a=2 this is equality in the even class, or follows from cosh(y)-1-(sinh(y)-y)=exp(-y)-1+y>=0 in the odd class. For a>=3, keep every selected even index and replace each selected odd d>=3 by its even neighbors d-1,d+1. These sets of even indices are disjoint, because selected indices are spaced by at least 3. If t_j=y^j/j!, then t_(d-1)+t_(d+1)=t_d(d/y+y/(d+1))>=t_d for y>0 by AM-GM, since 2 sqrt(d/(d+1))>=1. All replacement indices are >=2. This proves (3) by summing disjoint contributions; y=0 is immediate.

Let c_even be as in Theorem 3. Its lower bound follows from (2j+1)!>=6^j j! (induction) giving sinh(y/2)<=(y/2) exp(y^2/24), hence

    cosh(y)-1=2 sinh(y/2)^2 <= (y^2/2) exp(y^2/12).
    log(cosh(y)-1) <= y^2/(2e)+y^2/12,

using log(t)<=t/e for t>0 (the maximum of log(t)/t occurs at e). Therefore c_even>=1/(1/e+1/6). At y=2, cosh(2)-1>=2+2/3+4/45>11/4>e by the exponential series, so c_even<2<e.

Choose c0<c1<c_even. For all y>0, log(cosh(y)-1)-y^2/(2c1)<0: for cosh(y)-1<=1 it is immediate, otherwise it follows from the definition of c_even. The expression tends to -infinity at both zero and infinity, so its supremum is some -eta<0. Equations (2) and (3), with the Gaussian integral E exp(t Z^2)=(1-2t)^(-1/2) for 2t<1, yield

    Z <= n exp(-eta n) / sqrt(1-nx/c1) = o(1).

The factor n unions over all possible a, and nx<=c0/(1-c0/n) is eventually bounded away from c1. This handles all regular-factor targets with minimum F-degree at least 2.

**K2 components and other odd degrees.** By Theorem 5, the remaining class has a matching on a subset of k vertices (even k), and all other vertices have odd degree >=3. Write g(y)=sinh(y)-y. Summing the upper bound (2) over the possible matching subset sizes, and using a second independent standard normal W to encode the exact matching count M_k=E[W^k] for even k, gives

    Z <= E[(g(sqrt(x)|Z|)+sqrt(x)|W|)^n].

Indeed expansion yields the desired terms for even k, and additional nonnegative terms for odd k. The empty subset and empty remainder are allowed as an overcount. We claim the following deterministic two-variable bound, with R=sqrt(y^2+z^2):

    g(y)+z <= max{ R, cosh(R)-1 }       (y,z>=0).           (4)

For 0<R<=7/4, the positive series for g gives g(y)<=(y/R)^3 g(R). Also g(R)/R <= (R^2/6)/(1-R^2/20)<=2/3: successive terms after the first have ratio <=R^2/20, and the rational inequality holds at R=7/4. Put t=z/R. Then

    g(y) <= (2/3)R(1-t^2)^(3/2) <= R(1-t).

For the last inequality, t=1 is immediate; otherwise square after dividing by 1-t and use (1-t)(1+t)^3<=27/16, by AM-GM on 1-t and three copies of (1+t)/3. For R>=7/4, instead g(y)<=(y/R)^2 g(R). Completing the square gives

    g(y)+z <= g(R)+ R^2/(4g(R)).
    R^2/(4g(R)) <= 3/[2R(1+R^2/20)] <= 3/4 <= R-1,

using g(R)>=R^3/6+R^5/120 and the rational inequality at R=7/4. Therefore g(y)+z<=sinh(R)-1<=cosh(R)-1. The zero case is immediate, proving (4).

Because c1<c_even<e, log R-R^2/(2c1) also has strictly negative supremum (log R<=R^2/(2e) and the function tends to -infinity at both ends). Taking the smaller of the two uniform positive gaps, (4) and independence give

    Z <= exp(-eta' n) E exp(nx(Z^2+W^2)/(2c1))
      = exp(-eta' n)/(1-nx/c1)=o(1).

This completes the proof of Theorems 3 and 5, together with the preceding both-irregular and regular-factor cases. At q=0 the complete-graph classification gives the exact answer. The argument is uniform, uses no independence assumption on degrees, and is analytic beyond the cited Lean structural lemmas.

**Sharpness barrier.** For even n the complements that are exactly perfect matchings are factorable: take B=P and C=PA. Their relative weight is M_n x^(n/2), which stays bounded away from zero at q=e/n+O(1/n^2) (for q=e/n exactly, the limit is sqrt(2) exp(e/2)); for fixed nq>e it grows exponentially. Thus a uniform relative window cannot extend past e. The exact threshold below e, especially the minimum-degree>=2 regular-factor class, remains open.

## 8. Priority and next obligations

Maghsoudi–Miraftab–Suda, arXiv:2312.08615, Table 1 leaves random graph MPF broad; Elahimanesh arXiv:2612.17585v1 (10 Dec 2026) proves fixed-p nonfactorability with high probability. A134's [phase diagram](../all-density-phase-diagram.md) proves uniform additive error, not this relative theorem. The factor-degree transport is prior (Prasad et al.); complete graphs and matching-factor facts are prior. Searches for regular graph factors and universal target vertices did not reveal the block divisibility obstruction or relative bound. This is a scoped search, not an exhaustive priority decision. Request independent review of the finite graph and relative probabilistic theorems; no new original count. Further target: prove or disprove the optimal endpoint e by sharpening the minimum-degree>=2 regular-factor class; the exact finite-n original scope remains unresolved. The strengthened relative theorem and leaf classification await independent nonauthor review.
