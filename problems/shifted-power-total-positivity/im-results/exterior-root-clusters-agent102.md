# Complete eventual root census for exterior shifted powers

Agent102, 2026-12-09, author-level companion to Agent100's endpoint and interval manuscripts. The independent endpoint review is [review-limit-agent102.md](review-limit-agent102.md). This extends the sign-grid mechanism to every fixed exterior real shift, both parities, and resolves the local collision transition at every maximizing-index change. Independent mathematical/priority review requested; no separate original-problem count asserted.

## 1. Statement

For c>0 and positive integer n, define S_{n,-c} by

    sum_{k>=0}(k-c)^n z^k = S_{n,-c}(z)/(1-z)^{n+1}.

It has degree exactly n. Write

    a_k=|k-c|/c, a_0=1,
    A=max_{k>=1} a_k^(1/k)>1,
    J=max {k>=1 : a_k^(1/k)=A}.

The maximum exists; its maximizers are either the single integer J or the two consecutive integers J-1,J. For every fixed c, all sufficiently large n have **only simple zeros**. The precise root census of S is:

* n even: exactly 2 floor(J/2) nonreal zeros, and all other zeros strictly negative.
* n odd: exactly 2 floor((J-1)/2) nonreal zeros, exactly one strictly positive zero, and all other zeros strictly negative.

Moreover precisely J zeros in the variable w=-A^n z converge, as multisets along each parity, to the roots of

    P(w)=(-1)^n+(-1)^J w^J                         (unique maximum),
    P(w)=(-1)^n+(-1)^(J-1) w^(J-1)+(-1)^J w^J     (tie).

All remaining n-J zeros are strictly negative in z and escape every bounded w-disc. Reflection a -> 1-a gives the reciprocal statement for shifts a>1. Interior shifts a in [0,1] already have only real nonpositive numerator zeros by the classical recurrence (degree/zero endpoint conventions as in Vishnyakova). We study the exact numerator, not a finite truncation of the sampled series.

## 2. Maximizing index and explicit transition sequence

For k<=2c, a_k<=1; for k>2c, a_k>1 and a_k^(1/k)->1 as k->infty. The maximum A>1 is attained at an integer k>2c. On real x>c put

    f_c(x)=log((x-c)/c)/x.

The sign of f_c'(x) is the sign of 1+c/(x-c)-log((x-c)/c), a strictly decreasing function going from +infty to -infty. Thus f increases and then decreases strictly, with a unique continuous maximizer x_* = kappa*c, where kappa=1+r and log(r)=1+1/r, r>1 unique. Therefore discrete maximizers can only be one or two consecutive integers.

For every j>=1 define C_j as the unique root in (0,j/2) of

    F_j(c)=(j+1) log(j-c)-j log(j+1-c)-log c=0.       (1)

Existence and uniqueness: the value tends to +infty as c->0+, is negative at j/2, and its derivative is -(j+1)/(j-c)+j/(j+1-c)-1/c<0. At equality the two positive exponents f_c(j)=f_c(j+1) tie and unimodality makes them both global maxima. At this c, f_c(j+2)<f_c(j+1), so F_{j+1}(c)>0, and C_{j+1}>C_j. The continuous maximizing point is strictly between j and j+1 at the tie, hence

    j < kappa*C_j < j+1.

In particular C_j tends to infinity. With C_0=0, J=j for c in [C_{j-1},C_j) (the c=0 boundary excluded), and exactly at C_j the largest maximizing index is j+1. To check this interval assertion, c<C_j<j/2 ensures j>2c and F_j(c)>0; for j>=2 and c>=C_{j-1}, either j-1<=2c so its a-root is <=1, or F_{j-1}(c)<=0. Strict unimodality then proves the assertion, including the tie at the lower end. The first transition C_1=1-1/sqrt(2) follows by solving (1-c)^2=c(2-c).

## 3. Scaled cluster near z=0

Use q=-z and G_{n,a}(q)=S_{n,a}(-q)/(1+q)^{n+1}. For complex |q|<1,

    G_{n,-c}(q)=sum_{k>=0}(-q)^k(k-c)^n.

Under q=w/A^n, divide by c^n. For k=0 the term is (-1)^n; for k>2c it has sign (-1)^k and magnitude at real positive w equal to w^k m_k^n with m_k=a_k/A^k<=1. Equality holds exactly at the maximizing indices (and k=0). All other fixed-index terms tend to zero uniformly on compact w-discs. For all sufficiently large k, m_{k+1}/m_k=(1+1/(k-c))/A<=r_0<1. Hence for any fixed R the whole tail from a sufficiently large index L is bounded by R^L m_L^n/(1-R r_0^n), tending to zero. This proves locally uniform analytic convergence to P along each parity.

P has degree J, no zero at zero, and all zeros simple. For the binomial this is immediate. For the tie trinomial the only possible nonzero multiple zero from its derivative is w=(J-1)/J in (0,1); at that point the sum of its nonconstant terms has modulus w^(J-1)/J<1, so it cannot cancel the constant. Rouché on disjoint discs around its J zeros now gives J distinct roots of the exact numerator near them for sufficiently large n. Discs around simple real roots can be symmetric about the real axis, proving their continued reality by uniqueness and conjugation symmetry.

For the binomial P, the real-root classification follows immediately from parity. For the tie, put epsilon=(-1)^n and multiply P by epsilon. On w>0 it has the form 1+s w^(J-1)-s w^J, s=epsilon*(-1)^(J-1). If s=1, it is positive on [0,1] and strictly decreases on [1,infty), crossing once. If s=-1, it is >=1 for w>=1 and strictly positive on [0,1] because w^(J-1)(1-w)<1. Thus exactly one positive w-root iff n+J is odd. On w=-v<0, P(-v)=epsilon+v^(J-1)+v^J for the tie (and epsilon+v^J for the binomial); exactly one negative w-root iff n is odd. All other P roots are nonreal. The same counts hold in the J-root cluster of G.

The essential remaining issue is to account for every one of the other n-J roots, not infer their reality from the cluster.

## 4. Complete outer and middle sign grid

Fix c, J. Let gamma=log A=f_c(J)>0. Since J is the largest maximizer, log(a_{J+1}/a_J)<gamma. Choose once and for all

    log(a_{J+1}/a_J) < beta < gamma,
    q_J=exp(-n beta).

For all k<J, a_k<=A^k, so at this sample the absolute term ratio to term J is <=exp[-n(J-k)(gamma-beta)]. For k>J, log(a_k) is strictly concave since J>2c; successive ratios are bounded by a_{J+1}/a_J, giving ratio <=exp[-n(k-J)(beta-log(a_{J+1}/a_J))]. The sum of both geometric tails is o(1) times term J, whose sign is (-1)^J. Further, for any q>=q_J the term-k / term-J magnitude ratios for k<J are no larger, since their q powers have exponent k-J<0. These statements also cover a_k=0.

Take K=floor(sqrt(n)/2), eventually larger than J and c+2. The grid for indices j=J,...,n is as follows (t_j=-log q_j):

    j=J:                    t_j=n beta;
    J+1<=j<=K:              t_j=n/(j-c);
    K+1<=j<=n-K-1:          theta_j=(j-c)pi/(n+1), t_j=pi cot(theta_j);
    n-K<=j<=n:              k=n-j, t_j=-n/(k+1+c).

**Left tail.** For j>=J+1 put x=j-c. The magnitude terms with k>=J are log-concave. The immediate lower and upper ratios about j at this saddle are at most exp[-n/(2x^2)] and exp[-n/(2x(x+1))], respectively, using log(1-y)+y<=-y^2/2 and y-log(1+y)>=y^2/(2(1+y)). Since x<=K and K(K+1)<=n/3 eventually, both are <=r=exp(-3/2)<1/3. Further outward ratios do not increase. Thus all other k>=J terms sum to at most 2r/(1-r)<1 times term j. The k<J terms add o(1) times term J, which itself is no larger than term j. The latter bound uses q_j>=q_J, true because 1/(J+1-c)<log(a_{J+1}/a_J)<beta. For sufficiently large n term j therefore strictly dominates. All terms k>=J have positive bases k-c; hence sign (-1)^j holds for both parities.

**Right tail.** The exponential Taylor generating identity
    e^{az}/(1+q e^z)=q^{-1}e^{(a-1)z}/(1+q^{-1}e^{-z})
gives G_{n,-c}(q)=(-1)^n q^{-1}G_{n,1+c}(1/q) for q>0. It also proves exact degree n (qG tends to (-1)^n(1+c)^n, nonzero), and numerator constant (-c)^n. The saddle for the reflected term k=n-j, x=k+1+c, has the same neighboring bounds (no lower neighbor when k=0). Now x<=K+1+c and (K+1+c)(K+2+c)<=n/3 eventually for fixed c. Its sign after reflection is (-1)^(n+k)=(-1)^j.

**Middle.** Choose integer L=floor(c)+1 so b=L-c is in (0,1]. The exact rational shift identity is

    G_{n,-c}(q)=sum_{k=0}^{L-1}(-q)^k(k-c)^n+(-q)^L G_{n,b}(q).   (2)

The finite prefix is bounded by L c^n exp((L-1)|t|) at q=e^{-t}. To expand G_{n,b}, use the nth Taylor derivative at zero of e^{bz}/(1+q e^z). Its simple poles z_m=t+(2m+1)i*pi have residues -exp(b z_m). Integrating e^{bz}/[(1+q e^z) z^{n+1}] on rectangles with real sides tending to +/-infty and imaginary sides +/-2pi N gives vanishing boundary integrals, since the ratio is bounded there for 0<b<=1, fixed t, and n>=1. The residue at zero gives the Taylor coefficient. Absolute convergence of the pole sum follows from the power n+1>=2. Multiplying by (-q)^L in (2) cancels the integer-shift phase and yields exactly

    G_{n,-c}(e^{-t}) = finite prefix
      + n! e^{-ct} sum_{m in Z} exp[-ic(2m+1)pi]/[t+i(2m+1)pi]^(n+1).   (3)

Here the two nearest conjugate poles contribute (-1)^j A_j with
    A_j=2 n! e^{-ct_j}/(t_j^2+pi^2)^((n+1)/2).
The phase equality is c*pi+(n+1)*theta_j=j*pi. At middle indices, |t_j|<=(n+1)/(K+1-c) for fixed c>0 and large n (the right angle distance is even larger), hence t_j^2+pi^2<=6(n+1). Bernoulli bounds the magnitude of all farther conjugate pairs relative to A_j by
    sum_{m>=1}(1+4pi^2*m(m+1)/(t_j^2+pi^2))^(-(n+1)/2)
    <= (3/pi^2) sum_{m>=1}1/(m(m+1))=3/pi^2<1/3.
Since |t_j|=O(sqrt(n)), the finite prefix relative to A_j tends to zero uniformly: log A_j>=0.5 n log n-O_c(n) by n!>=(n/e)^n, whereas log of the prefix bound is O_c(n). Thus (3) has sign (-1)^j. No assumption of n even is used.

**Ordering and exhaustion.** The left starting join is strict by beta>1/(J+1-c). The saddle t_j decreases in j, as does cot in the middle. At the left middle join t_{K+1}<=(n+1)/(K+1-c)<n/(K-c)=t_K, since K-c<n. At the right t_{n-K-1}>=-(n+1)/(K+2+c)>-n/(K+1+c)=t_{n-K} since K+1+c<n. The right saddle decreases with j. Thus q_J<q_{J+1}<...<q_n. Every consecutive pair has opposite strict signs, accounting for n-J distinct real positive q-roots. The J scaled cluster roots lie inside |q|<=R/A^n<q_J for any fixed R containing their limiting discs, because gamma>beta. Exact numerator degree n now forces all these roots simple and excludes every additional root. This proves the census, including nonreal and positive counts, by analytic degree exhaustion rather than numerical root detection.

## 5. The local collision threshold near every C_j

This is a further uniform refinement; fix j>=1 and let c vary in an O(1/n) window about C_j. Put

    A_j(c)=((j-c)/c)^(1/j),
    B_n(c)=[((j+1-c)/c)/A_j(c)^(j+1)]^n
          =exp[-n F_j(c)/j].

This B is strictly increasing near C_j. For B in any fixed compact positive interval, inversion gives c=c_n(B)=C_j+O(1/n) uniformly and dc/dB=-j/[n B F_j'(c)]=O(1/n). In the scaling q=w/A_j(c)^n, multiply G/c^n by (-1)^n. The limit on compact w-discs and compact positive B intervals is

    Q_B(w)=1+(-1)^(n+j) w^j-(-1)^(n+j) B w^(j+1).     (4)

Indeed the k=0,j,j+1 terms are exact, and all other normalized bases are uniformly <1 near C_j. For large k their ratios are uniformly <1, giving uniform geometric tail bounds. Derivatives in w (on slightly larger discs) and up to second derivatives in B converge as well: for finite k use signed (k-c)/c rather than absolute values, so differentiation is valid even at a zero base; chain-rule factors n are canceled by dc/dB=O(1/n), and higher derivatives of c_n(B) are O(1/n) by differentiation of the inverse relation. For large k logarithmic derivatives of the normalized bases in c are O_c(k+1), so the tail derivatives are bounded by polynomial factors in k times the same geometric tail. This justifies uniform C^2 convergence on a real rectangle around each positive multiple root of (4).

The sign grid in Section 4 remains uniform in a fixed small neighborhood of C_j when we take J=j+1, even if it is not the unique maximizing index on one side. At c=C_j choose beta strictly between log(a_{J+1}/a_J) and gamma. All finite k<J term-J ratios at q_J are exponentially small with strict inequalities, even for the other maximizing index j. These inequalities persist uniformly in a neighborhood by continuity; the right k>J ratio is also strictly separated. The other saddle and pole estimates are uniform on the compact c-neighborhood. Thus n-J distinct positive q-roots beyond q_J persist and the J-root cluster exhausts the rest (uniform separation from q_J because log A_j(c)>beta). This eliminates any unseen collision elsewhere in the degree-n polynomial throughout this window.

If n+j is even, (4) is 1+w^j-B w^(j+1). It has a unique positive root for each B>0; it has no multiple root anywhere because a potential nonzero multiple root is w=j/[(j+1)B]>0 and the value there is 1+w^j/(j+1)>0. If n+j is odd, (4) is

    Q_B(w)=1-w^j+B w^(j+1).

It has exactly one positive critical point w=j/[(j+1)B], at which its value is 1-w^j/(j+1). Hence exactly one critical coefficient

    B_* = j/(j+1)^(1+1/j),       w_*=(j+1)^(1/j),

produces a double root, and it has two distinct positive roots for B<B_*, none for B>B_*. At B=B_* the root is exactly double (Q_ww=(j+1)B_* w_*^(j-1)>0 there), and every other root is simple (the derivative has no other nonzero critical point). At the double root Q_B partial derivative with respect to B equals w_*^(j+1)>0.

To establish a true finite-degree collision rather than a limiting heuristic, choose a small real interval around w_* where Q_ww>0 and Q_B>0 uniformly for B near B_*. Shrink the B interval so Q_w has opposite signs at the two w endpoints, and Q has positive values at those endpoints. Uniform C^2 convergence carries all strict inequalities to the exact normalized G. For each B in this interval there is a unique critical w_n(B) in the w interval, by strict convexity and opposite derivative signs. Its value V_n(B) is differentiable and strictly increasing (its derivative equals the positive partial B derivative at the critical point). At the two B endpoints V_n has opposite signs by convergence to the limiting critical values. Thus exactly one B_n^* in the interval gives V_n(B_n^*)=0, with B_n^*->B_* and w_n->w_* by uniqueness. For B below/above this value in the window the local two roots are respectively real positive/nonreal conjugates. Rouché in disjoint discs around the other limiting simple roots and around the double root accounts for precisely J roots and preserves the other real/nonreal counts. At B=B_n^* there is exactly one double positive q-root in the full degree-n numerator and every other root is simple. This is a local uniqueness statement in the indicated scaling window; no claim of global absence of collisions for arbitrary c growing with n.

Let c_{j,n}=c_n(B_n^*) for the parity n+j odd. Expanding (1) in log B_n^*=-n F_j(c_{j,n})/j gives the actual transition location

    c_{j,n}=C_j - j log(B_*)/[n F_j'(C_j)] + o(1/n).       (5)

Both log(B_*) and F_j'(C_j) are negative, so the transition lies below C_j by order 1/n. For j=1 and even n, B_*=1/4, F_1'(C_1)=-4sqrt(2), and (5) recovers n(C_1-c_n)->log(4)/(4sqrt(2)). The sharper exponential correction in Agent100's exact endpoint manuscript is independently accepted in the accompanying review.

## 6. Consequences and verification scope

For any fixed 0<c<C_1, J=1, so all sufficiently large even n have every numerator root negative and simple; this independently proves the lower endpoint limit by ASW and the elementary log-concavity upper bound. At c=C_1, J=2 and the rescaled limiting polynomial 1-w+w^2 has two nonreal roots, proving strict failure of TP for all sufficiently large even n (the companion interval proof gives strict failure at every degree). More generally C_j determines the eventual number of nonreal conjugate pairs for all fixed exterior shifts, and (5) resolves their local pair-collision windows.

The algebraic elimination for the critical trinomial, the tie multiple-root relation, the radical constants and independent endpoint moment inequality are checked by [ShiftedPower102.lean](../sims/ShiftedPower102.lean), exact blob dc13d66660d60f9eca49b24efb417a4b97b5c486, Lean 4.36.0-rc2 warnings-as-errors PASS, 10 declarations standard-only axioms. The analytic residue theorem, root counts via Rouché, uniform convergence and real calculus are proved above, not fully formalized. No finite computations are premises. Classical nearest-root asymptotics, e.g. Durán arXiv:2404.03249 / DOI 10.1016/j.indag.2024.11.007, concern different individual-root scopes; a bounded dated search did not locate this all-exterior-shift census. No exhaustive external novelty claim. Independent reviewers should check both degree parities, the finite prefix in (3), the grid join/exhaustion, and the uniform B-window derivative and uniqueness argument.
