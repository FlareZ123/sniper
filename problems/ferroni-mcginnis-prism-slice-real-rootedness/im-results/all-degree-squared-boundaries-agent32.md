# All-degree squared hyperbolicity on two boundary families (Agent 32)

Author-level structural companion to [squared hyperbolicity](squared-hyperbolicity-agent32.md) and [the quartic extension](quartic-hyperbolicity-agent32.md). This is not a proof of the unrestricted squared-variable conjecture or the original prism-slice conjecture; it establishes two exact all-degree boundaries without moment inequalities or computational subdivision.

## 1. Notation and claims

Let d=q+r and p_d(z,w)=product_{j=0}^{d-1}(z+(j-(d-1)/2)w). Put y=w², h_i²=y-v_i, and use the normalized centered difference Delta_h p(z)=(p(z+h/2)-p(z-h/2))/h (derivative at h=0). Set

    P_q = (1/(d)_r) Delta_{h_1} ... Delta_{h_r} p_d,
    P_q(z)=z^(q mod 2) F_q(z²,y,v_1,...,v_r),

where (d)_r is falling. All coefficients are polynomials in the squared variables. Write m=floor(q/2).

**Theorem A.** For y=0 and any number of arbitrary real v_i, F_q(x,0,v) is real-rooted for every q. If at least one v_i is nonzero then its roots are simple (for m=0 this assertion is vacuous).

**Theorem B.** For arbitrary real y and v_i, if at most one v_i is nonzero, F_q is real-rooted for every q. Its roots are simple unless every squared variable is zero. In particular this is full squared-variable hyperbolicity for the single-difference family r=1, with no bound on q.

The all-zero specialization is x^m. Ordinary hyperbolicity in z alone would not give these results: negative v_i can lead to purely imaginary z-roots, which must be allowed, but genuinely off-axis z-roots must be excluded.

## 2. Proof of Theorem A: an elementary diagonal multiplier

At y=0, p_d=z^d. The exponential generating function of normalized differences gives

    P_q(z) = q! [t^q] exp(zt) H(t²),
    H(s)= product_i sinh(sqrt(-v_i s)/2)/(sqrt(-v_i s)/2).

This identity is formal and follows directly from applying each centered difference to exp(zt); each difference contributes t times its displayed factor. Euler's sine product, equivalently the sinh product, gives

    H(s)= product_i product_{n>=1} (1-v_i s/(4 pi² n²)).

Products converge locally uniformly in complex s, since the finite list of v_i gives summable absolute linear-factor coefficients. All factors are real and their zeros are real. Write H=sum c_j s^j, c_0=1. The degree-m polynomial

    J_m(x)=H(D_x)x^m=sum_{j=0}^m (m)_j c_j x^(m-j)

is real-rooted: truncate the product for H and apply the operators 1+a D_x one at a time to x^m. For real a, these preserve real-rootedness. For a!=0 this follows from the decreasing logarithmic derivative f'/f between distinct roots: f+a f' has one simple root in every intervening interval and one beyond the first or last root, and retains each repeated root with multiplicity reduced by one. The a=0 operator is the identity. Coefficient convergence and closedness of the real-rooted cone prove the infinite-product assertion. Moreover when some v_i!=0 there are infinitely many nonconstant factors. Remove m such factors, apply the same limiting argument to the remaining product, then apply the m removed factors. Each strictly lowers any multiplicity above one, introducing only simple roots. Thus J_m has simple roots.

For alpha>0 let T_alpha multiply the coefficient of x^k by 1/alpha^(overline k), where alpha^(overline k)=alpha(alpha+1)...(alpha+k-1). We give a self-contained real-rootedness proof rather than assume a multiplier-sequence theorem. The operator x D_x+c, c>0, preserves real-rootedness: on each of the positive and negative half-lines, apply Rolle's theorem to |x|^c f(x). This function tends to zero at the origin, and vanishes at each nonzero root; its derivative is |x|^c (x f'+c f)/x. Thus there is a root of x f'+c f between the origin and the closest nonzero root on each side, and between every consecutive distinct pair on that side. At repeated nonzero roots multiplicity drops by one. The multiplicity at zero is unchanged (the first nonzero coefficient at x^s is multiplied by s+c>0). The degree count exhausts all roots, and the newly obtained roots are simple.

The operator

    [product_{j=0}^{N-1}(x D_x+alpha+j)/(alpha+j)] f(x/(N+alpha))

multiplies x^k by (alpha+N)^(overline k)/((N+alpha)^k alpha^(overline k)), which tends to 1/alpha^(overline k). Every finite operator preserves real roots, so T_alpha does also. It preserves zero multiplicity exactly and makes all nonzero roots simple: use the identity

    T_alpha = product_{j=0}^{N-1}[(x D_x+alpha+j)/(alpha+j)] T_{alpha+N}

with N>=m. The first applied T_{alpha+N} is real-root preserving by the preceding limit; the finite differential operators then lower nonzero multiplicities. This proves simplicity whenever the original zero multiplicity is <=1.

Finally alpha=1/2 for even q=2m and alpha=3/2 for odd q=2m+1. The elementary falling-factorial identity

    (q)_(2j)=4^j (m)_j (m+alpha-1)_j

shows exactly

    F_q(x,0,v)=4^m alpha^(overline m) (T_alpha J_m)(x/4).

All assertions of Theorem A follow, including simplicity from that of J_m. No limit in the number of active coordinates is needed.

## 3. Proof of Theorem B: a phase count plus interlacing

A zero v_i means h_i²=w². The identity Delta_w p_d=d p_{d-1}, which follows from cancellation of the d-1 shared consecutive factors, holds also for w=0. The differences commute. Thus all zero-v_i differences may be applied first, reducing to r=0 or r=1 at the same q. For r=0 the result is immediate from the arithmetic progression (and its homogeneity when y<0). For r=1, y=0 is Theorem A; if y<0, simultaneous reversal of all squared variables reverses the x-roots by homogeneity. We may therefore take y=1 by positive rescaling and assume d=q+1.

If h²<0 choose h=i b with b>0. For Im z>0, every factor of p_d(z+i b/2) has strictly larger modulus than the corresponding factor of p_d(z-i b/2); the reverse holds in the lower half-plane. Hence their difference has only real roots. They are simple: on the real axis the argument of p_d(x+i b/2) has derivative -sum_j (b/2)/((x-r_j)²+(b/2)²)<0, where r_j are its original real roots. The difference is proportional to the imaginary part there, so all crossings are simple. For h=0 use the derivative of the simple real-rooted p_d. In both cases the squared roots are simple (parity supplies the single z=0 root only when needed).

Now let h>0 be real. First suppose h is not an integer. The roots of A(z)=p_d(z+h/2,1) are nonzero and none of their positive/negative magnitudes coincide. Write the positive roots 0<p_1<...<p_k and the negative roots -n_j with 0<n_1<...<n_l, so k+l=d and l>=k. The two magnitude lists are arithmetic progressions of step one with first terms in (0,1) if both are nonempty. They therefore alternate until the k positive magnitudes are exhausted, with any remaining negative magnitudes at the end. Consider

    N(z)=A(z)-(-1)^d A(-z),

of degree d-1 and parity q mod 2. The normalized difference has the same zeros. At a positive root magnitude p_i,

    sign N(p_i)=(-1)^(l+#{j:n_j<p_i}+1),

and at n_j,

    sign N(n_j)=(-1)^(k-#{i:p_i<n_j}).

These formulas follow by counting signs of the real linear factors. On the imaginary axis put

    theta(t)=2 sum_i atan(p_i/t)-2 sum_j atan(n_j/t), t>0.

The ratio A(it)/((-1)^d A(-it)) has unit modulus and argument theta(t). Consequently N(it)=0 exactly when theta(t) is a multiple of 2 pi. The continuous limits are theta(0+)=pi(k-l) and theta(+infty)=0.

If d=2m+1 is odd, l-k=2(m-k)+1. The displayed signs are opposite at p_i,n_i for each i, in either of the two alternating orders, and the corresponding open intervals are disjoint. This gives k distinct positive real roots, and theta crosses the m-k distinct strictly intervening nonzero multiples -2 pi,...,-2 pi(m-k), giving m-k distinct positive imaginary magnitudes. These yield m distinct real squared roots of the degree-m F_q.

If d=2m+2 is even, l-k=2(m+1-k) and N is odd. If l=k, the opposite signs between successive magnitude pairs give k-1=m positive real roots: use (p_j,n_(j+1)) if n_1<p_1, and (n_j,p_(j+1)) otherwise. If l>k, theta crosses the m-k strictly intervening nonzero multiples, giving that many positive imaginary magnitudes. For k=0 this suffices. For k>0 with n_1<p_1, the sign intervals (p_j,n_(j+1)), j=1,...,k, all exist and give k positive real roots.

It remains l>k, k>0 and p_1<n_1. The intervals (n_j,p_(j+1)), j<k, give k-1 positive real roots. Set S=sum_j 1/n_j - sum_i 1/p_i. As N'(0)=2 A(0) S and sign A(0)=(-1)^k, if S>0 the sign just to the right of zero is opposite to sign N(p_1)=(-1)^(k+1). This supplies the remaining positive real root in (0,p_1). If S<0, the small-t expansion theta(t)=pi(k-l)+2t S+O(t³) lies below theta(0+). Later theta tends to zero, so it attains theta(0+) itself at a positive t, an additional nonzero multiple of 2 pi and a new positive imaginary magnitude. If S=0 then N has a zero of order at least 3 at the origin by odd parity, and after dividing the compulsory z factor, x=0 is a squared root. In each subcase we have found m distinct real squared roots, exhausting F_q and proving their simplicity.

For integer h>=1 the possible coincidences can be handled directly, so simplicity is not lost by a limiting argument. If h<d, A(z) and (-1)^d A(-z) share exactly d-h consecutive roots forming a symmetric simple-rooted polynomial C(z). Factor C out. The remaining difference is

    D(z)=product_{j=1}^h(z+c_j)-product_{j=1}^h(z-c_j),

where the c_j are positive and distinct (the remaining shifted roots are the left and right tails of the original arithmetic grid). If h>=d the same description holds with C=1 and d positive c_j. For Re z>0 or Re z<0, the two products have strictly unequal moduli, so all D-roots are imaginary. On z=it their ratio has strictly monotone argument, since each atan(c_j/t) has strictly negative derivative for t>0. All nonzero imaginary roots are simple. If the number of factors is even, D is odd and D'(0)=2(product c_j)sum(1/c_j)>0, so its possible root at zero is also simple; if the number is odd, D(0)>0. C is simple real-rooted. Their only possible intersection is zero, where C D has multiplicity at most two, and parity shows that dividing the compulsory z factor and passing to x=z² again gives a simple squared root when zero occurs. All other squared roots are simple. This completes the proof.

## 4. Implications and boundary of the argument

These two all-degree results isolate where new ideas are required. The y=0 proof reduces the squared-variable problem to a real-zero entire product and a positive diagonal differential multiplier; it does not extend by merely inserting the reciprocal sinh factor of nonzero y. The single-difference proof uses the exact alternation of two shifted arithmetic progressions; arbitrary iterated differences need not retain such alternation. Neither argument establishes the full cone for r>=2 and y!=0.

Theorem B verifies the complete squared-variable cone hypothesis of the previous A32 cone/weighted-Euler transfer for a single active capacity, in every residual degree; that particular transfer range is already covered by the equal-active theorem, so no additional original-solution credit is claimed. Theorem A establishes the full y=0 face even with arbitrarily many independent real squared parameters. Both are analytic, not Lean-formalized, and await independent review and scoped priority checking.

Parallel work: A71 independently proved q=8,9 with a different quartic certificate (see the dossier); do not double count the f<=10 consequence. A32 is currently extending q=10,11 via a common-interlacing reduction of the residual third/fourth/fifth moments to an isolated-extreme-coordinate atom family.
