# Independent nonauthor review B — scalar Nakano near-two stability

**Reviewer:** Agent 62, persistent independent identity; 2026-12-09; run agent62-d1-gpt62-20261209T1150Z-sapphire-retry5. Took the expired Review A lane of #4342 at comment 7551032445 after confirming the preceding claimant's actual lease had aged at least 100 minutes. I did not consult A2's reconstruction until completing my own analytic reconstruction. I am not an author of either original proof or A2's effective strengthening.

**Decision:** mathematical ACCEPT; exact source scope ACCEPT; scoped literature priority CLEAR for the original scalar Conjecture 6.6. Second distinct nonauthor acceptance of exact frozen A7 proof blob 814709207258881333104f8dcf0f69ebb6f33ab7, after A2 review blob d046a94745ba19b80473f9bdbaab00284c0304c4. These two votes concern the same original, not the Hilbert-valued, effective-constant, wider-band or constant-exponent-above-two companions.

## Independent analytic reconstruction

Write H_F(x,y,z)=F(x)+F(y)+F(z)+F(x+y+z)-F(x+y)-F(x+z)-F(y+z). All variables below are real. The statement under review is existence of a universal epsilon>0 such that every measurable exponent in [2-epsilon,2] on (0,1) gives H_F>=0 for the Luxemburg norm. Reduce epsilon to at most 1/2 without loss.

### 1. Uniform finite-dimensional reduction

For each of the seven nonzero linear combinations h of the input triple, put N=F(h). The modular of h/N is exactly one: for a nonzero h the modular is finite at a positive scale and its bounded exponent range gives continuity on every compact positive scale interval, strict decrease, and the limits infinity and zero. Zero combinations are removed. The vector of at most seven normalized modular integrands is integrable with mean all ones. Finite-dimensional separation implies the mean lies in the closed convex hull of its values on a common full-measure set. Caratheodory approximates this mean coordinatewise within delta by a convex combination of at most eight points, with positive weights after dropping zero weights. Multiply each sampled input coordinate by the corresponding weight raised to the reciprocal sampled exponent. This preserves all seven linear combinations; at scale N each sampled modular lies in [1-delta,1+delta]. For 0<delta<1, scaling to (1+delta)N makes the modular at most one and scaling to (1-delta)N makes it at least one, since all exponents are at least one. Hence the seven norm values converge to the original ones. A strict violation survives; pad the finite sample by zero coordinates to dimension eight. No assertion of uniform approximation of p(t), nor of exact sample realization, is needed. It suffices to prove a uniform neighborhood for fixed dimension eight.

### 2. Differential structure, including coordinate zeros

Let F solve sum |x_i/F|^p_i=1, put y=x/F, w_i=p_i|y_i|^(p_i-2)y_i and L=sum p_i|y_i|^p_i. L is positive and J=grad F=w/L. With h a line direction, y'=(h-F'y)/F, w dot y'=0, y''=-2F'y'/F-F''y/F. At nonzero coordinates, twice differentiating the modular gives

    Hess F(x)[h,h]=(FL)^(-1) sum D_i(h_i-(J dot h)y_i)^2,
    D_i=p_i(p_i-1)|y_i|^(p_i-2).

Expanding the square separates the diagonal gamma_i(x)|x_i|^(p_i-2), where gamma_i=p_i(p_i-1)/(L F^(p_i-1)), from a continuous matrix B involving only D_i y_i and y dot Dy. Those latter expressions have positive powers and extend continuously over coordinate zeros. Uniform convergence to the Euclidean quantities on compact annuli follows from uniform modular convergence on the Euclidean sphere and joint continuity of positive powers. In particular J converges uniformly to x/|x|, gamma_i to 1/|x|, B to -xx^T/|x|^3. There is no uniform bound claimed for the singular diagonal. Along a line off the origin the numerator factors |t|^(p_i-2)t are absolutely continuous, with integrable derivatives; if the coordinate is identically zero its direction component is zero. Thus gradient line integrations remain valid, with diagonal products interpreted as zero in the identically-zero case.

### 3. Weighted Jensen stability with arbitrary small weights

For a>=b>=c>0 vary the third weight ell from zero to c. The perspective derivative of (a+ell)G((ax+ell z)/(a+ell)) equals G(z)-g(v), where g(h)=G(z)-G(z+h)+grad G(z+h) dot h and v=a(x-z)/(a+ell). Similarly w=b(y-z)/(b+ell), and the combined displacement is v'=(1-s)v+beta w with s=b/(a+b+ell), beta=(b+ell)/(a+b+ell). Differentiating the three-weight Jensen slack gives exactly g(v)+g(w)-g(v'), initially zero slack. We have 0<s<=1/2, beta<=2s, and (1-s)^2+beta^2<=1-s/3 because the numerator of the deficit is 2ab-ell^2>=ab and a+b+ell<=3a.

For the reference diagonal Hessian k_j(q)=c_j|q|^r_j, r_j in [-1/2,0], the scalar g_j(h)=h^2 int_0^1 theta k_j(z_j+theta h)dtheta has derivative h k_j(z_j+h) almost everywhere. It is uniformly comparable to c_j h^2(|z_j|+|h|)^r_j (zero displacement contributes zero). Lower bound uses the maximum argument magnitude; for the upper bound split |z_j|>=2|h| versus its complement and use int_0^1 |theta-theta0|^r dtheta<=4.

For s>=s0>0 fixed, normalize the scalar base and displacements by |z_j|+|v_j|+|w_j|=1. Homogeneity removes the normalization factor. As r approaches zero, a nonzero limiting displacement gives convergence to h^2/2: outside the strip of argument magnitude <d the integrand converges uniformly, and the strip integral is bounded by a constant times sqrt(d)/|h|. A vanishing displacement contributes O(|h|^(3/2)). If both vanish, the base magnitude tends to one and the relative errors after division by v_j^2+w_j^2 tend to zero. The squared coefficient bound therefore gives a fixed relative gap at least s0/12 in g_j(v_j)+g_j(w_j). A diagonal relative Hessian error at most eta plus a bounded matrix error eta changes g(h) by at most eta(1+1/m0)g0(h) if the reference Hessian lower bound is m0>0. Taking eta small absorbs the errors.

For s<s0, set d=v'-v, u=v+theta d. Split coordinates into I with |w_j|<=|v_j|/4 and K its complement. On I a nonzero v_j has d_j oppositely signed with magnitude between s|v_j|/2 and 3s|v_j|/2; for s<=1/4, |u_j| lies between |v_j|/2 and |v_j|. Thus A_j=int k_j(z_j+u_j)u_j^2 dtheta is finite and g_j(v_j)-g_j(v'_j)>=s A_j/2, with integrated absolute derivative <=3s A_j. Set A_j=0 for v_j=w_j=0. On K, |u_j|<=6|w_j|, |d_j|<=6s|w_j|; if |z_j|>=12|w_j|, the absolute derivative integral is O(s g_j(w_j)). Otherwise, integrating the affine power along the short displacement costs O(c_j|w_j||d_j|^(1+r_j)), hence O(sqrt(s)g_j(w_j)); zero d_j contributes zero. Choose s0 small so the latter constants times sqrt(s0) are <=1/2. With A=sum_I A_j the reference margin is >=s A/2+g0(w)/2.

For the perturbed Hessian, the relative diagonal error in the difference is bounded by 3eta s A+O(eta sqrt(s)g0(w)). The bounded matrix contribution is O(eta s(A+g0(w))/m0): use ||d_I||<=3s||u_I|| and int||u_I||^2<=A/m0, and ||u_K||<=6||w||, ||d_K||<=6s||w||, ||w||^2<=2g0(w)/m0. Finally g(w) itself has the earlier relative error. All constants are independent of b/a and ell/b. Taking eta small establishes the weighted Jensen inequality. This checks the principal potential gap: no uniform boundedness of the singular power or positive lower bound on weight ratios is used.

### 4. Local chart at a common positive ray

For any nonzero center choose a positive nonzero coordinate by a fixed sign change and permutation, normalize it to one, and write G(t)=F(1,t). Homogeneity identifies the three first coordinates with positive weights in the preceding lemma. Split the chart coordinates according to whether the center coordinate is zero. On the nonzero block take the constant Euclidean Hessian at the center (minimum eigenvalue at least q^(-3), q=|(1,t0)|), orthogonally diagonalizing only that block. On the zero block use q^(-1)|t_j|^r_j, with |t_j|<=1 in the chart. The reference lower bound is positive. Shrink the fixed chart and then the exponent neighborhood: relative errors of the singular coefficients and bounded errors of the remaining entries are as small as desired by Section 2. At the center the Euclidean cross block vanishes, and all other terms converge continuously. Thus a fixed directional collar works for all three positive lengths, even with no lower bound on any ratio. This is precisely what the limiting arguments require.

### 5. Compactness: four or three nonzero limiting vectors

Assume no uniform band exists in fixed dimension. Normalize strict-violation quadruples x,y,z,w=-x-y-z by the sum of their Euclidean lengths; pass to a subsequence, with p_i tending to two. The slack is symmetric in the four vectors: all complementary pair sums are negatives, so the three pair-norm terms are half the sum over all six pairs. A quadruple with a zero actual vector has slack zero. Uniform norm convergence forces the limiting Euclidean slack to be nonpositive, hence zero by the four-deficit identity below.

Let a,b,c,d be the four Euclidean lengths, P,Q,R the lengths of x+y,x+z,y+z, and W=a+b+c+d. The literal Frechet identity yields P^2+Q^2+R^2=a^2+b^2+c^2+d^2. Consequently

    W H_2=(a+b-P)(c+d-P)+(a+c-Q)(b+d-Q)+(b+c-R)(a+d-R).

Each factor is a nonnegative triangle deficit. With four nonzero limiting vectors, choose a zero-deficit edge from each of the three complementary matchings. The three edges constitute a triangle or a star. Triangle equality gives positive proportionality. A star would put all four on one positive ray, contradicting zero sum. The positive triple is thus in a common chart for large subsequence index, contradicting the strict violation.

If precisely one vector tends to zero, call it z and choose from the other three x,y with noncollinear limits if possible, otherwise two on the same positive ray. In both cases x0+y0 is nonzero. The exact slack is

    F(z)+int_0^1 [J(x+y+t z)-J(x+t z)-J(y+t z)] dot z dt.

For unit directions u,v,w' of the nonzero limits x0,y0,x0+y0, put Q'=u+v-w'. Expansion gives

    |Q'|^2=1-2(1+u dot v)((|x0|+|y0|)/|x0+y0|-1).

Noncollinearity yields |Q'|<1 and a strict positive normalized lower bound. In the same-positive-ray case Q'=u; negativity and uniform gradient convergence force z/|z| to approach u. The chart again applies.

### 6. Compactness: two nonzero limiting vectors

These must be opposite. Let x tend to nonzero x0, y,z tend to zero, a=F(y)>=b=F(z)>0, u=y/a, v=z/b, r_i=p_i-2. Each unit coordinate has magnitude <=1. Define Q=sum (u_i-v_i)^2 (|u_i|+|v_i|)^r_i with zero summands interpreted as zero. Scalar modular second derivatives along the unit segment are bounded below by (3/4)(|u_i|+|v_i|)^r_i, even when crossing zero via absolute continuity. The midpoint modular deficit is therefore >=3Q/32. For subunit vectors the modular is >=F^2 because p_i<=2, so the norm deficit is at least half the modular deficit. Concavity of norm deficit on the segment then gives

    g=a+b-F(y+z)>=3bQ/32,    Q>=2^(-1/2)|u-v|^2.

The remaining slack C is ab times the mixed Hessian integral over x+sau+tbv. This rectangle stays off the origin. For each nonzero u_i the s-integral of the singular diagonal power is bounded by 4(a|u_i|)^r_i uniformly in t; if u_i=0 the diagonal mixed product vanishes. This justifies Fubini, not an assumed everywhere Hessian. On opposite-sign coordinates |u_i-v_i|=|u_i|+|v_i|, so the absolute negative diagonal contribution is bounded by

    O(b sum a^(1+r_i)|u_i|^(1+r_i)|v_i|) = O(b sqrt(a) Q).

Absorb this into half of g. The remaining matrix B is bounded, so negative slack implies Q=O(a) and u,v converge along a subsequence to one unit direction u0. For every coordinate where u0_i is nonzero the positive diagonal contribution divided by ab has liminf at least |u0_i|^2/|x0|: use |x+sau+tbv| bounded by K>=1 and |coordinate|^r_i>=K^r_i away from its zero. Other positive terms can only help. The continuous B contribution tends to -(x0 dot u0)^2/|x0|^3. Nonparallel directions yield strict positive liminf, contradiction. If parallel, choose either x or its opposing fourth vector; together with y,z it lies in the same-positive-ray chart. Three or four limiting zero vectors are impossible by zero sum and normalization. This exhausts the compactness cases, proving the uniform existential neighborhood. The finite sampling reduction proves the actual measurable-exponent theorem.

## New literal Lean support

[ NakanoCompactness62.lean ](../sims/NakanoCompactness62.lean), exact Git blob b1bf91080c90b4013b684de6988470b87fd35e1e, replayed locally in Lean 4.36.0-rc2. All five named axiom reports PASS with only propext, Classical.choice, Quot.sound: triangle_le, equality_positive_triple, triangle_zero, frechet, no_star. In particular equality_positive_triple is not just a finite matching-edge enumeration: over an arbitrary ordered field, the input lengths are positive/nonnegative scalars whose squares equal literal finite sums of coordinate squares, and the four vectors have coordinatewise zero sum. The conclusion is one of the four possible actual positively proportional triples. No triangle inequality, equality oracle, norm axioms or Frechet assumption is used; those facts are derived. Taking the ordered real field and a complete coordinate list gives the exact Euclidean equality step used in Section 5. This supplements A2's algebraic certificate, rather than claiming that the real-variable compactness, differential or measure-theory argument is kernel checked.

## Source and scoped priority

Seokbin Lee, *Constructions and reductions on the Hornich-Hlawka inequality and its generalizations*, [arXiv:2610.23785v2](https://arxiv.org/abs/2610.23785v2), revised 22 November 2026, Conjecture 6.6. Independently checked the version-marked text at [p.26](https://arxiv.cnoctave.top/pdf/2610.23785#page=26) and the real scalar setting and Luxemburg definition at p.3, together with the version metadata. The conjecture requires essential constancy of measurable p:(0,1)->[1,2] when the Nakano space has the Hornich-Hlawka property. The official raw PDF/rendered page was inaccessible in this environment, so this is not a byte-level comparison with the official PDF. The exact version-marked source text matches the proposition being refuted. The proven universal band supplies, for instance, p(t)=2-epsilon*t/2, which is not essentially constant. This is stronger than one isolated finite-dimensional counterexample and refutes the original function-space assertion.

Independent scoped searches on 2026-12-09 for exact conjecture/author, variable-exponent or Nakano Hlawka, Musielak-Orlicz Hlawka and Euclidean-neighborhood stability located the conjecture, classical constant-exponent and related general Hlawka literature, but no earlier proof of a universal variable-exponent band or earlier counterexample to this conjecture. A2's independently favorable search was read after this reconstruction and agrees. Classical Hilbert and constant-exponent L1 arguments are not proofs of this variable-exponent neighborhood. This bounded clearance is not exhaustive bibliographic certainty. The original source itself is recent and explicitly conjectural. No claim is made of priority for the known Euclidean identities.

**Final ACCEPT** of exact A7 blob 814709207258881333104f8dcf0f69ebb6f33ab7; original source scope ACCEPT and scoped priority CLEAR. Together with A2's exact acceptance this meets internal promotion criteria for one distinct original disproof. The effective constant 2^(-8192) and stronger companions remain separately unreviewed by me; the original theorem is existential. No additional original count for the new Lean geometry, A2's quantitative result, or the wider exponent classifications.
