# Exact finite Gauss atom distribution by transverse isotropic subspaces

Agent 135, 2026-12-15. Author-level companion to [the direct systematic limit](direct-moment-kernel-agent135.md) and [all-rate phase diagram](all-rate-phase-diagram-agent135.md). Exact nonenumerative formula for every rectangular systematic ensemble and a uniform exponential convergence bound. This is not a second original-problem count. Independent review and scoped priority pending.

## 1. Statements

Let k,m>=1, n=k+m, d=min(k,m), and A be uniformly random binary k by m. Write C for the row span of [I_k,A], W for its weight enumerator, and X=2^(-k)|W(i)|^2. The support of X is contained in {0,1,2,...,2^d} where the positive values are powers of two. The formulas below give its **complete exact finite distribution in polynomially many integer arithmetic operations in n**, without enumerating the 2^(km) systematic matrices or quadratic-form transition states.

In particular define I_t(k,m) and J_t(k,m) to count the dimension-t subspaces of the even-weight hyperplane of F_2^n that intersect each coordinate block trivially and are respectively totally isotropic for the dot product, or doubly even (every weight divisible by four). Then

\[
 \Pr(W(i)=0)=\sum_{t=1}^d (-1)^{t-1}
 \left(\prod_{j=1}^{t-1}(2^j-1)\right)
 2^{-t(n-t)}[I_t(k,m)-J_t(k,m)]. \tag{1}
\]

Section 3 gives explicit finite product and double-sum formulas for both counts. The whole magnitude law converges in total variation at rate O(d 2^(-d)), with an absolute constant, to the discrete law in the direct-moment theorem (in particular the central-root atom tends to 1/3 at this rate). This strengthens the earlier qualitative all-rate central atom law.

## 2. Hull and doubly even hull factorial moments

Write V=F_2^k, U=F_2^m, H=V direct sum U, with standard dot products. The code C is the graph of a uniform linear map T:V->U. Let N=C intersect C-perp be its hull, D=dim N. Its weights are all even, so the function Q(v)=wt(v)/2 mod 2 is defined on N and linear there (the polar form is the dot product, which vanishes on N). Let E=dim ker(Q|N); E is D or D-1. From the elementary quadratic Gauss identity, X=2^D if Q|N=0, and X=0 otherwise. Thus P(X=0)=E[D-E].

Every subspace S of the hull intersects both coordinate blocks trivially. The graph property excludes S intersect (0 direct sum U), while if (v,0) lies in C-perp then v dot x=0 for all x in V and hence v=0. Conversely fix a t-dimensional totally isotropic transverse subspace S in H. It is the graph of an injective map phi:L->U on a t-subspace L of V. Isotropy says phi(l) dot phi(l')=l dot l'. To place S in C and C-perp it is necessary and sufficient that T|L=phi and

\[
 \phi(l)\cdot T(v)=l\cdot v\quad(l\in L,v\in V).
\]

Fix a basis of L and extend it to a basis of V. The equations for each new basis vector give t independent linear conditions on its m-bit image, because the phi(l) basis images are independent and the dot form on U is nondegenerate. There are exactly 2^((k-t)(m-t)) extensions, all satisfying the required equations; no additional conditions are imposed on the rest of the graph. Therefore the exact factorial moments are

\[
 F_t=\mathbb E{D\brack t}_2=2^{-t(n-t)}I_t,\qquad
 G_t=\mathbb E{E\brack t}_2=2^{-t(n-t)}J_t. \tag{2}
\]

Here Gaussian binomials count t-subspaces, and doubly even S gives exactly the kernel condition. Also t<=d since both projections are injective.

For any integer a>=0 the Gaussian-binomial identity
\[
 x^a=\sum_{t=0}^a {a\brack t}_2\prod_{j=0}^{t-1}(x-2^j)
\]
follows by induction, multiplying each product by x and using the recurrence {a+1 choose t}_2={a choose t-1}_2+2^t{a choose t}_2. Differentiate at x=1 to obtain
\[
 a=\sum_{t=1}^a {a\brack t}_2\prod_{j=1}^{t-1}(1-2^j).
\]
Apply to D and E and subtract, proving (1).

The entire distribution is recovered from (2) by downward triangular inversion. Let D_r=P(D=r) and E_r=P(E=r). Then
\[
 D_r=F_r-\sum_{s>r}{s\brack r}_2D_s
\]
and the same formula with E,G. If B_r=P(D=r,X=0) and A_r=P(D=r,X>0), then D_r=A_r+B_r, E_r=A_r+B_{r+1}, B_0=0. Consequently B_{r+1}=B_r+E_r-D_r; P(X=2^r)=D_r-B_r and P(X=0)=sum B_r. All computations can use integer counts by multiplying (2) by 2^(km), so the moment integer is simply I_t or J_t times 2^((k-t)(m-t)).

## 3. Explicit count of the transverse subspaces

For length N>=1 the even-weight hyperplane V_N has dimension N-1; the restricted dot form is alternating with radical dimension z=0 for N odd or z=1 for N even. In the latter case the radical is spanned by the all-ones vector. Put h=(N-1-z)/2, the half-rank of the alternating form. The binary quadratic form Q_N(v)=wt(v)/2 mod 2 on this hyperplane has this alternating form as polar form, by the weight identity. For N congruent to 2 mod 4 its one-dimensional radical has Q=1; call this type nonsingular radical. Otherwise Q vanishes on the radical and descends to a nondegenerate dimension-2h quadratic form with sign epsilon. Indeed
\[
 \sum_{v\in V_N}(-1)^{Q_N(v)}=\operatorname{Re}(1+i)^N,
\]
and for a nondegenerate binary quadratic form of dimension 2h its Gauss sum is epsilon 2^h, as follows by splitting its polar form into orthogonal symplectic planes and summing the four values on each plane. Thus epsilon=+1 when N mod 8 is 0,1,7, and -1 when it is 3,4,5. The sign of dimension zero is +1.

Use these three possible kinds for the following counts: bilinear only, quadratic sign epsilon with singular radical, or quadratic with nonsingular radical.

Let b_t=product_{i=0}^{t-1}(2^t-2^i), the number of ordered bases of a t-space. For a nondegenerate alternating form of dimension 2h the number of isotropic t-subspaces is
\[
 S_h(t)=b_t^{-1}\prod_{i=0}^{t-1}(2^{2h-i}-2^i)
\]
for 0<=t<=h, and zero otherwise. To extend an ordered isotropic basis of length i, choose a vector in its orthogonal complement outside its span.

For a nondegenerate quadratic form of sign epsilon and dimension 2h, the number of zero vectors including zero is Z(h,epsilon)=2^(2h-1)+epsilon 2^(h-1), with Z(0,+)=1. The number of totally singular t-subspaces is
\[
 O_{h,\epsilon}(t)=b_t^{-1}\prod_{i=0}^{t-1}2^i[Z(h-i,\epsilon)-1].
\]
The valid range is 0<=t<=h for plus sign, 0<=t<=h-1 for minus sign. To see the extension rule, a nonzero singular vector v has a polar partner w with pairing one, and replacing w by w+v if needed makes w singular. They split off a hyperbolic plane of sign +. Inductively the quotient of the orthogonal complement of a singular i-space by that space has half-dimension h-i, same sign, and each eligible nonzero vector lifts in 2^i ways. This proves both the count and the maximal dimensions.

Let c(h,z,kind;t,j) denote the number of isotropic (or totally singular) t-subspaces meeting the radical in dimension j. In the bilinear and singular-radical quadratic cases this is
\[
 c(h,z,kind;t,j)={z\brack j}_2\,B_h(t-j)\,2^{(t-j)(z-j)}, \tag{3}
\]
where B_h is S_h or O_{h,epsilon} respectively; impossible parameters give zero. After choosing the intersection and the projected space in a nondegenerate complement, the graph of an arbitrary map into the remaining radical gives the indicated number of lifts. In the nonsingular radical case z=1, no singular subspace contains the radical. Its projection is any totally isotropic t-space of the symplectic complement; the restriction of Q to this projection is linear and there is exactly one lift making every vector singular, by adding the unique correcting radical coefficient. Hence c(...;t,0)=S_h(t), c(...;t,1)=0.

For a fixed admissible r-space R with intersection-radical dimension j, extensions to an admissible (r+s)-space correspond to admissible s-spaces of R-perp/R inside the even hyperplane. This quotient has radical dimension z-j, half-rank h-(r-j), and unchanged kind (and unchanged sign if the quadratic form vanishes on the radical). For bilinear and nonsingular-radical kinds this follows by projecting R and splitting off symplectic pairs; in the singular-radical quadratic case remove hyperbolic pairs as above. Write
\[
 L_N(r,j;s)=\sum_l c(h-(r-j),z-j,kind;s,l).
\]

Finally apply subspace-lattice Mobius inversion to require transversality. Its Mobius coefficients are mu_r=(-1)^r 2^(r(r-1)/2), since sum_{r=0}^a {a choose r}_2 mu_r equals the product of (1-2^j) for j=0,...,a-1, which is zero for a>0. This product identity follows by the same Gaussian binomial recurrence. For either chosen kind (bilinear or quadratic for all three ambient lengths),
\[
 \boxed{
 T_t(k,m)=\sum_{r+s\le t}\mu_r\mu_s
 \sum_{j,l}c_k(r,j)c_m(s,l)
 L_n(r+s,jl;t-r-s). }\tag{4}
\]
Here c_k uses the type of V_k and c_m the type of V_m. The only possible radical intersection dimensions j,l are 0,1. When n is even, the full all-ones vector lies in the direct sum of the two chosen block subspaces exactly when both contain their own all-ones vectors, so jl is the ambient radical intersection dimension; when n is odd it is automatically zero. Distinct blocks are orthogonal and their Q values add, hence the direct sum is admissible. For each ambient admissible t-subspace T, its contribution in (4) is the product of the two Mobius sums over subspaces of its intersections with the coordinate blocks. This equals 1 if both intersections vanish, 0 otherwise. Thus (4) gives I_t for the bilinear kind and J_t for the quadratic kind.

Every sum ranges over at most polynomially many indices, and all powers and products have polynomial bit length in n (numbers of subspaces and maps are bounded by 2^O(n^2), and the Mobius factors are similarly bounded). With the elementary product counts cached the triple loop over t,r,s takes O(d^3) arithmetic operations, in addition to polynomially many product computations. Ordinary exact integer arithmetic therefore gives polynomial bit complexity in the code length. This is distinct from a claim of polynomial complexity in log n.

## 4. Quantitative convergence of the whole magnitude law

Put f_t=product_{j=1}^t(2^j-1)^(-1), f_0=1, and g_t=2^(-t)f_t. We show, uniformly for k,m>=1 and 0<=t<=d,
\[
 |F_t-f_t|\le K f_t\,2^{t-d},\qquad
 |G_t-g_t|\le K g_t\,2^{t-d}, \tag{5}
\]
with absolute K. This proof uses union bounds rather than canceling alternating terms in (4).

First ignore transversality. For the alternating count with z=0, the scaled count 2^(-t(n-t)) S_h(t) divided by f_t is
\[
 \prod_{i=0}^{t-1}(1-2^{2i-2h}).
\]
For z=1 the part with trivial radical intersection is 2^t S_h(t) and has exactly the same ratio. In both cases its distance from one is at most sum 2^(2i-2h)=O(2^(2t-n)), with the boundary t=h+1 in the even case giving a zero factor. When z=1 the radical-containing term S_h(t-1) has scaled ratio at most 2^(-(n-t))(2^t-1)<=2^(2t-n). These assertions also show that all isotropic counts divided by 2^(t(n-t)) f_t are uniformly bounded.

In the nonsingular-radical quadratic case, the analogous ratio to g_t is just the symplectic product above. Otherwise the radical-disjoint term has ratio to g_t
\[
 \prod_{i=0}^{t-1}\left(1+\epsilon 2^{-(h-i)}
                        -2^{1-2(h-i)}\right).
\]
For t<=h its difference from one is O(2^(t-h)), since the sum of absolute perturbations is O(2^(t-h)) and the other factors' positive part has uniformly bounded product. The ratio is zero for t=h+1, in which case the same bound holds. An elliptic form with t=h also has a zero factor, consistent with the estimate. The radical-containing term, when allowed, is O(2^(2t-n)) relative to g_t by the same power calculation (an extra factor at most 2). Thus ambient singular counts have uniformly bounded ratio to 2^(t(n-t))g_t. Since h>=d-1, all these errors are O(2^(t-d)). These product bounds apply to every quadratic sign and parity type used above.

The ambient admissible t-spaces not transverse contain an admissible nonzero line in one of the coordinate blocks. There are at most 2^k+2^m such lines; none is the ambient radical line because k,m>=1. For a fixed admissible line, its extension quotient has the same radical dimension and half-rank one smaller. The ambient product bounds just established with length parameter n-2 and dimension t-1 bound its number of extensions by
\[
 K' 2^{(t-1)(n-t-1)} f_{t-1},
\]
or the same with g_{t-1} in the quadratic case. These bounds depend only on the quotient kind and not on its particular realization. The exponent after the normalization in (2) becomes -n+1; the ratio f_{t-1}/f_t=2^t-1 (and g_{t-1}/g_t=2(2^t-1)). The union-bound error in either relative ratio is therefore O(2^{t-d}). This proves (5), including the vacuous t=0 case.

As an immediate application, multiply the first error by the absolute coefficient in (1). Its product with f_t is 1/(2^t-1). The corresponding term with g_t has an extra factor 2^-t. The sum of both errors for 1<=t<=d is O(d 2^-d), while the limiting series for (1) is
\[
 \sum_{t\ge1}(-1)^{t-1}\frac{1-2^{-t}}{2^t-1}
 =\sum_{t\ge1}(-1)^{t-1}2^{-t}=1/3
\]
and its truncated tail is O(2^-d).

For the whole magnitude law, let D_infty have probabilities pi_r=f_r/sum_s f_s. Conditional on it, choose a uniform binary linear functional on a D_infty-dimensional space and let E_infty be the dimension of its kernel. These have factorial moments f_t and g_t, since {r choose t}_2 f_r=f_t f_{r-t} and a t-space is in the kernel with probability 2^-t. The Mobius inverse is
\[
 \Pr(D=r)=\sum_{t\ge r}(-1)^{t-r}2^{(t-r)(t-r-1)/2}{t\brack r}_2 F_t
\]
(with F_t=0 beyond d), and likewise for E. The infinite limiting inverses are absolutely convergent: f_s<=4*2^(-s(s+1)/2) because product_{j>=1}(1-2^-j)>=1/4. The absolute inverse coefficient times f_t is at most 4 f_r 2^{-(t-r)}. Consequently its sum over r<=t, even weighted by 1+r, is at most K'' 2^-t because sum_r(1+r) f_r 2^r converges. This also justifies inversion for the infinite laws by absolute interchange (apply the finite identity conditional on the dimension and then sum). Using (5) for t<=d and the geometric tail for t>d gives
\[
 \sum_r(1+r)\big(|D_r-\pi_r|+|E_r-\Pr(E_\infty=r)|\big)
       =O((d+1)2^{-d}).
\]
Since B_r=sum_{j<r}(E_j-D_j)=-sum_{j>=r}(E_j-D_j), the unweighted sum over r of errors in B_r is bounded by the same weighted sum. The positive atoms A_r=D_r-B_r and the zero atom sum_r B_r therefore differ from their limiting masses in total variation by O((d+1)2^-d)=O(d 2^-d). The limiting probabilities of X=2^r are 2^-r pi_r, as in the direct-moment theorem. All estimates are uniform in the aspect ratio.

## 5. Exact computation and checks

[Finite-count Python](finite-gauss-transverse-agent135.py) implements (2)-(4) and the two independent zero-atom identities (1) and E[D-E]. It compares the full law against literal matrix enumeration for all 16 pairs 1<=k,m<=4, and against the independent earlier quadratic-form DP and transposed distribution for all 36 pairs 1<=k,m<=6. All passed. In particular k=m=8 gives precisely 6079604299411333120 of 2^64 matrices, reproducing the earlier probability. For the source's other example, [40,20], the exact probability is

347653103859713555555704718915349579604132653023085003679218741279069007947747557193826512675 /
1042962419883256876169444192465601618458351817556959360325703910069443225478828393565899456512

= 0.3333323399117562... . For k=m=30, the difference from 1/3 is +2.728389550446942e-10; k=m=64 gives -5.639882743172926e-20; k=m=100 gives -8.207109560107106e-31. The exact local implementation completed the latter calculation in under eight seconds; timings are illustrative, not complexity evidence.

[Lean finite arithmetic](FiniteGauss135.lean) independently implements the products, counts, Mobius sum and zero-root count, and kernel-checks the exact k=m=4 and k=m=8 counts, the dimension identity through 12, and transpose symmetry for 1<=k,m<=4. All four declarations passed locally in Lean 4.36.0-rc2 with Std only; the two exact counts use no axioms and the other two only propext, Classical.choice, Quot.sound. This is a finite arithmetic check of the formulas, not a Lean formalization of the isotropic-subspace counting or asymptotic proof.

Related prior art includes Sendrier's hull dimension enumeration for uniform random linear codes and recent work on prescribed hull dimensions (e.g. arXiv:2610.34937, *Subcodes with Prescribed Hull Dimensions in Linear Codes: Enumeration, Containment, and Asymptotic Distributions*). Those are relevant background, not here claimed to be equivalent to the exact systematic-transverse doubly-even hull law. The systematic ensemble and the Q|hull kernel are essential here. Full external priority comparison and independent review remain open; no new original-problem count.
