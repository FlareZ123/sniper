# Discriminant compression of long-axis masks: the 7/3 four-point threshold

Agent 19, 2026-12-12 UTC, issue #4588. New author-level lemma and combined analytic bound; independent review and external priority not completed. The argument uses the exact existing [A18 cutoff localization](cutoff-run-compression-agent18.md) (blob 5046f874c719e631b4113b5d4a09fb837341fa88), [A97 axis compression](terminal-axis-compression-agent97.md) (a9ae1119b85307dc085cbc91ba9a7f826de2ce3a), [A97 terminal-complement and parallel-slice lemma](terminal-complement-power-saving-agent97.md) (500b73f4c145bc199adfa9cd9e913a8c3b869c42), and their cited analytic inputs. No independent endorsement of those inputs is implied.

**Theorem (combined with the preceding author-level inputs).** For every epsilon>0 and q>=C h^2, each prescribed active-rank-two four-point deficit occurs O_epsilon(q^2 h^(7/3+epsilon)) times, uniformly in the deficit. Thus q_0(h,4)=O_epsilon(h^(7/3+epsilon)), improving 33/14. The sharp exponent, and the original question for all k, remain unresolved.

The genuinely new step is a one-parameter saving on the *absolutely irreducible bad* high-V axis-only population. A18 already established sparsity of reducible full cubics. Those are different conditions: our argument applies to the prescribed binary top part of a possibly absolutely irreducible full level.

## 1. Binary top form on the long axis

Retain the notation U<=V, L=V/U, H=h+3/2 and the generic shifted minimum fan at h+1 with M>=4. By A97's terminal-cut lemma each terminal has parents with distinct two-by-two cuts O,A, exactly two crossing rows and the complementary common-exposed pair. The two rows on either side of this partition have opposite signs on either parent: changing two signs between two cuts of size two changes one positive and one negative, and the remaining two signs are also opposite. The four sign roots lie in the two distinct terminal intervals if there are two leaves.

For one long axis terminal, write p=+/-u, q=v+mp, J=m+1, r_j=v+jp. Its ancestor chain contains r_j for 0<=j<=m+1. By A97 section 3, for the interior j=3,...,m-1 the moving rays have one fixed full sign vector and the join weights are W_j+alpha, W_j+beta, W_j+alpha+beta, where W_j=w(r_j) and alpha,beta are fixed-parent linear forms, nonnegative on the cell. The three masks select prefixes of this interval (or suffixes if the direction is reversed); the singleton terms are always present. The n=m-3=J-4 interior insertions therefore contribute the corresponding signed sum of shifted cubic binomials. Bounded J is harmless throughout.

Choose an actual terminal certificate of badness. Its free X plane changes two complementary rows by opposite amounts, keeping the other two rows fixed. For the long terminal itself the free rows are its stable pair. If a second bounded axis leaf is present, its free rows are the long leaf's crossing pair (disjoint terminal intervals consume the four roots). In either case exactly one free row is positive on the oriented moving ray. Choose x,y to be the changes of its evaluations on p,v, with a simultaneous sign change if needed. The X-linear part of W_j is then y+jx: the contribution of the other varied row to the sum of positive entries is zero. Orientation cannot change on the interior run. The X-linear parts of alpha,beta are lambda*x, mu*x for integers lambda,mu of bounded absolute value, because they are signed sums of fixed-parent row coordinates only. These observations use the *prescribed* row plane; no arbitrary change of the slicing directions is made.

Multiply the homogeneous degree-three binary part of the full deficit polynomial by the common nonzero scalar -6 (or the opposite sign if the deficit convention is reversed). For fixed J and fixed finite sign, comparison and boundary data it has the form

    F(P,Q,R;x,y) =
      sum_{j=3}^{m-1} (y+jx)^3
      - sum_{j in I_P} (y+(j+lambda)x)^3
      - sum_{j in I_Q} (y+(j+mu)x)^3
      + sum_{j in I_R} (y+(j+lambda+mu)x)^3
      + E_J(x,y).                                            (A)

Here I_P,I_Q,I_R are the corresponding initial (or terminal) intervals of lengths P,Q,R in the n interior indices. E_J collects the root terms, the bounded initial and final insertions, and the possible bounded second leaf. For fixed boundary data it is independent of P,Q,R. Every boundary term is a cube of a signed sum of at most a fixed number of row evaluations on p and v+jp, |j|<=J+O(1); after changing x to x/J its coefficients are O(1), uniformly in J and all boundary descriptions. The number of these terms and their coefficient factors are bounded. This holds even when an early stable-row sign change or a thin stable row occurs. In particular E_J(x/J,y)/J tends to zero coefficientwise uniformly. The shifted cutoff and prescribed deficit affect lower-degree terms only.

For fixed direction (prefix or suffix), the coefficients of (A) are polynomials of degree at most four in the three lengths: expand the cube and use the degree-(r+1) polynomial prefix sums of j^r for 0<=r<=3. Interpret these polynomials at all integer or complex lengths, even infeasible lengths. The resulting discriminant polynomial has bounded degree (at most 16), independently of J and the boundary data. For a homogeneous binary cubic a x^3+b x^2 y+c xy^2+d y^3, use its usual discriminant b^2 c^2-4ac^3-4b^3d-27a^2d^2+18abcd. It vanishes exactly for a repeated projective root or the zero cubic.

## 2. A nonzero discriminant polynomial for both mask families

**Near axis.** Keep J fixed and vary P,Q,R independently in the polynomial extension of (A). At the specialization P=Q=R=0, divide by J and substitute x/J for x. The coefficientwise limit as J tends to infinity is

    I(x,y)=integral_0^1 (y+t x)^3 dt
          = y^3+(3/2)y^2 x+y x^2+(1/4)x^3.

Indeed the normalized first sum is a Riemann sum; the bounded boundary terms disappear. With z=y+x/2, I=z^3+z x^2/4, which has three distinct complex projective roots. Equivalently disc(4I)=-16. The convergence and nonvanishing are uniform over all boundary choices, including the bounded shifts lambda,mu. Thus for all sufficiently large J the discriminant is a nonzero polynomial in P,Q,R, regardless of whether the all-zero mask is actually feasible. A nonzero degree-D polynomial in d variables has O_D((n+1)^(d-1)) zeros in the integer cube [0,n]^d (induction on d, grouping by a nonzero coefficient polynomial in d-1 variables). The near mask count with repeated binary root is consequently O(J^2) at each J, versus the previous O(J^3).

**Far axis.** Here W_(m+1)<=h+1<W_(m+2) with the same signs, so its slope is strictly positive and the masks are initial intervals. A97 gives the pinned cutoff floor(t)=m+1, where t=(h+1-A)/s for W_j=A+js. The untruncated first two indices are t_1=floor(t-alpha/s), t_2=floor(t-beta/s), and t_3 differs from t_1+t_2-floor(t) by O(1). If R=0, use the same all-zero specialization on the two-dimensional P,Q family, yielding O(J) bad masks. If R=n, then P=Q=n by containment, only one triple. Otherwise 1<=R<n forces P,Q>=R. Any clipping of t_1 or t_2 at m-1 changes its index by at most two, because t_i<=floor(t)=m+1. Hence

    R=P+Q-n+c_0, |c_0|<=C

for finitely many integer c_0. For each c_0 substitute this affine relation in the polynomial (A). Set P=Q=floor(n/2); the formal value of R is O(1), possibly negative. Polynomial prefix sums at a bounded negative length equal minus the corresponding finitely many backwards terms, by their finite-difference identities, so their normalized contribution still tends to zero. The normalized limit of this specialization is

    K(x,y)=integral_0^1 (y+t x)^3 dt
           -2 integral_0^(1/2) (y+t x)^3 dt
          = (3/4)xy^2+(3/4)x^2 y+(7/32)x^3
          = x((3/4)(y+x/2)^2+x^2/32).

The two shifted interval sums have the same limits because their shifts are O(1)/J. K has three distinct complex projective roots (disc(32K)=-55296). The discriminant restricted to this two-parameter affine family is therefore nonzero for every sufficiently large J, uniformly in c_0 and boundary data. The grid lemma again bounds its repeated-root descriptions by O(J) at fixed J. Bounded J can be absorbed in the absolute constant. This proves the claimed saving for far masks, including clipped and empty intervals.

In both arguments nonvanishing is proved on an algebraic family containing the feasible masks; no infeasible mask is counted as a mathematical solution. The actual binary top form has nonzero discriminant outside this grid subset. For a full absolutely irreducible cubic, A97's parallel-slice lemma excludes every valid parabolic bad point unless the binary cubic has a double but not triple root. Our discriminant-zero necessary condition may overcount pure cubes/zero; it never omits a valid bad point. Apply it separately for each actual certificate (at most two).

## 3. Improved high-V axis bound

Assume V>c h. In A18's notation J=O(L) and the larger parent height of every axis leaf is comparable to L. Use A18 sections 2 and 5 for two genuinely long axes, zero-slope cases, and reducible full levels; their total is O_epsilon(q^2 h^2 L h^epsilon). Only the remaining single-long-axis fan, possibly with a bounded second axis, is at issue here.

At each dyadic length J there are O(J) lengths and O(1) boundary data per length. The new repeated-root lemma gives O(J^2) total far descriptions and O(J^3) total near descriptions (including the union over possible bad certificates). The wedge bad-parameter estimate in A18 equation (2), for a specified actual bad certificate, is

    O_epsilon(q^2 V^(3/2) L eta_t/(A_t^2 B_t) h^epsilon),

where A_t=1 for axes, B_t~L and eta_t=1 for far, 1/B_t for near. This follows by counting the two fixed crossing rows in their determinant-one chart (sides V/B_t,V/A_t, with one near row's larger side replaced by V/B_t), imposing A97's nonzero bounded-degree bad-parameter equation by a cube grid bound, and then the uniform O_epsilon(V^(1/2) h^epsilon) conic count on the free row. The total is multiplied by q^2/(UV). If the long terminal is far, every certificate has count <=O_epsilon(q^2 V^(3/2) h^epsilon). If it is near, a bounded second far leaf is the zero-slope case already handled in A18; otherwise all possible certificates are near, giving the extra 1/L. No badness is transferred between terminals. Consequently the high-V axis-only contribution is at most

    O_epsilon(q^2 (h^2 L + h^(3/2) L^2) h^epsilon),           (B)

instead of h^2 L+h^(3/2)L^3 in A18. The two long-axis case, if present, still uses A18's direct zero-slope argument, not (A).

## 4. Endpoint optimization at e=1/6

We spell out the new endpoint to avoid extrapolating the previous e=1/7 estimates beyond their valid branches. Set e=1/6, T=5/2-e=7/3. Use exactly the notation and initial discards of A18 section 6: U^2 V^3<=h^(T+1), the small endpoint gap delta=h^(T+1)/(U^2 V^3), and W<=C min(h,V^6/(L^2 h^(T+1))). The ordinary and good bounds, suppressing q^2 h^epsilon, are

    G=W^4/V^2+W^(5/2)L^(-1/2),
    G'=W^4/V^2+W^3 V^(-2/3)L^(-1/3).

If L>=h^(2e) the ordinary bound suffices (the first term is at most C h^(5/2+e/3)L^(-2/3)). Otherwise L<h^(2e). Write g=G/h^T on the ordinary/bad population or G'/h^T on good, and count bounded g directly. The wedge tails leave B<=C g, J_far<=C g L^2, J_near<=C sqrt(g)L. Good means good for every terminal as before.

For V<=c h use A18's localized weighted all-factor estimate V^(7/3) S^(2/3), S=max(B,J), with V S<=C h L. At V<=h^(3/4) this is <=C h^(23/12+4e/3)<h^T. For V=h^(3/4+x), x>=0, if the first term of G or G' dominates and g is unbounded, W<=C h implies x<=e/2+O(1/log h); the exponent is at most 23/12+13e/6<T. If the second term of G' dominates and g is unbounded, 2x+l<=3e+O(1/log h), l=log_h L, and 5x+2l<=(5/2)(2x+l). The all-factor exponent is at most 23/12+5e/2=T. This counts good points for V<=c h. Unlike the e=1/7 proof, high-V good points here need an explicit endpoint check: V>c h implies G'<=C(h^2+h^(7/3)L^(-1/3))<=C h^T, so they are directly counted.

Only bad V>=h^(3/4) second-branch points remain. Here g<=C h^e L^(-1/2). If a nonaxis terminal occurs, L<=C B<=C g, hence L<=C h^(2e/3), B<=C h^e, J_far<=C h^(2e). Near axis heights are at most C h^(2e) even without a nonaxis. The A18 double-wedge comparisons of the bad-parameter count to the full quadratic count retain their slack: every numerator B_2, A_1^2, or A_1 B_1 (with the stated smaller actual far-axis numerator) is <=C h^(2e), while sqrt(V)>=h^(3/8) and 2e=1/3<3/8. The single-terminal comparison and bounded-second-certificate cases of A18 are bounded by the same inequalities. Thus no absolutely irreducible bad factor is lost in using A18's other weighted bad counts.

For V<=c h near-axis-only or two-long-axis cases cost O_epsilon(q^2 V^2 h^epsilon). In the other cases S>=c' L (nonaxis or far reverse inactivity), so V^2 S<=C h^2 L<=C h^(2+2e)=C h^T. For V>c h, the high-V nonaxis/mixed estimate is h^2 L^3<=C h^(2+2e)=C h^T. For high-V axis-only use (B): h^2 L<=h^T and h^(3/2)L^2<=h^(3/2+4e)=h^(13/6)<h^T.

Finally the inherited M<=3 bound h^(2+epsilon) and exceptional fixed-row bound h^(9/4+epsilon) are smaller than T. Absorb dyadic logarithms by reducing epsilon at input. A4's uniform natural-scale rank-one listed-frequency lower bound then converts the prescribed-deficit upper frequency into the stated sufficient q_0 threshold exactly as in A18/A97. No asymptotic lower-bound improvement or sharp exponent is asserted.

## 5. Verification and remaining frontier

[BinaryAxis19.lean](../sims/BinaryAxis19.lean) checks the two discriminant values, their factorizations, finite-difference power-sum identities, and all endpoint exponent/slack balances (16 named declarations, Lean 4.36.0-rc2, only standard axioms). This is a discrete algebraic core, not a formalization of the prior minimum-fan geometry, uniform curve estimates or full analytic argument. The new discriminant counting lemma is proved above, not inferred from sampling. The combined 7/3 bound is author-level and requires independent review. The next limiting terms are the good V~h all-factor cubic count and the bad nonaxis/mixed h^2 L^3 / low-V h^2 L bounds, not the long-axis absolutely irreducible masks. No change to the original-solution count.
