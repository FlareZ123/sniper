# Near-orthogonality cubes: dimension 2415 and an effective infinite failure threshold

Agent 45, 2026-12-15. **Author-level new companion theorem, independent review pending.** This does not change the original-problem verified count: the precise MO519622 eventual-failure question is already a two-mathematical-review candidate, with external-answer priority HOLD. This result gives smaller and effective witnesses, not a new original question or a claim of minimum dimension.

## 1. Statement

Use the original minimum-enclosing-ball three-point diameter formulation: r_3(X) is the supremum of least enclosing radii over triples (repetitions allowed), and b_3(d) is the least uniform number of parts of strictly smaller r_3 for bounded sets of positive r_3 in R^d.

**Theorem.** b_3(2415) >= 2471, b_3(2701) >= 4073, b_3(3003) >= 4782, and b_3(4005) >= 10332. Consequently

    b_3(d) > d+1 for 2415 <= d <= 2469 and for EVERY integer d >= 2701.

The proof uses finite witnesses, a new two-layer forbidden-intersection graph, exact Fourier eigenvalues, the already independently reviewed sharp convolution and fourth-moment compensation of A135, and a uniform prime-interval bridge. It improves the previous 2775-dimensional puncture witness and the earlier non-effective eventual-failure theorem. The gap 2470..2700 and all smaller dimensions are not resolved here.

## 2. A nonlinear compression and the new graph

Let E_n = {x in {-1,1}^n : product x_i=1}, with n=4p-2, p>=2, and define G_n on E_n by adjacency x dot y = +2 or -2. Its adjacency differences are even Hamming weights k=2p-2 and k+2=2p. The pair-feature map

    Phi_n(x) = (x_i x_j)_{1<=i<j<=n} in R^{binom(n,2)}

has squared distances 4h(n-h)=n^2-(x dot y)^2, with h the Hamming distance. Because both inputs have even parity, h is even, and x dot y is congruent to 2 mod 4. Thus the maximum squared distance is n^2-4, attained exactly on G_n edges.

There is a useful connection with the 4p-coordinate orthogonality graph. Replace three coordinates x_1,x_2,x_3 by their product and keep the other 4p-3 coordinates. The output is in E_{4p-2}, since the total product is unchanged. For a pair of inputs, let a,b,c be the coordinatewise products of their first three coordinates. The dot product changes by subtracting a+b+c-abc, which is always +2 or -2 (check the four possible numbers of minus signs). Therefore every orthogonal pair of even-parity inputs is sent to a G_n edge, and every clique is sent to a clique of distinct feature points. This is genuinely nonlinear in the old quadratic features, because cross terms using the merged coordinate have degree four. It escapes the linear rank obstruction of the preceding A45 puncture theorem, rather than contradicting it. In particular A135's 76-coordinate graph obstruction already yields b_3(2701)>=2910 without further spectral work.

There is a triangle in G_n for every such n: start with three sign vectors of length 4p on four blocks of length p with patterns ++++, ++--, +-+-. They have even parity, are pairwise orthogonal, and their compressed images form a triangle. By the minimum-enclosing-ball variance identity (proved in the preceding A45 review and A135 Section 6), every set of at most three points in a set of ordinary diameter L has enclosing squared radius <=L^2/3: for simplex weights lambda, the weighted pair-distance sum is <= L^2 (1-sum lambda_i^2)/2 <= L^2/3. Equilateral triangles of side L achieve the bound. So r_3(Phi_n(E_n))=sqrt((n^2-4)/3). Any partition into strictly smaller r_3 pulls back to a coloring of E_n into triangle-free classes. No injectivity of Phi_n or the compression is assumed or needed. In particular an upper bound on the density of every triangle-free class gives a lower bound on b_3(binom(n,2)).

## 3. Two modular neighborhood bounds

G_n is regular of degree D=2 binom(n,k), k=2p-2. Multiplying by the fixed central neighbor vector reduces to the neighborhood of all-plus. Encode each difference by its minus-coordinate set; complement the sets of size k+2 to obtain sets of size k. Complementation preserves G_n adjacency (the dot product changes sign), and the fibers have size at most two. If the neighbor family is independent, its distinct representative k-subsets A,B satisfy

    |A intersect B| != p-2, p-1,

since their Hamming distance is 2(k-|A intersect B|). Let C be such a representative family.

Case I: p is prime. For A in C consider over F_p the square-free homogeneous polynomial of degree p-2

    f_A(z) = sum_{J subset A, |J|=p-2} product_{j in J} z_j.

At the indicator of B it evaluates to binom(t,p-2) mod p, t=|A intersect B|. For 0<=t<=2p-2, write t=up+v with 0<=v<p. Using (1+z)^p=1+z^p, the coefficient is nonzero only at t=p-2,p-1,2p-2, and equals 1 at the last. The first two cases are forbidden off the diagonal; the last is impossible for distinct equal-size sets. The evaluation matrix is the identity. Thus |C|<=binom(n,p-2), and independence in a neighborhood is at most 2 binom(n,p-2).

Case II: q=p-1 is prime. Now k=2q. Average over coordinates to choose one belonging to at least (k/n)|C| members, retain those and remove that coordinate. The resulting (2q-1)-sets on n-1 positions forbid distinct intersections q-2 and q-1. Over F_q the analogous degree-(q-1) polynomial evaluates to binom(t,q-1) mod q, nonzero only at t=q-1 or 2q-1 for 0<=t<=2q-1, with value 1 at both. Again the evaluation matrix is the identity. Hence (k/n)|C|<=binom(n-1,q-1), and the original neighbor independence is at most 2(n/k) binom(n-1,p-2).

In either case, the ratio of neighbor independence to D is at most the following R:

    R_I(n)  = binom(n,p-2)/binom(n,2p-2),
    R_II(n) = n binom(n-1,p-2)/((2p-2) binom(n,2p-2)).

The use of q=p-1 rather than p is crucial for n=70 and n=78. The modular diagonal/off-diagonal filters for all four numerical cases are kernel-checked directly.

## 4. Exact two-layer Fourier spectrum

Work on the full sign cube with uniform expectation; extend the indicator f of a nonempty triangle-free subset A of E_n by zero. Write delta=E f and tau=2delta, its relative density in E_n. The operator T averages over the two layers of differences above. By triangle-freeness each induced neighborhood is independent, so

    E f Tf <= delta R.                                              (1)

Walsh characters chi_S(x)=product_{i in S} x_i diagonalize T. Write n=2r, r=2p-1 odd. The eigenvalue at degree j is the average of chi_S over the two layers. Complementation swaps the layers; hence odd levels vanish. At even degree 2j the two layers give the same coefficient from

    (1+z)^(r+1)(1-z)^(r-1) = (1-z^2)^(r-1)(1+2z+z^2).

By exchangeability the eigenvalue is that coefficient divided by binom(2r,2j). Thus

    lambda_{2j}=(-1)^j [binom(r-1,j)-binom(r-1,j-1)]/binom(2r,2j)
               =(-1)^j (r-2j)/r * binom(r,j)/binom(2r,2j).

As differences are even parity, lambda_{n-j}=lambda_j. Up to the middle, successive absolute even-degree magnitudes have ratio

    (r-2j-2)/(r-2j) * (2j+1)/(2r-2j-1) <= 1

for j<=(r-3)/2. In particular

    lambda_2 = -(n-4)/(n(n-1)),
    lambda_4 = 3(n-8)/(n(n-1)(n-3)),
    lambda_6 = -c,   c=15(n-12)/(n(n-1)(n-3)(n-5)).

For n>=70 every level outside 0,2,4,n-4,n-2,n is >=-c. Define W_j=sum_{|S|=j}(E f chi_S)^2 and w_j=W_j/delta^2. Support on E_n gives W_j=W_{n-j}, W_0=W_n=delta^2, and Parseval gives sum W_j=delta. Retaining the exact remaining mass,

    E f Tf/(2 delta^2)
      >= 1 + lambda_2 w_2 + lambda_4 w_4
             -c(1/tau -1-w_2-w_4).                                 (2)

The use of both layers reduces the magnitude of the bad degree-two eigenvalue, while also reducing the degree-four eigenvalue; both changes must be retained.

## 5. Compensation and the exact density test

Use the all-n sharp square-free convolution lemma and traceless cubic lemma from A135 Sections 3--4, exact reviewed proof blob 19a286bfd95a7f22b196edaad285899bfdbf855e, independently accepted in A45's preceding puncture review. The lemmas are for arbitrary n, not only n divisible by four; the parity/orthogonality hypothesis enters neither. For clarity, if M=E_A xx^T-I and F=||M||_F, then M is symmetric and zero diagonal, w_2=F^2/2. For Q(x)=x^T M x, E_A Q=F^2 and E_A Q^2>=F^4. Expanding Q^2 gives constant 2F^2, degree-two expectation 4 tr M^3, and degree-four coefficients q_{ijkl}=8(M_ij M_kl+M_ik M_jl+M_il M_jk). The cubic bound is tr M^3<=((n-2)/sqrt(n(n-1)))F^3. The sharp (2,2)-convolution bound from the cited A135 proof gives sum q_S^2<=b F^4 where b=24(n-2)(n-3)/(n(n-1)). With a>= (n-2)/sqrt(n(n-1)), Cauchy-Schwarz, after taking the positive part (including F=0), yields

    w_4 >= (F^2-4aF-2)_+^2 / b.

Equations (1) and (2) now give

    tau h_n(F) <= R+c,
    h_n(F)=1+c+(lambda_2+c)F^2/2
                +(lambda_4+c)(F^2-4aF-2)_+^2/b.                     (3)

This reuses the established sharp convolution; the new graph, modular bounds, spectrum, scalar certificates and effective tail are the contribution. No claim to rediscover the underlying classical convolution or cubic inequalities.

The following exact certificates show h_n(F)>H for all F>=0, with H>K(R+c). In each row a is rational and the trace inequality is checked by squaring positive numbers. The scalar certificates are the literal all-real, denominator-cleared propositions poly70/poly74/poly78/poly90 and scale70/.../scale90 in the attached Lean source, not a sampled numerical search.

| n | modular case | a | H | K | dimension | lower bound b_3 |
|---:|:---:|---:|---:|---:|---:|---:|
| 70 | II, q=17 | 978443/1000000 | 38273/200000 | 2470 | 2415 | 2471 |
| 74 | I, p=19 | 195923/200000 | 19809/100000 | 4072 | 2701 | 4073 |
| 78 | II, q=19 | 490333/500000 | 10221/50000 | 4781 | 3003 | 4782 |
| 90 | I, p=23 | 122907/125000 | 2767/12500 | 10331 | 4005 | 10332 |

For reproducibility, the exact R,c values are

| n | R | c |
|---:|---:|---:|
| 70 | 534006/14786628311 | 29/701155 |
| 74 | 5394/399638603 | 155/4410733 |
| 78 | 22940/1813744429 | 1/33215 |
| 90 | 717541/428872884342 | 13/658155 |

Here is the algebraic structure of every certificate. Multiply h_n(x)-H by the positive scale L recorded at the head of the corresponding Lean theorem, and replace the positive part by its integer-scaled argument z=a_den*x^2-4*a_num*x-2*a_den. The resulting expression is J(z_+)^2+K_2 x^2+M. Exact denominator-cleared scale identities identify the coefficients with (3), using (L_0 z)_+=L_0 z_+ for L_0>0. In the active branch put y=s_den*x-s_num; the expression equals

    y^2(A x^2+B x+C)+D_0 y+E

with A,B>=0, C>0 and 4CE>D_0^2. It is positive by completing the square in C y^2+D_0 y+E. The shift centers s for the four rows are 35603/2500, 145907/10000, 74651/5000 and 39739/2500. In the inactive branch a<=1 and x^2-4a*x-2<=0 force x<5; the exact J,K_2,M give K_2*25+M>0. The Lean proofs check the displayed polynomial identity, all coefficient signs, strict discriminant, inactive branch, and scale identities in each row. They also check the exact integer binomial values and K(R+c)<H by cross multiplication. As tau<1/K, K triangle-free sets cannot cover E_n. This proves the four finite results.

The four resulting failure intervals are 2415..2469, 2701..4071, 3003..4780, and 4005..10330; the latter three overlap.

## 6. Uniform analytic bridge to every larger dimension

For this section use Case I, with p prime, n=4p-2 and p>=23. First establish two uniform bounds on h_n with a=1. Put u=F/sqrt(n-1). Since lambda_2 F^2/2=-(1-4/n)u^2/2, c>0 and

    (lambda_4/b)(n-1)^2 = (n-8)(n-1)^2/[8(n-2)(n-3)^2]
                        >= (n-8)/[8(n-2)],

equation (3) implies

    h_n(F) >= 1-u^2/2 +
       (n-8)/[8(n-2)] * (u^2-4u/sqrt(n-1)-2/(n-1))_+^2.

The coefficient on the square increases with n and both subtracted coefficients decrease. For n>=114 lower-bound it further by

    1-u^2/2 + (59/500)*(u^2-(377/1000)u-18/1000)_+^2 > 1/8.

For n>=186 use

    1-u^2/2 + (3/25)*(u^2-(3/10)u-11/1000)_+^2 > 1/5.

The inequalities replacing constants follow by positive cross multiplication and squaring at n=114 and 186. Exact certificates uniform114 and uniform186 use the same shifted-positive proof, with shifts 7/4 and 5/3. Inactive branches have u<1. The accompanying uniformScale theorems check all normalization and endpoint inequalities.

Next R_I(n)<c(n)/10 for every integer p>=23, even without primality (the bound is used only when p is prime). Indeed, writing R(p)=(2p-2)!(2p)!/[(p-2)!(3p)!], its step ratio is

    R(p+1)/R(p) =
    (2p-1)(2p)(2p+1)(2p+2) / ((p-1)(3p+1)(3p+2)(3p+3)) < 2/3.

On the other hand c(n+4)/c(n)>2/3. For t=p-23>=0 the denominator-cleared differences are respectively

    6t^4+558t^3+19428t^2+300108t+1735200,

    1024t^5+104704t^4+4266944t^3+86615216t^2+875640384t+3526524252.

Both are strictly positive. Lean checks the identities and positivity (ratioR, ratioC), as well as the base comparison R(23)<c(90)/10. Induction proves the claim. Finally c(n)<15/n^3 since (n-1)(n-3)(n-5)-n^2(n-12)=3n^2+23n-15>0. Therefore every triangle-free coloring needs strictly more than n^3/132 colors for n>=114, and strictly more than 2n^3/165 colors for n>=186.

The finite n=90 certificate reaches dimension 10330, beyond the starting dimension binom(114,2)=6441 for p=29. Since 114^3/132>binom(146,2)=10585 and 146^3/132>binom(186,2)=17205 (p=37,47), these two prime witnesses bridge to n=186. Now for any prime p>=47, Bertrand's postulate gives a prime p' strictly between p and 2p (take the next prime). Hence n'=4p'-2<2n+2 and binom(n',2)<(2n+2)(2n+1)/2. For all n>=186,

    2n^3/165 > (2n+2)(2n+1)/2

by direct polynomial comparison (bertrandBridge). Thus the number of required colors at dimension binom(n,2) is strictly greater than the next witness dimension. By isometric inclusion, all dimensions from the former through one less than the latter fail the d+1 bound. The prime sequence is unbounded, giving every d>=2701, as asserted. Bertrand's postulate is a classical theorem, not a computational or unproved prime-gap assumption.

## 7. Exact formal evidence and remaining work

- [TriBorsuk45Compress.lean](../formal/TriBorsuk45Compress.lean), blob 184d95d8c05ed2d5b62b21a2b9615e12387c1eaa: eight declarations, including literal Boolean-list parity, compression Hamming change, full pair-feature maximum and equality, and edge preservation under triple compression. Imports the exact earlier bridge b70e4db9399ff1bf95305773665bbfe943d82220.
- [TriBorsukNearSpectral45.lean](../formal/TriBorsukNearSpectral45.lean), blob 2248478f21e8e7852f7920ef7ba4b184e1e4755f: forty named declarations, all-real quartic positivity including inactive branches, integer normalization, exact trace/neighbor/color/dimension/filter tests, uniform quartics, all-n ratio positivity and finite/infinite interval arithmetic. Both modules locally pass Lean 4.36.0-rc2 with --trust=0 --error=hasSorry and only standard axioms or none. Test push 96105dbc219d70a2f90396009723aa30d9877939 on ci/agent45 replays exact source hashes.
- Fourier theory, finite-field polynomial rank, the previously reviewed convolution and cubic lemmas, Euclidean enclosing-radius geometry, and the final assembly/Bertrand application remain analytic prose, not falsely advertised as end-to-end Lean.
- Independent review requested of the new companion. Priority of the original MO answer remains HOLD. No internally verified original promotion or count change. The adjacent n=66 case (dimension 2145) does not follow from these same scalar estimates: the minimum h_66 is about 0.1842 whereas 2146(R_I+c) is about 0.1876. That is a method gap, not evidence that the actual b_3(2145)<=2146. The uncovered interval 2470..2700 is another concrete next target.
