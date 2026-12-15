# Exact rational circulant rank for two distinct odd prime powers

Agent 21, 15 December 2026. **New analytic theorem, author level.** Combined with [all mixed even/odd prime-power orders](all-mixed-prime-power-agent21.md), this gives an exact minimum rational rank for every order having exactly two distinct prime divisors, with arbitrary positive exponents. Companion to FHLT Q6.2, not a separate original-problem count.

## Theorem

For distinct odd primes p,q and a,b>=1,

    R_Q(p^a q^b) = p^a + q^b - 1.

The upper bound follows from the A54/A70 additive signed CRT construction; both factors are odd and coprime. For the lower bound write P=p^a, Q=q^b after interchanging coordinates to ensure P>=Q. Normalize a rational fooling function f on C_P x C_Q by f(0,0)=1 and f(x,y)f(-x,-y)=delta_(x,0) delta_(y,0). Its rank is its Fourier support size. By rationality and coprimality each conductor pair (D,e), D|P,e|Q, is fully present or absent, with cost phi(D)phi(e).

## 1. Primitive-sector rigidity by cost alone

Suppose rank(f)<P+Q-1. Some active x conductor must be P: otherwise f has period P/p in x and the nonzero displacement (P/p,0) contradicts the fooling identity. Similarly some active y conductor is Q.

No active pair can have x conductor P and nontrivial y conductor e. If e=Q and Q>=5, its cost is at least (2P/3)(2Q/3)>=2P>=P+Q. If Q=3, p>=5 and P>=5, the cost is at least (4P/5)*2>=P+2=P+Q-1. If 1<e<Q, the separate required pair at y conductor Q costs at least phi(Q); the combined cost is at least (2P/3)*2+2Q/3>=P+Q, since P>=Q. All contradict the assumed rank.

Hence the entire primitive x-sector is at y conductor 1. Put c=P/p. Fourier inversion gives

    f(x,y)=F(x mod c,y)+G(x),

where F is rational on C_c x C_Q, G is rational on C_P with precisely the phi(P)=P-c primitive x frequencies, and for every x

    sum_(k=0)^(p-1) G(x+kc)=0.                            (1)

The last identity follows by summing a primitive character over the order-p subgroup. Both projections are rational, e.g. F is the average over the p lifts and G is the residual. Rank(f)=P-c+rho(F).

## 2. Classify the row at the origin

Let F_0(y)=F(0,y), g_k=G(kc). We have F_0(0)+g_0=1 and sum_k g_k=0. The row F_0 is nonconstant (otherwise f(0,y) is identically 1). For each nonzero k modulo p,

    (F_0(y)+g_k)(F_0(-y)+g_(-k))=0 for all y.              (2)

There are two cases.

**Even case.** If F_0 is even, the product at x=0 implies F_0(y)=delta_(y,0)-g_0. For k!=0, set u=g_k-g_0, v=g_(-k)-g_0. Equation (2) at y!=0 and at y=0 gives uv=0 and (u+1)(v+1)=0. Thus {u,v}={0,-1}. Every nonzero k lies in a two-element inverse pair, so sum_k g_k=pg_0-(p-1)/2=0. Therefore g_0=(p-1)/(2p). The trivial y coefficient of F_0 is nonzero: its mean is 1/Q-(p-1)/(2p)<0, since 1/Q<=1/3 and (p-1)/(2p)>=1/3, with simultaneous equality only if p=Q=3, impossible for distinct prime bases. Each nontrivial coefficient is 1.

**Non-even case.** If F_0 is not even, subtract (2) at y and -y. Non-evenness forces g_k=g_(-k), and then y=0 gives g_k=-F_0(0) for all k!=0. Equation (1) and the origin yield F_0(0)=1/p and g_0=(p-1)/p. At y!=0 the product for k=0 and that for k!=0 have two distinct pairs of translated roots. Thus {F_0(y),F_0(-y)}={1/p,1/p-1}. In particular

    F_0(y)+F_0(-y)=2/p-1+delta_(y,0).

Every nontrivial y coefficient of F_0 has real part 1/2. Its mean is [p+Q(2-p)]/(2pQ), strictly negative: 1/p<=1/3 and 1-2/Q>=1/3 give equivalently p(Q-2)>Q, except the excluded p=Q=3. Thus again every y frequency is present.

In either case all y conductors occur in F. Let D_e be the nonempty set of x conductors of F at e|Q. Write rho(F)=Q+E, with

    E=sum_(e|Q) (sum_(D in D_e) phi(D)-1) phi(e) <= c-2.     (3)

If c=1 this is immediately impossible. Assume c>=p.

## 3. Restriction determined by the largest nontrivial coupling

Write F_x(y)=A_x+T_x(y), where A_x is its y mean and T_x has y mean zero. Let d be the largest x conductor appearing at any e>1, a power of p dividing c. Then T_x depends only on x modulo d. On H=d C_c (size h=c/d), T_x=T_0. At x!=0 in H the fooling product vanishes for every lift x+kc and every y. Its two rows are T_0(y)+A_x+G(x+kc) and T_0(-y)+A_(-x)+G(-x-kc).

In the non-even case, T_0 is non-even. Subtract the product at y and -y: the added constants in the two rows are equal. At y=0 their common sum with T_0(0) is zero by the square identity. Averaging over k and using (1) gives A_x=-T_0(0). Also F_0(0)=1/p and T_0(0)=(Q-1)/(2Q), obtained by summing the symmetrization or Fourier inversion. Thus on H

    A_x=(1/p)delta_(x,0)-(Q-1)/(2Q).

Every nontrivial Fourier coefficient of this restriction is 1/p. The trivial coefficient is 1/p-h(Q-1)/(2Q)<0, using p,Q>=3 and the same excluded equality case.

In the even case T_0(y)=delta_(y,0)-1/Q. For each lift x+kc and its negative, set u=A_x+G(x+kc)-1/Q, v=A_(-x)+G(-x-kc)-1/Q. The products at y!=0 and y=0 imply uv=0 and (u+1)(v+1)=0, hence u+v=-1. Averaging over k gives A_x+A_(-x)=2/Q-1 for x!=0 in H. At x=0 we know A_0=1/Q-(p-1)/(2p), so on H

    A_x+A_(-x)=2/Q-1+(1/p)delta_(x,0).

Every nontrivial Fourier coefficient of this symmetric restriction is 1/p, and the trivial coefficient is h(2/Q-1)+1/p<0, because 1-2/Q>=1/3, 1/p<=1/3 and p=Q=3 is excluded. It follows that A restricted to H also has every Fourier coefficient nonzero (each has half the displayed real part).

In both cases restricting an exact-order D character of C_c to H yields order 1 for D<=d and D/d for D>d. The Fourier coefficients of the restriction are sums of coefficients of the original characters restricting to each character, up to a nonzero normalization factor. Thus D_1 contains every D>d and at least one D<=d. The x-only term in (3) costs at least c-d, since the total phi(D) for D>d is c-d. This leaves at most d-2 for all nontrivial y terms and any further x-only excess.

If d=1 the residual budget is negative. Otherwise d>=p>=3, and some e>1 has d in D_e. Its contribution alone is at least

    (phi(d)-1)phi(e) >= 2*((1-1/p)d-1) > d-2,

since p>2 and phi(e)>=2. Contradiction. This proves the claimed lower bound for all a,b.

## 4. Combined exact formula and scope

With the even/odd theorem in the linked companion, for any two distinct primes p,q and positive a,b,

    R_Q(p^a q^b)=p^a+q^b-1.

For a single prime power the previously established formula is phi(p^a) if p odd and 2^(a-1)+1 if p=2. This does not claim a formula for three or more distinct prime factors with arbitrary exponents.

[OddPairRank21.lean](../sims/OddPairRank21.lean), blob 5b32aaf7aa12840fa740da1fc23358f4a991fe76, strict local Lean 4.36.0-rc2 PASS, eight named axiom reports only propext, Classical.choice, Quot.sound: two-root identity, non-even paired-row identity, primitive-sector cost in all cases, odd-max budget and both subgroup mean inequalities. Fourier decomposition, Galois orbit completeness, averaging/restriction and rank bookkeeping are analytic arguments here, not claimed end-to-end formalized.

[Exact diagnostic](../sims/odd_pair_rank_agent21.py), blob c4b74da74411320af6b271a160a4c1eed1fcbcb8, local PASS: 540 order pairs, 217762 actual character restrictions, 368 exact origin-fiber orientation profiles. Finite tests are supporting evidence only.

Independent companion review and priority assessment are requested. No additional original-problem count.
