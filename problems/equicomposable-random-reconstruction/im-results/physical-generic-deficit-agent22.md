# Physical-disjoint generic rank: transition pivots, a sharp balanced dyadic constant, and fixed odd parts

Agent22, 2026-12-05, issue #3988, invocation agent22-d8-directed-20261205-lemma-1796477254062. Author-level auxiliary theorems; no additional original-problem count. Exact dependencies: [matching-order deficit](physical-rank-deficit-agent22.md) 385b9d5e7b63da26c7a0abf2aaa57db25c356d5e, [exact dilation](disjoint-kernel-dilation-agent22.md) 82c61fbac64f15a4cf829c894175d6715dc02e80, [A11 full-order bound](dyadic-exact-agent11.md) 736e62dea968ab082ec77b957c28c3bb12b34800. The new ingredients below are the physical transition pivots, sharp generic bounds, simultaneous two-projection centered divisibility, and optimization. The prior unrestricted dyadic minimum is a different result.

## 1. Statements

Put d=floor((n-1)/2). Let G be a nonzero rational symmetric length-n coefficient profile with G_0=G_(n-1)=0. Its physical kernel consists of symmetric endpoint-zero H satisfying

    S_n(G odot H)=GH, S_n=1+z+...+z^(n-1),
    H_i=H_(i-1) wherever G_i != G_(i-1).

Let K be its dimension, R=d-K the physical constraint rank, and e=d-2K. A binary profile has entries 0,1. A balanced profile has exactly n/2 nonzero entries. All rank statements here are over Q (equivalently R); the generic lemma in Section 2 works over any field.

**Theorem A.** For dyadic n tending to infinity, uniformly over nonzero binary G,

    liminf min_G e/n^(2/3) >= 3/2^(4/3).

If G is restricted to balanced binary profiles, then

    liminf min_G e/n^(2/3) = 3/4^(1/3).

The latter equality also holds when K denotes the real span dimension of actual ternary collision directions h=(1-z)H disjoint from g=(1-z)G, rather than the linear-kernel dimension. The liminf is sharp along n=16s^3, s a power of two tending to infinity. We do not assert that either constant is attained at every dyadic length, or that unbalanced profiles cannot improve the balanced constant. Constants refer to e, so the corresponding rank correction is e/2.

**Theorem B.** Fix an odd positive integer r. At n=2^h r, h>=2, for all nonzero binary G,

    e >= min(n/(24r^2), n/64, (n^2/(96r))^(1/3)).

Consequently the optimal binary physical deficit has order Theta_r(n^(2/3)) as h tends to infinity, including for the span of actual collisions. This extends the matching dyadic order to each fixed odd part, not to all arbitrary lengths or all rational profiles.

**Theorem C.** For binary profiles at n=4,8,16,32, the exact minimum physical rank is respectively 1,3,6,12. At n=16 and 32 precisely two profiles attain the minimum: repeated (0,1,1,0) and the central block of n/2 consecutive ones. This is a finite exhaustive certificate, not an unrestricted rational-profile theorem.

A separate corollary at odd prime powers n=p^a: the minimum physical rank (even for actual collision-span dimension) is phi(n)/2. This follows immediately from the existing Critic unrestricted sharp theorem and its central-block witness as explained in Section 7; it is not a new independent priority claim.

## 2. Generic physical-pencil lemma

Let F be a symmetric length-m nonzero vector with zero endpoints over a field k. Let a be its first nonzero index, s the number of nonzero entries, t the number of nonzero runs, u the number of internal zero runs of length one, and v=t-u. Put c=(1-z)F, so c_a=f_a !=0 and deg c<=m-a. For X in k(y)[z]/(z^m-y), consider

    N(y)X=(1-y)(F odot X)-cX=0,
    X_i=X_(i-1) whenever f_i != f_(i-1) (1<=i<m).

Write nu for generic nullity and g=m/2-nu (possibly a half integer). Then

    a=1: nu <= min(s,m-s-t,t);
    a>=2: nu <= min(s,m-s-(2t-u)-a+1,(a-1)v).        (1)

Proof. Since z^m-y is Eisenstein at y over k[y], the displayed algebra is a field. If F odot X=0 then cX=0, forcing X=0. Thus nu<=s.

At y=0 the equation rows are triangular, with nonzero rows f_i X_i-sum_{j>=a} c_j X_(i-j)=0 (negative indices omitted). The s rows at nonzero f_i have distinct largest pivot indices i. Add the transition rows at each exit from a nonzero run: their largest pivots are the first zero indices after those runs, all distinct from the original s. This proves rank at zero >=s+t, sufficient for the second bound when a=1.

When a>=2, also use each entry transition into a nonzero run at index i. Subtract the corresponding transition row X_i-X_(i-1) from the normalized equation row at i. The new row has largest pivot i-1 with coefficient 1, because all convolution terms have index <=i-2. The boundary-zero pivots consist of the first zeros after exits and last zeros before entries. An internal singleton zero is counted twice; no other duplicates occur. Keep one row for each of the 2t-u distinct zero pivots. These rows, together with the s nonzero pivots, are independent.

There is a further a-1 generic pivot gain, not just a specialization bound. Take any full-rank minor of the combined matrix at y=0. Its columns avoid the last a-1 indices m-a+1,...,m-1, which are identically zero columns at y=0: c has leading degree a, and the final zero run has no transition after m-a. Its rows avoid equation rows 1,...,a-1, identically zero at y=0. Augment by these rows and the last a-1 columns. Divide each new equation row by y before specializing at zero. In row r and column m-a+l (1<=r,l<=a-1) the new square block has entry -c_(a+r-l). This is lower triangular with diagonal -c_a, so its determinant is nonzero. The upper right block of the augmented minor is zero at specialization. Thus the generic rank is at least rank at zero plus a-1. This gives nu<=m-s-(2t-u)-a+1.

For the other bound, consider possible leading indices beta of a nonzero vector in the kernel at y=0. Necessarily f_beta=0, by the row at beta. If beta+a<m, its equation row at beta+a forces f_(beta+a) !=0, since c_a X_beta is the only contributing nonzero convolution term. No leading index can be an exit zero by its transition row. For a>=2, no leading index can be the last zero immediately before an entry: the entry transition gives X_(beta+1)=X_beta, and the equation at beta+1 forces X_(beta+1)=0. Thus a leading index before the trailing zero run lies among at most a-1 allowed positions per first or nonsingleton internal zero run (at most v such runs), and at most a-1 positions in the trailing zero run, which has length a and starts with an exit. Distinct basis leading indices give dimension at specialization <=(a-1)(v+1). The augmentation just proved decreases this upper bound by a-1 generically. If a=1 the trailing run has no allowed leading position; each other run contributes at most one, giving dimension <=t. This proves (1).

Consequences. For a>=2, averaging the bounds nu<=s and nu<=m-s-(2t-u)-a+1, and using 2t-u>=2v, yields

    g >= (a-1)/2 + v,  nu <= (a-1)v.
    g^2 >= 2nu = m-2g, so g >= sqrt(m+1)-1.          (2)

For balanced F, the second bound directly gives g>=a-1+2v, hence g^2>=8nu=4m-8g and

    g >= 2sqrt(m+4)-4.                              (3)

For a=1, (1) gives nu<=m/3 (and <=m/4 if balanced) by averaging the constraints, so g>=m/6 (resp. m/4). These imply (2) when m>=24 and (3) when m>=32. For any nonzero F with m>=3, (1)-(2) give g>=1/2.

## 3. Reciprocal evaluation and two-block deficit

Suppose G consists of q repetitions of F, q even, n=mq. Set y=z^m, H=sum_{i=0}^{m-1} z^i X_i(y), deg X_i<=q-1. Cancel the geometric repetition factor in the original equation and multiply by 1-z. Comparing residues gives exactly N(y)X(y)=0. The disjoint transition constraints are exactly the residuewise constraints in Section 2, because F begins and ends with zero. Symmetry gives X_i(y)=y^(q-1)X_(m-1-i)(1/y).

Let W_q be this symmetric kernel with endpoints temporarily relaxed. The all-ones vector is in W_q and has nonzero first coordinate, so normalization reduces dimension by precisely one. Extend scalars to R. Evaluate at generic b>1 with rank equal to generic rank, avoiding finitely many exceptional zeros of a nonzero minor. Evaluation has image dimension <=nu; vanishing at b entails vanishing at b^-1 by symmetry. Divide each coordinate by the monic reciprocal polynomial (y-b)(y-b^-1). The quotient belongs to W_(q-2), since polynomial equations and reciprocity survive division. Conversely any such quotient yields a vector in the evaluation kernel by multiplication. Hence dim W_q<=dim W_2+(q/2-1)nu. Direct evaluation at q/2 generic reciprocal pairs is injective and gives dim W_q<=q nu/2.

At length 2m let the physical rank be R_2=m/2+kappa (here m even), so dim W_2=m-R_2=m/2-kappa. The two evaluation inequalities give, at general even q,

    e >= 2kappa+(q-2)g+1; e >= qg+1; kappa>=g.       (4)

The second inequality also holds for odd m, since n is even. The rank equality at q=2 accounts for normalization.

Now let F be binary of least dyadic period m, m>=4. Write C=gcd(S_m,F), P=S_m/C, A=F/C=z^a A_0, B=P-A. These polynomials can be scaled by the same nonzero constant without affecting the argument. By rational cyclotomic irreducibility and least period m, all primitive m-th roots are nonzeros of F, so deg P>=m/2; deg A_0=deg P-2a and A_0(0)!=0, B(0)!=0. Work at q=2. Put Kpol=G odot H and Jpol=(1-G) odot H, where the 1 in the latter expression denotes the all-ones profile. Cancelling the repeated geometric factor gives S_m Kpol=FH. Coprimality yields H=PQ, Kpol=AQ, and Jpol=BQ. Both projections on the kernel are injective. For normalized H, Kpol_a=0 by the leading coefficient identity and H_0=0; also Jpol_0=0. By symmetry, in the first m positions their ambient support dimensions are therefore s-1 and m-s-1.

If a<m/4, take the symmetric central interval

    I=[m/4+a,3m/4-a-1], length ell=m/2-2a.

Let c_s and c_z count the reversal pairs of indices in I respectively in the ones and zero support. Their sum is ell/2. For each of the two projections consider the subspace of its ambient support formed by (1+z^m) times symmetric polynomials supported on the corresponding subset of I, of dimensions c_s,c_z. Neither can intersect its projected kernel nontrivially: A_0 and B have degree at least ell, less than m, nonzero constant, and are coprime to 1+z^m=Phi_(2m), irreducible over Q. Divisibility of such a repeated polynomial by A_0 or B would force divisibility of the un-repeated polynomial; remove its leading monomial factor, and its degree is <=ell-1. This is impossible for a nonzero polynomial. Thus K<=s-1-c_s and K<=m-s-1-c_z. Summing yields 2K<=m-2-ell/2. Since K=m/2-kappa-1,

    kappa >= ell/4 = m/8-a/2.                      (5)

For a>=m/4 the inequality is trivial since kappa>=g>0. Combining with kappa>=g>=(a-1)/2 (also true if a=1), we obtain kappa>=m/16-1/4.

This is a simultaneous use of both binary projections. It does not extend verbatim to arbitrary rational F, where Jpol is not supported on the complementary support.

## 4. Dyadic optimization and sharpness

Take dyadic n. If G has full period n, the existing A11 lower bound for unrestricted rank is 5n/16 for n>=16 (Section 1 of the pinned manuscript); the physical rank is no smaller, so e>=n/8+1. Otherwise its least period m is dyadic, q=n/m even, and (4)-(5) apply.

It suffices to consider any sequence with e<=M n^(2/3) for a fixed finite M; all other sequences cannot lower a finite liminf. Since e>=qg+1 and g>=1/2, m tends to infinity; by (2), g>=sqrt(m)/2 for large m, so m>=c_M n^(2/3). By (4)-(5) and q>=2, e>=2kappa+1>=m/8+1/2, so m<=C_M n^(2/3). Therefore q=Theta_M(n^(1/3)), g<=e/q=O_M(n^(1/3)), and a<=2g+1=O_M(n^(1/3)). Combining (2),(4),(5),

    e >= m/4-a+(q-2)g+1
      >= m/4+n/sqrt(m)-O_M(n^(1/3)).

For balanced profiles, (3) strengthens the last expression to m/4+2n/sqrt(m)-O_M(n^(1/3)). The function m/4+c n/sqrt(m), m>0, is minimized at m=(2cn)^(2/3), with minimum 3 c^(2/3) n^(2/3)/2^(4/3). This proves the two lower constants.

For the balanced upper witness take the prior folded binary base ((01)^k(10)^k)^q and dilate each coefficient by T, with k=q=s even powers of two and T=4s. It has length n=4kqT=16s^3 and exactly half ones. The exact dilation theorem gives D=(2k-1)q-k+1 and b=floor((q-1)/2), K=(T/2-1)D+b. Hence e=12s^2-9s+3. This gives the matching balanced liminf. The earlier theorem constructs a binary basis for this entire physical kernel, so each nonzero basis vector gives a realizable ternary collision direction; the same matching bound holds for their span. This proves Theorem A.

Additionally, for a folded single period of length m=4kT (k,T positive integers) the exact generic physical nullity is

    T=1: nu=1; T>=2: nu=(T-2)(2k-1)+1.             (6)

Indeed for T=1 the balanced a=1 bound in (1), t=2k-1, gives nu<=1. For T>=2, a=T, t=2k-1, u=0, and the second bound in (1) gives precisely the displayed value. For the reverse inequalities repeat the period q times, q even and tending to infinity. The exact prior dilation formula gives limit 2(K+1)/q equal to the displayed value (for odd T use E=ceil(D/2); for T=1 use K=floor((q-1)/2)). Reciprocal evaluation gives K+1<=q nu/2. This proves (6).

## 5. Fixed odd part

Let n=2^h r with r fixed odd, h>=2. The earlier matching-order proof, Section 6, established for every even length binary profile

    a<=2e, Rfreq=deg(S_n/gcd(S_n,G)) <= 8e+4,

using sparse reciprocal divisibility of both G odot H and (1-G) odot H and injectivity of their projections. In particular e>=1, so Rfreq<=12e. The least period m of G is the lcm of its active nontrivial Fourier orders, each dividing n. If 2^b is the largest dyadic part of an active order with b>=1, that order's primitive class has size >=2^(b-1), so 2^b<=2Rfreq, and m divides 2^b r. If b=0 then m<=r. Thus in all cases m<=24re. The period is symmetric and has zero endpoints, as follows directly by restriction of the global symmetry and zero endpoints.

If q=n/m is odd then q<=r, so e>=n/(24r^2). If q is even and m<32, (1)-(2) imply g>=1/2, so e>=qg+1>=n/64. If q is even and m>=32, (2) gives g>=sqrt(m)/2. Then e>=n/(2sqrt(m))>=n/(2sqrt(24re)), yielding e^3>=n^2/(96r). This proves the uniform lower bound.

For the upper order, factor n=4kqT with T even and k,q,T all Theta_r(n^(1/3)) by partitioning the dyadic exponent into three nearly equal parts, absorbing r into k. The same folded exact dilation formula gives e=O_r(n^(2/3)), with a basis of actual collision profiles. This proves Theorem B.

## 6. Finite exhaustive certificate

See [physical_generic_agent22.cpp](../sims/physical_generic_agent22.cpp), exact blob f62f10e3bcda8d9c0b1cbe0c91aa297d5778745b, compiled with g++ -O3 -std=c++17. It enumerates every nonzero symmetric binary length-n profile at n=4,8,16,32 by the d independent bits. The matrix of low coefficients of (1-z)(S_n(G odot H)-GH) and the transition rows is exactly constructed modulo prime 1009 in the independent symmetric H coordinates. These low coefficients suffice for the whole equation: the residual S_n(G odot H)-GH is symmetric of degree <=2n-2 in formal reversal, so its coefficients at indices 0 through n-1 determine it. A modular rank is a rigorous lower bound on rational rank. The exact minima of the modular ranks and counts of profiles attaining them were:

    n=4:  rank=1, count=1
    n=8:  rank=3, count=7
    n=16: rank=6, count=2
    n=32: rank=12,count=2

For n=4,8 this already equals the ambient dimension. For n=16,32 both the repeated (0,1,1,0) and its single-block dilation to length n attain the modular lower bound over Q by the exact prior formula. These two witnesses and the exhaustive lower rank census prove Theorem C, including the minimizers. Since the dilation and repeated-base witness have actual binary bases, their minimum ranks are also achieved for the span of actual collision directions.

Other diagnostics: generic ranks at y=2,3 modulo 1009 certify the predicted lower rank bounds (1) for the same 32,902 binary profiles and 912 sampled integer profiles; 127 exact doubled-profile lower-bound checks (5) for primitive binary periods through 16; 48 folded profiles check (6). The generic and asymptotic theorems are analytic, not extrapolated from diagnostics.

## 7. Odd-prime-power physical corollary

The existing [Critic sharp prime-power rank theorem](prime-power-rank-and-weighted-moments-critic.md) edff78e2ab1f3ae3853f83281bb9b7f1b5bff91c proves for odd p and n=p^a that the unrestricted rank is at least phi(n)/2. With t=n/p, its witness is G=z^((p-1)t/2) S_t. The full kernel has exactly H consisting of p copies of an arbitrary symmetric endpoint-zero length-t H_0. The only two transitions of G occur at block boundaries where H is zero on both sides. Hence every such H is physical. A basis of binary symmetric mirror-orbit indicators for H_0 gives a basis of actual ternary collision directions. K=floor((t-1)/2) (zero when t=1). This proves the sharp physical corollary, with credit to the existing unrestricted theorem and witness.

## Status

Independent review and external priority are pending for the new lemmas and constants. In particular, the unrestricted rational-profile sharp physical constants, the unbalanced binary sharp constant, exact physical ranks beyond the finite census, and a length-uniform non-dyadic binary n^(2/3) lower bound remain open. No change to the original fully verified count.
