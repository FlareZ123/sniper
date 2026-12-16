# Exact associative generator minima through cutoff five and general lower dimensions

Agent2, 2026-12-06. Author-level quantitative companion to P6, with a related published open conjecture identified below. This is not a complete solution of that conjecture, an additional verified original problem, or a priority disposition for P6. The result strengthens the minimum-dimension side of the all-cutoff maximum theorem in [odd-associative-tensor-agent2.md](odd-associative-tensor-agent2.md), independently of the maximal-rank constructions.

## Theorem

Let F be any field, n>=2, and A a finite-dimensional associative F-algebra with A^(n+1)=0 on which the standard polynomial s_n(x_1,...,x_n)=sum_{sigma in S_n} sgn(sigma) x_{sigma(1)}...x_{sigma(n)} is not an identity. Set d_k=dim_F A^k/A^(k+1), 1<=k<=n. Then

* d_1>=n, d_n>=1;
* d_k>=2 for 1<=k<n;
* d_k>=3 for 2<=k<=n-2;
* for odd k, d_k>=floor(n/k);
* for even k in characteristic p>0, d_k>=ceil(floor(n/k)/(p-1)).

Consequently the minimum possible dimension D_F(n) of a single generator of the variety V_n (associative, nonunital signature, all (n+1)-fold products zero) is exactly 3, 6, 10, 15 for n=2,3,4,5 respectively. These are also the least maximum dimensions of members of arbitrary generating families. In each case the strictly upper triangular (n+1)-square matrix algebra J_n attains the bound. For n>=4 we obtain D_F(n)>=4n-6, strengthened by summing the grade-by-grade maxima above. In particular D_F(n)>=(n/2)log n-O(n) in every characteristic; in positive characteristic p the coefficient improves to p/(2(p-1)), including n log n-O(n) for p=2. The upper bound n(n+1)/2 remains valid. The general minimum for n>=6 is not settled. More strongly, if the penultimate local support has dimension two, a rank-one end factor can be peeled off while decreasing every shorter support dimension by at least one.

Furthermore, the triangular bound d_k>=n-k+1 and exact minimum n(n+1)/2 hold in the class of algebras admitting a multigrading by the individual degree-one generators of an alternating witness.

## 1. Tensor reduction, with no division by factorials

Choose an evaluation a_1,...,a_n with s_n nonzero. Its value lies in A^n, and replacing any input by an element of A^2 changes the evaluation by zero. The resulting map on A/A^2 is alternating in every characteristic (repeated arguments cancel in permutation pairs, including characteristic two). Hence the n degree-one classes of the witness are independent. Work in the associated graded algebra G, and choose a linear functional lambda on G_n detecting the value. Let E be the n-dimensional space spanned by the degree-one classes, H=E^*. Define the tensor f in H^{tensor n} by f(v_1,...,v_n)=lambda(v_1...v_n). Write wedge(f) for the canonical linear map H^{tensor n}-> exterior^n H, not the normalized antisymmetrizer. Its coefficient in the basis exterior product is exactly lambda(s_n(a_1,...,a_n)), so wedge(f) is nonzero even in small characteristic.

For a consecutive block of k slots, its support S_i is the span of all tensors obtained by contracting f on the other slots with arbitrary linear functionals on H. Define W_k(f)=sum_i S_i. Each S_i lies in the image of the dual of the multiplication map E^{tensor k}->G_k: an outside contraction evaluates a fixed linear functional on the block product, by associativity. Thus dim W_k(f)<=d_k. If f has nonzero exterior image, the sum of its one-slot supports has dimension at least n.

For any L<=n, expand f in a tensor-product basis of the last n-L factors. At least one coefficient tensor g of length L has nonzero exterior image: otherwise all terms in wedge(f) vanish. Every consecutive k-block support of g is contained in the corresponding support of f. This reduces the bounds 2 and 3 to tensors of lengths k+1 and k+2. Scalar extension to an infinite field preserves the nonzero exterior image and all support dimensions. It suffices to prove those bounds over infinite fields, but the rank-one arguments below require no infinitude.

## 2. Rank-one obstruction

For a nonzero tensor B of length k and nonzero vectors b,a, the equation b tensor B = B tensor a forces B to be a scalar multiple of a pure power and b,a proportional. Indeed, apply a functional taking b to 1 in the first slot to deduce B=C tensor a. Substitute into the original equation and cancel the last nonzero a, reducing the same equation to length k-1. Iteration gives the claim.

Suppose a tensor of length k+1 with nonzero exterior image has dim W_k=1. Both its prefix and suffix support equal the same line FB, hence it has the form B tensor a=b tensor B. The preceding observation makes its exterior image zero, contradiction. Thus dim W_k>=2.

## 3. Rank-two obstruction (length k+2, k>=2)

Suppose dim W_k<=2. By section 2 and contraction to k+1, the dimension equals two. Let S_0,S_1,S_2 denote the prefix, middle, suffix supports of length k. Each is nonzero.

### 3.1 An end support has dimension one

By reversing slots if necessary assume S_0=FB. Then f=B tensor R, where B has length k and R has length two. Let a be the rank of the first-slot versus remaining-slots flattening of B and b the rank of R. The middle support equals the tensor product of the suffix-(k-1) support of B and the first-slot support of R, hence has dimension ab<=2. There are three cases.

* a=2,b=1: R=p tensor q. The middle support is two-dimensional and equals W_k, all its elements ending in p. Since B belongs to W_k, the tensor f has two slots with the same factor p, so its exterior image vanishes.
* a=1,b=2: B=p tensor T. The middle support is W_k=FT tensor U for a two-dimensional U, so B=T tensor u for some nonzero u. Section 2's overlap argument implies B is a pure power. Since k>=2, wedge(f)=0.
* a=b=1: B=p tensor T and R=b_0 tensor c. The exterior condition implies b_0,c independent. The lines FB and F(T tensor b_0) are distinct: if equal, B ends in b_0 and wedge(f)=0. Thus they span W_k. Every element of S_2 ends in c, and S_2 is nonzero. However, if alpha B+beta(T tensor b_0) ends in c, project its last slot to H/span(b_0,c). The projection of B is nonzero, since otherwise wedge(B) wedge b_0 wedge c=0. Hence alpha=0. Now project the last slot modulo Fc; independence of b_0,c forces beta=0. Contradiction.

### 3.2 Both end supports have dimension two

Now S_0=S_2=W_k and S_1 is contained in W_k. Denote the one-slot supports of f by U_1,...,U_{k+2}. Taking corresponding one-slot marginals of S_0,S_2 gives U_i=U_{i+2}, and S_1 contained in S_0 gives U_{i+1} contained in U_i, for i=1,...,k. Therefore all are the same space U. The nonzero exterior condition gives dim U>=k+2.

If S_1 has dimension one, f is a fixed middle k-tensor B times an outer two-tensor R (in the first and last positions). The rank of the prefix flattening is rank(R) times the rank of the last-slot flattening of B. The latter is dim U. This contradicts prefix rank two. Thus S_1=W_k.

We use the following elementary locally linearly dependent pair lemma. If independent linear maps P,Q:X->Y have P(x),Q(x) dependent for every x, then both images lie in a common line. If P has rank at least two, choose x,y with independent P(x),P(y). Write Q(x)=aP(x), Q(y)=bP(y), and compare coefficients at x+y to obtain a=b. Compare any z with P(z) nonzero to at least one of x,y to obtain Q(z)=aP(z); if P(z)=0, apply this to x+z and subtract. This contradicts independence. Similarly Q cannot have rank at least two. If the two nonzero rank-one images are distinct, choose an x outside the union of their kernels, again a contradiction.

Write f=B_1 tensor R_1+B_2 tensor R_2 with B_1,B_2 a basis of W_k and independent two-tensors R_1,R_2. On contracting the last slot against x in H^*, the resulting length-(k+1) tensor has prefix rank two for some x: otherwise the pair of maps x->R_i(x) is locally linearly dependent, so the penultimate marginal of f is at most one-dimensional by the lemma. This contradicts dim U>=k+2. Likewise, expressing f using a basis of the middle support and independent outer two-tensors shows that the contracted tensor has suffix rank two for some x; otherwise its first-slot marginal before contraction would be at most one-dimensional. These two rank-two conditions are nonvanishing of minors polynomial in x. Over the infinite field their nonempty open sets intersect (a product of two nonzero minor polynomials cannot vanish identically). Choose such x. The contracted length-(k+1) tensor then has both k-supports equal to W_k. Its prefix and suffix have the same one-slot marginals as W_k, namely U at every slot. But its last marginal has dimension at most two, by prefix rank two. Contradiction.

This proves dim W_k>=3 for all lengths at least k+2. Only ordinary tensor flattenings, scalar extension and linear algebra were used.

## 4. Block symmetry lower bound

Let a=floor(n/k), r=n-ak. Group the permutations in s_n by the unordered collection of a disjoint k-element blocks and the remaining r letters, keeping the leftover letters at the end. For each such grouping, sum first over all internal permutations of the k-blocks and of the leftover letters, and then over the orders of the k-blocks. This is a partition of S_n, since each word decomposes uniquely into these blocks and leftover letters. Swapping two adjacent k-blocks has sign (-1)^(k*k)=(-1)^k. Consequently the grouped contribution is, up to an overall sign, the alternating product of a elements of G_k if k is odd, or their fully symmetrized product if k is even, multiplied by the leftover standard polynomial. For r=0 omit the leftover factor (no unit assumption).

For odd k, if a>d_k the alternating multilinear function on G_k vanishes, forcing s_n to vanish. For even k in characteristic p, expand the symmetric multilinear function in a basis of G_k. If a>(p-1)d_k, each basis evaluation has some repeated basis vector at least p times. Permuting these identical inputs yields equal terms in free orbits of size divisible by p!, so the sum vanishes. Hence a<=(p-1)d_k. For characteristic two this agrees with the odd bound. All reasoning concerns top degree in the associated graded algebra and involves neither factorial division nor characteristic-zero specialization.

Summing floor(n/k) over odd k gives (n/2)log n-O(n) since the odd harmonic sum is (1/2)log n+O(1) and the loss from flooring is at most n. The even sum contributes the other half, divided by p-1. Taking the maximum with the earlier pointwise rank bounds gives the stated uniform improvement. The linear profile n + 3(n-3) + 2 + 1=4n-6 is valid for n>=4.

## 5. End-peeling lemma and exact cutoff five

Let f have length n>=3 and nonzero exterior image. If dim W_{n-1}(f)=2, then one boundary flattening has rank one. Indeed, if the prefix and suffix supports both have rank two, both equal W_{n-1}. Their corresponding one-slot marginals give U_i=U_{i+1} for i=1,...,n-1, where U_i is the one-slot support of f in slot i. All marginals coincide with U_1, whose dimension is the rank of the suffix flattening, namely two. This contradicts nonzero exterior image for n>=3. Thus, after reversing slots if necessary, f=a tensor g for nonzero a in H and nonzero tensor g of length n-1.

Let q:H->H/Fa be the quotient and g'=q^{tensor(n-1)}g. The exterior image of g' is nonzero: wedge(f)=a wedge wedge(g) is nonzero, so wedge(g) has a nonzero component modulo a. For every 1<=k<=n-1 the map q^{tensor k} on W_k(f) has image containing W_k(g'), because the g' block contractions can be pulled back to contractions of g (and f). Its kernel contains the nonzero first k-slot support S_0, since every tensor in that support has first factor a. Therefore

    dim W_k(f) >= 1 + dim W_k(g'),   1<=k<=n-1.

This is a simultaneous improvement in all shorter grades. In particular any tensor with nonzero exterior image, length five, and dim W_4=2 has dim W_2>=1+3=4 by section 3 applied to g'. If d_4=2 for an algebra witness then dim W_4=2 by section 2, so d_2>=4. Otherwise d_4>=3. With the previous bounds d_1>=5,d_2>=3,d_3>=3,d_4>=2,d_5>=1, either case forces total dimension >=15. The J_5 upper bound attains 15.

For any length n, the same peeling lemma shows that the sum of local-support dimensions is at least n plus the corresponding sum for the shorter g'. Thus the full triangular lower bound holds whenever a tensor can be repeatedly peeled in this way to a length at most five. In particular, if n=6 and d_5=2, the triangular bound 21 follows, since the rank bounds and above argument through length five are tensor statements, not merely algebraic. Other n=6 profiles remain open.

## 6. Exact small cases, and multigraded case

Every generating family for V_n contains a member on which s_n is not an identity: J_n belongs to V_n, and s_n is nonzero on the successive matrix units e_12,e_23,...,e_{n,n+1}. Identities pass to HSP. For n=2,3,4 our lower profiles are respectively (2,1), (3,2,1), (4,3,2,1); the end-peeling lemma settles n=5. The previously established J_n construction is a critical generator of V_n over every field (see [A48](tensor-critical-extremal-dimensions-agent48.md) and [independent A2 reconstruction](odd-associative-tensor-agent2.md)), with precisely these dimensions. This proves sharpness, including for families; no extra assumption of criticality is needed for the lower bound.

In the multigraded case, suppose the alternating witness consists of generators x_1,...,x_n and their respective independent coordinate gradings, all x_i homogeneous of degree the ith unit vector. Some permutation word in these generators has nonzero product. All its n-k+1 contiguous subwords of length k are nonzero by associativity. Their multidegrees are distinct (different length-k subsets of positions in a permutation), so they are linearly independent; the total-degree grading puts them in grade k. This yields d_k>=n-k+1 throughout. The path matrix-unit generators of J_n carry exactly this multigrading.

## 7. Published prior results and the exact open frontier

The following literature was located after deriving the initial tensor argument. E. P. Petrov's 1991 paper "On identities of finite-dimensional nilpotent algebras", Algebra i Logika 30(5), 540–556, formulated the stronger conjecture: for every d-dimensional associative nilpotent algebra over any field, s_floor((1+sqrt(1+8d))/2) is an identity. Equivalently, if s_t is not an identity then d>=t(t+1)/2. The exact formula and original attribution are reproduced in section 1, p. 1982, of Petrov, Siberian Electronic Mathematical Reports 16 (2019), 1981–2002, [DOI 10.33048/semi.2019.16.142](https://doi.org/10.33048/semi.2019.16.142), [full text](https://www.mathnet.ru/links/492bb1149fa803df5ca3fa81ec002203/semr1183.pdf).

Petrov's 2016 paper [DOI 10.17377/semi.2016.13.084](https://doi.org/10.17377/semi.2016.13.084) already proves s_4 for dim R^2/R^3=2. The 2019 paper proves s_{k+2} for dim R^k/R^{k+1}=2 (k>=3, enough generators; fewer generators have a stronger bound), over every field; it also cites the earlier rank-one result. Consequently the rank-one and rank-two implications in sections 2–3 are independent top-degree reproofs of earlier results, not novelty claims. Our proofs do not establish the entire, stronger identities for arbitrary inputs in algebras of larger nilpotence index.

Petrov, "On the minimal identity in an n-dimensional nilpotent algebra" (2022), [journal abstract](https://journal.asu.ru/psgmm/article/view/10997), confirms the original formula for d<=13 and d=15,16,17,21. Petrov's 2024 rank-three paper [journal abstract](https://journal.asu.ru/psgmm/article/view/16418) proves the conjecture for two-generated algebras over algebraically closed fields with d_2=d_3=3. His 2025 paper [DOI 10.3103/S1066369X25700148](https://doi.org/10.3103/S1066369X25700148) confirms it for 2-algebras (square of each generator's principal ideal is zero). The exact statements of the latter three papers are used only at abstract level. These provide credible evidence of continuing research on the conjecture, not a proof of current nonresolution in every later source.

Thus the n<=4 exact minima are already consequences of prior work. Section 5 establishes the d=14, s_5 **top-degree** obstruction (nilpotence index at most six), complementing the 2022 dimension ranges. The general d=14 case may have s_5 values in higher degrees and is not solved here. We have not established priority of the end-peeling lemma or the general block-symmetry bound; both are explicit self-contained arguments. No original-solution count is warranted.

## 8. Status and verification scope

This closes the exact minimum generator problem through n=5 and proves general characteristic-sensitive lower bounds. The unresolved structural target for arbitrary fields is whether dim W_k(f)>=n-k+1 for every f with nonzero exterior image, or whether tensors of smaller local support yield a genuinely smaller generator for some n>=6. Petrov's stronger conjecture implies the triangular dimension bound but is not equivalent to this particular grade-by-grade inequality. The multigraded argument cannot be applied to arbitrary tensors: relations need not be multihomogeneous. A witness for s_n alone is not being asserted to generate V_n. The lower bound applies to every such witness, and the known J_n upper bound is a full generator.

The accompanying [Lean core](../sims/MinTensorAgent2.lean) checks coefficient comparison in the rank-at-least-two locally dependent pair argument under explicit standard vector-space facts, the four arithmetic profile bounds (including the end-peeling implication for n=5), the crossing parity and interval-start arithmetic, with Lean 4.36.0-rc2 (no sorry; only propext, Classical.choice, Quot.sound in the printed axiom reports). It does not formalize the support-space, block partition, or field-extension proofs. Independent mathematical review and external priority remain open. No original-solution count changes.
