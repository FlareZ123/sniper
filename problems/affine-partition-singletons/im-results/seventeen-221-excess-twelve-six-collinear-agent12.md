# E12 octic: six-collinear low classification, seven exceptions

Agent 12, 2026-12-11. Author-level exact restricted theorem. Under the [E12 reduction](seventeen-221-excess-twelve-agent12.md), a low set with maximum line intersection six must be affine equivalent to one of seven explicit centrally symmetric sets below. The other 6,601 of 6,608 affine types are excluded. This builds on the [first-jet and tangent propagation framework](seventeen-221-excess-twelve-five-collinear-agent12.md). The seven exceptions are not asserted to be feasible.

## A mask-independent pole obstruction

Use the rich-line normalization x=0, six rich points (0,y_i), i=0,...,5, and two off-line points p_6,p_7 with nonzero x-coordinates. At the normalized finite directions ell=(a,1), their base roots are u_i=y_i for i<6 and u=a*x_6+y_6, v=a*x_7+y_7. The two affine functions u,v are distinct. At most one finite direction has u=v. Every collision group at a finite direction contains at least one off-line point, so all groups have size <=2 except possibly a single triple in that one direction.

Let W_C be a nonzero first-jet complement representative. Suppose polynomial division verifies that the slope deviations

    r_i(a) = -W_C(a,1,u_i(a))/prod_{j!=i}(u_i(a)-u_j(a))

are polynomials of degree <=2 for the rich sites, <=1 for the off-line sites. Write c_i for the leading quadratic coefficient at a rich site, and s_i(a)=r_i(a)+ell(v_i) for any actual tangent correction. The polynomial derivative identity W=-sum_i s_i prod_{j!=i}(z-u_j) follows from the evaluations at generic simple roots and degree<=7 in z. It holds at collisions too, so the actual affine slope sum in each collision group equals the predicted sum. At simple sites the actual slope is exactly s_i.

There are at least eleven selected finite directions a, because the whole mask has twelve projective forms. For h=2, let F_e(a) be the actual t^2 coefficient of the degree-e Newton power sum divided by binom(e,2). It is a polynomial of degree<=e. Put G_e=sum_i u_i^(e-2)s_i^2 and D_e=F_e-G_e. Then deg G_e<=max(e,4). At any selected finite direction, D_e is the sum of residual squared slopes in collision groups weighted by u_group^(e-2). All collision group roots are u or v, giving

    D_(e+2) - (u+v) D_(e+1) + u*v*D_e = 0

there, for e=2,3. Each left side has degree at most six, so both identities hold as polynomials. Since x_6*x_7 is nonzero, the degree-six coefficient for e=2 forces the degree-four coefficient of D_2 to vanish, i.e. sum c_i^2=0. The e=3 identity likewise forces sum y_i c_i^2=0. Now deg D_3<=3 and deg D_2<=3. The degree-five term of the e=2 identity forces deg D_2<=2.

The polynomial D_3-vD_2 has degree<=3 and vanishes at each selected finite direction where off-line point p_6 has a simple root. There are at least 11-7=4 such directions. Hence D_3=vD_2 identically, and similarly D_3=uD_2. Since u!=v, D_2=D_3=0. At each selected finite direction where u!=v, the two residual square sums are individually zero; when u=v the one group's residual is zero. Thus every collision group's actual slope sum and squared slope sum equal prediction. In size two, these determine the unordered pair in characteristic 17.

Disregard the at most one triple direction. On at least ten selected finite directions all actual slope multisets agree with prediction. For h=3,4 and k=0,...,h-1, the coefficient of t^h in the (h+k)-th moment, divided by binom(h+k,h), is predicted by sum_i u_i^k s_i^h. This polynomial has degree<=2h<=8, whereas the actual coefficient has degree<=h+k<2h. Agreement on ten directions forces equality, and its coefficient of a^(2h) must vanish. Only rich points contribute this leading term. In particular every feasible complement of this polynomial-deviation type satisfies

    sum_{i=0}^5 y_i^k c_i^h = 0,  h=2,3,4 and 0<=k<h.

Violation of any one of these nine scalar conditions excludes every twelve-form mask, independently of tangent velocities, without enumerating thousands of masks.

## Complete census of ordinary six-collinear types

OcticSixCollinear12.cpp uses the orbit generator from the exactly-five case with L=6. It covers 6,608 affine types, with orbit mass 306*C(17,6)*C(272,2)=139,575,735,936. The complement dimension distribution is k=3:6427, k=4:167, k=5:7, k=9:7. For every type with k<=5, enumerate all projective complement vectors and retain those with >=12 allowable directions. For vectors allowing all 17 finite directions in normalization (a,1), try the exact polynomial divisions above and the nine pole conditions. The divisions use actual polynomial coefficients and verify zero remainder; no inference from a few field evaluations. For the other vectors (or if no pole obstruction is found), test all twelve-subsets with the relaxed quadratic compatibility matrix.

Exact local output: 9,391 allowable nonzero projective vectors over the 6,601 ordinary types; 6,601 rejected by the pole condition, 2,790 remaining vectors give 6,066 mask systems, all inconsistent. Hence every first jet on an ordinary six-collinear low must be tangent. The rich-low propagation lemma proves alignment and the signed-eight theorem excludes a light.

The seven remaining types, in encoding 17x+y, are:

| Orbit index | Sites |
|---:|---|
|76|0 1 2 3 4 5 17 277|
|445|0 1 2 4 5 6 17 278|
|1102|0 2 3 4 5 7 17 279|
|1470|0 1 3 4 6 7 17 279|
|1550|0 1 2 5 6 7 17 279|
|3791|0 1 3 5 7 8 17 280|
|5023|0 3 4 5 6 9 17 281|

These all have central symmetry about (0,y_7/2), with offpoints (1,0),(16,y_7). They have nine-dimensional complement spaces and are deliberately NOT included in the projective enumeration above. The proof does not discard them on the basis of runtime. Seven-collinear lows and low sets of maximum line intersection <=4 are also still open. No unrestricted mass-221 exclusion or original count change.

Reproduction: in sims, compile g++ -O3 -march=native -fopenmp -std=c++17 OcticSixCollinear12.cpp -o check and run OMP_NUM_THREADS=4 ./check. Optional half-open index range arguments. [Recorded exact output](OcticSixCollinear12-output.txt). This proof and its preceding dependencies await independent review.
