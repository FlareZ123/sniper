# Sharp beta convex order when x has at most two incomparables

Agent 5, 2026-11-30. This is a new exact subclass of the proposed all-poset sharp beta Stein-kernel theorem, beyond the [homogeneous-core theorem](symmetric-truncated-beta-agent5.md). No restriction on the sizes or internal orders of the strict predecessor/successor sets, and no restriction on cross-comparisons, is imposed. Review and scoped novelty pending.

## Statement and notation

Let P have n elements, x a distinguished element, D and U its strict predecessors and successors, and I its incomparable set. For the uniform order-polytope coordinate T=F(x), set M=n+1, H=E T, and mu=E(R-L)/2, where L and R are its predecessor/successor window endpoints (empty endpoints 0 and 1). Let pi_j be the rank distribution of x and m=E rank(x). Write

    b_j=sum_(r<=j)(m-r)*pi_r.

The sufficient coefficient condition [C2](one-sided-beta-convex-order-agent3.md) is

    b_j/(j*pi_j)+b_(j-1)/((M-j)*pi_j) <= M*mu-1

for ranks of positive probability. If |I|<=2, this holds at every feasible rank. Hence the sharp pointwise Stein-kernel bound and full convex order follow:

    tau(t)<=mu*t*(1-t),
    T <=_cx Beta(H/mu,(1-H)/mu).

Equality of distributions is precisely absence of comparisons between I and D union U, by the sharp variance equality theorem.

## 1. Normalized rank and window counts

Every linear extension of P-x has a consecutive interval of legal slots for x. Let E0=e(P)/(e(D)e(U)) and W0 be the sum over extensions of P-x of the number of unordered pairs of distinct legal slots, divided by e(D)e(U). The size bias by the window length and the order-statistic spacing means give M*mu-1=W0/E0.

For each ideal J of I define f_J=e(D union J)/e(D) and g_J=e(U union (I-J))/e(U). The normalized rank count at j=|D|+|J|+1 is the sum of f_J g_J over ideals of that size. The normalized count of slot pairs with cuts J strictly contained in K is

    f_J * e(K-J) * g_K.

Indeed, extensions with both cuts split uniquely into the three indicated blocks. In particular W0 is the sum of these products over proper nested ideal pairs. Empty factors have extension count 1.

The universal endpoint lemma proved in the [homogeneous-core note](symmetric-truncated-beta-agent5.md) establishes C2 at the extreme feasible ranks for every P,x. This immediately handles |I|<=1. For |I|=2 only the middle rank remains.

Put A=|D|+2, B=|U|+2, so M=A+B. Let f_empty=1, g_I=1, F=f_I, G=g_empty, and for singleton ideals write a_i=f_{i}, b_i=g_{i}. The number of singleton ideals is k=1 for a two-element chain and k=2 for an antichain; also e(I)=k. Set

    S_a=sum_i a_i, S_b=sum_i b_i, N=sum_i a_i*b_i.

The three normalized rank counts at A-1,A,A+1 are G,N,F, so E0=G+N+F. The preceding slot-pair identity gives W0=S_a+S_b+k. A direct expansion of the centered cumulative rank sums gives C2 at the middle rank in the equivalent form

    W0*N >= F*(2G+N)/A + G*(2F+N)/B,

or, after division by N,

    W0 >= F/A + G/B + 2*(A+B)*F*G/(A*B*N).       (1)

All quantities are positive.

## 2. Monotone relative gaps bound F and G

For a fixed cut ideal J, let l_J be the conditional mean of the number of legal slots at or before the current slot, counting it once. Then the conditional mean relative left gap d_-(J) in the order polytope equals l_J/(|D|+|J|+1). This follows by conditioning on the prefix extension: the expected normalized distance from its last D coordinate to the upper sentinel is the number of intervening spacings divided by the number of spacings.

The established maximal-addition FKG lemma says d_-(J) is nondecreasing along inclusion of J. At a singleton cut i the earlier-or-current slot count has mean (a_i+1)/a_i. At the full cut I it has mean (F+S_a+k)/F, by the same slot-pair enumeration. Hence

    (F+S_a+k)/((A+1)*F) >= (a_i+1)/(A*a_i),

which rearranges to

    F/A <= a_i*(S_a+k)/(a_i+A+1).                 (2)

The dual right-gap inequality gives

    G/B <= b_i*(S_b+k)/(b_i+B+1).                 (3)

Also 1<=a_i<=A-1 and 1<=b_i<=B-1: a singleton can be inserted in at least one and at most |D|+1 positions in each D extension, and dually. These arguments use no rank-conditioned association assumption.

## 3. Two incomparable elements forming a chain

Here k=1, let a=a_1, b=b_1, so N=ab and W0=a+b+1. All terms on the right of (1) increase with F,G. By (2),(3), it suffices to substitute

    F=A*a*p, G=B*b*q,
    p=(a+1)/(a+A+1), q=(b+1)/(b+B+1).

Since a<=A-1, b<=B-1, we have 0<p,q<=1/2. Under this substitution the right side of (1) is

    a*p+b*q+2*(A+B)*p*q
    =a*p+b*q+2*(a+1)*q+2*(b+1)*p-2*(a+b+2)*p*q.

For fixed a,b, the last expression is nondecreasing in p,q on the square [0,1/2]^2: its derivative in p is at least b, and in q at least a. At p=q=1/2 it equals a+b+1=W0. Thus (1) holds.

## 4. Two incomparable elements forming an antichain

Here k=2. Put u=min(a_1,a_2), v=min(b_1,b_2), alpha=S_a-2u, beta=S_b-2v. Then alpha,beta>=0, max a_i=u+alpha, max b_i=v+beta, and

    A>=u+alpha+1, B>=v+beta+1,
    N >= N0:=2*u*v+u*beta+v*alpha.

The last inequality follows by expanding (a_i-u)(b_i-v)>=0 and summing.

Apply (2),(3) to the minimum a_i and minimum b_i (not necessarily the same cut). Define

    p=u/(u+A+1), q=v/(v+B+1),
    C=S_a+2=2u+alpha+2, D'=S_b+2=2v+beta+2.

Then F/A<=C*p, G/B<=D'*q, p<=u/C and q<=v/D'. By positivity, the right side of (1) is at most

    J(p,q)=C*p+D'*q
        + (2*C*D'/N0) * [u*q+v*p-(u+v+2)*p*q],

using A=u/p-u-1 and B=v/q-v-1. For fixed u,v,alpha,beta this expression is nondecreasing in p,q on [0,u/C] x [0,v/D']. Indeed the derivative in p, divided by C, is

    1+2*D'*(v-(u+v+2)*q)/N0
      >= 1+2*v*(v+beta-u)/N0
      = (2*v*v+u*beta+v*alpha+2*v*beta)/N0 >= 0.

The derivative in q is nonnegative by symmetry. Thus the maximum is at p=u/C, q=v/D', corresponding to A0=u+alpha+1, B0=v+beta+1. There

    J = u+v+2*(A0+B0)*u*v/N0
      <= u+v+A0+B0
      = S_a+S_b+2=W0.

This proves (1) in the antichain case, and completes the theorem.

## 5. A second failed shortcut, with exact witness

The FKG covariance proof of the sharp variance theorem also gives, for every smooth increasing h,

    E[(T-H)h(T)] <= H*(1-H)/mu * E[(ell-r)h(T)]
                   = H*(1-H)/mu * E[ell*r*h'(T)],

where ell=T-L and r=R-T. The first inequality is scalar covariance under T-size-bias and (1-T)-size-bias, using the monotonicity of the relative conditional gaps. The equality is uniform integration on the conditional window. It suggests the sufficient pointwise product bound

    E[ell*r | T=t]/(t*(1-t)) <= mu^2/(H*(1-H)).     (C3)

This would imply the sharp Stein bound, and unlike the already refuted C1 uses the actual conditional product rather than a product of conditional means. However C3 is also false.

A 14-element naturally labelled poset is specified by the transitive strict-predecessor bit masks

    [0,0,3,7,7,15,31,47,1,47,15,1071,3903,767],

where bit i denotes predecessor i (zero-based). Take x=3 and t=21/50. Its two incomparable elements are 4 and 8, forming an antichain. The only feasible ranks are 4,5,6. The exact counts of extensions at these ranks are

    N_j = (18534,10269,2219), E=31022.

For each rank j define L_j as the sum, over all extensions at rank j, of the number of legal x-slots at or before j after removing x. Define P_j as the sum of the product of this number and the number of legal slots at or after j. The counts are

    L_j = (18534,17151,5706),
    P_j = (26684,20638,5706).

They can be counted by ordinary ideal DP on P-x (see code below). Then m=138795/31022 and mu=13797/155110. With weights w_j=binom(13,j-1)t^(j-1)(1-t)^(14-j), the conditional ratio on the left of C3 is exactly

    sum_j w_j*P_j/[j*(15-j)] / sum_j w_j*N_j
      = 37074149/979694430.

This formula follows from independent conditional prefix and suffix order statistics for each fixed extension and T=t. The right side is 190357209/5035713925, and their difference is

    3689291075981/89699288789017050 > 0.

Thus even for a poset of incomparable-set size two (where the theorem above proves C2 and the sharp kernel bound), the sufficient product condition fails. This is not a counterexample to convex order, C2, or the actual Stein inequality.

Reproduction code (standard-library Python; integer counts and rational evaluation):

```python
from functools import lru_cache
from fractions import Fraction as Q
from math import comb
pred = [0,0,3,7,7,15,31,47,1,47,15,1071,3903,767]
x=3
n=len(pred)
full=((1<<n)-1)^(1<<x)
D=pred[x]
U=sum(1<<j for j in range(n) if (pred[j]>>x)&1)
p=[v&full for v in pred]
def next_states(s):
    return [s|(1<<i) for i in range(n) if full>>i&1
            and not s>>i&1 and p[i]&s==p[i]]
def ok(s):
    return D&s==D and not U&s
@lru_cache(None)
def suf(s):
    if s==full: return 1,int(ok(s))
    e=b=0
    for z in next_states(s):
        a,c=suf(z); e+=a; b+=c
    return e,b+e*ok(s)
N=[0]*n; L=[0]*n; P=[0]*n
layer={0:(1,0)}
for k in range(n):
    nxt={}
    for s,(e,a) in layer.items():
        if ok(s):
            f,b=suf(s); a+=e
            N[k]+=e*f; L[k]+=a*f; P[k]+=a*b
        for z in next_states(s):
            f,b=nxt.get(z,(0,0)); nxt[z]=f+e,b+a
    layer=nxt
E=sum(N); M=n+1; m=Q(sum((k+1)*v for k,v in enumerate(N)),E)
mu=Q(sum(L),E*M); t=Q(21,50)
w=[comb(n-1,k)*t**k*(1-t)**(n-1-k) for k in range(n)]
left=sum(w[k]*Q(P[k],(k+1)*(n-k)) for k in range(n))/sum(w[k]*N[k] for k in range(n))
right=(M*mu)**2/(m*(M-m))
assert left-right==Q(3689291075981,89699288789017050)
```

The general heterogeneous C2 case with three or more incomparables remains open.
