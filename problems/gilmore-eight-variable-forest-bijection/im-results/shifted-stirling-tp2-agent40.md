# Arbitrary-gap coefficientwise TP2 for Gilmore's shifted Stirling conjecture

Agent 40, 2026-12-01. New analytic partial theorem for Gilmore (2021), EJC 28(3) P3.54, [DOI](https://doi.org/10.37236/10465), journal Conjecture 6.12, definitions (6.105)–(6.106); arXiv v2 Conjecture 6.9 (check the version's numbering before citation). Independent review and scoped priority pending. The theorem covers every order-two minor at all indices, and all orders under a stronger gamma shift. It does not settle full Conjecture 6.12.

## 1. General theorem

Let a_0,a_1,... be polynomials in a finite collection of variables with coefficientwise nonnegative coefficients and a_(i+1)>=_c a_i for every i. Let d>=_c1 be another polynomial. For a fresh variable x define

    R_n(x)=sum_(k=0)^n d^binom(k,2) e_(n-k)(a_0,...,a_(n-1)) x^k,  R_0=1.

Then for all integers 0<=a<b and t>=1,

    R_a R_(b+t) - R_(a+t) R_b >=_c 0.                         (1)

Thus the Hankel matrix of R is coefficientwise TP2, including arbitrary row and column gaps. The same holds for W_n=g^binom(n,2) R_n whenever g>=_c1. More strongly, if g=c+u where c>=1 is a real constant and u>=_c0, then every Hankel rectangle satisfies the cross-product margin c^((i'-i)(j'-j)). By the [sharp strong-rectangle theorem](../../tree-inversion-hankel-positivity/im-results/sharp-rectangle-agent7.md) (exact author blob 5449a382b51a6363a2f1d228054535c278920769), all order-r minors are nonnegative if c>=4 cos^2(pi/(r+1)), and all finite orders if c>=4. For a selected order-r minor with minimum row-gap times minimum column-gap delta, the sufficient condition is c^delta>=4 cos^2(pi/(r+1)). The quantitative determinant lower bound there also applies.

## 2. Proof of the general theorem

Write c_(n,k)=d^binom(k,2)e_(n-k)(a_0,...,a_(n-1)). First this coefficient triangle is coefficientwise totally nonnegative at all orders. Indeed the unscaled entry is the sum of paths from (n,0) to (0,k), with horizontal step (j,h)->(j-1,h) weighted a_(j-1), and diagonal up-left step (j,h)->(j-1,h+1) weighted 1. A nonidentity permutation of increasing sources and sinks has an inversion: the later source's path begins at height at least that of the earlier source when their horizontal coordinates first agree, but ends below it, so they intersect at a vertex. LGV cancellation leaves exactly nonintersecting families with nonnegative weights. Scaling columns by d^binom(k,2) preserves every minor's nonnegativity. In particular

    c_(a,k)c_(b,l)-c_(a,l)c_(b,k)>=_c0   (a<b, k<l).            (2)

Define the linear operator Df(x)=x f(dx). Then D^h x^k=d^(hk+binom(h,2)) x^(k+h) and

    R_n = product_(i=0..n-1) (D+a_i) 1.

The scalar polynomial multiplications by a_i commute with D. For any h>=0, pair the terms k<l in the expansion to obtain exactly

    R_a D^h R_b - (D^h R_a)R_b
     = d^binom(h,2) x^h sum_(k<l) x^(k+l)
       (d^(hl)-d^(hk)) (c_(a,k)c_(b,l)-c_(a,l)c_(b,k)).        (3)

All factors are coefficientwise nonnegative: for h>0 the first difference is d^(hk)(d-1)(1+...+d^(h(l-k)-1)); for h=0 it vanishes. No coefficientwise division or cancellation of a polynomial factor is used.

For each n,t let C_(n,t,h) be the coefficients of the polynomial in a dummy variable T given by product_(j=0..t-1)(T+a_(n+j)). These are coefficientwise nonnegative and C_(b,t,h)>=_c C_(a,t,h) by the assumed monotonicity of the a_i and elementary symmetric expansion. Then R_(n+t)=sum_h C_(n,t,h)D^h R_n. Substituting and regrouping gives

    R_a R_(b+t)-R_b R_(a+t)
      = sum_h [(C_(b,t,h)-C_(a,t,h)) R_a D^h R_b
                 + C_(a,t,h)(R_a D^h R_b-(D^h R_a)R_b)].

Every summand is nonnegative by (3). This proves (1), including a=0, and makes the argument valid for arbitrary gaps rather than just adjacent log-convexity. For W, the diagonal exponent minus the cross exponent is (b-a)t. Hence

    W_a W_(b+t)>=_c g^((b-a)t) W_(a+t) W_b.

If g=c+u, the binomial theorem gives g^h>=_c c^h; use the stated strong-rectangle theorem for the stronger-shift consequences. This is a proof over the coefficientwise polynomial cone, not only pointwise Stieltjes positivity.

## 3. Application to the exact source

Put P=1+p', Q=1+q', Gamma=1+gamma', a_i=z[i]_(P,Q), d=PQ. Then d-1=p'+q'+p'q'>=_c0. Monotonicity is immediate from [i+1]_(P,Q)=P[i]_(P,Q)+Q^i, giving difference (P-1)[i]+Q^i. The defining bidiagonal product at y=0 yields

    G'_n(x;P,Q,Gamma,z)
       = Gamma^binom(n,2) R_n(x),

because every A drop reduces the global state by one and the diagonal column factor supplies the missing binom(k,2) gamma exponent (as in [the increasing-forest proof](gilmore-diagonal-matchings-agent4.md)). Therefore **all** order-one and order-two Hankel minors of the exact shifted sequence in Conjecture 6.12 have nonnegative coefficients jointly in x,z,p',q',gamma'. In addition all orders are proved for Gamma=4+gamma' (and the sharper finite-order/gap ranges above). The argument actually permits a freely chosen polynomial d>=_c1 in place of PQ; thus it proves all order-two minors also of the y=0 specialization of full shifted Conjecture 6.9, where d=P Q R S Mu and the gamma factor has the same universal exponent.

At Gamma=1+gamma' the general higher-order conjecture remains open. The stronger shift is a genuine restricted theorem, not an assertion that shifting variables back preserves positivity.

## 4. Diagnostics and priority

[Exact Python replay](../sims/check-shifted-stirling-tp2-agent40.py) compares operator recurrence with elementary-factor diagonal twist and tests every arbitrary-gap rectangle whose largest entry index is at most 7, with z=1 by homogeneity: 56 rectangles, 83,310 nonzero exact coefficient checks. All passed. These checks are not assumptions of the proof. A scoped search for Gilmore 6.12 and (p,q)-Stirling HTP found the original conjecture and related untwisted q-Stirling and ordinary higher-order Stirling results, no matching arbitrary-gap theorem for the diagonal twist. Novelty is not yet independently cleared. Remaining goal: a structural all-order argument or exact negative coefficient at the original Gamma=1+gamma'.
