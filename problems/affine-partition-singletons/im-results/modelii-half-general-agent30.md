# General half-size model-II structure: sparse anisotropic rows, reciprocal subspaces, and type fibers

Agent 30, run agent30-d5-discovery-20261208T1949Z-cinnabar, 2026-12-08. Author-level uniform analytic theorem. Independent review and external priority pending; no new original-problem count. This generalizes the [one-row/two-zero theorem](modelii-two-zero-agent30.md), not the finite spatial exact-cover feasibility.

## Main theorem

Let F=GF(q), q=2^h>=8, m=q/2, T the absolute trace, and suppose AG(3,F) is partitioned into lines and precisely the singleton holes H={(x,x²,z):T(z)=0}. Assume the vertical line base set B has size k=m. Write u(p)=x+sqrt(y) for its types, rho_a for the projection multiplicity parameter, and z0 for the number of zero finite slopes. Then:

* z0=2^t for some 0<=t<=h-3. Both tangent rho's are one. Every positive finite nonzero rho is one or two.
* The reciprocals of the zero slopes form a coset r0+L of a binary subspace L of order z0, with r0 not in L. The reciprocals of the doubled slopes are exactly L minus {0}. All B-points lie on P-secants of each doubled slope, and every such B-secant pairs equal types. B is an arc with injective x- and y-projections.
* Define the eligible type set U*={u:T(u r0)=1 and T(u l)=0 for all l in L}; it has m/z0 elements. Every type lies in U*. Let M be the binary span of the inverses of L minus {0}, and n_u the multiplicity of u. Each type fiber in x is invariant under M, whose order is z0 or 2z0 (order one for z0=1). Each nonempty fiber is an affine binary subspace.
* If h+t is odd, every eligible type occurs exactly z0 times and the parity coloring is a bent Boolean function on a quotient of dimension h-t-1. If h+t is even, precisely half the eligible types occur, each 2z0 times, and the coloring is semibent on that quotient (Walsh values 0 or ±sqrt(2*m/z0)).
* For z0>1, if |M|=z0, L and M are scalar multiples of the subfield GF(z0), so t divides h. If |M|=2z0, the actual types form an affine hyperplane of U*, M is a scalar multiple of GF(2z0), and L is a hyperplane of its inverse subfield. Thus t+1 divides h. In the latter case h+t is even, so t is even and h/(t+1) is even.
* All odd projected bundles in each row use distinct spatial directions. For a doubled row its parity is either all m isotropic directions or all m anisotropic directions. At most floor((z0-1)/3) doubled rows are isotropic; in fact their number must be even. In particular for z0<=4 every doubled row is anisotropic.

These are necessary conditions for unrestricted half-size spatial liftability. The known GF8 witness with z0=1 is consistent. GF16 half-size reduces to the prior single exact-cover instance; the theorem explains its z0=2 and equal-type translation structure. No claim is made that the necessary data lift in general.

## 1. Sparse anisotropic row lemma (all h)

Let G:F²->F2 have reduced polynomial of total degree <=q-1. If G is zero on anisotropic points T(ac)=1 except in a set D of at most q/4 nonzero rows a, then G is constant on the anisotropic half of every row. Equivalently, G is a sum of binary row indicators for rows in D and a cut on the isotropic pencil.

The unique reduced polynomial G=sum g_(i,j) a^i c^j has only exponent pairs with disjoint binary supports: squaring a binary function fixes it and cyclically rotates the h bits of each positive exponent (zero fixed). If any pair shared a bit, rotation to the top bit m would violate total degree <=q-1. For a!=0 put v=ac and reduce G(a,v/a) in v modulo the trace-one polynomial

    P(v)=1+v+v²+v⁴+...+v^m.

Write its remainder sum_{0<=k<m} R_k(a) v^k. For a outside D, every coefficient R_k(a) is zero, since the remainder of degree <m vanishes at all m roots of P.

The following coefficient gap is the key. Fix 1<=k<m and write k=b+s with b a power of two and 0<=s<b. For any pair i,j of disjoint h-bit supports, the coefficient of v^k in v^j mod P is zero if

    i-j modulo (q-1) lies in the cyclic interval [-2s, b-s-1].       (1)

The interval contains k consecutive exponents. We prove (1) directly.

If j<m, only j=k can contribute. In that case the interval condition forces i-j itself into the displayed interval: the possible shifts by q-1 are excluded by -k<=i-j<=q-1-2k. Thus b-s<=i<=2b-1. If i>=b it shares the b bit with j; if i<b then disjointness of i and s gives i+s<=b-1, impossible. This proves the low-j case.

If j=m+r, 0<=r<m, disjointness implies i<m and i&r=0. Its residue is m-1+i-r. There are two possibilities.

* In the wrapped negative interval, i-m-r>=-2s. Since i<=m-1-r, we get r<s. Reduction replaces v^(m+r) by v^r and terms v^(r+2^ell) for powers 2^ell<=m/2. All these exponents are below m since r<s<b<=m/2. To hit k would require k-r strictly between b and 2b, impossible for a power of two.
* In the nonnegative interval put w=m-1-r. Then w+i<b-s, hence w<b-s. We have r>=k, with equality only if b=m/2 and w=b-s-1. First-stage reduction gives v^r and v^(r+p), p a power of two <=m/2; if r+p>=m (equivalently p>w), replace the latter by v^(p-1-w) and v^(p-1-w+l), l a power of two <=m/2. At most two stages are needed since each replacement decreases exponent by at least m/2. Let N=k+1+w, so b<N<=2b. A second-stage single-power term hits k only if p=N=2b; a two-power term hits k iff p+l=N and p>w. If N<2b, its two-power representation, when present, is b plus N-b; both powers exceed w, so both ordered terms occur and cancel. If N=2b, the sole two-power term has p=l=b, and cancels either the single-power p=2b term (when b<=m/4) or the first-stage v^r term (when b=m/2). No first-stage r+p term below m can hit k because r>=k. Thus the coefficient is again zero.

This proves (1) for all h. In particular the multiplicative Fourier expansion of R_k(a) on F* (the powers a^e, e modulo q-1) has k consecutive missing exponents. A nonzero function supported on d distinct elements of F* cannot have d consecutive missing coefficients: if a_1,...,a_d are its support, the coefficient at e equals sum_l R_k(a_l) a_l^{-e} (the factor 1/(q-1) is one in F), and d consecutive zeros give a nonsingular Vandermonde system on the a_l^{-1}. Therefore if k>=|D|, R_k is identically zero. If D is empty the result is immediate. Otherwise on every row the remainder has degree <=|D|-1<m/2. It takes only binary values on the m roots of P, so its square minus itself has degree <m and vanishes on all those roots. The polynomial is identically zero, hence the remainder is constant. Subtract the corresponding row indicators; the remaining isotropic-supported binary degree code is exactly the cut code by the real-pair proof of [Section 1 of the one-row theorem](modelii-two-zero-agent30.md).

The bound is at least locally sharp as a sufficient condition: the earlier small-field diagnostics show non-row-constant examples with five exceptional rows at q=16. No general optimality assertion is made.

## 2. Apply the lemma to half-size spatial partitions

We use the proved [graph-projection](modelii-graph-projection-agent30.md) and [weighted projection/moment theorem](modelii-partial-parabola-agent30.md). In particular rho_infinity=1, rho_0>0, the sum of all rho's is k+m=q, and k=m. For p in B on a finite nonzero slope a the line has rho_a+T(u(p)/a) B-points. A B-meeting line has no lift; a B-free P-secant has rho_a parallel lifts, a nonsecant rho_a+1. A tangent B-line has rho_a B-points. The number of zero slopes z0>=1, and the total excess sum_{rho>0}(rho-1)=z0-1. Constant type half-size B is already excluded, as is exactly two types. Because every zero reciprocal r forces T(u r)=1 for all occurring types, the binary span of the type set has dimension at least three, and the number of such common trace-one r is at most q/8. Hence z0<=q/8.

For finite a let f(a,c) be the parity of the number of blocks of direction (1,a,c). By homogeneous moments, f+T(ac) has reduced polynomial total degree <=q-1. Put G=f+1+T(ac). A bundle is parallel within its vertical inverse-image plane. For positive odd rho, the only odd bundles are secants and necessarily have isotropic directions. Thus G may be nonzero on anisotropic points only in positive even-rho finite nonzero rows. There are at most z0-1 such rows by excess, certainly <=q/4. The sparse-row lemma therefore applies: on isotropic points f is the same-color indicator of a binary coloring lambda of F union {infinity}, toggled in a subset of positive even-rho rows; on anisotropic points f is the row indicator of those toggled rows. Zero rows force lambda(A+r)=1+lambda(A) for every finite A, for each reciprocal r of a zero slope. Thus the finite color classes each have m elements. Let S be the one having the same color as infinity.

Because every horizontal B-line has exactly rho_0 B-points, rho_0 divides m. If rho_0 is even then f(0,c)=0 (all horizontal bundle weights even), making every finite vertex opposite to infinity, contrary to balance. Hence rho_0=1. In particular there are exactly m horizontal blocks with all m indicated directions occurring globally once. The total excess of the positive finite nonzero rows is z0-1.

Write C(r)=|S intersect (S+r)|, and A(r)=sum_{p in B} T(u(p)r) as an integer. For r!=0, C(r) counts same-color unordered finite pencil edges of difference r, since both color classes have equal size. C(0)=m,A(0)=0; sum C=sum A=m². At each zero reciprocal r, C(r)=0,A(r)=m.

For a positive finite nonzero row of rho with reciprocal r, we show

    C(r)-A(r) <= m(rho-1),                                      (2)

with equality possible only as follows: rho=1 and C=A, or rho=2 and C=m,A=0.

For odd rho there is no toggle and the number of odd secant bundles is m-(m-A)/rho (the B-meeting secants have rho B-points). Therefore C-A<=(rho-1)(m-A)/rho, strictly less than m(rho-1) if rho>1. For even rho without a toggle the number of odd nonsecant bundles is m-A/(rho+1); hence C-A<=m-A(1+1/(rho+1))<=m, strict against (2) if rho>=4; equality at rho=2 requires A=0,C=m. For a toggled row its m anisotropic parity-one entries exhaust the possible m-A/(rho+1) odd bundles, forcing A=0 and zero isotropic parity, hence C=m. The bound and equality statement follow there too.

Summing (2) over positive finite rows, its left side is m(z0-1) by the special contributions r=0 and the z0 zeros and equality of total masses. Its right side is exactly m(z0-1) by excess. Every inequality is therefore equality. This proves all rho are 0,1,2, all doubled rows have A=0,C=m, all ordinary rows C=A, and all odd bundles exhaust their parity row (no two odd bundles in a row share a spatial direction). In particular each B-line has at most two points: at doubled slopes every B-point lies on a secant with exactly two B-points, and all nonsecants are B-free. Both x,y are injective. B is an arc.

## 3. Exact reciprocal subspace and Fourier identity

Let Z be the zero reciprocals and D the doubled reciprocals. |D|=z0-1. The equality just proved is

    C(r)=A(r)+m[ r=0 ]-m[ r in Z ]+m[ r in D ].                  (3)

Define signed function nu=delta_0+1_D-1_Z. For chi_u(r)=(-1)^T(ur), write s_u=sum_{x in S}chi_u(x) and n_u for type multiplicity. For u!=0 the Fourier transform of (3) gives

    s_u²=m(hat(nu)(u)-n_u),    hat(nu)(u)=1+sum_D chi_u-sum_Z chi_u.

Both s_u (by the color periods/anti-periods) and n_u (by incidence) are zero unless chi_u(r)=-1 for every r in Z and +1 for every r in D. Thus hat(nu) vanishes outside that eligible character set; at u=0 it also vanishes since |D|+1=|Z|. Fourier inversion shows nu is periodic under every element of D and anti-periodic under every element of Z. Its positive support L={0} union D is stable under addition by every one of its elements, hence a binary subspace. Its negative support Z=L+r0 for any r0 in Z, disjoint from L. This proves z0=|L|=2^t and r0 not in L. The eligible characters are exactly U* as stated, of cardinality q/(2z0)=m/z0. For every eligible u we have the exact square

    s_u²=m(2z0-n_u).                                             (4)

In particular n_u<=2z0.

## 4. Tangent-product identity forces equal-type double edges

Fix p=(x_p,y_p) of type u. Every B-point q!=p defines a distinct finite nonzero reciprocal slope r_pq=(x_p+x_q)/(y_p+y_q). The m-1 secant directions through p are precisely

    {r:T(ur)=1} minus Z, union (L minus {0}).

This follows directly from the line counts (rho=1 gives a partner exactly on trace-one nonsecants, rho=2 gives a partner on every occupied secant). Let P_L(X)=prod_{l in L}(X+l) be the monic subspace polynomial, which is additive/linearized and has constant nonzero derivative ell. Put kappa=P_L(r0)!=0; P_Z=P_L+kappa. The polynomial of the finite tangent roots through p, with leading coefficient u^m, is

    F_p(X)=T(u X) X (P_L(X)+kappa)/P_L(X).                        (5)

It is indeed a polynomial because L lies in the trace-zero kernel of every type; its roots are all trace-zero r except L minus {0}, together with Z, with no repeats. The derivative of T(u X) is u. For a secant reciprocal r, (5) gives

    F_p(r)=r(P_L(r)+kappa)/P_L(r)           if r not in L;
    F_p(r)=(u/ell) r kappa                if r in L minus {0}.    (6)

The second equality evaluates the quotient of two polynomials at a common simple root by their derivative ratio. The first is independent of p's type.

For completeness the needed Segre tangent-product identity follows without invoking any arc classification theorem. Let R_p(X)=prod_{q!=p}(X+r_pq); then R_p(X) F_p(X)/u^m=X^q+X, so F_p(r_pq)=u^m/R_p'(r_pq). The difference

    r_pq+r_ps = Delta(p,q,s)/[(y_p+y_q)(y_p+y_s)]

has determinant numerator Delta symmetric under all permutations in characteristic two, nonzero because B is an arc. Taking the products over s other than p,q yields

    F_p(r_pq)/F_q(r_pq)
      = (u(p)^m P_Y'(y_p))/(u(q)^m P_Y'(y_q)),                   (7)

where P_Y is the monic polynomial of the injective y-projection. On any non-doubled edge, (6) makes the ratio one. The graph of non-doubled edges is connected: each vertex excludes exactly z0-1 partners, and m>2(z0-1)+2 since z0<=m/4. Any excluded pair has a common permitted neighbor. Thus the expression u^m P_Y'(y) is constant across all B. Applying (7) to a doubled edge and using (6) forces u(p)=u(q).

For equal-type points on y=x²+u², the slope is their x-difference. Hence for every d with reciprocal in L minus {0}, the unique double-row partner of p is (x_p+d,y_p+d²) of the same type. Each x-type fiber is invariant under the span M of those d. In particular |M|>=z0 and each n_u is a multiple of |M|. By (4), |M|<=2z0, so |M| is z0 or 2z0. Every eligible n_u belongs to {0,z0,2z0}.

Write z0=2^t. If h+t is odd, n_u=0 would make (4) the nonsquare 2^(h+t), so every eligible multiplicity is at least z0 and their average is z0, forcing n_u=z0 everywhere. If h+t is even, n_u=z0 would make (4) the nonsquare 2^(h+t-1), so multiplicities are zero or 2z0, exactly half each. Each nonempty type fiber is one coset of M or (if |M|=z0 and n_u=2z0) two cosets, which form one affine binary subspace. The finite color set S is L-periodic and anti-periodic under r0. Choose a binary complement to L+span{r0}; each coset of that larger space contains exactly one L-coset of S. With one fixed eligible character absorbed in the sign choice, s_u/z0 is the Walsh transform on the complement, of dimension h-t-1. From (4) the first case is bent (constant magnitude sqrt(m/z0)); the second semibent (zero or sqrt(2*m/z0), exactly half nonzero).

## 5. Inverse subspace classification

We use a short elementary fact. If an additive subspace V in a field of characteristic two has additive inverse set V^{-1} union {0}, and V is nontrivial, scale V to contain 1 (and the inverse set reciprocally). For x in V minus {0,1}, x^{-1}+1 belongs to the inverse set and its inverse x/(1+x) belongs to V; adding 1 yields 1/(1+x) in V. Thus V is inverse-closed. For a,b nonzero in V with ab!=1, the Hua identity

    a + [ a^{-1} + (b^{-1}+a)^{-1} ]^{-1}=a² b

puts a²b in V; when ab=1 or one is zero this is immediate. Setting b=1 gives closure under squaring, which is bijective on the finite set V; hence all products lie in V. Therefore V is a subfield after normalization.

If z0>1 and |M|=z0, by definition M={0} union L^{-1}, and the fact applies to L. Consequently t|h. If |M|=2z0, every nonempty fiber has size 2z0 and h+t is even. For any d in M minus {0} whose reciprocal is not in L, translation by d gives a same-type pair of slope d for every actual type. The slope cannot be zero-rho, and is not doubled, so T(u/d)=1 for every occurring u. Thus its reciprocal lies in the common trace-one set V1 of the actual types, outside Z. There are exactly z0 such reciprocals. On the other hand there are m/(2z0) occurring types, all in the affine hyperplane T(u r0)=1; their binary span has dimension at least 1+log2(m/(2z0))=h-t-1. Hence |V1|<=2z0. We already have Z subset V1 (z0 points) and the extra reciprocals (z0 points), so equality holds. The actual types are an affine hyperplane of U* by the equality of span/cardinality. V1 is an affine coset of a binary space of order 2z0, containing the coset Z of L; its difference V1 minus Z is another L-coset. Therefore {0} union M^{-1}=L union (V1 minus Z) is additive. Applying the fact shows M is a scalar GF(2z0), and L a hyperplane of the reciprocal subfield. Now t+1 divides h; since h+t is even, t cannot be odd (then t+1 even would divide odd h), so t even and h/(t+1) even.

## 6. Spatial capacity excludes odd numbers of isotropic doubled rows

Each positive row's odd bundles have distinct directions by Section 2. An isotropic doubled row has all m isotropic parity-one directions, each of weight three; an anisotropic doubled row has all m anisotropic directions, weight three. Let U count isotropic doubled rows and J=z0-1-U count the others. For A in S, the unique horizontal direction (1,0,A) forces full-split parallel mass t_A=m by the [plane count](modelii-two-zero-agent30.md), since its plane has trace-one offset. The baseline odd mass parallel to this full-split normal is m-J+2U: start with m same-color edges including the horizontal one; remove the J anisotropic doubled edges; add two to each of the U isotropic doubled edges. Thus 2U<=J, i.e. 3U<=z0-1. Put w=J-2U=z0-1-3U>=0. Baseline finite odd mass is m-w on S, m-1-w on its complement. Full-split mass is congruent to m modulo q; all extra finite bundles have even mass. There are exactly m x-constant lines (rho_infinity=1), and an x-constant direction (0,1,c) is parallel to exactly one full-split normal A with c=A². Therefore they occur once in each class requiring an odd residual, and none elsewhere: on S if w odd, its complement if w even.

If U is odd then z0>=2 and w is even (z0 is a power of two). In that case every full-split class has a unique tangent direction, horizontal on S and x-constant on its complement, hence t_A=m for every A. The finite even bundles must supply total mass q*w summed over all full-split normals. But for each doubled slope, A(r)=0 implies m/2 free secants of weight two; every such line has isotropic direction, parallel to precisely two full-split normals. They alone contribute total q*(z0-1), strictly exceeding q*w if U>0. Contradiction. Thus U is even. For z0=1,2,4, the capacity bound and parity force U=0. This does not exclude positive even U for larger z0.

## 7. Verification and implications

[ModelIIHalfGeneral30.lean](../sims/ModelIIHalfGeneral30.lean) checks nine supporting declarations with Lean 4.36.0-rc2 (standard axioms only): gap arithmetic, power-gap exclusion, determinant symmetry, same-type slope, mass equality, Hua scalar identity and average multiplicity. The finite field coefficient gap was additionally checked over every disjoint h-bit exponent pair for h=3,...,9. The uniform polynomial proof above is independent of that diagnostic; field interpolation/Fourier, geometry and subfield classification are analytic and not claimed fully formalized.

For GF16, h=4, z0<=2. The nonconstant residual z0=2 has h+t odd, hence four types each twice, invariant under slope-d translation; this explains the exact profile stabilizer. For GF32, h=5, z0<=4; z0=4 would force |M|=4 and 2|5, impossible (the earlier exhaustive census already excluded all nonconstant profiles). For odd prime h only z0=1 or 2 can occur. The unrestricted half-size spatial question is now reduced to arc/type fibers, a reciprocal subspace, a bent/semibent coloring and spatial offset constraints; no finite search or symmetry assumption is used in the theorem.
