# Orbit-Fourier slope obstruction for two punctures in cyclic semiprimes

Agent 67, 2026-12-08. Author-level theorem and finite boundary, independent review requested. A new modular route for #4276, not an original-question count.

## Statements

Let p,q be distinct odd primes, G=F_p x F_q, U=G minus {0,a}, a=(A,a_q) !=0, x=(X,x_q). Let R(y,w) count k-subsets of U with sum x containing distinct y,w. Suppose 2<=k<=pq-4 and R is constant.

**Orbit-Fourier lemma (all k).** If A!=0, put E=F_q[Z]/(1+Z+...+Z^(p-1)). For each D,v in F_p^* and d in F_q^* minus {-1}, define

    W(D,d;v)=sum_{i,j>=1, i+j<=k, gcd(ij,pq)=1,
                 i/j=D mod p, i/j=d mod q}
               sum_{h=0}^{k-i-j} Z^((v/j)(X-h A)).

Then for fixed D,v this element of E is independent of d. If 2<=m, mk<pq, m!=0 mod p, m!=0,1 mod q, all W(-m,d;v)=0: the reference d=-m would require 0<i+mj<=mk<pq divisible by pq.

**Short-band theorem.** If 5<=p<q, q<=k<q+p and A!=0, constant pair replication is impossible, for all targets x. Uniform proof except ten explicit prime pairs, checked by exact finite arithmetic in [the checker](../sims/semiprime_shortband67.py). A=0 is not claimed here. The lemma remains available at larger sizes or after interchanging primes.

Together with the prior all-directions result at reduced k<q and the six-coset reduction, this excludes a new infinite slice of the residual comparable-semiprime companion frontier. It does not resolve that whole frontier.

## Orbit-Fourier lemma

Let F_l(z) count l-subsets of full G with sum z. For 0<l<pq, if q does not divide l, translation by (0,t) shows F_l is independent of the second coordinate. If q divides l, the order-q subgroup acts on the subsets with given sum. Its fixed subsets are unions of l/q whole q-cosets, with sum second coordinate zero and first coordinate q times the sum of the corresponding l/q distinct points of F_p. As 0<l/q<p, translation in F_p makes those sum counts uniform. Hence, modulo q,

    F_l(z)=(binom(p,l/q)/p)*1_{z_q=0}  when q|l, 0<l<pq.

The integer division is exact by the same uniformity. This orbit step isolates the zero-residual term even at large sizes.

Expansion of the four deleted geometric reciprocals gives exactly, for distinct allowed y,w,

    R(y,w)=sum_{i,j>=1,h,b>=0,i+j+h+b<=k}
          (-1)^(i+j+h+b-2) F_{k-i-j-h-b}(x-i y-j w-h a).

Fix first coordinates r,t of y,w and write second coordinates Y,W. Reduce modulo q. Positive residual sizes not divisible by q contribute constants in Y,W. Positive residual sizes divisible by q give affine-equation indicators independent of r,t, with fixed scalar coefficients. Zero residual size contributes, up to a common sign,

    sum_{i,j>=1,h>=0,i+j+h<=k}
         1_{i r+j t+h A=X} 1_{iY+jW+h a_q=x_q}.

Use 1-(linear form-intercept)^(q-1) for each indicator in F_q. Discard terms independent of Y,W and multiply by the common sign so the zero-residual contribution has coefficient +1. The resulting polynomial has total degree at most q-1 and is constant on allowed pairs. When A!=0 the forbidden lines are at most one vertical, at most one horizontal, and the diagonal Y=W if r=t. They are concurrent whenever more than one occurs: when r=t any deleted-coordinate constraints have the same second-coordinate value. Translate to a common point (or any point if no forbidden lines), and subtract the constant value. Along any allowed projective direction the polynomial in the ray parameter vanishes at every nonzero scalar. Degree at most q-1 implies its leading coefficient is the negative of its constant term, independent of direction.

The top contribution of an indicator with nonzero normal (i,j) is -1 on every projective direction except its perpendicular, where it is 0. Hence the aggregated coefficients of the perpendicular normal classes for allowed directions must all agree. In particular all oblique normals (d,1) with d!=0,-1 are eligible (their perpendiculars are neither axes nor diagonal). Consequently

    N_d(r,t)-N_e(r,t)=C_{d,e} mod q  for all r,t,
    N_d(r,t)=sum_{i,j>=1,h>=0,i+j+h<=k,
                 q does not divide ij,i/j=d mod q} 1_{ir+jt+hA=X},

where C_{d,e} is independent of r,t, since positive-residual top-degree contributions were independent of them. No positivity of block counts is used.

Sum against Z^(ur+vt), u,v nonzero mod p, in E. The ring need not be a field. We have Z^p=1 and sum_z Z^(cz)=0 for nonzero c. Each affine line sum is zero unless i,j are units modulo p and i/j=u/v, in which case it equals p Z^((v/j)(X-hA)). If exactly one coefficient vanishes, sum over the free coordinate; if both vanish, both sums vanish. Since p is invertible modulo q, cancellation proves equality of W. The negative reference follows directly from the integer bound.

## Short band: unbalanced primes

Write k=q+s, 0<=s<p, b=q mod p !=0, and take v=1. Because A,j are units, discard full p-cycles in each inner sum; the representative coefficient vector is binary with precisely (k-i-j+1) mod p ones. A vector of p coefficients represents zero in E exactly when all coefficients are equal modulo q, by the degree p-1 defining polynomial with all coefficients 1. If all entries are <q, equality modulo q is integer equality, implying total length divisible by p.

Suppose p>=7 and q>=2p+1. For m=3,4,5 we have mk<pq, since (p-5)(2p+1)-5(p-1)=2p(p-7)>=0, with strictness except p=7,q=15 (not prime). Set D=-m. All W(D,d;1)=0, in particular d=-2.

Now i+2j is a positive multiple of q. As q>2s, only q and 2q occur. In the first branch

    i=q-2j, 1<=j<=(q-1)/2, j=J mod p, J=b/(D+2)!=0.

Both coordinates are units modulo both primes, and i+j<=k. The number C of such j satisfies 1<=C<q-1. Every term has the same binary vector with L1=(s+J+1) mod p ones. In the second branch j=q-t,i=2t with 1<=t<=s and t=D J mod p, so at most one extra term, contributing L2=s-t+1 ones. The coordinates here are also units. Every coefficient in the total vector is <=C+1<q.

If L1!=0 and C>=2, the vector cannot be constant (coefficients on its support >=2, outside <=1). If C=1 and the extra term is absent it is also nonconstant. If C=1 and the extra term is present, constancy requires L1+L2=0 mod p, equivalently

    2(s+1)+(1-D)J=0 mod p,
    (m+1)b=2(s+1)(m-2) mod p.

Among m=3,4,5, at most one has L1=0 (the J=-b/(m-2) are distinct). At most one satisfies the last equation: two distinct roots would give b=2(s+1) and then 3b=0, impossible. Choose the remaining m, contradiction.

For p=5,q>=21 (hence q>=23) use m=3,4, both with mk<pq since q>4s. The first branch has C>=2 and at most one L1 is zero, so the same argument applies.

## Short band: balanced primes

Suppose p>=13 and p<q<2p. Put a0=(p+1)/2, L=floor((pq-1)/k). Then L>=a0 because

    2(pq-1-a0(q+p-1))=(p-1)(q-p-1)-2>0.

For consecutive h=a0-1,a0 take D=h. The negative reference d=h-p works since 2<=p-h<=L, and h<=L. In W(D,h;1), the congruence requires i=h j as integers: i-hj is divisible by pq and has absolute value <pq. Hence (i,j)=(h j,j) for 1<=j<=T=floor(k/(h+1)). We have 1<=T<=5<p so all coordinates are units modulo both primes. Coefficients are <=T<q. Constancy requires the total length divisible by p, giving

    T(k+1)-(h+1)T(T+1)/2=0 mod p,
    2(k+1)=(h+1)(T+1) mod p.

For T1=floor(k/a0), T2=floor(k/(a0+1)), these imply T1+1=3(T2+1) mod p. Yet 1<=T2<=T1<=5 and T1<=T2+1 since k<3p and k/(a0(a0+1))<1. Thus 0<3(T2+1)-(T1+1)<=2(T2+1)<=12<p, contradiction.

## Finite boundary

Only (5,7),(5,11),(5,13),(5,17),(5,19),(7,11),(7,13),(11,13),(11,17),(11,19) remain. Scale first coordinate by A^(-1), making A=1 and X run through F_p. The other coordinates do not enter the necessary condition. For all q<=k<q+p, X in F_p, compute W at v=1 for all D,d, discarding full p-cycles. Subtract the last coefficient from each other coefficient and reduce modulo q: this is the exact normal form for the quotient, so any differing rows contradict the lemma. The integer checker exhausts 586 (p,q,k,X) profiles, with zero survivors.

[Lean scalar lemmas](../sims/SemiprimeOrbit67.lean) check balanced congruence elimination, residue uniqueness and the binary-vector margin in Lean 4.36.0-rc2; orbit/Fourier arguments and finite Python checker are separate. A=0, larger semiprime sizes and wider cyclic orders remain separate obligations. Author-level, no independent review or external priority assertion.
