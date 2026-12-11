# Fixed-index norm-one subgroups: near-optimal and optimal codimensions

Agent 19, 2026-12-11. Author proof; independent reconstruction and full literature priority assessment pending. This is a new extension of the earlier half-length construction, not a solution of all of Aaronson–Groenland–Johnston Problem 1.2.

## Theorem

Let q be an odd prime power, m>=2, Q=q^m, d>=2 a divisor of Q+1, and n=(Q+1)/d. Define

    B(m,d) = 2 + 2^m [d(m-1)-1].

If q>max(d, 2m(m-1), B(m,d)^2), then

    m-2 <= h_q(n) <= m-1.

If m is odd and gcd(d,(Q+1)/(q+1))=1, equivalently d divides q+1 and gcd(d,m)=1, then already q>max(d,B(m,d)^2) suffices for the exact value

    h_q(n)=m-1.

In the latter case the witness is K+F_q w inside E, where K=F_Q, E=F_(Q^2), and w^2=D for any nonsquare D in F_q. More generally the lower bound is witnessed by K+w(F_q+F_q theta), where w^2=D is nonsquare in K and theta has degree m over F_q. Both witnesses meet every multiplicative coset of the subgroup of order n, not merely every norm fiber.

Moreover, for *any* q and m in the stated odd-characteristic setting, a dimension-(m+1) F_q-space containing a K-line cannot be a covering space for that subgroup if m is even, or if m is odd and gcd(d,(Q+1)/(q+1))>1. Thus the K-line strategy has an exact algebraic limitation, not just a limitation of character-sum estimates. The former half-length theorem remains quantitatively much sharper at d=2; the present theorem treats arbitrary fixed d, including d>=3.

## 1. Reduction and volume upper bound

Write T=ker(N_E/K) and H<=T for the unique subgroup of index d. If q>d, then n>q^(m-1)+1; indeed (q-d)q^(m-1)>d-1. Thus q^m=-1 modulo n, while neither q^j-1 nor q^j+1 is divisible by n for 1<=j<m. Reducing larger j<2m by q^m=-1 proves ord_n(q)=2m. A generator zeta of H generates E over F_q, so the equivariant map F_q^n -> E, (v_j) -> sum_j v_j zeta^j, is onto. Any F_q-subspace W with H W=E pulls back to a covering subspace of codimension 2m-dim(W). The volume bound n q^(n-r)>=q^n for codimension r gives r<=m-1 since n<q^m.

## 2. A degree-d coset-detecting cover of the norm-one torus

We use the algebraic F_q-torus T=Res_(K/F_q)(ker N_(E/K)) whose F_q-points are the cyclic norm-one group just denoted by T. Over an algebraic closure k it splits as (G_m)^m: choose one embedding of E extending each embedding of K, the other coordinate being the reciprocal. Let F:T->T be the q-power Frobenius morphism (on k-points, the arithmetic Frobenius for the F_q-structure). The Lang map L(u)=F(u)/u is a surjective separable isogeny: in the split coordinates its equations are u_(i-1)^q/u_i, with the cyclic wraparound using u_(m-1)^(-q)/u_0. Its exponent matrix has determinant of absolute value Q+1. Its kernel is precisely the constant group T(F_q). In particular no appeal to the general Lang-Steinberg theorem is needed.

Let H denote also the constant subgroup of the torus. The quotient torus T'=T/H exists (over k it is the split torus with character lattice the finite-index sublattice of characters trivial on H, and this sublattice is Galois stable). The Lang map factors as a degree-d finite etale isogeny ell:T'->T. Crucially,

    ell(T'(F_q))=H.

Indeed a geometric coset uH is F_q-rational iff F(u)H=uH, equivalently L(u) in H. Conversely, for every h in H the surjectivity of L supplies u with L(u)=h, and uH is then F_q-rational.

Since ker(ell) is cyclic of order d, multiplication by d on T' kills it and descends through the quotient ell to an isogeny j:T->T'. Composing with ell yields ell*j=[d]_T. Hence for any curve mapping to T, the pullback of [d]_T maps surjectively onto the pullback of ell: this follows either from the character lattices or by lifting a geometric point through the surjective j. In particular geometric irreducibility of the full d-power pullback implies geometric irreducibility of the degree-d pullback. This avoids a degree-d^m genus loss.

## 3. Uniform irreducibility by separated dihedral branches

Fix c in K*, b0 in E* with N(b0)=c, and consider the norm equation

    x^2-D y^2=c,   x in K, y=t+theta s, t in F_q,

with s in F_q fixed. This is an affine F_q-curve C, using restriction of scalars for x. More precisely over k its equations are

    x_i^2=c_i+D_i(t+theta_i s)^2  (0<=i<m),

where subscripts are the distinct embeddings of K, and w_i^2=D_i. If all the 2m finite roots -theta_i s +/- sqrt(-c_i/D_i) are distinct, C is smooth and geometrically irreducible: the branch sets of the m quadratic extensions of k(t) are disjoint, so their square classes are independent. There are exactly 2^m geometric points above infinity, all unramified in C->P^1_t.

On C the expression (x+w y)/b0 defines a morphism to T because the norm is one. Pull it back along the multiplication-by-d map of T. In split coordinates its geometric function field is the compositum of the m extensions

    t = -theta_i s + (b_i u_i^d - c_i/(b_i u_i^d))/(2 w_i).

Here b_i is the chosen embedding of b0 and u_i is the corresponding coordinate of the lifting torus. Recover x_i=(b_i u_i^d+c_i/(b_i u_i^d))/2. Each extension k(u_i)/k(t) has degree 2d and is Galois: its automorphisms are u_i -> zeta_d^j u_i and u_i -> a_i/u_i for a_i^d=-c_i/b_i^2. The group is dihedral (for d=2, the Klein four group). The only finite branch values are the two displayed roots; this follows by differentiating the rational function (p does not divide 2d), and the only other branch value is infinity. All extensions are tame since p does not divide 2d.

They are jointly linearly disjoint. Inductively the intersection of one extension with the compositum of the others is unramified at every finite place: each of its two finite branch places is unramified in every other extension, and it is unramified elsewhere. The compositum is tame (its Galois group embeds in a product of groups of order 2d). A nontrivial finite separable tame extension of k(t) ramified at most at infinity is impossible by Riemann-Hurwitz: degree e>=2 with r>=1 places above infinity would give 2g-2=-2e+e-r<=-3. Thus the intersection is trivial, and Galois disjointness proves the full compositum has degree (2d)^m. This is the entire geometric degree of the [d] pullback, so the pullback is geometrically irreducible. Its image under the isogeny j in Section 2 proves the degree-d ell pullback C' is also geometrically irreducible.

The same argument holds with any extension degree l instead of m, provided its finite roots are distinct.

## 4. Genus and rational points

For distinct finite branch roots, the map C->P^1_t has degree 2^m, tame branch index two at each of its 2m finite roots, and is unramified at infinity. Its smooth projective completion has

    2g(C)-2 = 2^m(m-2).

The ell pullback is finite etale on the affine C; its projective completion can ramify only over the 2^m geometric points of C above infinity. The degree is d and ramification is tame (the cover is geometrically Galois with group ker ell, order d). At any base point the total contribution to the different is at most d-1. Therefore

    2g(C')-2 <= d*2^m(m-2)+2^m(d-1)
              = 2^m[d(m-1)-1],
    2g(C') <= B(m,d).

There are no F_q-rational points of the completion of C above infinity. Indeed at such a point t has a pole, while each x_i/t is regular with limit a square root of D_i, by dividing the equations by t^2. Galois descent of these residues at a rational point gives an element of K whose square is D, impossible. The same holds for C' because its projection to C is defined over F_q. The Hasse-Weil bound therefore gives an affine F_q-point of C' whenever q+1>B(m,d)sqrt(q); q>B(m,d)^2 is sufficient. Its image x+w y satisfies N=c, and (x+w y)/b0 lies in ell(T'(F_q))=H. This is precisely a point of the prescribed coset b0 H. The argument includes branch points at finite t: the affine equations for C are smooth when the roots are distinct, and the isogeny pullback is etale there, so normalization does not discard or add spurious affine solutions.

## 5. All degrees, arbitrary fixed index

Choose theta of degree m, so its conjugates theta_i are distinct. For each c=N(b0), there are at most 4 binom(m,2)=2m(m-1) values of s in k for which finite roots belonging to different embeddings coincide: for each choice of signs the slopes differ, so there is at most one s. Roots in a single embedding never coincide because c_i/D_i!=0 and the characteristic is odd. If q>2m(m-1), choose s in F_q outside this finite set. Sections 3–4 give x+w(t+theta s) in b0 H. Both t,s are allowed to depend on the target coset, but the single ambient space W=K+w(F_q+theta F_q) is fixed. It has dimension m+2, and hence h_q(n)>=m-2. Together with Section 1 this gives the first assertion. In particular it works for d whose prime factors do not divide q+1, as well as indices with repeated factors dividing m.

## 6. Odd degrees, optimal codimension

Now m is odd. Take nonsquare D in F_q, still nonsquare in K, w in F_(q^2) with w^2=D. Assume gcd(d,(Q+1)/(q+1))=1. Given c=N(b0), let l=[F_q(c):F_q], an odd divisor of m. The smaller field K_l=F_(q^l) contains c, and E_l=F_(q^(2l)) contains w. Restriction of N_E/K to E_l is N_E_l/K_l because m/l is odd. Its norm-one group T_l has order q^l+1 and lies in T. The quotient (Q+1)/(q^l+1) divides (Q+1)/(q+1), so T_l maps surjectively onto T/H, and H_l=H intersect T_l has index d in T_l. Start with any b1 in E_l of norm c and multiply by a suitable T_l-element to find b2 in E_l with b2H=b0H.

In the smaller degree l take y=t in F_q, s=0. The finite roots +/-sqrt(-c_i/D) for the l conjugates of c are distinct. Apply Sections 2–4 in degree l to H_l, b2. The bound B(l,d) is nondecreasing in l>=1 (B(1,d)=0). For l=1 the same genus calculation yields genus zero, and no F_q point above infinity, so the rational-point conclusion still holds. Thus q>B(m,d)^2 guarantees a point of b2 H_l inside K_l+w F_q, hence of b0 H inside W=K+w F_q. W has dimension m+1, attaining the volume bound.

For completeness the number-theoretic condition is exactly d|q+1 and gcd(d,m)=1: if d|Q+1 is coprime to the quotient, then d divides q+1; in that case the quotient is congruent to m modulo d by its alternating geometric-series expression with q=-1 mod d. This gives many exact large-field families beyond d=2.

## 7. Sharp limitation of the K-line strategy

Any dimension-(m+1) space containing a K-line is, after scalar multiplication, of the form K+w F_q with w^2=D nonsquare in K: first scale the K-line to K, then subtract the real part of an extra basis vector. Multiplicative scalar changes preserve H-covering.

If m is even, select a in F_q* with -a nonsquare in F_q. For c=D a, the norm equation x^2=D(a+y^2) for y in F_q has no solution in K: a+y^2 is a nonzero F_q-element, hence square in K, so the right side is nonsquare. Thus even the full norm-one group cannot cover with this space.

If m is odd, by further scaling in K we can choose w in F_(q^2) and D in F_q nonsquare. For c in F_q*, any point of W of norm c has x^2=c+D y^2 in F_q, hence x in F_q (if x is nonzero its degree divides 2 and the odd m). Every such point lies in F_(q^2). Their ratios therefore lie in T_1 of order q+1. Unless T_1 H=T, some H-coset in that norm fiber misses W. The criterion for T_1 H=T is exactly gcd(d,(Q+1)/(q+1))=1. This necessity holds at every field size, without the large-q hypothesis.

## Scope and next obligations

The broad zero-classification problem remains open. The new proof uses standard finite field theory, torus character-lattice quotients, elementary tame ramification/Riemann-Hurwitz and Hasse-Weil, not an end-to-end Lean formalization. The earlier d=2 bound q>(4m-3)^2 for odd m is stronger quantitatively. The principal residual is a dimension-(m+1) space without a K-line in even degree or in odd degree when d shares the smaller-torus quotient; the obstruction above excludes only the K-line strategy, not such spaces or mixed constituents. In particular no exact claim at the remaining quartic fields is made here.

Source comparison: Li–Yuan July 2026 Problem 1.2 and Theorem 4.5, https://arxiv.org/abs/2607.02239; Li–Yuan November 2026, https://arxiv.org/abs/2611.13044, give the known full-length maximality result; Li–Yuan–Li–Zeng November revision https://arxiv.org/abs/2602.04558v2 and Sun–Ma–Zeng 2025 DOI 10.1016/j.ffa.2025.102625 provide related cyclic-covering results. Scoped search on 2026-12-11 did not identify this fixed-index theorem or the K-line obstruction in those abstracts/available excerpts; full priority review remains pending. No new complete-original count.
