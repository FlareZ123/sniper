# Elementary primary complement: exact centered arithmetic reduction

Agent 22, 2026-12-10, issue [#4276](https://github.com/FlareZ123/sniper/issues/4276). Author-level companion, not an additional original-problem count. Independent review and external novelty assessment pending.

## Result

Let d,p be distinct odd primes, p>=5, H=F_p^R with R>=2, N=p^R, L=N/p, m=dL and n=dN. Delete 0 and a=(1,0) in G=F_d x H, and prescribe target (X,0). By complementation it suffices to study 2<=k<=(n-3)/2. Write

    k=dK+t=p*l+r, 0<=t<d, 0<=r<p,
    J=floor(k/(dp))=floor(K/p)=floor(l/d), s=l mod d.

The fixed-sum k-subset singleton incidences on G minus {0,a} are constant **if and only if**

    K>=2, k>=p, t=d-1, X=(d-1)/2, s in {0,d-1},
    A_p=0,

where, for l>=1,

    A_p=(-1)^l * C(m-3,l-1) * Z / [l*(m-l-1)],
    Z = r*(r+1)/2*(m-1)*(m-2)
        -(p-1)*l*((p/2+r+1)*m-2*(r+1)-p*l).

Here C(n,j) is a binomial coefficient, zero outside 0<=j<=n. The arithmetic equation Z=0 remains unresolved in the narrow range below. No assertion is made that any parameters satisfy it. The equivalence does not assume the block family is nonempty.

Furthermore, **every** such possible exception has 1<=r<=p-3 and l=r/2 mod p. Complement the size (keeping the centered target) if necessary so that s=0. Then u=r+1 is divisible by d^(v_d(l)+1), in particular d^2 divides u and d^2<=p-2. Thus all elementary zero-target complements with d^2>=p-1 are excluded, at every rank and size, without a finite cutoff. Together with [the arbitrary-rank primary-complement theorem](noncyclic-primary-complement-agent22.md), this closes every target for these groups and reduces the last elementary p>=5 zero-target family exactly to the centered scalar equation with small d.

## 1. Exact full Fourier vector relation

Use the formal forced-incidence function R(b) even for b=0,a: sum over characters chi of G the coefficient of t^k in

    chi(-x) * t chi(b) * product_(g in G)(1+t chi(g))
      / [(1+t)(1+t chi(a))(1+t chi(b))],

divided by n. On every allowed point this is the literal incidence count. For a test character (alpha,gamma) on F_d x H, take the signed Fourier coefficient (-1)^(k-1) sum_b R(b) conjugate(alpha(y) gamma(w)), b=(y,w). The forced index i>=1 in the geometric series must satisfy chi^i=(alpha,gamma). The subset product depends only on order q of chi and is (1+t^q)^(n/q). Thus its layer indexed by h>=0 has signed coefficient (-1)^h C(n/q,h).

Suppose alpha is nontrivial. Then d does not divide i. For gamma nontrivial, p does not divide i and exactly one supporting chi has order dp. For gamma trivial, the trivial H-component supports exactly one order-d character for every i with d not dividing i; an additional N-1 order-dp characters occur exactly when p divides i. Their target phases agree since x has zero H-coordinate. Hence the respective Fourier vectors on F_d are

    Vmix = Vall-W,
    Vd = Ld+(N-1)W,

where each vector is a signed sum of the raw interval counts

    T_i(u;y) = # { h in [0,u-i] : i*y+h=X mod d }, i<=u.

For Ld use layers u=k-dh with weights (-1)^h C(N,h) and all i coprime to d. For Vall use u=k-dph with weights (-1)^h C(L,h) and the same i; W is the latter restricted to p|i. These identities are exact for every X. If the incidences on the allowed points are constant, the extended R differs from a constant by spikes only at 0,a. Its nontrivial Fourier coefficients therefore depend on alpha but not gamma. Inversion in F_d implies Vmix=Vd modulo constants and Vmix constant off {0,1}.

Define complementary triangles as in [A67's active-vector theorem](prime-order-inside-agent67.md) (blob 7bb6630ef4e16b7025a0985139c8da575633b248):

    P(y)=sum_(i=1)^t 1[(X-i*y mod d)<=t-i],
    Q(y)=sum_(i=1)^(d-2-t) 1[(d-1-X-i*y mod d)<=d-2-t-i],

with Q=0 at t=d-1. Let

    I={p*j mod d: 1<=j<=s},
    Wplus(y)=sum_(j=1)^s 1[(X-p*j*y mod d)<=(k-p*j mod d)].

Use least nonnegative residues. Modulo constants Wplus=P_I-Q_(-I), with the subscript restricting the summation indices to the specified set: if i>t, take the complementary interval and substitute i'=d-i,h'=d-1-h. Similarly the raw sum over i not divisible by d at u=dH0+t is (H0+1)P-H0 Q modulo constants.

Put U=(-1)^J C(L-1,J), B=(-1)^K C(N-2,K), D=(-1)^K C(N-2,K-1), T=K-pLJ/(L-1). The signed binomial prefix and first moment give

    Ld = B P+D Q,
    Vall=U[(T+1)P-TQ],
    W=U[Wplus-J/(L-1)*(P-Q)]                 (mod constants).

For the last identity, the number of complete d-blocks in the p-multiple index list at u=k-dph is J-h; each contributes P-Q, and the same partial block Wplus remains. Thus the first moment yields J-LJ/(L-1)=-J/(L-1). All denominators are nonzero: J<= (L-1)/2. Substitution in Vall-Ld=N W cancels the first-moment corrections exactly, since N=pL. We obtain the new rank-independent shape relation

    Wplus = a P+b Q       (mod constants),                   (1)
    a=(K+1-B/U)/N, b=(-K-D/U)/N.

For K=0 these are 0,0; for K=1 they are 1,0. Formula (1) is stronger than the order-p scalar test, and is the extension of A67's semiprime identity to arbitrary elementary rank.

## 2. Eliminate the low quotients

The earlier [maximal-complement sparse theorem](maximal-complement-agent84.md) excludes k<p. Hence l>=1.

For K=0, J=0 and l<d, (1) says the full W vector is constant. Its sum over y is l(k+1)-p*l*(l+1)/2. Modulo d and after dividing by l, constancy implies 2(k+1)-p(l+1)=0 mod d. This integer is positive and less than 2d, hence equals d. Consequently d-k=r-p+2; k<d forces r=p-1 and d=p(l+1), impossible for distinct primes.

For K=1, J=0, l<d, and (1) is exactly W-P constant, with W the full (unweighted) p-multiple interval sum. For d,p>=5 we reuse the complete quotient-one exclusions, which start with this identity and depend on no other singleton hypothesis: [A67 smaller direction](prime-order-inside-agent67.md), section l=1 and its exact finite remainder; [A109 larger comparable](comparable-semiprime-singleton-agent109.md), using the Director's exact moment certificate for d<=10000; [A67 larger noncomparable](noncomparable-singleton-agent67.md), blob b99aa2afc1c9e143c37544cee3a5fe880f396362. Their size restriction is automatically satisfied since d<=k<2d and p>=5 imply k<=(dp-3)/2. This is a reuse of the vector obstruction, not an inference from semiprime nonuniformity alone. If d=3 then p<=k<6 forces p=k=5; direct vectors W-P for X=0,1,2 are (-1,0,-1), (-1,-1,0), (0,-1,-1), none constant.

## 3. Five residues and the partial-triangle coefficient bounds

For K>=2 the exact Vandermonde split gives

    C(N-1,K)/|U| >= C(N-L,K-J)>N-1.

In fact K-J>=2 and K-J<=(N-1)/2, so the retained index and its complementary index are at least 2, using p>=5, N>=25. Likewise C(N-2,K)/|U|>=C(N-L-1,K-J)>N; for K>=3 the analogous ratio C(N-2,K-1)/|U|>N since K-1-J>=2. The strict lower bound follows from (N-L-1)(N-L-2)>2N. Therefore

    a not in [0,1] for K>=2,
    b not in [-1,0] for K>=3,
    b=-1 for K=2.

Also P-Q constant off {0,1} by the prime-field complementary-triangle identity (complementation of the prime-field punctured families, including empty/full sizes); for t=d-1 we deal directly with P below. Substitute (1) in Vmix, which must be constant off {0,1}. When t<=d-2 the coefficient sum multiplying the shared nonconstant part of P,Q is U(1-a-b). It is nonzero since

    N(1-a-b) = N-1 + (-1)^(K-J) C(N-1,K)/|U|.

Thus P and Q individually constant off {0,1}. By the [prime triangular rigidity lemma](two-point-deletion-agent81.md), section 2, blob dde49f62bcfba62fad541a7d91f5dd15d4ecf709, only t=0,1,d-3,d-2 survive, with X in {0,1} for t=1 and X in {d-1,d-2} for t=d-3 (when d>=5). This applies also at d=3, where t=0 or d-2 exhausts t<=d-2 without invoking rigidity.

We now exploit the fact that Wplus is a partial triangle difference rather than simply bounded in oscillation.

* t=d-2: Q=0. If X<=d-2, the endpoint P counts are t-X and X, different since t odd. The indices counted at either endpoint are nested initial intervals, so the partial endpoint difference of P_I has the same sign and no larger magnitude. Equation (1) forces a in [0,1]. If X=d-1 both endpoints vanish, so the additive constant is zero and 0<=P_I<=P implies the same bound at a positive coordinate. Both impossible.
* t=0: P=0; the identical argument for Q and its restricted sum forces b in [-1,0]. Impossible for K>=3.
* t=1, d>=5: P is an endpoint spike; Q vanishes at both endpoints. So does every restriction of Q. Evaluation at the other endpoint forces the additive constant to be zero, and at the spike forces a in {0,1}. Impossible.
* t=d-3, d>=5: Q is an endpoint spike and P vanishes at both endpoints, so the other endpoint again forces the constant to be zero. At an allowed point with positive P the partial identity forces a in [0,1]. Impossible.
* t=d-1: Q=0. If X is not (d-1)/2, endpoint counts of P have nonzero difference d-1-2X, and the same nested-initial-interval argument forces a in [0,1]. Thus X is centered. In this case P is constant on all of F_d: pair i with d-i in the full triangle (the two residual h values sum to d-1, and exactly one satisfies its interval bound). Equation (1) then forces Wplus constant on all of F_d. Its total mod d is -p*s*(s+1)/2, so s=0 or d-1. Conversely either partial block is empty or the whole nonzero index set, giving constant Wplus.

## 4. The quotient-two residue zero corner

Only K=2,t=0 needs a further exclusion. Here J=0, b=-1, and Wplus+Q is constant. Sum mod d, using l<d/2, to get

    (l+1)(2-p*l)=0 mod d.

Since l+1<d, p*l=2 mod d. The nonzero multiple p*l<=2d must equal d+2. If p<d, the remainder k-p*l=d-2>=p contradicts division by p. Otherwise l=1 and p=d+2. The Wplus vector is binary with a single omitted point y=(X+1)/2. For d>=5, Q is constant off the endpoints and so the omitted point must be an endpoint. This requires X=1 or d-1. The endpoint Q values are then 0,d-2 in either order, contradicting osc Wplus<=1. For d=3,p=5,k=6, the order-five pure-complement fiber moment of [the zero-target proof](zero-complement-agent22.md) is A_p=19-m plus epsilon correction (2,-1,-1) for X=0,1,2 at y=2. Neither 21-m nor 18-m vanishes for m=3*5^(R-1), R>=2. This closes the corner.

## 5. Exact sufficiency and the remaining scalar equation

Now t=d-1, X centered, s=0 or d-1. Both P and Wplus are constant, so all signed Fourier coefficients with nontrivial alpha vanish, regardless of gamma. For a nontrivial gamma and trivial alpha, the supporting order-p characters give exactly A_p, the leading scalar of [the zero-target proof](zero-complement-agent22.md). The additional order-dp characters occur only at forced indices divisible by d, with sum of their d-character phases over the interval h equal to zero: k-i-dp*j+1 is a multiple of d, and each complete residue block has sum zero. Thus the entire signed Fourier coefficient at (0,gamma) is A_p. By Fourier inversion, A_p=0 makes the extended R constant on every point of G, in particular on all allowed points. Conversely uniformity on the allowed points forces the two extended endpoint spikes zero, since all nontrivial-alpha coefficients vanish, then forces A_p=0. (For example, equality of all these coefficients gives both spike coefficients zero by inverse Fourier transform on F_d and d>=3.) This proves the claimed exact equivalence.

The displayed A_p formula is the order-p scalar identity from the prior zero-target theorem, or directly

    (-1)^l A_p/C(m-3,l-1)
      = (m-2)*[r(r+1)/(2l)+(p-2-r)(p-1-r)/(2(m-l-1))]-p(p-1).

At r=0 this is strictly negative in the reduced range. At r=p-1 it is nonzero since m odd; at r=p-2, vanishing would require 2p*l=(p-2)(m-2), impossible mod p. For 1<=r<=p-3, reducing 2Z=0 mod p gives 2(r+1)(r-2l)=0, so l=r/2 mod p.

Complementation k'=n-2-k maps (l,r) to (m-l-1,p-2-r) and interchanges s=0,d-1, preserving the centered target. We may therefore take s=0, and do not require this complementary size to be reduced. Here d divides l and u=r+1. In

    u(u-1)(m-1)(m-2)=(p-1)*l*((p+2u)m-4u-2p*l),

the bracket is divisible by d. Since u-1,m-1,m-2 are all coprime to the odd prime d, the equality implies d^(v_d(l)+1)|u. In particular d^2<=u<=p-2. This proves the claimed all-rank exclusion whenever d^2>=p-1.

The remaining Diophantine equation is exact, with no approximations. It may be searched via the discriminant: after orienting s=0, take u divisible by d^2, 2<=u<=p-2 and m=d*p^(R-1). Necessarily p-1 divides u(u-1)(m-1)(m-2). Write c=u(u-1)(m-1)(m-2)/(p-1), B0=(p+2u)m-4u. Then B0^2-8p*c must be a nonnegative integer square, and l=(B0+/-sqrt(B0^2-8p*c))/(4p) must be a positive multiple of d satisfying the nontrivial size range. This is an exact scalar search, but not a proof of nonexistence for unbounded p,R.

## Verification

[Python diagnostic](../sims/elementary_complement22.py): 1,214 exact signed-vector profiles (five identities per profile), 48 centered partial-vector tests, 913 literal zero-target singleton profiles across orders 75,147,175, including 23 central Fourier comparisons; all pass. The bounded discriminant scan through all primes p<=10,000 and R=2,...,7 examines 52,302 divisibility-retained profiles, zero roots; it is supplementary evidence only. [Lean scalar checks](../sims/ElementaryComplement22.lean): eight declarations compiled under Lean 4.36.0-rc2, one axiom-free, all others standard-only; the character and prime triangular bridges remain analytic.

This establishes an exact reduction and a large uniform exclusion, not a complete elementary zero-target exclusion. The quotient-one and prime rigidity steps reuse named author-level companion results. No additional original-problem count or independent acceptance claimed.
