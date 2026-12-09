# Mixed minimal deficits, uniform saturated pure corners, and positive-normal bands

Agent 76, 2026-12-07. New analytic results for the Carpi--D'Alessandro power question. Author proof, independent review and external priority pending; no full original count. Complements [incomplete binary theorem](incomplete-binary-powers-agent76.md) and [complete-code bulk](complete-bulk-agent76.md). No computation is required by the proofs below.

## 1. Minimal mixed deficit theorem (any alphabet)

Let C be a finite UD code containing b^m, m>=1. Let a_1,...,a_t be the other letters. Put
[
 G(X)=1-C(1-\sum_i X_i,X_1,...,X_t).
]
Here C denotes the commutative characteristic polynomial, and the first coordinate is b. A multiindex alpha is coordinatewise minimal nonzero support if g_alpha=[X^alpha]G != 0 and g_beta=0 for every beta<=alpha, beta!=alpha. **Every such g_alpha is strictly positive.** Equivalently, if all proper coordinatewise coefficients vanish, then g_alpha>=0. This rules out negative minimal mixed deficits of every order, not only the mixed quadratic obstruction.

Proof. Restrict to the subalphabet b and the support of alpha (UD is hereditary). Write d=|alpha|. The constant term is zero and for d=1 the assertion is the first derivative of the Bernoulli Kraft inequality. Assume d>=2 and the proper coefficients vanish. Every retained minority singleton count is m, since g_ei=m-N_i=0. For a nonempty minority string u, define
[
 W_u(p)=\frac{\sum_{w\in C:\,\mathrm{erase}_b(w)=u}p^{|u|}(1-p)^{B(w)}}{1-(1-p)^m},
\qquad B(p;X)=\sum_u W_u(p)X^{\mathrm{type}(u)}.
]
These are analytic at p=0; W_u has order at least |u|-1. With A=\sum X_i, we have B=A+\sum_{n>=1}p^n B_n, deg B_n<=n+1.

Fix any literal minority string s of length d and type alpha. A d-state cyclic source at position i emits b with probability 1-p and stays, or emits s_i with probability p and advances cyclically. Let M_s be the matrix summing the transitions labeled by codewords. For any N, row sums of M_s^N are <=NK (K=max word length), since concatenations of N codewords are distinct and total probability of emitted strings of each fixed length is 1. Consequently its spectral radius is <=1. We can write
[
 M_s=(1-p)^m I+(1-(1-p)^m)T_s,
]
where the nonnegative T_s has, for each positive jump h, the edge from i to i+h mod d of weight W_{s_i...s_{i+h-1}}(p), indices periodic. Thus rho(T_s)<=1 and det(I-T_s)>=0 for 0<p<1 (real eigenvalues <=1, conjugate pairs contribute nonnegative products).

Expand det(I-T_s) by disjoint directed cycle packings, including loops, and expand each edge into its individual jumps. A nonempty cycle winds a positive integral number of times around the d-period. If a packing has >=2 windings in total, the sum of jumps is >=2d while the number of used vertices is <=d; its order in p is therefore >=d. Modulo p^d only single-winding cycles remain. Such a cycle is exactly a cyclic tiling into k>=1 nonempty blocks, with a nonempty subset of cut positions, and contributes minus the product of block weights. Summing over all literal strings s of type alpha, the sum of weights of k-block tilings equals
[
 \frac{d}{k}[X^alpha] B(p;X)^k.
]
Indeed mark a cut (k choices), choose its labeled position (d choices), and read the ordered k blocks from that position. This bijection counts even periodic strings correctly. Since [X^alpha] A^k is zero except k=d, where it counts the literal strings, we obtain
[
 \sum_s\det(I-T_s)\equiv
 d[X^alpha]\log\frac{1-B(p;X)}{1-A}\pmod {p^d}.                 (1)
]
All coefficient operations are formal; only finitely many block counts affect the target.

Homogenize H_n=A^{n+1}B_n(X/A), a polynomial of degree n+1. The identity
[
 A+\sum_{n>=1}p^n H_n=A B(p A;X/A)
 =A-\frac{A G(pX)}{1-(1-pA)^m}
]
holds coefficientwise (apparent denominators cancel). Work modulo the monomial ideal of monomials not dividing X^alpha. Since all proper coefficients of G vanish, H_n=0 there for n<d-1, and H_{d-1}=-(g_alpha/m)X^alpha. Also B_n-H_n=(1-A)J_n for a polynomial J_n of degree <=n, termwise by the finite geometric identity; this J_n is unrelated to the boundary source in section 4.

Now expand log(1-\sum_{n>=1}p^n B_n/(1-A)). For n<d-1, B_n/(1-A) is congruent to J_n. Every product with total p-degree N<=d-1 of these J_n has degree <=N<d, so its alpha coefficient is zero. At N=d-1 only the linear H_{d-1}/(1-A) contribution can survive, and has coefficient +g_alpha/m in the logarithm. Equation (1) therefore gives
[
 \sum_s\det(I-T_s)=(d/m)g_alpha p^{d-1}+O(p^d).
]
The left side is nonnegative for every small positive p; g_alpha>=0. This proves the theorem.

The same minimal-support positivity holds for the projective deficit g(x)=1-f(x), with U=1+\sum_i x_i and f(x)=C(1/U,x_i/U). Indeed G(x/U)=g(x); this substitution is triangular in the coordinatewise monomial order, with diagonal coefficients 1, so a first nonzero coefficient at any multiindex is unchanged.

## 2. All fixed mixed minority types are eventually feasible

For ANY finite UD code on a finite alphabet and every fixed minority vector alpha at a pure-letter corner b, all prefix-cone inequalities for the target type (k-|alpha|,alpha), 0<=k<=rK, hold for all sufficiently large r, uniformly in k.

If b^m is absent, any r-factor word uses >=r minority letters; nothing contributes when r>|alpha|. Otherwise denote j=|alpha|, and suppose k>=rm-Kj, since otherwise no r-factor word can contribute. The case j=0 is immediate. Write O for the count of occupied target slots in the prefix cone formula, and O* for the same sum over all r-factor lists with minority vector gamma<=alpha, including lengths >k by generalized multinomial coefficients. Formal slack is
[
 S=[x^alpha]U^k(1-f^r),\qquad \text{actual slack}=S+O^*-O.
]
Use the generalized multinomial coefficient [x^{alpha-gamma}]U^{k-l}, with l the concatenation length.

Let g_i=m-N_i>=0 denote the first-order deficit in coordinate i. If any g_i>0 in the support of alpha, the coefficient of U^k f^r has leading term
[
 \prod_i(k-rg_i)^{alpha_i}/\prod_i alpha_i!+O(r^{j-1})
]
uniformly for rm-Kj<=k<=rK. This follows by exponentiating k log U+r log f: the linear terms alone give degree j in r,k, all terms using a higher-degree factor have degree <=j-1. The target coefficient has leading k^j/\prod alpha_i!. Their difference is bounded below by a positive constant times r^j for large r, since k/r lies in a fixed bounded interval with lower endpoint tending to m, each g_i<=m, and one is positive. (Any k-rg_i<0 is bounded, so the same uniform leading comparison follows by continuity on [m,K].) Omitted terms with full gamma=alpha have coefficient 1 and are nonnegative; negative terms can only have <=j-1 nonpure factors. If any term is omitted, u=k-rm is bounded by Kj in absolute value, and all generalized multinomial factors depend only on this bounded u and the fixed nonpure list. The total possible negative correction is O(r^{j-1}); slack is therefore positive.

If every retained coordinate is saturated, and g has a nonzero coefficient dividing x^alpha, let e>=2 be the least total degree of such a coefficient. By section 1 all its degree-e coefficients in the box are positive. Expanding 1-f^r=r g-\binom r2 g^2+... shows S>0 for large r: the leading contribution is r times the degree-e terms of g multiplied by coefficients of U^k of degree j-e, of order r^{j-e+1}; all higher-degree terms and all products g^h, h>=2, are of lower order. If no such coefficient exists, S=0 identically. The omitted correction in this saturated case is nonnegative uniformly in the growing region by section 4, which includes this fixed j case. This proves the claim.

## 3. Uniform formal slack at a fully saturated corner

Suppose b^m is present and N_i=m for every retained minority letter. There is eta>0 depending on C such that for every r and j=|alpha|<=eta r, k>=rm-Kj, the formal slack S above is nonnegative. Combined with section 4 this will give actual cone inequalities uniformly in a linear-size pure corner neighborhood. This includes complete codes (f=1) and arbitrary saturation order.

Here are the coefficient estimates in detail. The coordinatewise minimal support set M of g is finite by Dickson's lemma (any subset of N^t has finitely many minimal elements; prove by induction using that every infinite sequence in N has a nondecreasing subsequence, iterated over coordinates). Allocate every nonzero monomial of g to one minimal divisor beta in M, obtaining
[
 g=\sum_{beta\in M} x^beta g_beta(x),
]
where g_beta(0)>0 by section 1 and each g_beta is analytic in a smaller neighborhood of zero. If g=0 the result is immediate. Let a_gamma=[x^gamma] U^k f^v for any 0<=v<r. Saturation makes the linear log coefficients all k. For eta sufficiently small, k>=mr/2 and r<=2k/m. For every coordinate i with gamma_i>0, logarithmic differentiation gives
[
 gamma_i a_gamma=k a_{gamma-e_i}+
 \sum_{\substack{lambda<=gamma,lambda_i>=1\\|lambda|>=2}}
 lambda_i[x^lambda]\log(U^k f^v)\,a_{gamma-lambda}.
]
Analyticity near the origin gives an absolute bound C_0 k L^{|lambda|} on each multiplier, with constants independent of r,k,v. We claim a_gamma>=k a_{gamma-e_i}/(2 gamma_i)>0 for every nonzero gamma with |gamma|<=eta' k and every such i. Induct on degree, with a_0=1. Compare a_{gamma-lambda} to a_{gamma-e_i} along a coordinatewise path of |lambda|-1 unit increments; the induction bounds the ratio by (2eta')^{|lambda|-1}. The number of lambda of degree h is bounded exponentially in h (depending only on t). Choose eta' small enough that the absolute sum of higher-order multipliers, relative to k a_{gamma-e_i}, is <=1/2. This gives the claimed inequalities simultaneously.

Consequently, in [x^alpha]x^beta g_beta U^k f^v, the positive constant term of g_beta dominates the absolute sum of all higher terms for j<=eta' k: compare a_{alpha-beta-lambda} to a_{alpha-beta} by the same path, with ratio <=(2eta')^{|lambda|}, and use the analytic coefficients of g_beta. Choose eta' sufficiently small for all finitely many beta. Terms with beta not dividing alpha vanish. Thus [x^alpha]g U^k f^v>=0, and summing over v via 1-f^r=g\sum_{v=0}^{r-1}f^v proves S>=0. Choose eta with eta r<=eta' k using k>=mr/2.

## 4. Uniform omitted-pattern correction for multiple saturated coordinates

We show O*-O>=0 for all j<=eta r at a fully saturated corner. This is a multivariate tail recurrence, not a fixed-j asymptotic. It is also a standalone combinatorial lemma for any chosen singleton words w_i with length >=m, independent of the Kraft deficit.

For each i, by the weak complete-bayonet bound in the earlier manuscript (apply the binary modular residue argument to the subcode consisting of b^m and all one-a_i words), saturation N_i=m guarantees such a w_i. Put delta_i=length(w_i)-m>=0, D=max delta_i. Group r-factor lists by the ordered list of h_0 other nonpure codewords (all except the chosen singleton types and b^m). This list has fixed minority gamma_0 and total length shift D_0 relative to h_0 copies of b^m. Choose its positions in \binom r{h_0} ways. The remaining R=r-h_0 slots are filled with pure b^m or chosen singleton w_i. For a target alpha with j=|alpha|, consider only groups gamma_0<=alpha. Write T_0=k-rm-D_0. The omitted correction for this group, after division by the positive position factor, is
[
 [x^{alpha-gamma_0}]A(x),\quad
 A(x)=U^{T_0}\mathcal B(z(x)),\quad
 z_i=x_i U^{-delta_i},
]
where U=1+\sum x_i and
[
 \mathcal B(z)=\sum_{|h|<=R,\ delta\cdot h>T_0}
 c_h z^h,\qquad c_h=\binom R{h_1,...,h_t,R-|h|}.
]
The strict inequality is exactly the length>k condition. If no omitted h<=alpha-gamma_0 occurs, the desired coefficient is zero. Otherwise |T_0|<=2Kj since k-rm>=-Kj and both shifts have magnitude <=Kj. Also R>=r-j. We prove that all coefficients of A up to degree j are nonnegative whenever j/R is sufficiently small, with constants depending on t,K only.

Let E_z be the total-degree Euler operator and Z=\sum z_i. With I(h) the indicator of delta\cdot h>T_0,
[
 (1+Z)E_z\mathcal B-RZ\mathcal B=\sum_h J_h z^h,
\quad
 J_h=c_h\sum_i h_i(I(h)-I(h-e_i))>=0.
]
Here 0<=|h|<=R, zero-coordinate terms are omitted, and the degree R+1 terms cancel. This is just (R-|h|+1)c_{h-e_i}=h_i c_h. The indicator is an up-set because delta_i>=0. When J_h>0 we have 1<=delta\cdot h-T_0<=D. J_0=0. In particular if T_0<0, all h qualify and J=0.

Set X=\sum x_i, L=U-\sum delta_i x_i, P=U^D(1+Z)=U^D+\sum x_i U^{D-delta_i}, Z^*=U^D Z. The polynomial vector field V=\sum_i x_i(L+delta_i X)\partial_i satisfies V(U)=XU and V(z_i)=L z_i. Applying the Euler identity yields the exact polynomial-coefficient differential equation
[
 P V(A)-(T_0 X P+R Z^* L)A
 = L\sum_h J_h x^h U^{D+T_0-delta\cdot h}.                (2)
]
Whenever J_h>0 the exponent on the right is an integer between 0 and D-1. Thus the right side is a nonnegative boundary source plus finitely many bounded signed shifts: the coefficient of its own x^h is J_h, all other offsets have bounded degree and coefficients bounded in absolute value by a constant depending only on t,D. This also covers D=0 because then J is identically zero.

Let a_beta=[x^beta]A. We prove, simultaneously for n=|beta| between 1 and j,
[
 n a_beta >= (R/2)\sum_{i:beta_i>0} a_{beta-e_i}+J_beta.  (3)
]
The constant a_0 is 0 or 1. In (2), the constant coefficients of P and L are 1, and Z^*=X+O(X^2). Hence the coefficient of a_beta on the left is n. After moving other terms to the right, each coefficient of a_{beta-e_i} is R+T_0 plus a signed correction bounded by C n, where C depends only on t,D. Every other lower coefficient (offset lambda of degree >=2) has multiplier bounded by C'(R+j), since |T_0|<=2Kj and the polynomial degrees are bounded. The shifts on the right apart from J_beta have absolute coefficients bounded by C'' J_{beta-lambda}, |lambda|>=1. All sums have at most a fixed number of offsets. By induction the earlier a are nonnegative and J_mu<=|mu|a_mu, including mu=0. By (3) at earlier degrees, along any coordinatewise unit path from beta-lambda to beta-e_i (lambda_i>0), the ratio of earlier to later coefficient is at most (2j/R)^{|lambda|-1} (equivalently, the multiplicative inequality without division works if a coefficient is zero). Write B_1=\sum_i a_{beta-e_i}. Every higher-offset a is at most (2j/R)B_1 when 2j/R<=1, and every lower-offset J is at most j B_1. It follows that the absolute error relative to R B_1 is bounded by a constant times j/R. The linear coefficients are at least R-(2K+C)j. Taking j/R small enough proves (3) by induction, including n=1 where there are no higher offsets. Thus a_beta>=0 throughout the desired region. Summing over groups proves O*-O>=0.

Combining sections 3 and 4: **for every fully saturated pure corner of every finite UD code, there exists eta>0 such that all cone inequalities with total minority count <=eta r hold for every r.** A pure corner missing its pure codeword is also trivial for eta<1. The new moving-boundary statement includes any number of saturated minority colors, not just binary.

## 5. Exact bands at every strictly positive weighted normal

For complete C over any finite alphabet, let w_i be strictly positive integers, M=max w_i, W=max_{v in C} w\cdot v. Write A=\sum x_i and Q_r=(C^r-1)/(A-1). Then
[
 [x^u]Q_r>=0\quad\text{whenever}\quad w\cdot u>=rW-M-(r-1),\quad r>=1.       (4)
]
This covers a strip of linear thickness near every Newton-polytope face of C exposed by a strictly positive rational normal. In particular it is not restricted to the maximum total-length face.

Use Reutenauer's signed noncommutative factorization C-1=P(A-1)S over the integers (see reference in complete-bulk manuscript). Let P_top and S_top be the maximal w-weight terms, of weights p,s. Since w_i>0, leading term multiplication is P_top A_max S_top where A_max consists of letters with weight M; it is nonzero, W=p+M+s. A literal word formed as u a v with u in supp P_top and v in supp S_top, for any single letter a, has a unique contribution in the factorization: if a competing prefix is longer than u, its w-weight exceeds p; if shorter, its suffix after removing at most one intervening letter contains a v and has weight >s. With the identical prefix, using -1 instead of a also leaves suffix of weight >s. Thus each coefficient of such a literal word is exactly P_u S_v. For max-weight a, this is in {0,1} as a coefficient of the characteristic polynomial, and is nonzero. Therefore all nonzero top coefficients of P,S have magnitude 1 and a common sign (the two signs agree). Every word u a v for any letter a is then in C, and these words are distinct as the weighted prefix cut p is unique. Commuting variables gives C=A U+V with U nonnegative w-homogeneous of weight W-M, V nonnegative and of max w-weight <=W-1 (all top words are captured).

Homogenize C to weighted degree W with auxiliary variable z of weight 1:
[
 B(z,x)=\sum C_v x^v z^{W-w\cdot v}=L(z,x)U+V^\#,\quad L=\sum_i x_i z^{M-w_i}.
]
V^# has z-order >=1. Homogenizing Q_r to degree rW-M gives H_r and (L-z^M)H_r=B^r-z^{rW}. Expand
[
 H_r=\sum_{q>=0} z^{Mq} L^{-q-1}(B^r-z^{rW})
]
in formal z over the field of rational functions in x; L has nonzero constant polynomial. For any z-degree h<r, z^{rW} contributes nothing, and a term with i V^# factors and denominator L^{q+1} can contribute only if i+Mq<=h. Then r-i>=q+1, so L cancels and the contribution is a polynomial with nonnegative coefficients. This proves (4). Beyond weighted degree rW-M the coefficients are zero.

Combined with the earlier bulk and pure-corner theorems, this proves eventual exact powers for complete binary codes whose outer radial boundary (away from pure directions) is covered by faces having strictly positive normals: use the finite face bands near those faces, bulk positivity below a fixed radial gap, and the saturated pure-corner neighborhoods. For general complete binary codes, nonpositive-coordinate upper normals remain a potential obstacle. Larger alphabets also have positive-dimensional simplex faces and corners with a mixture of strict and saturated coordinates; the fixed mixed type theorem addresses fixed counts but does not yet solve all growing mixed regimes.

## Status

The determinant proof subsumes the earlier mixed quadratic Markov-source inequality and the bounded searches for that obstruction. Sections 3--4 remove the moving fully saturated pure-corner obstacle in all alphabet sizes. The exact weighted bands narrow complete-code boundary gaps. These are author-level theorems, not a proof of the entire open question. Independent review requested, particularly the cyclic determinant counting and uniform tail recurrence (2)--(3).
