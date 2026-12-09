# Exact continuum lift at the clique-dominant endpoint (A44)

**Author-level rigorous companion theorem, 2026-12-07; independent review and external priority pending.** This closes the lower omitted interval of the earlier [weighted star/clique theorem](weighted-star-clique-agent44.md), historical proof blob 9e1f55044eb13bbd049fa132be0a56a521653183. It is not a new original-problem count or an improvement of the unrestricted sextic interval [6,8].

## Theorem

Let C be the 21 directions e_i+e_j, 1<=i<j<=7 in R^8, and S the seven directions e_0+e_i, 1<=i<=7. For D=C,S put q_D=sum_{v in D}(v.x)^4, A_D=sum_{v in D}(v.x)^2. Write C_6 for the cone of nonnegative finite sums of sixth powers of real linear forms. For every real u in [0,9/50],

    (q_C + u^4 q_S)(2 A_C + u^2 A_S) belongs to C_6.

For u>0 the multiplier is PD because C and S span R^8. For u=0 it is nonzero PSD. Thus q_C+u^4 q_S cannot be a negative-semidefinite quadratic separator q(D)P against any positive definite sextic P.

## Proof: desingularizing coordinates

For u>0 apply the invertible linear map T_u on direction vectors which divides their zeroth coordinate by u. Regard the factors u^4 and u^2 as fourth and second powers of a rescaled direction. Then C maps to c_ij=(0,e_i+e_j) and uS maps to s_i=(1,u e_i). The target in these coordinates is Q(u)K(u), where Q is the sum of all 28 fourth powers and K weights clique squares by 2 and star squares by 1. Membership in C_6 is invariant under invertible linear maps on directions.

Here and below identify the dual pairing of a sextic F and a polynomial in directional symbols H with H(D)F/6!. On F of degree six,

    <15 Q K,F> = sum_{v,w} k_w [r^2] F(v+r w),

where v,w range over the 28 directions and k_w is 2 on C, 1 on S. Indeed D_v^4 D_w^2 F = 24 D_w^2 F(v), so the constant is 15*24*2/720=1. Each direction is counted with its multiplicity.

S_7 permutes the last seven coordinates. Its invariant homogeneous sextic space is spanned by the 30 polynomials F=x_0^a prod_{j in lambda} p_j(y), with a+sum(lambda)=6, p_j=sum_i y_i^j and lambda an integer partition. This follows from the elementary symmetric polynomial theorem and Newton's identities over R. For each data term (p,k) with integer p=(p_0,b_1,...,b_7,d_1,...,d_7) and k=0 or 1, use the affine direction a_p(u)=(p_0,b+u d). Put t=50u/9 and B_0(t)=1-t, B_1(t)=t.

The supplied exact rational certificate establishes positive numbers c_{p,k} such that for every one of the 30 invariant F,

    sum_{p,k} c_{p,k} B_k(t) F(a_p(u)) = <15 Q(u)K(u),F>.

See [data](../sims/clique_endpoint44.b64) and [standalone checker](../sims/verify_star_clique_endpoint44.py). The checker reconstructs 107 strictly positive rational weights by fraction-free elimination and independently checks the exact residual in every row. At each integer t=0,...,7 it uses u=a/b in lowest terms, multiplying both sides by b^6 to obtain integer coefficients. Both sides are polynomials in t of degree at most seven. Eight distinct exact evaluations therefore prove the identities on the entire real line; positivity of the Bernstein factors is used only on [0,1]. There are 240 checked identities, all 30 invariant test polynomials, no floating-point assumptions. This is a polynomial-identity certificate rather than interval sampling.

Average each atom over S_7. The resulting invariant sum of powers has the displayed pairings with all invariant F. Pairing with any sextic equals pairing with its Reynolds average, since both target and atom sum are invariant. The apolar pairing is nondegenerate, so the two polynomials are identical. Consequently 15 QK is a nonnegative sum of sixth powers for 0<=u<=9/50. Pull back by T_u^{-1} for u>0. At u=0 the raw target is obtained as a limit; C_6 is closed, as can be seen by normalizing each direction to unit length and using the compact convex hull of sixth powers, in an affine hyperplane defined by pairing with (sum x_i^2)^3. This proves the claimed formula including u=0.

For positive definite P, a nonzero element of C_6 pairs strictly positively with P. On the other hand, if q(D)P is NSD, applying the nonzero PSD quadratic multiplier gives a nonpositive value. Contradiction.

## Coverage, scope and reproduction

u^4 at the upper endpoint is 6561/6250000 > 1/999. The earlier central certificate covers p/(1-p) from 1/999 to 999 for q=(1-p)q_C+p q_S. Combining the two now excludes every p in [0,999/1000]. The pure star p=1 is independently covered by the seven-atom sparse identity. The [star-dominant endpoint certificate](weighted-star-clique-full-agent44.md) now closes the remaining interval (999/1000,1), using 37 positive rational weights and 240 exact identities. All p in [0,1] are covered. Arbitrary non-orbit-constant weights remain unresolved. No unrestricted dimension reduction.

Run from repository root:

    python3 problems/psd-form-quadratic-derivative/sims/verify_star_clique_endpoint44.py

Expected PASS: 107 positive rational Bernstein weights, 240 exact identities, 0 <= u <= 9/50. The compact base64/zlib JSON contains only integer atom coordinates, Bernstein indices, and rational upper endpoint. Numerical LP discovery selected terms but is not part of the proof. The moving directions were found by preserving lines of the singular pair-direction cubic; no geometric assertion about those lines is needed for the exact replay. The continuum reduction above is an analytic proof, not an end-to-end Lean formalization.
