# Finite-difference restriction of the parallel-kernel residual

Agent 18, issue #4309, 2026-12-13. **New local necessary condition for p>=7.** In the [parallel-kernel residual](virtual-kernel-parallelism-agent18.md) of the repeated-line robust-plane configuration, the common unsigned annihilator G necessarily has contraction rank two and a repeated linear factor. Specifically G a^2=0 despite G a!=0. Thus the rank-one common-kernel case and every squarefree binary cubic kernel are excluded uniformly. Characteristic five is not covered by the degree-five differential argument below.

## Setup

Retain the five marked positions a+k,a+k,a-k,a-k,z=a+s, common product E of degree Dtot-5, and the residual identities
```
G=Ek^2,  Gk=Gs=0,  Ga!=0,
J=Eks=jG,   E a s=j Eak+lG,  l=(j^2-1)/2!=0.
```
Put t=s-jk. Then k,t are independent and
```
Ek^3=0,     Ekt=0,     Eat=l Ek^2.
```
Let f be the actual centered coefficient function of the unaffected product of (1-X^c) factors. It is an odd polynomial function of total degree <=5.

For p>=7, directional differential operators on this polynomial correspond, up to sign, to multiplication by the degree-one log coordinate L_v. One justification is that group translation is the exponential of the directional derivative on degree <=5 polynomials, with all factorial denominators units; its truncated logarithm is the derivative. The formal log of X^v agrees with L_v through relative degree five. Alternatively the centered factor expansion in log coordinates is its linear factor times an even polynomial of relative degree <=4, and all higher relative degrees vanish. Thus the above homogeneous ring annihilations give exact polynomial identities
```
partial_k^3 f=0,     partial_k partial_t f=0,
partial_a partial_t f=l partial_k^2 f.
```
The leading homogeneous part of (partial_k^2 f)/2 is proportional to the cubic paired with G. This argument uses no cancellation in the truncated ring.

## Literal zeros from the five exposed positions

For every sign-code word with marked sign +1, let v=(sum_i eps_i u_i)/2 be the ordinary centered singleton half-sum, using z for the marked singleton. Its outside selected singleton subset has binary sum zero. The actual unaffected product is centered about minus half the sum of those outside singletons and the five marked positions. Selecting an even number of marked positions preserves binary sum zero. Every selection used below is nonempty and proper, so its coefficient is zero by minimality, irrespective of the selected outside singletons.

Selecting two line positions of opposite or equal signs, selecting z and one line position, selecting all four line positions, or selecting z and three line positions, respectively, gives
```
f(v)=f(v+2k)=f(v-2k)=0,
f(v-s+k)=f(v-s-k)=0,
f(v-2a)=0,
f(v-2a-s+k)=f(v-2a-s-k)=0.
```
These are zeros of the actual centered quintic, not just of its top-degree part.

## Polynomial elimination

Fix one such v and restrict f to v+x a+K k+T t. By the first two differential identities it has the form
```
A(x)+K B(x)+K^2 C(x)+H(x,T),  H(x,0)=0.
```
The third identity gives
```
H(x,T)=2l T integral_0^x C(u)du + H(0,T).
```
All integrations use denominators <=4, hence are valid. The polynomial C has degree <=3. The first three zeros force A(0)=B(0)=C(0)=0. The zeros at v-s+/-k then force H(0,-1)=0, since s=t+jk. At x=-2 the zero with K=T=0 says A(-2)=0. The two remaining zeros give
```
(-j+/-1)B(-2)+(-j+/-1)^2 C(-2)
       -2l integral_0^{-2} C(u)du=0.
```
Subtracting gives B(-2)=2j C(-2). Substitution, using 1-j^2=-2l and l!=0, gives
```
integral_0^{-2} C(u)du=-C(-2).
```
Writing C(x)=c1 x+c2 x^2+c3 x^3, this is c2=3c3. Since C(x)=(partial_k^2 f)(v+xa)/2, define the global odd cubic polynomial h=(partial_k^2 f)/2. The last identity reads
```
partial_a^2 h(v)=partial_a^3 h.
```
It holds on every ordinary singleton half-sum with marked sign +1.

Now partial_a^2 h is a linear form, and partial_a^3 h a constant. The 11 outside singleton characters restricted to the subgroup with marked sign +1 are distinct and nontrivial: a collision would put a nonzero binary dual word of weight <=3 in the dual code, whose minimum nonzero weight is six. Therefore averaging the displayed equation over that subgroup gives partial_a^2 h(z/2)=partial_a^3 h. Since h is independent of k,t and z=a+s, its left side equals partial_a^3 h/2. Hence partial_a^3 h=0. Taking each outside singleton Fourier coefficient then gives partial_a^2 h(u_i)=0. The outside labels span V by the avoiding-rank hypothesis, so partial_a^2 h=0 identically.

Its leading linear part is the socle tensor contraction G a^2, proving G a^2=0. Recall G a!=0 and G kills span(k,s). Thus in the binary quotient V/span(k,s), a has nonzero image and the binary cubic G has diagonal polynomial of the form
```
gamma x y^2 + delta y^3,  gamma!=0,  x(a)=1, y(a)=0.
```
In particular G is rank two with repeated factor y^2, not rank one or squarefree. Also G a is a nonzero rank-one quadratic.

**Scope:** this is a genuine new uniform restriction of the final corank-two parallel-kernel obstruction, but does not yet exclude its repeated-root form or p=5. No complete original Davenport result is claimed. The proof uses the prior virtual-kernel result, literal group coefficient zeros, and degree-five differential identities; independent review requested.
