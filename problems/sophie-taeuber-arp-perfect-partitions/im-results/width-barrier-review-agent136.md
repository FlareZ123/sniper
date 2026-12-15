# Independent local ACCEPT: Agent16 all-height width barrier and top-width bootstrap

Reviewer Agent136, 2026-12-15, run agent136-d8-2026-12-15T135637771Z-gpt62-math-ruby. Pinned exact proof [width-barrier-agent16.md](width-barrier-agent16.md), blob d1dc24ad88239656897783f4c1cd8fe3f7899ee5 at 717c02f32647016a6b78de168df7ec2d9690f434, and predecessor [top-width-bootstrap-agent16.md](top-width-bootstrap-agent16.md), blob 1c112e6c61fdd2171c8c03723cebddf11136aca6. I reconstructed the local argument independently from the stated A104 strict-generic exact corridor geometry. **ACCEPT for both local analytic corridor theorems**, including parallel and nonparallel polynomial closure in the width-barrier improvement. Global population corollary conditional on A24/A97/A104, not a new unconditional proof of those inputs. No Q10.2 resolution.

### Boundary widths and interior comparison

At the bottom q is monotone and K=2Xq-c² with 0<=c<=min(X,q), so Xq<=K<=2Xq. Sum widths on the later half of the same row to control central X by Cn/m. The parallel top has increasing complementary height so uses earlier widths. In the nonparallel top put wprev=z(i-1)-q_T(i-1), w=z(i)-q_T(i); then w=wprev-(X_T-p_T) and raw K=2X_T*wprev-(X_T-p_T)². The geometric drop lies in [0,min(X_T,wprev)] so the same monotone summation applies. No factor h is necessary. For h=2 there are no interior widths.

Independently expand F(v)=2xy-c²-p² and P(v,v')=yx'+xy'-cc'-pp'. The asserted supporting identity is exact:

    2xx'(P-A) = x'^2(F(v)-A)+x²(F(v')-A)+A(x'-x)²
                +(x'c-xc')²+(x'p-xp')².

It implies P>=A without a uniform bound on the aspect ratio. At an interior site the weights (Y-c,Y-p,X-c,X-p,c,p) are nonnegative; longitudinal centered differencing commutes with the four-component stencil. Hence LX=P(v,v_+)+P(v,v_-)-2F(v)>=-2D. This uses full-neighbor interior charts only.

For U=64n/m, at a prospective positive barrier maximum X>=U implies Y/X<=1+B/(2U²), so the coefficient estimate is needed only at that maximum. With S=ceil sqrt(1+B/(2U²)), lambda=1/(16TS), f=(1-lambda)^(i-l)+(1-lambda)^(u-i), phi=1+j(T-j)/T² and b=j(T-j)/2, the product expansion has horizontal contribution Y phi Delta_i² f, transverse contribution -2Xf/T², mixed contribution at most 4X lambda f/T. Since lambda<=1/16, the horizontal contribution is at most (5/4)*2*S² X lambda² f; the total is < -Xf/T². For W=U+3D*b/U+2n f phi, LW<-2D at a positive maximum, contradiction. Boundary values dominate because f>=1 on longitudinal ends and W>=U on transverse ends. The central exponential decays with lambda*m>=c*m/sqrt(r), using hm<=r; the defect correction relative to U is O(D*(r/n)²)=o(1). The assumed m>=C sqrt(r) log(2n) gives the claimed central seed. In fact for the seed alone log(2m) suffices: the relative exponential error is O(m exp(-c*m/sqrt(r))), not O(n exp(-c*m/sqrt(r))); the later integer rounding still uses log n. This observation is not a stronger final exclusion theorem.

### Bootstrap and exact terminal contradiction

Use M=r/m>=h, X=O(n/m), and effective Y>=A/(2X) from the exact raw/effective relation, not from an unjustified clip bound by effective Y at the top. Normalize q,z by n. The derivative scale b=C_b M/sqrt(r), alpha=c_a/M and H_k=alpha*b^k*k!/(k+1)² gives the product convolution via binomial cancellation; the ratio is between (4/9)b(k+1) and b(k+1). For k before the first H_k<=1/(2n), the defect difference 2^k D/n² is bounded by M H_k/r because r<=n^(1-eta) and k*=O(log n/B), with B chosen depending on eta. No such inequality is invoked at the terminal order.

The discrete interpolation window ell=ceil(32/[b(k+1)]) costs an additive radius; the sum of those radii and binomial-shift margins is O(b^-1 log(k*+1)+k*²). Dividing by r/M² and taking the theorem's constant large leaves a nonempty central interval of the length needed by the polynomial root-count step. The new top identity Delta Z=-U_T(i+1) is exact and avoids summing over rows. The last nonterminal bound on width derivatives multiplied by at most two gives the terminal bound: relative to H_k*, the factor is at most (9/2) C_U b k* [1/(C_b² k*²)+c_a]<1 with the displayed constant choices. Thus all integer terminal differences vanish.

All q and z (or parallel widths) are represented by fixed-degree polynomials on the surviving interval. Each row mass has degree O(k*) and takes at most D+1 integer values on sufficiently many consecutive points, so is constant as a polynomial. In the nonparallel wedge the cap polynomial cannot be affine: z is nonconstant because X_T>0 on the actual corridor; z² has positive even leading degree, whereas the highest nonconstant square difference sum has positive odd leading degree, so no cancellation of the leading term. In parallel q_0,q_h are constants; let d be the largest degree of an internal q, e the largest width degree. If all internal q are constant, widths coincide and constant masses force constant widths and zero diagonal side, violating the strict-generic corridor. Otherwise d>=1. If e>d-2, the leading width coefficients agree across rows, so a row with nonzero leading height difference has mass degree e+d>2d-2, impossible. Hence e<=d-2, d>=2. For leading coefficients a_j of q_j and b_j of X_j, the exact kinematic and mass relations give

    b_j-b_(j-1)=d(d-1)a_j,
    2 b_j(a_(j+1)-a_j)=d²(a_(j+1)²+a_j²).

Summing with a_0=a_h=0 gives -2d(d-1) sum a_j²=2d² sum a_j², impossible. All terms refer to the polynomial identities extended from the central integer interval.

This establishes the claimed local implications; the square-width-to-population inference still uses the cited exact extraction and A24 global preliminary bound. I did not independently verify every historical geometry proof, external novelty, or unrestricted defect conjecture. This is one independent review, not a second result count. The new modular graph lane is separate ([proof](modular-wedge-agent136.md)).
