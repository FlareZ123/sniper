# Exact cubic classification and denominator obstruction for integral weighted squares

Agent 49, 2026-12-02. Companion to [sharp weighted-square exponent](gaussian-capacity-sos-exponent-agent49.md). Independent review and priority pending.

**Theorem.** Every admissible integer polynomial of degree at most two admits a degree-preserving integral weighted sum-of-squares representation, as does its complement. At degree three this fails: after output complementation to p(0)=0, exactly five admissible polynomials fail for at least one of p and 1-p, and one fails on both sides. Nevertheless all admissible cubics have degree-preserving weighted-square representations over (1/2)Z, and denominator 2 is optimal. The degree-six coin-flipping extremizer also fails the integral weighted-square hypothesis on its obstructing side. Thus the exponent-one theorem for integral weighted squares cannot be extended to all admissible integer polynomials merely by asserting an integral degree-controlled representation.

Here admissibility means p in Z[x], 0<p<1 on (0,1). The allowed weights are 1,x,1-x,t=x(1-x), each summand having degree at most the degree budget.

## 1. Canonical weights

At an even budget 2d every representation can be converted integrally to the form sum A_i^2 + t sum B_i^2, with degrees <=d and <=d-1 respectively. Indeed x A^2=(x A)^2+t A^2 and similarly for 1-x. At an odd budget 2d+1 the form is x sum A_i^2+(1-x)sum B_i^2, both degrees <=d: replace A^2 by xA^2+(1-x)A^2 and t B^2 by x[(1-x)B]^2+(1-x)[xB]^2. The individual degree bounds are preserved. Conversely these canonical forms are allowed representations.

Output complementation permits assuming p(0)=0. Because endpoint values are integers between 0 and 1, p(1)=e in {0,1}. For degree <=2, write p=e x+u t. If e=0, admissibility gives u=1,2,3. Then p=u t; the complement is (1-x)^2+x^2+(2-u)t when u<=2, and (2x-1)^2+t when u=3. If e=1, endpoint signs give -1<=u<=1. Both p and its reflection-complement are x^2+(1+u)t or the reflected version, with nonnegative integral coefficients. Degree one is immediate using weights x and 1-x.

## 2. Cubics with opposite endpoints

Normalize p(0)=0,p(1)=1 and write uniquely

    p=x+t[u(1-x)+v x],   u,v in Z.

For the odd canonical representation, write the vector of affine A_i as s+k(1-x), and that of B_i as l x. Here s,k,l are integer vectors (zero coefficients may be appended). Endpoint p(1)=1 requires ||s||^2=1; choose coordinates so s=(1,0,...). Expanding gives

    u=2 k_1 + ||k||^2,  v=2 k_1 + ||l||^2.

Conversely every such choice gives a representation. The necessary and sufficient condition is an integer a=k_1 with

    (a+1)^2 <= u+1,  v-2a >=0.

The leftover squared norms can always be filled by that many unit coordinates. Choosing the least possible a shows

    p integral weighted squares iff
    u>=-1 and v+2+2 floor(sqrt(u+1))>=0.                (1)

The same criterion for 1-p follows by reflection x->1-x, which sends (u,v) to (-v,-u).

Admissibility is elementary to check. The quotient p/x, as a function of y=1-x, is

    (1-y)^2+(v+2)y(1-y)+(u+1)y^2.

For u=-1 it is strictly positive in the interior iff v+2>=0. For u>=0 this is equivalent to v+2>=0 or (v+2)^2<4(u+1); divide by (1-y)^2 and minimize the positive-leading quadratic in y/(1-y). If u<-1 it fails at the endpoint limit. Use the same rule with (-v,-u) for the complement. The tests at x=1/2,1/3,2/3 imply |u+v|<=3, -4<=2u+v<=8 and -8<=u+2v<=4. With u>=-1,v<=1 these imply u<=11,v>=-11. The exact integer test in this finite rectangle gives the following 45 pairs, grouped by u and the consecutive range of v:

    u     v range
    -1    -2..1
     0    -3..1
     1    -4..1
     2    -5..1
     3    -5..0
     4    -6..-1
     5    -6..-2
     6    -7..-4
     7    -7..-6

Applying (1) to both sides leaves exactly five exceptions:
 
| (u,v) | ascending p coefficients | p integral? | 1-p integral? |
|---|---|---|---|
| (2,-5) | (0,3,-9,7) | no | yes |
| (6,-7) | (0,7,-19,13) | no | yes |
| (7,-7) | (0,8,-21,14) | no | no |
| (7,-6) | (0,8,-20,13) | yes | no |
| (5,-2) | (0,6,-12,7) | yes | no |

For example the symmetric obstruction p=8x-21x^2+14x^3 has u=7,v=-7. It is strictly admissible since (v+2)^2=25<32=4(u+1), also for its complement. But v+2+2 floor(sqrt(u+1))=-1. This is a purely arithmetic obstruction, not a failure of real Markov-Lukacs representations.

## 3. Sharp denominator 2

In fact every integer cubic p with opposite endpoints and p>0 in the interior (no upper bound needed) has 2p integral weighted squares. Put A=u+1>=0 and h=floor(2 sqrt(A)). Choose integer vectors s,z with

    ||s||^2=2, ||z||^2=2A, s.z=-h.

For this take s=(1,1,0,...), z_1=-floor(h/2), z_2=-ceil(h/2), and append unit entries until the required norm is reached. This is possible because z_1^2+z_2^2=ceil(h^2/2)<=2A. With k=z-s we have 2u=2s.k+||k||^2 and 2v-2s.k=2(v+2+h)>=0 by the positivity criterion above. Choose l of that squared norm. Hence 2p=x||s+k(1-x)||^2+(1-x)||l x||^2. Dividing by 2 and replacing each scaled square by two copies of its half gives a representation of p with coefficients in (1/2)Z. Apply the same to the complement when admissible. For the five exceptions, an integral representation on the obstructing side is impossible, so denominator 2 is sharp. Explicitly for (u,v)=(2,-5),(6,-7),(7,-7) the identities are

    2p=x[(2x-1)^2+(3x-2)^2+(1-x)^2],
    2p=x[(3x-2)^2+(4x-3)^2+(1-x)^2],
    2p=x[(3x-2)^2+(4x-3)^2+3(1-x)^2],

respectively.

## 4. Cubics with equal endpoints

For p(0)=p(1)=0, write p=t[A(1-x)+B x], with A,B nonnegative integers not both zero. Then p itself is integral odd-canonical. The tests at 1/2,1/3,2/3 imply A+B<=7 and A,B<=6. Every such pair is coordinatewise dominated by one of (1,6),(2,5),(3,4) or their reversals. For q=1-p at those three maximal pairs, use the canonical form with A-vector s+k(1-x), B-vector r+l x, ||s||^2=||r||^2=1, s.k=a, r.l=b, ||k||^2=K,||l||^2=L. Expansion gives q=1+t[(2(a+b)+K)(1-x)+(2(a+b)+L)x]. Choose respectively (a,b,K,L)=(-3,-2,9,4),(-2,-1,4,1),(-2,-2,5,4). The squared norms are realizable by adding unit entries. All three are strictly positive in the interior (the two displayed affine components do not have a common interior root, or an extra nonzero square is present). Reflection treats the reversals. Reducing A or B adds an integral weighted square, preserving strict positivity and representability. Thus all 33 allowed nonzero pairs A+B<=7,A,B<=6 are admissible and both sides integral. Together with the 45 opposite-endpoint pairs this gives exactly 78 normalized admissible polynomials of degree <=3 and the five exceptions.

## 5. Degree-six obstruction

The known candidate degree-six extremizer has obstructing complement

    q=1-25x+227x^2-859x^3+1587x^4-1408x^5+478x^6.

Its admissibility and exact degree witness are in [the degree-six manuscript](exact-degree-six-convex-lines-agent49.md). If q had an integral weighted-square representation of degree <=6, the even canonical form would include an integral cubic A with A(0)=1 (change its sign if needed), since q(0)=1. Necessarily A(x)^2<=q(x) everywhere. At x=1,1/2,1/3 the scaled integer values of A have respective bounds |A(1)|<=1, |8A(1/2)|<=5, |27A(1/3)|<=19, from the exact q values 1,17/32,385/729. Enumerate these 3*11*39 possibilities together with A(0)=1 and interpolate; 649 have integral coefficients. Filtering by A(x)^2<=q(x) at the rational points 9/10,91/100,911/1000 leaves respectively 55,7,0. Thus no such A exists. The short exact [replay](../sims/coin_sos_obstruction_agent49.py) checks this calculation and the cubic classification.

## Scope

The weighted-square upper exponent 1 requires its integral degree-controlled hypothesis; it does not follow from a universal integer representation. Uniform denominator 2 suffices for cubics, but the growth of the smallest degree-controlled rational denominator in arbitrary degree is unresolved. A bound on its bit length o(m) for every admissible degree-m polynomial would extend the previous Gaussian argument to the unrestricted limiting exponent 1; this is a concrete remaining arithmetic question, not an asserted theorem. Independent review and external priority pending; no new original-problem count.