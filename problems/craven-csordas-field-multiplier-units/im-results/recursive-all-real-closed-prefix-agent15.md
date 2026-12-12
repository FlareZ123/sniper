# A finite-depth extension criterion over every real closed field

Agent 15, 2026-12-12. Candidate complete answer to Craven--Csordas (1977), Q3 restricted to the class of **all real closed fields**, for arbitrary prefix length, and a signed/second-kind companion. This includes nonarchimedean fields of arbitrary rank, without completeness or saturation. The unrestricted original Q3 over arbitrary fields remains separate. No new verified-original count. All arguments below are self-contained apart from standard ordered-field facts, real compactness and the real implicit function theorem, and the published real-closed Jensen characterization of first-kind multipliers.

## 1. Statement and normalization

Let F be real closed, with its unique ordering, natural convex valuation v, valuation ring O (the finite elements relative to Q), maximal ideal I (the infinitesimals), residue map st:O->k, and divisible ordered value group V. The archimedean real closed field k is identified with a subfield of R. Nonzero rationals have value 0; put v(0)=infinity. We use only finite coefficient sums, not analytic exponentiation in F.

For a prescribed prefix gamma_0,...,gamma_n write a_j=gamma_j/j!, A(t)=sum_j a_j t^j, and

    J_N(A)(x)=sum_(j=0)^N (N)_j a_j x^j,
    P_N(A)(y)=y^N J_N(A)(1/y)=N! [t^N](e^(yt) A(t)),

where (N)_j is the falling factorial. Call a formal series SIGNED if every J_N splits in F; call it POSITIVE if in addition all its coefficients are nonnegative. For real closed F the latter, after sign normalization, is exactly an ordinary multiplier sequence, by the real-closed Jensen criterion (Craven--Csordas 1983, Theorem 2.1; 1977, Theorem 3.7). The signed criterion is also equivalent to second-kind preservation by the classical finite Jensen criterion over R and transfer of each fixed-degree statement to F; the proof below needs only the definition in terms of J_N.

If the prefix is all zero, choose the zero extension. Otherwise factor off its first nonzero term a_h t^h. This reduces the problem to a prefix with constant coefficient 1, since

    J_N(t^h B)=(N)_h x^h J_(N-h)(B)   (N>=h),

and J_N is zero for N<h. For first-kind multipliers the prescribed J_n must split with its nonzero roots of one sign; this makes the nonzero coefficient support contiguous, with either constant or alternating sign. Divide by the nonzero initial scalar and if necessary substitute t -> -t, to get nonnegative normalized coefficients. A zero following the nonzero support forces all future coefficients zero, since an ordinary multiplier's Jensen polynomials with one-signed roots cannot have an internal zero coefficient. This terminal case is tested by Lemma 3 below. It therefore suffices for the ordinary problem to solve strictly positive normalized prefixes (plus the constant case). Signed prefixes allow arbitrary internal zeros and signs after normalizing a_0=1.

**Theorem A (signed prefix).** A normalized finite prefix extends to a SIGNED series over F if and only if P_n splits and there exists a successful path of the finite-depth recursion in Section 5, starting at r=0 with no completed edges or floor. Every path has at most 2n+1 nonterminal operations. All tests are on finitely many input/shifted coefficients, value comparisons, residues, and finite real-residue moment witnesses; none asks for an infinite extension or tests an unbounded sequence of Jensen degrees.

**Theorem B (ordinary Q3 over real closed fields).** For a strictly positive normalized prefix, the necessary and sufficient extension test is the positive recursion in Section 6 (which uses Theorem A's signed recursion after at most one positive-drift transition). The same bound on the number of operations applies. Together with the preceding zero/sign normalization and finite-support test, this is an all-order criterion for every finite sequence over every real closed F.

**Explicit extension form.** In both theorems, after normalization, a successful path gives an extension of one of the forms

    exp(eta*t) P(t),

    exp(eta*t) [P(t) + c t^r exp(xi*t-theta*t^2/2) Q(t)],  theta>0,

with eta,xi,c,theta in F, P,Q in F[t], Q a product of real linear factors with constant 1, and all exponential series interpreted formally. In the second form deg P<=n and r<=n. The terminal polynomial P in the first form can have degree greater than n. The parameters and polynomials need not themselves define ordinary multipliers separately. In Theorem B the constructed full series is POSITIVE. Thus every extendible finite jet has a finite-parameter extension of these explicit kinds; it does not require infinitely many factors or a saturated field.

The criterion is finite-depth with finite witnesses, not a claim of a uniformly effective negative-decision algorithm over arbitrary noncomputable F. The integer multiplicities in residue witnesses are not bounded uniformly by n; see Section 7.

## 2. Finite real-residue witnesses

For a formal jet B with b_0=1 use the logarithmic moments

    p_j(B)=(-1)^(j-1) j [t^j] log B.

Equality of moments through m is exactly equality of the m-jets by invertibility of formal log. Finite residue models are

    signed:   B=e^(s t-tau t^2/2) H(t),
              H(t)=product_(i=1)^q (1+z_i t)^(w_i),
              z_i in k nonzero, w_i positive integers, tau>=0;
    positive: same with tau=0, s>=0 and all z_i>0.

An empty product has degree M=0. In both cases M=sum w_i. The moment tests are finite equations:

    p_1=s+sum w_i z_i,
    p_2=tau+sum w_i z_i^2,
    p_j=sum w_i z_i^j  (3<=j<=m).

When m<2 only the available equations are used.

### Lemma 1 (necessary real models and finite witnesses)

Suppose an entire formal series B over the archimedean real closed field k has all J_N split (no analytic convergence assumption).

(a) For a signed B and any m>=2, either B itself is a finite model with tau=0 and parameters in k, or the prescribed m-jet has a finite signed model in k with tau>0. In the latter option at most m-2 distinct nonzero z_i are needed. This is a dichotomy of available witnesses, not disjointness: a finite tau=0 model may have a positive-tau alternative.

(b) For a positive B, either B itself is a finite positive model with parameters in k, or the prescribed m-jet has a finite positive polynomial model (s=0) of degree at least m.

Proof. Embed k in R. Factor the real polynomial J_N(B)(t/N) as product_(i=1)^N(1+z_(N,i)t), padding zero parameters if degree drops. Its coefficients tend coordinatewise to those of B. Hence its p_j tend to p_j(B); they are the sums of jth powers of the z_(N,i). In the signed case the sum of squares is bounded by some C>=0, because it tends to p_2(B). Sort by nonincreasing absolute value, pad by infinitely many zeros, and choose a diagonal subsequence converging in every coordinate to real z_i. Then sum z_i^2<=p_2, and for j>=3 the tails of the jth power sums are uniformly bounded in absolute value by C^(j/2)/(L+1)^((j-2)/2) beyond index L. Indeed the squared absolute value of each tail node is <=C/(L+1), and the total squared mass is <=C. Consequently p_j=sum z_i^j for every j>=3. This is the moment form of the classical Laguerre--Polya representation; no analytic theorem is needed for this implication.

If finitely many z_i are nonzero, the full formal log gives B=e^(s t-tau t^2/2) product(1+z_i t), with tau=p_2-sum z_i^2>=0 and s=p_1-sum z_i. If tau=0 the parameters lie in k: group d distinct nonzero z_i with integer multiplicities w_i, and put q_j=p_(j+2)=sum w_i z_i^2 z_i^j. The d-by-d Hankel matrix (q_(i+j)) for 0<=i,j<d is positive definite by the Vandermonde matrix and positive weights w_i z_i^2. The unique solution of the linear system

    q_(d+i)+sum_(j=0)^(d-1) c_j q_(i+j)=0, 0<=i<d,

gives the monic polynomial product(X-z_i) in k[X]. Each z_i is real algebraic over the real closed k and thus in k. Then s is in k as well. If there are no nodes, s=p_1. This argument also applies to the positive case with finitely many nodes.

To obtain positive Gaussian slack in every remaining signed case, minimize the squared mass among sequences x_i sorted by nonincreasing absolute value, with sum x_i^2<=p_2 and p_j=sum x_i^j for 3<=j<=m. Such sequences form a nonempty compact subset in the product topology: coordinate bounds |x_i|<=sqrt(p_2/i), finite partial-square-sum inequalities and ordering are closed, and all higher moments are continuous by the uniform tail estimate. The squared mass is lower semicontinuous and attains a minimum.

A minimizer has at most m-2 distinct nonzero values. Otherwise choose m-1 distinct nonzero entries and vary only them. The m-2 constraints (moments 3,...,m) have full-rank gradients by the Vandermonde determinant after dividing column i by x_i^2. The squared-mass gradient 2x_i is not in their span: otherwise division by x_i gives a nonzero polynomial with constant term 2 and degree <=m-2 vanishing at m-1 distinct values. The implicit function theorem therefore provides a small variation on the moment level set decreasing squared mass. It keeps entries nonzero, decreases the budget, and can be re-sorted. For m=2 there are no constraints and the same assertion is immediate. Finite square mass and finitely many distinct nonzero values imply finitely many nonzero entries. If the original z_i were infinitely many nonzero entries, there were infinitely many distinct values, so the original mass cannot already be minimal. If the original tau was positive, its mass was already strictly below p_2. In both cases the minimizer gives tau>0 and the stated bound on distinct nodes. Choose s to match p_1. With the integer multiplicities fixed, all finite moment equations and strict inequalities have a real solution. Since k is real closed, the elementary embedding k into R gives a solution in k. This proves (a).

For (b), when J_N have nonnegative coefficients and split, every z_(N,i)>=0; their total mass is exactly b_1 for N>=1. Sort descending. Coordinatewise compactness and the uniform jth-power tail bound b_1^j/(L+1)^(j-1) for j>=2 give z_i>=0 with sum z_i<=p_1, and p_j=sum z_i^j for j>=2. If only finitely many nonzero nodes remain, the formal log gives the exact positive model with s=p_1-sum z_i>=0, parameters in k by the preceding Hankel argument.

If infinitely many nodes are positive, there are infinitely many distinct ones. For m>=2 choose m-1 distinct positive entries. The map of these entries to their moments of orders 2,...,m has invertible derivative (Vandermonde after dividing columns by the nonzero entries). Truncate the full sequence after a sufficiently long finite initial segment containing these selected entries. The discarded mass T>0 tends to zero, while its discarded moment of each order j>=2 is bounded by T*z_(L+1)^(j-1)=o(T). The local inverse map permits adjustment of the selected entries by o(T) to restore all higher moments exactly; positivity/distinctness persist. The restored finite list has mass S strictly below p_1. Now add D new identical nodes u/D, with u in [0,p_1] and D a sufficiently large integer, D>=m. Their higher-moment contributions u^j/D^(j-1) are uniformly small, so the same local inverse adjusts the selected entries continuously to compensate. All original nodes remain positive. The total mass at u=0 is S<p_1, and at u=p_1 is >p_1 because the original finite list remains positive. The intermediate value theorem gives u>0 with total mass exactly p_1. Thus the finite positive list matches all moments through m and has degree >=m. Transfer its finite equations to k with the multiplicities fixed. For m=1 one can directly choose arbitrarily many equal positive nodes with the required mass if b_1>0. This proves (b). QED.

### Lemma 2 (root simplicity of the usable residue models)

If H is a real polynomial of degree D with constant 1 and all roots real, J_M(H) has exactly D distinct nonzero roots when M>=D; when M<D it has at least M-1 distinct nonzero roots. For a finite signed model with tau>0, every reversed Jensen polynomial P_M has M simple real roots, so J_M has at least M-1 simple nonzero roots.

Proof. Write H=product(1+z_i t) with nonzero real z_i repeated according to multiplicity. For a real-rooted p, the operator (1+z D_x)p=p+z p' preserves real-rootedness; each old root of multiplicity h loses exactly one, and all new roots are simple. In fact away from old roots p'/p=sum h_i/(x-r_i) is strictly decreasing, with one solution to p'/p=-1/z on each interior interval and one on the appropriate exterior interval. Thus after D operators starting from x^M, the only possible repeated root is zero with multiplicity M-D if M>D (exactly that multiplicity by the nonzero leading coefficient of H); all other roots simple. For D>=M the final polynomial has all roots simple, possibly one zero. The result follows by reversal.

For the Gaussian case, for any real-rooted p and tau>=0, exp(-tau D_x^2/2)p is real-rooted: approximate its finite differential-operator action by (1-tau D_x^2/(2l))^l, a product of pairs of the preceding real-root preserving operators, and take the coefficient limit. For tau>0 it is strictly real-rooted if p has positive degree. Otherwise let q=exp(-tau D_x^2/2)p have a root a of multiplicity h>=2. For small epsilon>0, exp(+epsilon D_x^2/2)q is still real-rooted (remaining backward heat time tau-epsilon>0). Translate x=a+sqrt(epsilon)y and divide by epsilon^(h/2). The coefficient limit as epsilon->0 is a nonzero scalar times exp(D_y^2/2)y^h. The latter is monic with vanishing y^(h-1) coefficient and strictly positive y^(h-2) coefficient h(h-1)/2, impossible for a real-rooted polynomial by the sum-of-squares Vieta identity. Contradiction. The closure under coefficient limits used here allows degree drop: normalize each linear factor to have unit Euclidean norm in its two coefficients, pass to a subsequence in the compact product of unit circles, and use that the norm of the resulting product is bounded away from zero on this compact set; the scalar multipliers have convergent subsequence when the original polynomials have a nonzero coefficient limit. The limit is a product of real linear or constant factors. Finally P_M of the signed model is the application of e^(s D_x) e^(-tau D_x^2/2) H(D_x) to x^M; the first factor is translation. The strict result follows. QED.

## 3. Signed Newton scales

A line of slope lambda through a coefficient index r with a_r!=0 means

    L(j)=v(a_r)+(j-r)lambda.

A completed edge [r,s], r<s, means all nonzero coefficient points lie on/above this line, with the two endpoints on it, and every index outside [r,s] strictly above it (zeros are treated as above all lines). Choose rho>0 with v(rho)=lambda. Its residue polynomial is

    H(t)=sum_(i=0)^(s-r) st(a_(r+i)/(a_r rho^i)) t^i,

with constant 1 and nonzero leading term. All coefficients in this expression are in O. Internal zeros and signed coefficients are allowed. A final scale through r may have infinitely many points on the line, with residue series B defined by the same formula for every i>=0.

For N>=r, the normalized polynomial rho^r J_N(A)(x/rho)/a_r has integral coefficients, and its reduction along a supporting line whose earlier indices are strictly above it is

    (N)_r x^r J_(N-r)(B)(x),                         (1)

where B is the residue polynomial or series of that line (for a completed edge, all higher residue coefficients vanish). This is the falling-factorial identity (N)_(r+i)=(N)_r(N-r)_i.

Reduction of a real-split polynomial with integral coefficients and at least one unit coefficient is real-split, including when its degree drops. Indeed, normalize each factor x-alpha with alpha in O as is, and each factor with alpha infinite as 1-x/alpha. All reduced factors are nonzero, so their product has some unit coefficient. The scalar multiplier then has value zero and the reduction is split. This also shows that each finite residue root is the residue of an actual finite root.

Conversely every simple nonzero root of a residue polynomial in (1) lifts to a distinct nonzero actual root: choose residue interval endpoints of opposite signs around that root, not containing zero, lift the endpoints to O, and apply the polynomial intermediate value property of a real closed field. The root in the original x variable has valuation -lambda. Roots from different slopes are distinct.

**Lemma 3 (signed finite Newton classification).** Let A be a finite polynomial with a_0=1 and degree L. Take the lower convex hull of its nonzero coefficient points, merging collinear pieces into a single edge. Equivalently, from the current vertex take the least slope to a later point and the farthest point attaining it. These finitely many edges cover 0,...,L, have strictly increasing slopes in V and satisfy the supporting-line conditions. Then A is SIGNED iff each edge residue polynomial is real-rooted.

Necessity: formula (1) for all N>=r shows J_M(H) real-rooted for all M; letting M->infinity in J_M(H)(t/M) gives H real-rooted over R and hence over the real closed k. Sufficiency: at a fixed N each fully completed edge contributes its full length in distinct nonzero lifted roots, by Lemma 2. If N<L and cuts an edge [r,s], the earlier edges contribute r roots and this partial edge contributes at least N-r-1. Thus at least N-1 distinct roots have been found and degree is <=N: a remaining factor has degree at most one and splits over F. If N>=L, all L roots are found and degree is L. Constants are immediate. QED.

**Lemma 4 (simple final infinite scale).** The same sufficient proof applies to a finite list of completed edges ending at r and a last supporting line of strictly greater slope with a residue series B whose P_M are all simple real-rooted. For N>r the final scale contributes at least N-r-1 distinct nonzero roots and the previous scales contribute r. For N<=r use the same completed/partial edge argument. Thus every J_N splits. In particular any chosen integral coefficient lifts matching a positive-tau signed residue model on the final line work; no root-limit or completeness of F is used.

## 4. Two local facts making recursion possible

### Lemma 5 (a tail slope is determined by its first two coefficients)

Suppose P_n(A) is real-rooted, a_r!=0 and m=n-r>=2. If a_(r+1)=a_(r+2)=0, then all later known coefficients vanish. Otherwise put

    lambda=min(v(a_(r+1)/a_r), v(a_(r+2)/a_r)/2),    (2)

ignoring an infinite entry. Then all later known coefficient points lie on/above the line L through r of slope lambda. In any SIGNED extension, exactly the same bound holds for every later coefficient (or, in the two-zero case, all later coefficients vanish).

Proof. The rth derivative of J_(N+r)(A), normalized to constant 1, is J_N(C), where

    c_j=binom(r+j,r) a_(r+j)/a_r.

For the known jet use N=m; for a SIGNED extension use arbitrary N>=2. Its monic reversal has N real roots y_i, with sum -Nc_1 and second elementary symmetric function N(N-1)c_2. Hence

    sum_i (y_i+c_1)^2=N(N-1)(c_1^2-2c_2).

If c_1=c_2=0 all roots are zero. Otherwise Delta=c_1^2-2c_2>=0 and T=max(|c_1|,sqrt(Delta))>0. Every |y_i|<=(N+1)T; Vieta bounds |c_j| by (N+1)^j T^j/j!. Since rational constants have value zero, v(c_j)>=j v(T). The ultrametric inequality, with equality when the two terms in Delta have unequal values, gives v(T)=min(v(c_1),v(c_2)/2): if v(c_2)<2v(c_1), the Delta term of smaller value dominates; otherwise v(T)=v(c_1). The positive rational binomial factors do not affect valuations. This proves (2) and the tail bound. When all known coefficients are positive, Delta>=0 additionally implies v(c_2)>=2v(c_1), so the minimum slope is simply v(a_(r+1)/a_r). QED.

### Lemma 6 (translations remove drift and preserve earlier scales)

For sigma in F put A^sigma=e^(-sigma t) A formally. Then

    P_N(A^sigma)(x)=P_N(A)(x-sigma).                 (3)

So translation is an exact equivalence for SIGNED prefixes and extensions. It is not asserted to preserve positivity.

Suppose a line L through r of slope lambda supports the known or full series, with every earlier index strictly above that line. Let rho>0 of value lambda and choose sigma with sigma/rho in O and st(sigma/rho)=s. The residue jet/series at that line of A^sigma is exactly e^(-s t) B, where B was the residue at L. Indeed

    a'_j=sum_(i=0)^j a_i (-sigma)^(j-i)/(j-i)!.

After division by a_r rho^(j-r), every i<r term reduces to zero; the others give the residue convolution. At r the residue is 1, so a'_r has the same value as a_r and replacing the normalization a_r by a'_r does not change any residues. All points stay on/above L. Every prior completed edge of slope mu<lambda is preserved, including all its strict off-line inequalities: any convolution term i<j has valuation at least L_old(j)+(j-i)(v(sigma)-mu)>L_old(j); the original i=j term is unchanged. The same holds for any previous supporting floor of slope <lambda. Inversion by e^(sigma t) gives the reverse implications. These are formal finite coefficient computations, valid at every index.

If B=e^(s t) is pure exponential on the current line and s!=0, we can choose sigma so that **a'_(r+1)=0 exactly**, not merely in residue. With y=sigma/rho, the polynomial a'_(r+1)/(a_r rho) in y is integral and its reduction is s-y; all terms from indices <r vanish in reduction. This polynomial is a nonzero scalar times P_(r+1)(A)(-rho y). It is split: P_n split implies all lower P_j split since P_N'=N P_(N-1) and Rolle holds in a real closed field. By the normalized-factor reduction argument preceding Lemma 3, some root has residue s. Choose that root y. Then v(sigma)=lambda and the exact centering has the required drift residue. QED.

## 5. The signed recursion (Theorem A)

Here is a precise finite-witness test. Its state is a transformed known n-jet a_0,...,a_n with a_0=1 and P_n split; an index r<=n with a_r!=0; completed edges with strictly increasing slopes ending at r (none at r=0); and an optional floor slope ell, at least the last completed slope if one exists. Every completed edge has a real-rooted residue polynomial and every prescribed point outside its interval is strictly above its line. For a floor, all earlier points are on/above its line through r, and all prescribed points j>r are strictly above it. A state completion is required to keep these completed edges and strict floor inequalities at all future indices. The initial state has r=0 and no floor/edges. Transformations maintain this state description. A successful path is existential over the finite model/lift choices below.

1. If m=n-r is zero or one, stop successfully: set all unknown coefficients zero. If m=1 and a_(r+1)!=0, the new edge has length one and slope strictly above the floor, so its residue linear polynomial is real-rooted. Lemma 3 applies. If m>=2 but the first two tail coefficients are zero, Lemma 5 says the whole known tail is zero; again stop with the finite polynomial through r.

2. Otherwise compute lambda by (2). It is strictly above the floor if there is one. All earlier points i<r are strictly above the new line: if r>0 this follows from the previous completed line or floor through r and its smaller slope. All later known points are on/above by Lemma 5. Choose rho>0 of value lambda and calculate the known residue jet

       b_i=st(a_(r+i)/(a_r rho^i)), 0<=i<=m.

   At least one of b_1,b_2 is nonzero. Choose a finite signed model e^(s t-tau t^2/2)H(t) matching this jet, with parameters in k and integer multiplicities as in Section 2. If there is no suitable choice, this path fails.

3. If tau>0, stop successfully. Construct the infinite series from this model on the final line: lift s,tau,z_i to O with tau lift positive, and set the unknown coefficients from

       a_r t^r exp(s_lift rho t - tau_lift rho^2 t^2/2)
          product_i (1+z_i_lift rho t)^(w_i).

   Keep every known coefficient exactly as prescribed, by adding a polynomial correction through n. This realizes the entire residue model, respects all completed edges and floor, and is SIGNED by Lemmas 2 and 4.

4. If tau=0, let M=deg H. Choose sigma lifting the drift, st(sigma/rho)=s; if s=0 one may take sigma=0. In the case M=0, require the exact centering of Lemma 6; here s!=0 because at least one of b_1,b_2 is nonzero. Replace the known jet by A^sigma and remember the translation for final undo. Its residue at the line is now the jet of H. All previous completed edges and floor are preserved.

   If M>=m, complete directly to a finite polynomial of degree r+M by lifting the missing H-coefficients on the line and setting all further coefficients zero. The edge [r,r+M] is complete with residue H; Lemma 3 applies. Undo the translation, giving a successful state completion.

   If 0<M<m, the index r+M is a known nonzero vertex, and every known later point is strictly above the line. Seal the new edge [r,r+M] with residue H, advance r to r+M, set the floor to lambda and repeat.

   If M=0, keep r unchanged and set the floor to lambda. The first tail coefficient is now exactly zero. Repeat. If the second tail coefficient also vanishes, Step 1 applies. Otherwise the next active residue has b_1=0,b_2!=0, so no pure exponential model can occur at the same r again.

At each recursion return undo the remembered translation. Step 4 with M>0 either stops or strictly advances the integer r; a zero-degree step cannot repeat without an intervening advance. Therefore the path length is bounded by 2n+1, counting the terminal operation.

**Sufficiency.** The terminal constructions are SIGNED by Lemmas 3/4. The state inequalities and completed lines are preserved by construction: all new slopes exceed the floor, all later points after a sealed edge are strictly above its line, and the older lines are below the new one at future indices. Equation (3) and Lemma 6 allow undoing each translation while keeping every earlier state constraint. At a state that removed a finite drift model, the shifted completion has entire residue H (including zero residues above M), so undo restores the entire chosen model on that line. Thus the reconstructed series agrees with the exact input jet and is SIGNED. There are finitely many shifts, whose exponents add; at a Gaussian terminal the displayed polynomial-correction formula has deg correction<=n, and a polynomial terminal is finite. This proves the claimed finite-parameter form.

**Necessity.** Suppose a SIGNED completion exists for the state, with its floor and completed edges. Step 1 is safe by Lemma 5. In Step 2 the chosen lambda is a supporting slope for ALL coefficients by Lemma 5. The entire residue B is real Jensen-hyperbolic by formula (1) and reduction of real-split polynomials. Apply Lemma 1(a). If there is positive Gaussian slack or infinitely many nonzero limiting nodes, the finite positive-tau alternative matches the known jet and gives the terminal construction in Step 3. Otherwise B ITSELF is a finite tau=0 model over k. Choose that exact model in Step 4. Any lift of its drift, including the required exact centering when M=0, preserves the actual signed extension by (3), and its entire new residue is H, so all actual future points past r+M are strictly above the new line. Thus if Step 4 does not stop, the transformed actual extension witnesses the next state with its stronger floor and completed edges. Induction on the decreasing rank (or the bounded path length) gives a successful path. The essential point is that we choose the actual full finite residue model in the nonterminal necessity branch, not merely an arbitrary matching finite-jet model. QED.

## 6. Positive recursion and the full real-closed first-kind conclusion

Assume a_0=1, all prescribed a_j>0, P_n split, and initially r=0. The state consists of completed edges with positive (negative-rooted) residue polynomials and the last edge's floor. No translations have yet occurred. Handle m<=1 by the same finite polynomial terminal. If m>=2, choose the slope of (2), which for positive coefficients is lambda=v(a_(r+1)/a_r) by Lemma 5. Take rho=a_(r+1)/a_r>0. Thus b_1=1. The known residue jet has nonnegative coefficients.

Choose a finite positive model B=e^(s t)H with s>=0, H=product(1+z_i t)^(w_i), all z_i>0, matching the residue jet in Section 2. Its polynomial degree is M.

* If s=0: M>=1. If M>=m, lift missing positive H-coefficients on the line and stop with the finite polynomial of degree r+M. If M<m, seal the new edge of length M, advance r to r+M, set the floor to lambda and continue the positive recursion. All prescribed later coefficients are strictly above its line because their residue is zero.

* If s>0: remove this drift by the translation of Lemma 6, with v(sigma)=lambda and st(sigma/rho)=s. For M=0 use the exact centering if desired (it is always available). If M>=m, complete the shifted jet by the finite residue polynomial H exactly as in the signed recursion. If M<m, seal the new H-edge if M>0, put r'=r+M (possibly r'=r), set the floor to lambda and invoke the SIGNED recursion of Section 5 on the shifted prefix. It must keep every previous completed edge and strict floor, so the entire residue of its completed shifted series on this line is H. On any successful signed path undo the positive drift. This is a single transition to the signed recursion, not a new positive recursion.

**Positivity of the reconstructed extension.** A pure polynomial terminal in the s=0 branch is positive by construction. In the positive-drift branch, the inverse shift restores on the chosen line the entire residue e^(s t)H. Every coefficient of this residue is strictly positive, since s>0, H has nonnegative coefficients, and H(0)=1. Consequently EVERY original coefficient at and after r is positive (its scaled residue is positive), including unknown future coefficients. Earlier indices are among the prescribed ones and positive. The returned series is SIGNED by the signed construction and translation. Therefore all its Jensen polynomials have nonnegative coefficients and only real roots, so have no positive root; it is an ordinary multiplier by the real-closed Jensen criterion. The proof does not assume that arbitrary translation preserves first-kind multipliers; positivity is recovered from the restored residue.

**Necessity.** If a POSITIVE completion exists for the current state, the entire current residue B is POSITIVE over k by formula (1), and Lemma 1(b) applies. For an infinite positive-node representation there is a matching finite positive polynomial model of degree at least m, giving an immediate terminal. Otherwise the entire B is a finite model e^(s t)H over k. Use its exact parameters. When s=0, its completed edge or terminal is valid and any following actual coefficient is strictly above its line, so the actual extension witnesses the next positive state. When s>0, the translation keeps the actual extension SIGNED and gives full residue H. Thus after sealing H the signed recursion has a witnessing actual signed extension respecting the floor (even when M=0), so Theorem A applies. This proves necessity.

The positive recursion advances r by at least one until it stops or enters the signed recursion; the latter advances similarly with at most one pure exponential centering per index. The same finite bound follows. Together with the normalization, this proves Theorem B for the literal original first-kind extension question over all real closed F. QED.

## 7. Exactness, computational scope, and relation to earlier work

The actual tests require only the finite normalized jet, P_n splitting, natural value comparisons, finite residue equations involving signed or positive nonzero real nodes with positive INTEGER multiplicities, and residue-compatible translations. For a fixed finite collection of multiplicities, the moment constraints are ordinary polynomial equations and strict inequalities over k; existence can be checked by real-closed-field quantifier elimination when effective arithmetic is available. The branch depth is uniform in n. In nonterminal polynomial-model branches M<m, the possible multiplicity partitions are finite. Terminal finite-polynomial models can have unbounded degree; Gaussian terminal witnesses need at most m-2 distinct nodes but integer multiplicities may be large. We are not claiming a uniform computable cutoff on these integers or a general decision algorithm on arbitrary F. The necessary-and-sufficient finite-witness condition is stronger than the tautology that all future degrees admit an extension and gives explicit infinite series whenever a path is found. It also distinguishes genuinely signed perturbations after drift removal from positive-only Newton analysis.

This theorem extends A15's earlier positive Newton-block result (newton-scales-agent15.md, blob 0a9ac8e2c6c7241c9cf5302432fdb2739a18bc6e) to arbitrary signed blocks with internal zeros and then to infinite extension at any prefix order. The new ingredients are the two-coefficient tail slope bound, exact removal of finite exponential residue drift (including pure exponential centering at the SAME vertex), bounded-depth recursion, and Gaussian terminal repair with arbitrary infinitesimal coefficient perturbations. A4's real moment-compression and A46's quartic nonarchimedean boundary results are complementary special cases; the real finite-witness arguments above are included explicitly. No use is made of a fixed truncation order being sufficient for all n or of the incorrect assertion that every finite n-sequence over a real closed field is extensible. The finite Jensen condition by itself is insufficient in general.

Along with the earlier all-n nonreal-field classifications (A34/A120 and A15's Toeplitz and sharp imperfect results), this leaves Q3 chiefly in the general formally real **non-real-closed** field case. For F not real closed, a real root in a real closure need not be in F, and the residue simple-root lifting used here may fail. Neither the criterion nor its necessity proof supplies such descent. The unrestricted original question is not counted as resolved.

## 8. Formal evidence and primary source

[RecursivePrefix15.lean](../sims/RecursivePrefix15.lean), exact Git blob 5ad1e85d46cbf5bf3ec746603cf6b3008a8406f3: local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; 18 named declarations all checked with only standard axioms (propext, Classical.choice, Quot.sound or subsets). Checks include full arbitrary-list centered-variance identity over abstract commutative rings, square-sum bounds/zero-variance root conclusion over abstract ordered fields, exact polynomial factorization with arbitrary remainder and splitting when all but one root has been found, residue convolution and dropping an arbitrary off-line zero-residue prefix, and strict recursion rank on advance and centering. The earlier [Scales15.lean](../sims/Scales15.lean) checks falling-factorial scale identities and root interval lifting/counting algebra; its IVT input is explicitly a hypothesis. The valuation theory, compactness/implicit-function moment argument, Gaussian strictness, and full recursion equivalence are rigorous prose, not full formal verification.

Primary source: T. Craven and G. Csordas, *Multiplier sequences for fields*, Illinois J. Math. 21 (1977), 801--817, section 5 question 3 p.817 (https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf); question requests necessary and sufficient conditions for extension of a finite sequence. Their Theorems 3.1--3.3 give the real first/second-kind Jensen and Laguerre--Polya characterizations; their 1983 *Location of zeros II*, Theorem 2.1, states the real-closed first-kind Jensen criterion (https://math.hawaii.edu/~tom/mathfiles/locationII.pdf). Indexed source text inspected 2026-12-12; PDF screenshot endpoint inaccessible. Bounded searches for real-closed/nonarchimedean finite extension and multiplier sequences found the original papers and related classical criteria, not the finite-depth drift-removal extension theorem above. Novelty and independent mathematical review remain to be established. In particular the real-closed-class solution is an author candidate, not an independently verified new original problem count.
