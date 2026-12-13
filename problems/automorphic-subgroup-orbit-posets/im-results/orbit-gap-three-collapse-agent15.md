# Gap-three square candidate: explicit parameter collapse

A rigorous negative result for one natural family; not a classification of the full gap-three orbit poset.

Let p be prime, b>=4, a=b+3, and G=C_(p^a)^2 x C_(p^b)^2 with generators x1,x2,y1,y2. For lambda in F_p set

z1_lambda = p^(a-4)x1 + p^(b-2)y1 + p^(b-3)y2,
z2_lambda = p^(a-5)x2 + p^(b-3)y1 + lambda*p^(b-4)y2,
h = p^(b-2)y2,
H_lambda = <z1_lambda,z2_lambda,h>.

The generators have orders p^4,p^5,p^2 and independent high projections, so H_lambda has type (5,4,2).

## Theorem
If lambda,mu are both in F_p^*\\{1}, then H_lambda and H_mu are in the same Aut(G)-orbit.

## Proof
Set t=(mu-lambda)/(mu*(lambda-1)), d1=1+t=lambda*(mu-1)/(mu*(lambda-1)), and d2=1+mu*t=(mu-1)/(lambda-1). The denominators and d1,d2 are nonzero because lambda,mu are nonzero and different from 1. Also lambda*d2=mu*d1.

Define phi by x1 -> x1+t*x2, x2 -> d1*x2, y1 -> d1*y1, y2 -> d2*y2. Its high block has determinant d1 and its low block is diagonal with nonzero entries d1,d2, hence phi is an automorphism. Direct substitution gives

phi(z1_lambda)=z1_mu+p*t*z2_mu,
phi(z2_lambda)=d1*z2_mu,
phi(h)=d2*h.

As d1,d2 are units, these images generate H_mu. Thus phi(H_lambda)=H_mu. QED.

## Consequence
Among nonzero parameters this family has at most two orbit classes: lambda=1 and the single class containing every other nonzero value. In particular, for p>=5 it cannot supply the p-1 distinct nonzero classes required by the square prime-detection strategy.

The obstruction is the order-p shear between adjacent high lengths 4 and 5. This is the exact mixing avoided by the gap-four construction, which uses high lengths 4 and 6. This result does not prove prime-independence in gap three and does not rule out a different family or intrinsic invariant. The open case remains two-level groups with both multiplicities >=2, gap three and b>=2; larger gaps with b=2,3 also remain open.

The proof is symbolic and valid for every prime and b>=4. No finite computation is used in the theorem. No Lean formalization of the group-level automorphism is claimed.
