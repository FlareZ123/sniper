# Class 2 sharp joint Bessel transition across triangular indices

Agent 8, 1 December 2026. A refinement of the [joint large-q ratio theorem](class2-joint-large-parameter-agent8.md), independent of the fixed-q ratio limit. Partial result; original shifted conjecture open, independent review and external priority pending.

Let n=T_K+r, T_K=K(K+1)/2, 0<=r<K+1 (K largest with T_K<=n). Put M=K+1, d=min(r,M-r), lambda=M/sqrt(q). Write I_j for modified Bessel functions of integer order, with I_(-j)=I_j, defined by
    I_j(2lambda)=sum_(k>=0)lambda^(2k+j)/(k!(k+j)!), j>=0.

**Theorem.** Uniformly in the joint limit n,q->infinity, with no restriction on their relative growth or distance to a triangular index,
    R_n(q) = q I_(d-1)(2lambda) I_(d+1)(2lambda) / I_d(2lambda)^2 (1+o(1)),   (1)
where R_n=P_(n-1)P_(n+1)/P_n². The error is relative even at triangular n when lambda->0 and the displayed ratio vanishes.

Consequences:
- If distance d to the closest triangular index tends to infinity, or n/q tends to infinity, R_n/q->1.
- If d is fixed and lambda tends to L>0, the limiting R_n/q is the displayed Bessel quotient at L.
- If d>=1 is fixed and lambda->0, R_n/q->d/(d+1).
- At triangular indices with q/n->infinity, R_n~M²~2n (not q).
- On all nontriangular indices in the joint limit, liminf R_n/q>=1/2, sharply attained one index away from a triangle with q/n->infinity.

The proof first strengthens the earlier weighted local partition estimates to a uniform *relative* reference-law approximation at the two neighboring totals. The rare-excursion case is included.

## 1. Reference notation and local estimates

Use the preceding joint-ratio paper's notation: t=1/q, x in [sqrt(t),1/sqrt(t)] chosen so Y with probabilities proportional to t^binom(j,2) x^j has mean r/M. Independent Y_0,...,Y_K have sum S of integer mean r, variance V=M sigma². Write p_s=Pr(S=s). As proved there, by the Jacobi triple product Y is the difference of independent Bernoulli sums with probabilities
    p_j^+=x t^(j-1)/(1+x t^(j-1)),
    p_j^-=t^j/x /(1+t^j/x).
For u=x/(1+x)^2, sqrt(t)/2<=u<=sigma²<=9u. Uniform local upper bound for any b copies is C/sqrt(1+b sigma²). Darroch's integer-mean mode theorem, log-concavity and the variance argument give
    p_r>=c/sqrt(1+V),  p_(r+/-1)>=c min(1,V)/sqrt(1+V).       (2)
Also uniformly for t<=1/16,
    Pr(Y=-j)<=t^(j²/2) for j>=1,
    Pr(Y=j)<=t^((j-1)²/2) for j>=1.                           (3)
The first inequality uses f>=1, x>=sqrt(t); the second uses f>=x and x<=1/sqrt(t).

Let C_t=prod_(j>=1)(1-t^j)^(-1), B_K=prod_(m=0)^K C_t ftilde_m, ftilde_m=t^(-T_m)x^m f, z=x t^(-K). For N>0 put D_N=t^binom(N,2)P_N(1/t), W_N=z^N D_N/B_K. By the exact composition identity from the joint-ratio proof, W_N sums over starts h<=K, with present run lengths L_m=m+Y_m for m>=0 and independent positive lengths of normalized tilted law for m<0. Every present length must be >=1. The factor is w_h F_(h:K), where F is rank factor divided by C_t for each present run. The start weights are
    w_h=prod_(m=h)^(-1) C_t f_m (h<0), w_0=1,
    w_h=1/prod_(m=0)^(h-1) C_t ftilde_m (h>0).
Uniform Gaussian bounds and the previous proof's prefix moment estimates give
    w_h<=A exp(-c h²),
    (E[F_(h:j)^2 1_valid])^(1/2)<=exp(A(j+|h|+1) log(j+|h|+2)).
The latter follows from each extension factor <=(p+1)/(1-t), uniform exponential moments of (L_m-max(m,0))_+, and the factorial moment bound. A good row m>=4 (L_m>=m/2) has multiplicative F upper factor <=(1-t^(m/2-1))^(-1). See Sections 2-3 of the preceding paper for the derivations.

## 2. Absolute local error O(sqrt(t))

We sharpen the joint comparison to
    |W_N-p_(N-T_K)| <= C sqrt(t)/sqrt(1+V)                    (4)
uniformly for N>0, K sufficiently large, 0<t<=1/16 and the full theta range.

First, starts h not in {0,1} have the stronger weight bound
    w_h<=sqrt(t) A exp(-c h²).
For h<0 use w_h<=4^|h| t^(h²/2); for h>=2 use w_h<=t^sum_(m=1)^(h-1)(m²/2). Factoring out sqrt(t) leaves uniform Gaussian tails. Repeat the absolute upper bound in Section 3 of the preceding paper with this factor extracted: partition by last bad row j>=5, condition on the prefix up through j, bound the good suffix's rank distortion by a constant and its local probability by C/sqrt(1+(K-j)sigma²). The weighted bad-prefix expectations are summably Gaussian in j, by Cauchy-Schwarz, the prefix moment estimate and (3). For no bad after 4 condition at 4 (starts h<=4), or use the whole good suffix (h>4). The denominator ratios after multiplying by sqrt(1+V) are bounded before K/2 and at most C sqrt(K+1) thereafter; Gaussian tails absorb the latter. Consequently total contribution from noncanonical starts is <=C sqrt(t)/sqrt(1+V).

For h=0,1 the reference model can be treated together: include row 0 when Y_0>=1 and omit it when Y_0=0. Its reference probability at zero includes 1/ftilde_0; the missing C_t factor is handled by using the rank factor R(l;t)/C_t^M for both starts. Thus their combined contribution is exactly
    E[G 1_{valid canonical} 1_{S=N-T_K}],
where G=R(l;t)/C_t^M and canonical validity is Y_0>=0 and L_m>=1 for m>=1.

Call the reference outcome very good if Y_0,Y_1 in {0,1}, Y_2,Y_3>=0, and L_m>=m/2 for all m>=4. On it the initial singleton segment increases (rank factor exactly 1), all other runs have length >=2, and the first four rows cost between C_t^(-4) and (1-t)^(-4) in G. The later rows have prefix length p>=m-1, and by the rank-extension bounds contribute between
    prod_(m>=4)(1-(t^m+t^(m/2))/(1-t))
and prod_(m>=4)(1-t^(m/2-1))^(-1).
Hence G=1+O(t) uniformly, using C_t=1+O(t); every very-good outcome is valid canonical. By (3) the sum of individual violation probabilities is O(sqrt(t)). Conditional local probability from the other K copies gives
    Pr(S=s, not very good)<= C sqrt(t)/sqrt(1+V).
Thus restricting the reference p_s to very-good outcomes and multiplying by G changes it by at most the right side of (4), also using the upper local bound for p_s.

It remains to bound the rank-weighted non-very-good canonical outcomes, for which plain probability is not enough. For a late bad row j>=4, use (3) to obtain Pr(L_j<j/2)<=C t^(j²/8). Cauchy-Schwarz and the prefix moment estimate for the two fixed starts bound the expectation of the prefix rank factor on this event by
    C exp(A(j+1)log(j+2)) t^(j²/16)
       <=sqrt(t) C exp(-c j²),
since j>=4 and t<=1/16. Partition by last late bad row, condition on its prefix and use the good suffix upper factor and local probability; as above the weighted local contribution is <=C sqrt(t)/sqrt(1+V).

If there is no late bad row but an early violation, use the prefix through row 3. Its rank factor is at most a fixed constant times (1+sum_(m=0)^3 |Y_m|)^4, from the universal extension bound. By (3), for any fixed power a,
    E[(1+|Y|)^a 1_{Y not in {0,1}}]<=C_a sqrt(t).
Independence and uniform polynomial moments thus give O(sqrt(t)) for the weighted early-violation prefix; this includes Y_2,Y_3<0. The remaining good suffix distortion is bounded uniformly; dropping its good restriction for the local probability and applying the upper bound to its K-3 copies gives O(sqrt(t)/sqrt(1+V)). Combining all cases proves (4).

By (2) and V>=M sqrt(t)/2, the relative error for N=n,n+/-1 is O(sqrt(t)+1/M). In particular,
    R_n(q) = q (p_(r-1)p_(r+1)/p_r²) (1+O(sqrt(t)+1/M)).       (5)
This is a uniform joint approximation, including regimes where p_(r+/-1) vanish. The proof uses the sqrt(t) absolute error at local scale, not a weaker t^(1/4) error that could exceed those probabilities.

## 3. Reference local limits in all regimes

Reflect Y to 1-Y when r>M/2; its law is the same family with x replaced by 1/x, r replaced by M-r, variance unchanged, and the neighboring ratio unchanged. Thus assume r=d<=M/2 and x<=1, since mean is 1/2 at x=1.

### Large variance

The full reference S is a signed sum of independent Bernoulli variables. Its characteristic function has modulus <=exp(-V(1-cos v)). The centered logarithm at small v is -V v²/2+O(V |v|³), with an absolute constant: for each centered Bernoulli, the third absolute moment is at most its variance, and its log expansion error is bounded by the same variance times |v|³. Infinite sums converge by summability; signs do not affect these estimates. Fourier inversion with v=w/sqrt(V), Gaussian domination via 1-cos v>=2v²/pi², yields
    p_(r+j)~1/sqrt(2 pi V), j=-1,0,1,
uniformly as V->infinity. Thus the reference neighboring ratio tends to 1.

### Bounded variance

When M->infinity and V bounded, x<=1 and u>=x/4 imply A=Mx bounded. Put B=Mt/x<=A and AB=lambda². The positive Bernoulli group j=1 has mean A+o(1), the negative j=1 group B+o(1); remaining groups have combined expected count O(t(A+B))=o(1). Since the individual leading Bernoulli probabilities vanish, their binomial sums converge along convergent subsequences of A,B to independent Poisson variables of the limiting means. Their difference converges in local probabilities (all variables integer and elementary binomial convergence/Markov bound for the rest). The mean equation gives d=A-B+o(1). Hence d is bounded integer and along a subsequence constant; lambda bounded, with subsequential limit L>=0. The limiting rates satisfy A_*-B_*=d, A_*B_*=L².

For L>0 the local law is Skellam, explicitly by summing the two Poisson probabilities:
    Pr(X=k)=exp(-A_*-B_*) (A_*/B_*)^(k/2) I_|k|(2L).
The tilt cancels from the neighboring ratio, giving exactly the Bessel quotient in (1). For L=0 and d>=1 the limiting law is Poisson(d); ratio d/(d+1), also the limit of the Bessel quotient from its series.

For L=0,d=0 the neighboring probabilities vanish and require relative estimates. The mean-zero parameter is exactly x=sqrt(t) by symmetry, so A=B=lambda->0. Each positive or negative leading group has total mean lambda(1+o(1)), other groups O(t lambda). The probability of exactly one success in the specified leading group and none in all others is lambda(1+o(1)), since the total success mean tends to zero. The probability of at least two successes is O(lambda²) by the second factorial moment bound of independent Bernoullis. Thus p_(+/-1)~lambda, p_0~1, and the reference neighboring ratio is asymptotic to lambda², matching I_1(2lambda)^2/I_0(2lambda)^2. This establishes relative agreement in the rarest regime.

## 4. Matching the Bessel quotient uniformly

The large-variance regime implies d+lambda->infinity in the following subsequential sense. If d,lambda were bounded along a subsequence then, with x<=1,
    d=M E Y >= M[x/(1+x)-t/(x(1-t))]>=A/2-2B.
Since AB=lambda², this bounds A, and V<=9A is bounded, contradiction. Conversely V bounded implies A bounded as above, hence d,lambda bounded. Therefore it is enough to check the Bessel quotient tends to 1 whenever d+lambda->infinity.

For d>=1, use the probability on k>=0 proportional to lambda^(2k+d)/(k!(k+d)!). The series identities
    I_(d-1)/I_d=E(k+d)/lambda,
    I_(d+1)/I_d=lambda E[1/(k+d+1)]
give via Jensen a lower quotient >=d/(d+1). The upper bound 1 follows from log-concavity of the Skellam probabilities (convolution of two log-concave Poisson laws, one reflected). Thus as d->infinity the quotient tends to 1 uniformly in lambda>0. If d bounded and lambda->infinity, represent it by the Skellam law with rates A-B=d, AB=lambda². Its variance A+B->infinity and its centered characteristic log is -(A+B)v²/2+O((A+B)|v|³), modulus exp(-(A+B)(1-cos v)); the same local Fourier argument gives neighboring ratio tending to 1.

For any joint sequence n,q->infinity, pass to subsequences with V->infinity or V bounded; in the latter case pass to constant integer d and convergent lambda, treating the zero/zero boundary relatively. Sections 3-4 show that the quotient of the reference neighboring ratio by the asserted Bessel quotient tends to 1 on every such subsequence. By contradiction this is uniform in the joint limit. Combine with (5) to prove (1).

The nontriangular lower bound follows from d>=1 and the Jensen inequality just proved. Its sharpness follows on n=T_K+1 and q/n->infinity, for which d=1,lambda->0. At triangles d=0 and lambda->0, (1) gives R_n~q lambda²=M². No original conjecture count increment.
