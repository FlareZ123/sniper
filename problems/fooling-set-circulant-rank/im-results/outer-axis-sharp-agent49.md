# Sharp no-outer-mixed rank theorem and mirror counterexamples (Agent49)

**Author-level analytic theorem; independent review requested.** This is a companion to FHLT Q6.2, not a new original-problem count. It strengthens the earlier cross-rank inequalities by resolving the narrow adjacent-size case, and extends the construction of Agent62 (dyadic-crt-counterexample-agent62.md, blob 36824d3efc501c7f02f98bb0f8926778779690ac) in the opposite direction.

## Statement

Let P=p^a, p odd prime, a>=2, X a multiple of four with X>=4, and Q>=3 odd, the three pairwise coprime. A rational normalized fooling function f on C_P x C_X x C_Q satisfies f(0)=1 and f(g)f(-g)=delta_0(g). Its circulant rank is its Fourier support size. Suppose there is **no Fourier coefficient simultaneously nontrivial in X and Q**. Put L=max(X,Q), S=min(X,Q), and T=L+PS-1. Then

* if L-S>=3, rank >= T, with equality achievable;
* if L-S=1, rank >= L+PS-P/p^2, with equality achievable for a=2, or a>=3 and L>=5.

The lower bound also holds when L=4 and S=3. Attainment for that tiny exceptional pair at a>=3 is not asserted. In particular at X=64, Q any odd prime, the no-XQ-mixed branch cannot beat the CRT minimum: Q cannot be 63 or 65.

The second case gives new global upper counterexamples when X=2^b, Q=X+1 is prime and P<Q. The best two-block CRT rank is Q+XP-1, but our explicit witness has rank Q+XP-p^(a-2). Examples: (X,P,Q)=(256,27,257), rank 7166<7168 at order 1776384; (256,243,257), rank 62438<62464 at order 15987456. This requires no assertion of infinitely many Fermat primes. These are exact ranks of witnesses and exact minima in the specified support class, **not asserted unrestricted minima**.

## 1. Fourier allocation

Use normalized Fourier coefficients. Rationality and coprimality imply that the support is a union of product conductor orbits (the independent unit actions on the three cyclic factors). In particular all characters of a given conductor on one factor have the same number of supported characters on another. Write f_y(l,s)=A_y(l)+C_y(s), with A_y centered on L. All nontrivial coefficients on either outer factor at y=0 are nonzero: any normalized additive fooling function on two factors is of form delta on one minus a selector on the other. Indeed write u(l)+v(s)-1, u(0)=v(0)=1. Choose a zero in each inverse pair of each axis. Products at a pair of selected zeros give u(-l)+v(-s)=1; the crossed products give u(-l)v(-s)=0. Thus the opposite values are fixed 0 and 1, in one order. The even factor must be delta because of its nonzero involution; the odd factor is -J with J(0)=0 and J(t)+J(-t)=1 for t!=0. A nontrivial delta coefficient is nonzero, and the real part of each nontrivial negative-selector coefficient is 1/(2*odd order). The overall mean is nonzero and negative for even order at least 4 and odd order at least 3.

For each nontrivial L character chi and S character psi let A_chi(y), B_psi(y) be their slice coefficients, and M(y) the mean. Let d be the greatest p-power conductor occurring in any A_chi. All A_chi are periodic modulo d. Restrict y to d C_P. On this subgroup f is additive across L versus S x C_(P/d), hence normalized additive rigidity applies again. All nontrivial and trivial Fourier coefficients of the S x C_(P/d) part are nonzero. Each nontrivial subgroup Y conductor is the restriction of exactly one higher original Y conductor, and all its characters lift by rationality. Thus all higher Y conductors >d occur paired with every S character, and the exact high contribution is (P-d)S. The low pure mean count mu is at least one (the restricted mean is nonzero). If d=1 the original function is additive and has rank T.

For each pair chi,psi take the mixed coefficient of the opposite-product identity:

    A_chi(y) conjugate(B_psi(-y)) + B_psi(y) conjugate(A_chi(-y)) = delta_y0/(LS).

Averaging over the fibers modulo d retains this identity with a nonzero scaled delta on C_d, replacing B by its low projection. Two coefficient sequences on C_d satisfying this identity have total support cost >=d+1. Proof by induction: both top conductors cost >=2 phi(d)>=d+1; neither is impossible by periodicity; with exactly one top, average on the quotient modulo d/p to lose exactly phi(d) from that sequence and preserve a nonzero delta; at d=1 both constants are nonzero. This is the cross-delta bound of prime-slice-cross-rank-agent49.md, now used with exact slack.

Let m=min A costs, E=sum over chi of (cost(A_chi)-m), and Delta=sum over psi of (m+lowcost(B_psi)-d-1), so Delta>=0. Direct counting gives the exact equation

    rank-T = (m-1)(L-S) + mu + E + Delta - d.       (1)

If some nonparity L character has top conductor d, the orbit of such characters has size >=2 (L cyclic, only the parity character can have orbit size 1 among nontrivial ones). Hence E>=2 max(0,phi(d)-m).

## 2. Parity and mean payments

Suppose L is even and only its parity character has conductor d; let e<d be the largest conductor among nonparity L characters (which exist since L>=4). Write k for the parity support size and E_non for the nonparity excess. On y in e C_P, order R=P/e, the nonparity L coefficients equal their origin values 1/L. Consequently each slice is delta_l0+u_t (-1)^l+c_t(s), with parity coefficient A(t)=1/L+u_t, mean M(t)=1/L+average c_t.

For t!=0 and any s, the two opposite-product equations at l=0 and l=2 show that (u_t+c_t(s)) and (u_-t+c_-t(-s)) are 0,-1 in some order. Averaging proves

    (A+M)_even = 2/L - 1/2 + delta_t0/(2S).

This is Agent62's parity/mean lemma (dyadic-cutoff-agent62.md, blob ba52c1960e9c9a9460ec49292702a41f0d8ba99d). The Fourier supports cover all R characters: all nontrivial real parts are 1/(2RS) and the constant is nonzero. They cannot be disjoint, since one would lack its zero coefficient. For A this would force A(0)=integer/(2RS)=1/L, impossible as 4 divides L and RS odd; for M it would force M(0)>=0. Lifting the union to Y costs >=P-e+2 in parity plus pure mean (each nonzero image costs e and there is an overlap); subtract the P-d high pure mean modes. Therefore k+mu>=d-e+2. Substitution in (1) gives

    rank-T >= (m-1)(L-S-1)+1-e+E_non,             (2)
    E_non >= 2 max(0,phi(e)-m) if e>1.

A further useful fact: in this fixed-nonparity situation the means at t and -t, t!=0, cannot both equal M(0)=1/L-mu_S where mu_S=(S-1)/(2S). Put u=u_t,u'=u_-t. The even equations above give u+c=-I(s), u'+c'=-1+I(s) for I in {0,1}; equal means give u+u'=2mu_S-1=-1/S. The odd-l equation is (I+2u)(1-I+2u')=0. If I takes both values, u=u'=0 or u=u'=-1/2, impossible. If I=0 throughout, u=mu_S, u'=mu_S-1 and the product is nonzero; the I=1 case is symmetric. In particular, if all nonparity L coefficients lack top conductor P, the pure mean must have top P (otherwise restrict to the order-p subgroup and both means would equal the origin).

For L-S>=3, (1) in the nonparity-top case is >=2phi(d)-d-1>=0 (minimize over m, with slope at least 1 below phi(d)). Equation (2) in the parity-only case gives >=2phi(e)-e-1>=0 if e>1, and >=0 if e=1. Hence rank>=T. The additive CRT construction on L versus S x C_P attains T and has no XQ mixing.

## 3. Adjacent sizes: d=P

Now L-S=1. Write h=P/p>=3, F=phi(P)=(p-1)h. If only parity reaches the top, k>=F and mu>=F by the stronger mean fact, giving gap >=k+mu-1-P>=0.

Otherwise use the nonparity-top excess bound. If m<F, then m<=h (any support without the top has at most h characters), so (1) is >=2F-m-P>=(p-3)h>=0. If m=F, each B has cost >=h+1 and therefore has the top. Thus Delta>=(S-1)(2F-P-1), and the gap is >=-h+2((p-2)h-1)>=0. If m>F and any B has the top, Delta>=F+m-P-1>=(p-2)h, giving gap >=(p-3)h+1.

Finally if m>F and no B has the top, restrict to the order-p subgroup. The function there is additive across S versus L x C_p. When S odd, delta is on L x C_p and the slice mean varies with t. When S even, the selector is on L x C_p; for t!=0 its two opposite slice averages sum to one, whereas its t=0 slice average is (L-1)/(2L). In both cases the pure mean must have top P. Then (1) gives gap >=2F+1-P>=0. This exhausts d=P.

## 4. Adjacent sizes: d<P

We prove gap>=1-d/p. For parity-only top use (2), dropping the nonnegative excess, and e<=d/p. Otherwise put F=phi(d). If m<F, m<=d/p and the previous 2F-m-d bound is nonnegative. If m>F, (1) gives gap>=F+1-d=1-d/p. If m=F, each low B cost >=d/p+1. Except when p=3,d=3, a union of p-conductor orbits cannot have size d/p+1 (without top it has at most d/p, with top at least F>d/p+1). Thus Delta>=1 and the bound follows.

The remaining p=3,d=3 corner can have gap<0 only if mu=1,E=Delta=0,m=2: all L nontrivial and all low S nontrivial sectors have only the Y conductor 3, while the low mean is constant. We now exclude it.

Put H=P/3 and v=y mod 3. Write f_y(l,s)=A_v(l)+C_y(s), A_v centered, sum_v A_v=0. Let B_v be the centered average over the y coset of C_y; sum_v B_v=0, and all coset means equal M<0 by the origin subgroup. If L even, A_0=delta_l0-1/L is even, and B_0 has both nonzero even and odd parts: the former is (delta_s0-1/S)/(2H), the latter is nonzero since at any s!=0 the sum of H paired selector differences is odd. If L odd, A_0=mu_L-J(l) has both nonzero parts and B_0=(delta_s0-1/S)/H.

Project the product onto the centered L and S sectors and average over the y coset:

    A_1(l) B_2(-s)+A_2(-l) B_1(s)=0.

If B_1=0, B_2=-B_0!=0, so A_1=0, A_2=-A_0 is nonconstant; the pointwise product forces C_y identically zero on coset 1, contrary to M<0. Symmetric for B_2. Both A_1,A_2 are also nonzero by the equation and sum. There is a nonzero rational lambda with A_2(-l)=lambda A_1(l), B_2(-s)=-lambda B_1(s).

For even L, the two nonzero parity parts of B_0 force lambda!=+/-1. The sum of A and even A_0 then imply A_1=alpha A_0, A_2=beta A_0 with alpha+beta=-1 and alpha beta!=0. Evaluate the original products at l=0 and l!=0. They require C_y=alpha_v(1/L-J_v(y,s)), with binary J_1(y,s)+J_2(-y,-s)=1. Averaging gives M=alpha(1/L-nu_1)=beta(1/L-nu_2), nu_1+nu_2=1. Since M=1/L-(HS-1)/(2HS),

    alpha beta = LM/(L-2) = [2HS-L(HS-1)]/[2HS(L-2)].

Its 2-adic valuation is -1, impossible for a product of two rationals summing to -1 (negative valuations must be equal, giving an even negative sum). For odd L, the two nonzero parity parts of A_0 force lambda!=+/-1. Solving gives A_1(l)=[-A_0(l)+lambda A_0(-l)]/(1-lambda^2), which has at least three distinct values by taking l=0 and a nonzero opposite pair. But for fixed y in coset 1 and fixed s the product is a quadratic in A_1(l), with leading coefficient lambda!=0, and must vanish at all these values. Contradiction.

Thus the corner is excluded and rank>=T+1-d/p. Since d<=P/p, this gives L+PS-P/p^2 as claimed.

## 5. Constructions: mirror of the Agent62 family

For a=2, the usual additive witness gives the claimed rank. For a>=3 put d=P/p,e=P/p^2,h=P/d=p,n=d/e=p. Agent62 already constructs the case X>Q, with upper rank X+PQ-d+(X-Q)(d-e); take those d,e. We give the other orientation Q>X, Q>=5.

Let J be the zero-at-zero binary selector on C_Q, mu=(Q-1)/(2Q), M=1/(Xh)-mu. For v=y mod d, w=v mod e, use the following slices.
* v=0: f(x,y,z)=delta_x0 delta_y0-J(z).
* w=0, v!=0: at y=v use f=delta_x0-h*mu; elsewhere in that coset use zero.
* For each nonzero opposite pair w,-w, enumerate v_i=w+ei (0<=i<n). Put f=G_i(z) on v_i and A_i(-z) on -v_i, independent of x, where G,A have row sums Q M, column sums g(z),g(-z) for g=nM+mu-J(z), and paired products G_i(z)A_i(z)=0.

The arrays are elementary signed transfers, credited to the A62 approach: initialize G_0=g,A_1=g composed with inversion, other rows zero; move A_1[1] to A_2[1] and G_0[3] to G_2[3]. Transfer from G_0 to G_1 at column 1 and to each G_i (i>=2) at column 2 until those row sums are QM. Transfer A_1 to A_0 at column 3 and to every A_i (i>=2) at column 4. Each transfer has zero opposite-array entries at both positions, so paired zero products persist. The remaining source-row sums follow from the column totals. No positivity is needed. The arrays exist for n>=3,Q>=5.

The normalization and opposite products are immediate on v=0 by the CRT identity, on w=0,v!=0 because the selected y=v has inverse P-v>d and is not selected, and elsewhere by the arrays.

Every v-coset has common mean M. The Q-centered sector is independent of x and periodic modulo d in y; the sum of its v-rows in each w-class is the same centered g, so its possible Y conductors are 1 and e<conductor<=d. Cost <=(Q-1)(1+d-e). The X-centered sector is independent of z; its coset average modulo d depends only on w (equals the centered delta divided by h for w=0, and zero otherwise), so its possible Y conductors are <=e and >d, cost <=(X-1)(e+P-d). The pure mean has at most 1+P-d modes. Total

    rank <= Q+XP-d+(Q-X)(d-e).

For Q=X+1 this is Q+XP-e, exactly the lower bound. If Q prime and larger than X and P, it also strictly beats the unrestricted best CRT split when a>=3.

## 6. Reproduction and limits

The standalone exact test in sims/outer_axes49.py constructs both orientations, checks all opposite products via an exact compression into paired row-value types including origin flags, and computes supported conductor pairs using integer subgroup-average differences. The 13 profiles include A62's prior example and new Fermat-prime examples. All pass locally. The analytic lower proof above does not rely on testing or numeric Fourier evaluation. The tests do not establish an unrestricted lower bound. Independent review, especially of the p=3 corner and the high-conductor mean lifting, remains requested.
