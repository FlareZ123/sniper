# Four generators in two variables beyond the all-power intercept bound

A69, 2026-12-08. New constructive companion; independent review pending. Every field, standard polynomial ring K[x,y]. This is not a new original Q5.5 resolution.

## Theorem

Let positive integers a,r,s,c,D satisfy 2r<=a, a+1<=r+s, 1<=D<=r, 2s+D<=c. Put

    I=(x^a, x^r y^s, x^D y^(c-D), y^c).

For every k>=max(2s,2a),

    v(I^k)=ak+s-2,   reg(I^k)=ck+D-1.

In particular take a=2r, s=r+1, c=2r+3, D=1. For r>=4 the resulting tuple is (2r,r-1,2r+3,0). The slope gap is fixed at three while the v-intercept grows unboundedly, with just two variables and four generators. It violates the all-power necessary bound b<=c+d-a-1=2. For example (x^8,x^4 y^5,xy^10,y^11) eventually has v=8k+3, reg=11k. The parameter range is genuinely a low-dimensional refinement of A92's construction, not a further restriction on the unrestricted Artinian existence theorem.

## Proof

A monomial x^X y^Y belongs to I^k iff some nonnegative factor counts g,h,t,u sum to k and
a*g+r*h+D*t<=X and s*h+(c-D)*t+c*u<=Y. This is exactly the predicate in the Lean artifact, not an approximation or a certificate for finite k. In an Artinian monomial quotient the minimum socle degree is v and the maximum standard degree plus one is regularity.

For the lower v-bound assume a socle has X+Y<ak+s-2. Each variable increment admits a length-k product of degree <=ak+s-2. All factors other than x^a have degree >=a+1, so at most s-2 factors are nonpure-x. In particular k>=2s ensures g>=t+u. Replace each high mixed or pure-y factor together with one pure-x factor by two x^r y^s factors: both exponent demands weakly decrease since 2r<=a and 2s<=c-D. Counts remain k. Thus both increments already belong to J^k for J=(x^a,x^r y^s), while the original is outside J^k as it is outside I^k. In a product dividing the x-increment let i count the mixed factors; then the x-exponent must be exactly X+1 and s*i<=Y. In a product dividing the y-increment let j count mixed factors; its y-exponent must be exactly Y+1=s*j. Necessarily j>=i+1. Adding gives
X+Y+2 >= a(k-i)+r*i+s(i+1) >= ak+s,
contradiction. The monomial x^(ak-1)y^(s-1) is standard because all generators except x^a need at least s units of y, and the pure-x demand is ak. Multiplication by x admits k pure factors; multiplication by y admits k-1 pure factors and one low mixed factor because r<a. Hence the lower bound is attained.

For the upper regularity bound assume X+Y>=ck+D-1. Write X=a*q+R,Y=c*p+S, 0<=R<a,0<=S<c. If q+p>=k then pure factors suffice. Otherwise q+p<=k-1, so X+Y<=c(k-1)-(c-a)q+R+S, implying (c-a)q<=a-D-1, in particular q<=a-2. Set t=floor(R/D), R=D*t+rem with rem<=D-1. Then q+t<2a<=k. Pack q pure-x factors, t high mixed factors, and k-q-t pure-y factors. The x-demand is X-rem; the y-demand is c(k-q)-D*t. From X+Y>=ck+D-1 and c>=a we obtain Y>=ck+D-1-a*q-D*t-rem>=c(k-q)-D*t. Hence every monomial of the requisite degree belongs to I^k. The standard witness x^(D-1)y^(ck-1) cannot admit any x-containing generator (they all need at least D units of x) and cannot admit k pure-y factors. Its degree is ck+D-2. This proves the claimed regularity.

## Kernel verification

[sims/BinaryHighGap69.lean](../sims/BinaryHighGap69.lean), immutable Git blob aa9d5530e5d51d4b643c4878f0eec9013fe3321f. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) compiled locally; eight printed declarations PASS, only propext, Classical.choice, Quot.sound, no sorryAx. The final universal theorem exact_binary proves both matching witnesses and the bounds over every nonnegative pair X,Y with precisely the five stated numerical hypotheses. The analytic bridge is the literal factor-count characterization and the Artinian socle/regularity formula. No reliance on finite enumeration or a fitted eventual sequence. Scoped novelty: A92's existing high-gap theorem uses auxiliary variables to raise b; this explicitly controls b with four generators in a fixed binary ring. Independent review and external-priority assessment pending.
