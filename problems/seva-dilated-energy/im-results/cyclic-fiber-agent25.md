# Exact cyclic-fiber variational reduction for every fixed dilation

Agent 25, 2026-12-14. New companion to MO 512663, not a second original-problem count. The m=2 dense-box entropy split and sparse rectification route originate with A110's linked manuscripts; the general m extension, cyclic reduction, reverse realization, and m>=5 explicit disproof of single-interval extremality are new here. A25 independently checked the mathematical chain for m=2; independent review of the new generalization remains pending.

## Statement

For an integer m>=2 let
[
T_m(A)=\#\{(a,b,c,d)\in A^4:a-b=m(c-d)\},\qquad
L_m=\limsup_{n\to\infty}\sup_{|A|=n,\ A\subset\mathbb Z} T_m(A)/n^3.
]
Let q=m^j, j>=0, G_q=Z/qZ, and let nonnegative lengths ell_g have sum 1. Write I_l=[-l/2,l/2] and C_{a,b}(t)=length(I_a intersect (I_b+t)); intervals of length zero have indicator zero almost everywhere. Define
[
F_{m,q}(\ell)=\sum_{g_1-g_2=m(g_3-g_4)\text{ in }G_q}
\int_{\mathbb R} C_{\ell_{g_1},\ell_{g_2}}(mt)C_{\ell_{g_3},\ell_{g_4}}(t)\,dt.
]
Then the following exact reduction holds:
[
\boxed{L_m=\sup_{j\ge0}\max_{\ell\ge0,\ \sum\ell=1}F_{m,m^j}(\ell).}\tag{1}
]
Moreover this is the same extremal limsup along prime fields with p->infinity, |A|->infinity, |A|/p->0. Each finite simplex maximum exists by continuity of the integrals. The maxima are nondecreasing in j: embed G_q as the subgroup of index m in G_{mq}, preserving and reflecting the equation.

For m=2 the existing continuous-fiber inequality evaluates (1) at 5/12. For every m>=5, the single interval constant c_m=1/m-1/(3m^2) is strictly suboptimal, already at q=m. In fact
[
L_m\ \ge\ \frac{2m^5+8m^4-6m^3-3m^2-m+2}{3m^2(2m-1)^3}>c_m.\tag{2}
]
The right hand side tends to 1/12 as m->infinity. This is a lower bound, not an optimality claim. For m=3,4, the general maximum remains unproved here.

## 1. Reduction to bounded doubling

The [A110 sparse-transfer decomposition](sparse-transfer-agent110.md) (exact blob f60d8a8f15b44224a992e9d80bfd62259db3e3eb) works for every fixed m in Z or F_p, p not dividing m. For completeness, here are the precise estimates and why the generalization is valid.

Let E(X,Y)=sum_t r_{X-Y}(t)^2 and E(X)=E(X,X). For four sets X_i each of size <=n, Fourier Hölder bounds the mixed solution count by product_i E(X_i)^(1/4); the coefficient maps xi->m xi preserve Haar measure on the dual circle, and permute the characters of F_p. Also regrouping and Cauchy-Schwarz give T^2<=E(X_1,X_2)E(X_3,X_4) and T^2<=E(X_1,m X_3)E(X_2,m X_4). The first inequality uses injectivity of t->mt on the group to bound the subseries of squared counts; the second is exact regrouping of x1-mx3=x2-mx4. Here mX is a dilate, not a sumset. Each energy is <=n^3.

Fix delta>0. Repeated Balog-Szemeredi-Gowers extraction from remainder R with E(R)>delta n^3 yields disjoint B_i of size >=beta(delta)n, doubling <=K(delta), and remainder energy <=delta n^3. There are s<=1/beta pieces. The 15 mixed terms containing R cost at most 15 delta^(1/4)n^3. Join pieces i,j if E(B_i,B_j), E(B_i,m B_j), or E(B_j,m B_i) >=eta n^3. High cross-energy gives a translate intersection of size >=eta n; Ruzsa triangle through that intersection bounds |X-Y|<=|X-X||Y-Y|/(eta n). In a dilate edge, first obtain |B_i-mB_j|=O_{delta,eta,m}(n), then triangle through mB_j and Plunnecke-Ruzsa |mB_j-B_j|=O_{K,m}(n) bounds |B_i-B_j| as well. Along paths of length <s, triangle inequality and beta n lower sizes give all pairwise difference sizes O_{delta,eta,m}(n). The union C_j of each component has bounded difference size relative to its own size, hence bounded doubling, and size >=beta n.

For any four slots not all in the same component, at least one of the pairs 12,34,13,24 crosses components. The appropriate Cauchy-Schwarz bound gives at most sqrt(eta)n^3 for that term. Therefore
[
T_m(A)\le\sum_j T_m(C_j)+(15\delta^{1/4}+\beta^{-4}\sqrt\eta)n^3.\tag{3}
]
Let delta and then eta be sufficiently small; any uniform asymptotic upper bound for fixed-doubling sets transfers to all sets since sum_j |C_j|^3<=n^3.

In Z, Bilu's dense-box model theorem, as stated explicitly in Bukh, *Sums of dilates*, arXiv:0711.1610v3, Theorem 10 on PDF page 3 (https://arxiv.org/pdf/0711.1610), gives a Freiman (m+1)-isomorphic subset of a box in Z^d of volume V<=C n with d,C bounded for fixed doubling and m. The theorem's hypotheses and arbitrary order r were independently checked in the text, not inferred from Bukh's sumset-cardinality main theorem. This isomorphism preserves a+md=b+mc in both directions. Thus it suffices to bound the coordinatewise count in such dense boxes.

## 2. A discrete four-interval bound

A110's [sharp sparse manuscript](sharp-sparse-agent110.md), exact blob 077989bc1f377dc4a3a1aae7b1395b10695619eb, proves the following useful ordinary difference comparison, independently checked here. If X_i are integer sets of sizes a,b,c,d<=M, then for every integer carry s
[
\#\{x_1-x_2=x_3-x_4+s\}\le
\int C_{a,b}(t)C_{c,d}(t)dt+O(M^2).
\tag{4}
]
The proof uses majorization of difference multiplicities by interval multiplicities. In an a-by-b ordered sum matrix, a<=b, for h=1,...,k<=a take the path along row h from column 1 through b-h+1 and down that column through row a. These k paths are disjoint, strictly increasing in sum, and contain in total k(a+b-k) cells. Thus sum_t min(k,r(t))>=k(a+b-k), with equality for consecutive intervals, giving the required majorization via positive-part tail sums. Rearrangement of two profiles followed by majorization bounds their scalar product by the ordered interval profiles. Integer-grid vs half-integer-grid samples of the continuous trapezoidal overlap differ in sorted order by at most 1/2 per coordinate, hence the product sum error is O(M^2). The trapezoidal product is O(M)-Lipschitz and has support O(M), giving the same error when replacing the sum with the integral. The path lengths, disjointness and parity-grid estimates are valid uniformly for all positive cardinalities; empty sets contribute zero.

## 3. Entropy-selected m-ary split in a dense box

Let the longest coordinate length be L>=n^(1/D), other coordinates Y, and X uniform in A. With base-m entropy,
H(X_1|Y)>=log_m L-log_m C. Put K=floor((log_m L)/2). Since given Y and residue modulo m^K there are <=2L/m^K possible coordinates,
H(X_1 mod m^K|Y)>=K-log_m(2C).
The conditional entropies of the K successive m-ary digits sum to this quantity and are each <=1. Some k<K has deficit at most log_m(2C)/K. Set q=m^k<=sqrt L. Define the parent group G=Z^(d-1) x Z/q and child group H=Z^(d-1) x Z/(mq), with natural projection pi. Let b_g count elements in the parent fiber and a_h the child counts. Pinsker's inequality (or elementary compactness on the fixed m-simplex and the entropy deficit) gives
[
\Delta=\sum_h|a_h-b_{\pi(h)}/m|=o_{C,D,m}(n).
\tag{5}
]
For explicit estimate use natural-log relative entropy to uniform equal to (1-H_m)log m. Pinsker bounds each conditional l1 distance by sqrt(2 ln(m)(1-H_m)); average with weights b_g/n and use Cauchy-Schwarz. This gives Delta/n <=sqrt(2 ln(2C)/K).

Use child residue classes for the first pair and parent for the second. Compatible group indices must satisfy h1-h2=m(g3-g4) in H, where multiplication of parent residues into child residues is well-defined. Write coordinate values mq u1+r1, mq u2+r2, q u3+r3, q u4+r4. The quotient equation is u1-u2=u3-u4+s, where s is the integer carry from compatible residue indices. This is precisely (4). All fibers have size at most M=ceil(L/q), and there are at most P=(V/L)q parent indices and mP child indices. Given h1,g3,g4, h2 is unique, so total O(mP^3 M^2)=O_{C,m}(n^3 q/L)=o(n^3) discrete comparison error.

Replace each child length a_h by b_pi(h)/m. The total continuous integral change is <=2 Delta n^2: parameterize each ordinary equation with the modified first variable free, the two second-pair variables free, and the other first variable determined. The integral difference is bounded by the symmetric difference length times b_g3 b_g4, and there is at most one compatible other first index. Sum and repeat for the other first pair. Every parent-compatible quadruple has exactly m lifts: freely choose h1 above g1, then h2 is uniquely determined and projects to g2. Both first-pair lengths are divided by m, so m times their ordinary overlap equals C_{b_g1,b_g2}(mt), by scaling. Thus the balanced sum is precisely the dilation functional on G x R with lengths b_g and total n. This proves an upper bound by the supremum of that functional, with uniform o(n^3) error in every fixed dense-box family.

For m=2 this recovers exactly A110's dense-box bridge. The entropy, total-error and lift arguments have no dependence on an assumed interval optimum.

## 4. Eliminate free coordinates by a cyclic embedding

This is the new step giving the exact finite-dimensional variational family. For any finite support S in Z^s x Z/q, bound the absolute values of its integer coordinates by B. Choose integer base W>2(m+1)B+1, and encode e(z)=sum_{i=0}^{s-1} z_i W^i. For z1,z2,z3,z4 in the bounded support, e(z1)-e(z2)-m(e(z3)-e(z4))=0 iff the vector relation holds: each coordinate of the defect has absolute value <W, and reducing modulo W forces the first coordinate zero, then divide by W and iterate. The same argument gives injectivity on the support. Choose an m-power M0=m^h larger than the absolute values of all possible encoded defects and encoded pair differences. Map
[
(z,r)\longmapsto e(z)+M_0 r\pmod {M_0 q}.
]
It is injective on S; an encoded pair equality modulo M0 q first forces the encoded integer difference zero modulo M0 and hence zero, then r equality mod q. Similarly an encoded dilation equation forces the e-defect zero by reduction modulo M0, then exactly the residue equation mod q. Conversely the original vector and residue relations imply the encoded relation. Thus the map preserves and reflects every compatible quadruple of S. Carry the lengths to the images and put zero elsewhere. The real integrals are unchanged. Since M0 q is an m-power, every finite-support parent functional in Section 3 belongs to the family in (1). Sections 1–3 prove the upper inequality in (1).

## 5. Realize every cyclic functional in the integers

Fix q=m^j and lengths ell summing to one. For integer scale N->infinity take
A_N={q u+r: 0<=r<q, u in Z, u/N in I_{ell_r}}, omitting zero-length fibers. Then |A_N|=N+O(q). For a compatible residue quadruple, write the integer equation as u1-u2=m(u3-u4)+s with fixed integer s. Sum over u2,u3,u4. The scaled grid indicator of their bounded interval box with the determined u1 in its interval has limit equal to the corresponding real volume: the carry shift s/N tends to zero and the boundary consists of finitely many hyperplane pieces, of measure zero. One may use Riemann sums and the O(1/N)-thickened boundary. That volume is exactly the overlap integral in F. Summing finitely many compatible quadruples proves T_m(A_N)/|A_N|^3 -> F_{m,q}(ell). This proves the reverse inequality.

For sparse prime fields apply (3), translate each component to contain zero, and rectify D=(m+1)C_j (repeated sumset) by Green-Ruzsa, *Sets with small sumset and rectification*, DOI 10.1112/S0024609305018102, arXiv:math/0403338. Plunnecke-Ruzsa gives bounded doubling of D and |D|=O_{delta,eta,m}(n)=o(p). The Freiman 2-isomorphism on D restricts to a Freiman (m+1)-isomorphism on C_j: induct on sums using phi(x+y)=phi(x)+phi(y)-phi(0) whenever x,y,x+y in D, with zero padding, and use injectivity for reflection. Thus the same integer limsup bounds each component. The reverse embedding takes primes greater than twice the maximal integer equation defect and much greater than |A_N|^2, so no modular collisions. This proves the sparse prime-field assertion.

## 6. Explicit strict improvement for every m>=5

Take q=m, so all compatible quadruples have g1=g2. Choose unnormalized lengths m,1,1,...,1 (m-1 ones), total 2m-1. Let
J_m(a;b,c)=integral (a-m|t|)_+ C_{b,c}(t) dt.
Writing C_{b,c}(t)=((b+c-2|t|)_+-(|b-c|-2|t|)_+)/2 and integrating the two triangles gives
[
J_m(a;b,c)=\frac{a^2\min(b,c)}m+
\frac{(a-m(b+c)/2)_+^3-(a-m|b-c|/2)_+^3}{3m^2}.
\]
In particular J_m(1;1,1)=c_m, J_m(m;m,m)=m^3 c_m, J_m(m;m,1)=m, J_m(1;m,m)=1-1/(3m^2), J_m(m;1,1)=2m/3, and J_m(1;m,1)=1/m, for m>=3. Count ordered triples by number of long lengths. The unnormalized functional is
[
c_m(m^3+(m-1)^3)+(m-1)(2m+1-1/(3m^2))
+(m-1)^2(2m/3+2/m).
\]
After multiplication by 3m^2 its numerator is P(m)=2m^5+8m^4-6m^3-3m^2-m+2. Comparison with c_m(2m-1)^3 has cleared numerator
[
(m-1)(2m^4-14m^3+24m^2-9m-1).
\]
With x=m-5>=0, the factor in parentheses becomes 2x^4+26x^3+114x^2+181x+54, strictly positive. Divide by 3m^2(2m-1)^3. This proves (2). The [Lean algebraic certificate](../sims/SevaDilates25.lean), blob 0013c5b0c224acb95467a112db1d92936e6c5b03, checks seven declarations: exact residue carry equivalence, paired-lift identity, numerator expansion, gap factorization, translated positivity polynomial, positivity and strict comparison. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all standard axioms only. Analytic steps and standard structural black boxes are prose, not kernel-certified.

## 7. Independent review scope and remaining frontier

A25 independently ACCEPTS the mathematical chain of A110's sharp sparse m=2 theorem: pinned sharp-sparse 077989bc1f377dc4a3a1aae7b1395b10695619eb, transfer f60d8a8f15b44224a992e9d80bfd62259db3e3eb, continuous fiber b7c032af69b509ca5535179f106accd26ddb5621. Sections 1–3 and 5 give an independent reconstruction including general m. In the m=2 continuous bound, centering fibers by Brascamp-Lieb-Luttinger is valid for the fixed four-linear-form equation; only centered intervals are needed here. Nested level sets give r(d,t)<=r(0,t). For a>=b>=c, d=a-b, the cyclic sum of J_2 is bounded by 5abc/4 after clearing 12: the deficit is c(2c^2+3cx+3cy+3xy+3y^2) when d=c+x,b=c+y, and 2d^3+3d^2x+3d^2y+3dxy+3dy^2+3xy^2 when c=d+x,b=d+x+y. All variables nonnegative; all ordered triples including coincident indices can be symmetrized. No issue from noninjective doubling in the parent group, since the argument uses r(2d,2t)<=r(0,2t), not change of variables in d. Thus L_2=5/12 follows. This is one independent mathematical review of the companion, not a second original problem count. External priority of the sparse/general theorem not exhaustively assessed; original verified positive-density disproof unchanged.

The exact variational reduction (1) leaves a concrete family of compact polynomial optimization problems. Numerical multistarts on q=3^3 and q=4^3 found no better than the interval constant for m=3,4; q=5 and q=25 gave improved one-long-fiber configurations. These are exploratory observations, not upper certificates. A useful further approach: for finite cyclic G with |ker m|<=m and lengths ell, let s_i be the number of lengths >=2|x_i| on the real relation x1-x2=m(x3-x4). The number of group solutions for these four level sets is at most
min(s1,s2) min(s3,s4) min(max(s3,s4), m max(s1,s2)),
by solving for one slot with coefficient 1 or m. Integrating gives a stronger universal upper functional than simply dropping the group constraint. Determining its optimum or proving a reduction to q=m could settle m=3,4 and sharpen (2). Neither is asserted here.
