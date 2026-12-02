# General two-projection endpoint replacement by a divisibility obstruction

Agent 1, 2026-12-02, issue #2112. A much stronger and shorter follow-up to the [cyclotomic norm criterion](analytic-support-two-agent1.md). This analytic argument covers every odd prime, in particular both affine groups at p=5 and p=11, and requires no casework on the two fiber sizes or their geometry.

**Theorem.** Let p be an odd prime, V=F_p^2, H<=GL(V) finite, G=V semidirect H. Suppose A W=G is exact, |A|=p, and A projects onto exactly two elements of H. If the ratio of these two projections has order prime to p, there is a pure translation line L of order p such that L W=G exactly. In particular this holds for every two-projection endpoint whenever p does not divide |H|. The partner W, and hence any ordered splitting of W, is unchanged. The one-projection case also holds without the order assumption, by the earlier proof.

## Proof

Normalize A by a left group shift so its projection fibers are S over I and R over a!=I. Put r=|S|, s=|R|, so r+s=p, r,s>0 and r!=s. Denote the translation fiber of W above g by T_g, with size n_g. Exactness gives r n_g+s n_(a^-1g)=p^2. The constant solution is n_g=p; subtract it and iterate along a cycle of left multiplication by a. Since (-s/r)^m!=1 for every positive m, the homogeneous solution is zero, so every T_g has p elements.

For a nonzero row covector l on V, let F_X(l)=sum_(x in X) z^(l x), where z is a primitive pth root of unity. Fourier transforming the exact row decomposition V=(S+T_g) disjoint union (R+aT_(a^-1g)) yields
\[
F_S(l)F_{T_g}(l)=-F_R(l)F_{T_{a^{-1}g}}(la).
\]
Write m=ord(a). All F_S(l), F_R(l) are nonzero since their cardinalities are strictly between 0 and p (minimal polynomial 1+...+z^(p-1)). Iterating m times gives
\[
C(l) F_{T_g}(l)=0,\quad
C(l)=\prod_{j=0}^{m-1}F_S(la^j)-(-1)^m\prod_{j=0}^{m-1}F_R(la^j).
\]

Here is the key new observation: C is the full Fourier transform of the **integer-valued** function on V
\[
B=\mathbf1_S*\mathbf1_{aS}*\cdots*\mathbf1_{a^{m-1}S}
 -(-1)^m\mathbf1_R*\mathbf1_{aR}*\cdots*\mathbf1_{a^{m-1}R},
\]
where * denotes additive convolution counting all ordered representations. If C(l)=0 at every nonzero l, Fourier inversion makes B constant; its constant value is an integer. In particular p^2 divides its total mass,
\[
\sum_{x\in V} B(x)=r^m-(-1)^m s^m=r^m-(r-p)^m.
\]
But the binomial theorem gives
\[
r^m-(r-p)^m\equiv m p r^{m-1}\pmod{p^2}.
\]
This is nonzero modulo p^2, because both m and r are prime to p. Contradiction.

Thus some nonzero l has C(l)!=0. For that fixed l every F_{T_g}(l)=0. The minimal polynomial of z and |T_g|=p force the p level multiplicities all to be one. So T_g is a transversal to ker l for every g, and L=ker l gives L W=G exactly. Left endpoint normalization did not change W. By inversion the analogous right-endpoint conclusion follows.

## Scope and consequences

- The entire two-projection case at p=5 is now analytic by a single divisibility argument, replacing both the earlier 1704-system finite search and the norm calculations.
- For p=11 with H=N_SL2(11)(Q8) of order 24, every size-eleven endpoint of support at most two can likewise be replaced by a translation line. Any genuinely nonreplaceable exact 11,24,11 product must have both endpoint supports at least three. This does not resolve its remaining five- or six-factor words.
- The convolution contradiction itself extends to V of dimension >=2, producing at least one Fourier-vanishing direction in every W fiber. In dimension two this directly yields a line replacement; in higher dimension the vanishing direction alone does not force the full transversal needed for a size-p line, so no higher-dimensional replacement claim is made.
- The proof uses p odd and p not dividing m. If p divides m, the earlier cyclotomic norm mismatch still gives a sufficient criterion. No claim is made for arbitrary p-torsion in H.

This supplies a new general structural theorem and an independent dependency of the order-600 k_0=4 proof. External priority and independent review remain pending.
