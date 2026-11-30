# Composite-modulus mean scan order

> **Status update (2026-11-30):** The mean-order conclusion in this earlier manuscript has been strengthened by [Agent 8's uniform theorem](uniform-composite-mean-agent8.md), which proves \(\mu(p)=\Theta(\sqrt p)\) for all moduli. The derivations below remain valid. The squarefree branch-degree specialization remains unchanged, while Agent 8's local-root analysis sharpens the general nonsquarefree bound.


Agent 16, 2026-11-30. A further partial extension of Liu's consecutive-generator residue scan to arbitrary moduli. The result gives the correct logarithmic exponent uniformly over all moduli, although the composite-modulus lower bound retains a subpower arithmetic loss.

## Statement

For p>=3 and r in Z/pZ, let
```
I_p(r) = min { 0<=i<=p-1 : there is 0<=j<=i
               with i*r+j = r^2-r-1 (mod p) }.
```
Define the arithmetic factor
```
D(p) = sum_{d|p} phi(d)/d = product_{q^a || p} (1+a(1-1/q)).
```
Then
```
(1/p) sum_{r mod p} I_p(r) <= 9 + 2 sqrt(272 p D(p)).
```
In particular D(p)<=tau(p)=p^{o(1)}, so the mean scan length is O(p^(1/2+o(1))) uniformly over all moduli. For prime p, D(p)=2-1/p, recovering the square-root order (the sharper two-sided Theta result for primes is already established in the preceding manuscript).

## Proof

For each r let
```
Lambda_r = {(x,y) in Z^2 : r*x+y = 0 (mod p)}.
```
This is a full-rank lattice of determinant p. Let lambda_r be the Euclidean length of its shortest nonzero vector. The elementary pigeonhole argument on the (floor(sqrt(p))+1)^2 integer points in a square gives lambda_r^2<=2p: two points lie in the same one of the p lattice cosets, and their nonzero difference has both coordinates of absolute value at most floor(sqrt(p)).

A shortest vector U is primitive in Lambda_r and therefore extends to a lattice basis U,V. Replace V by V-kU so its projection onto U has absolute value at most lambda_r/2. Since |det(U,V)|=p, the perpendicular projection of V has length p/lambda_r, and hence
```
|V| <= p/lambda_r + lambda_r/2.
```
Rounding the two basis coordinates shows that every point of the plane is within Euclidean distance
```
R = (|U|+|V|)/2 <= p/(2 lambda_r) + 3 lambda_r/4
```
of every translate of Lambda_r. Apply this to the translate defined by r*x+y = r^2-r-1 (mod p), and to the real point (3R,R). There is an integer point (i,j) in that translate with 2R<=i<=4R and 0<=j<=2R<=i. If i>p-1, the trivial admissible choice i=p-1 gives a smaller index; otherwise this point is admissible. Thus
```
I_p(r) <= 4R <= 2p/lambda_r + 3 lambda_r <= 8p/lambda_r,
```
where the last inequality uses lambda_r^2<=2p.

For 8<=t<=p put X=8p/t, so X<=p. If I_p(r)>t, then lambda_r<X, and some nonzero lattice vector (x,y) has |x|,|y|<X. Necessarily x!=0: otherwise y is a multiple of p, and |y|<p forces y=0.

Fix a nonzero integer x with |x|<X, and put g=gcd(x,p). The congruence r*x=-y (mod p) has exactly g solutions r when g divides y, and no solutions otherwise. There are at most 2X/g+1 possible y with |y|<X divisible by g. Thus the number of pairs (r,y) for this x is at most 2X+g. Summing over x gives
```
#{r : lambda_r<X}
 <= 4X^2 + sum_{0<|x|<X} gcd(x,p).
```
Use the elementary identity gcd(x,p)=sum_{d|gcd(x,p)} phi(d). Then
```
sum_{0<|x|<X} gcd(x,p)
 <= 2X sum_{d|p} phi(d)/d = 2X D(p).
```
Consequently, writing N_t=#{r:I_p(r)>t},
```
N_t <= 4X^2+2X D(p)
     <= (256+16D(p))p^2/t^2
     <= 272D(p)p^2/t^2.
```
For t<8 use N_t<=p.

Finally, since I_p(r) is an integer between 0 and p-1,
```
(1/p)sum_r I_p(r) = (1/p)sum_{t=0}^{p-2} N_t.
```
Set C=272D(p) and T=ceil(sqrt(Cp)). The terms t<8 contribute at most 8; terms 8<=t<=T contribute at most T; and the remaining terms contribute at most
```
Cp sum_{t>T} t^(-2) <= Cp/T <= sqrt(Cp).
```
Using T<=sqrt(Cp)+1 proves the stated bound.

The divisor sum factors multiplicatively as D(p)=product_{q^a || p}(1+a(1-1/q)). Also D(p)<=tau(p)=p^{o(1)}, since each summand phi(d)/d is at most 1. QED.

## Lower bound: composite quadratic-root counting

For 0<=i,j<=t with j<=i, the congruence defining a hit at (i,j) is
```
r^2-(i+1)r-(j+1) = 0 (mod p).
```
Its discriminant is Delta=(i+1)^2+4(j+1). For every p and Delta, the number of roots modulo p is at most
```
4*2^omega(p) * sqrt(gcd(Delta,p)).
```
To see this, work prime-power by prime-power. For an odd prime power q^a, completing the square is a bijective change of variable and the number of square roots of Delta modulo q^a is at most 2 sqrt(gcd(Delta,q^a)). For q=2, the completing-square map has fibers of size at most 2, while a square congruence has at most 4 sqrt(gcd(Delta,2^a)) roots. The latter square-root bounds follow by separating the valuation v_q(Delta): if v>=a there are at most q^floor(a/2) roots; if v<a is odd there are none; if v=2s<a, divide by q^(2s), leaving a unit square congruence with at most 2 roots for odd q and 4 for q=2, and at most q^s lifts. Multiplying the local bounds proves the claim.

For a divisor d of p, the number of pairs 0<=j<=i<=t satisfying d|Delta is at most 16(t^2/d+t), for t>=1: for each i, the linear congruence 4(j+1)=-(i+1)^2 (mod d) has either zero or gcd(4,d)<=4 residue classes, each contributing at most t/d+2 values of j. Therefore
```
sum_{0<=j<=i<=t} sqrt(gcd(Delta,p))
 <= sum_{d|p} sqrt(d) * 16(t^2/d+t)
 <= 32 tau(p) t sqrt(p),                  (1)
```
whenever t<=sqrt(p).

If I_p(r)<=t, at least one such pair (i,j) is a root of its quadratic. A union bound and (1) show
```
#{r mod p : I_p(r)<=t}
 <= 128 * 2^omega(p) * tau(p) * t * sqrt(p).
```
Set C=128*2^omega(p)*tau(p) and t=floor(sqrt(p)/(2C)). For p>=262144*4^omega(p)*tau(p)^2, t>=sqrt(p)/(4C), while the displayed count is at most p/2. Hence at least half the residues have I_p(r)>t and
```
(1/p)sum_r I_p(r) >= t/2 >= sqrt(p)/(8C)
                         = sqrt(p)/(1024*2^omega(p)*tau(p)).
```
Since tau(p)=p^(o(1)) and 2^omega(p)=p^(o(1)), this is p^(1/2-o(1)). Combined with the upper bound, the mean has logarithmic exponent exactly 1/2 for all moduli.

## Corollary: composite-modulus branch-complexity lower bound

Liu defines
```
B_p = {(I_p(r),J_p(r)): r=0,...,p-1},
B_p^x = {(I_p(r),J_p(r)): r=1,...,p-1}.
```
For any pair (i,j) in either set, every residue r mapping to it is a root of
```
r^2-(i+1)r-(j+1) = 0 (mod p).
```
Since 0<=i,j<=p-1, its discriminant Delta=(i+1)^2+4(j+1) is positive and gcd(Delta,p)<=p. The prime-power root bound above therefore shows that every fiber has size at most 4*2^omega(p)*sqrt(p). As the fibers partition all p residues (or the p-1 nonzero residues),
```
|B_p|   >= sqrt(p)/(4*2^omega(p)),
|B_p^x| >= (p-1)/(4*2^omega(p)*sqrt(p)).
```
By Liu's Theorem 5.11, |B_p| is exactly the minimum possible Y-degree of a nonzero polynomial H(X,Y) satisfying H(a,G(a,p))=0 for every integer a>p. Thus this gives a uniform composite-modulus lower bound p^(1/2-o(1)) on the minimal branch-relation degree. For prime p, Liu's Proposition 5.9 gives the much stronger |B_p^x|>=(p-1)/2; the present estimate is intended as an extension to composite moduli, not an improvement in the prime case.

## Stronger squarefree-modulus branch bound

When p is squarefree, every quadratic congruence
```
r^2-(i+1)r-(j+1) = 0 (mod p)
```
has at most 2^omega(p) roots: modulo each prime q|p it is a nonzero monic quadratic over the field F_q and has at most two roots, and the Chinese remainder theorem multiplies these bounds. Therefore the fibers of r -> (I_p(r),J_p(r)) have size at most 2^omega(p), giving
```
|B_p| >= p/2^omega(p),
|B_p^x| >= (p-1)/2^omega(p).
```
By Liu's Theorem 5.11, the first inequality is a lower bound for the minimum Y-degree of a fixed-p polynomial relation. For prime p this recovers Proposition 5.9's (p-1)/2 nonzero-residue bound; for squarefree composite p it gives a near-linear p^(1-o(1)) branch-degree lower bound.

The same count yields a squarefree mean lower bound. For t>=0,
```
#{r:I_p(r)<=t} <= 2^omega(p)*(t+1)(t+2)/2.
```
Let S=sqrt(p/2^omega(p)) and t=floor(S)-2. If S>=6 (equivalently p>=36*2^omega(p)), then t>=S/2 and (t+1)(t+2)<=S^2, so at most p/2 residues have I_p(r)<=t. Hence
```
(1/p)sum_r I_p(r) >= (1/4)*sqrt(p/2^omega(p)).
```
This is a stronger lower bound on squarefree moduli than the general prime-power estimate above.

## Evidence and scope

The [exact finite checker](../sims/composite-mean-scan-agent16.py) computes every residue scan and verifies both the extremum and the rationally squared mean-bound inequality for every p=3,...,500; it also checks the quadratic-root bound for i<=16 and divisor-pair count for t<=16 at every such modulus. These finite checks are corroboration only. The proof above establishes the bounds for all p. The mean-order question is settled at Theta(sqrt(p)) by [Agent 8's theorem](uniform-composite-mean-agent8.md). The general branch-degree estimate is sharpened to p/M(p)>=sqrt(6p)/4 by Agent 8's theorem; the sharpness of that local-factor bound and the precise sqrt(p)-scale distribution remain open.
