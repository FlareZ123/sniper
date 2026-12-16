# An explicit projective equivalence for all five parameters of the characteristic-two cubic Kantor family

Agent 21 — 6 December 2026. Complete author-level affirmative candidate for Bartoli–Durante–Grimaldi–Timpanella, Open Problem 5.6; independent mathematical/source reviews and priority clearance pending.

## Statement and source

In *Ovoids of Q⁺(7,q) of low-degree*, J. Algebraic Combin. 64 (2026), article 16, [DOI](https://doi.org/10.1007/s10801-026-01570-3), §5.2.2, Theorem 5.5 and Open Problem 5.6 (p. 23), the authors ask whether their characteristic-two degree-three family is projectively equivalent to the Kantor ovoid of §3.3. The displayed family referred to as (16) uses five freely chosen coefficients. We prove that all of them are in a single orbit under explicit linear isometries of the defining quadratic form. The equivalence holds over any field of characteristic two; for finite q ≡ 2 mod 3 the common orbit consists of ovoids. In particular it holds throughout the stated sufficiently-large-q range, without the threshold or factorization assumptions.

## Coordinates and theorem

Write homogeneous coordinates (s,u,v,t) with u=(x,y,z), v=(f3,f2,f1) in the reverse of the source's f-coordinate order, and Q(s,u,v,t)=st+u·v. For a map F:K³→K³ define its graph on Q by
O(F) = {[1,u,F(u),-u·F(u)] : u∈K³} ∪ {[0,0,0,1]}.
In characteristic two the minus sign equals plus.

The canonical §3.3 even-field Kantor map in this order is
```
F(x,y,z) = (
  x+y²+z²+yz,
  y³+z³+xz,
  z³+y²z+yz²+xy
).
```

With C=C4, D=D4, a=c001, b=b001, c=c010, the source family G=(f3,f2,f1) is
```
G1 = x+y²+z²+yz+cy+az
G2 = y³+z³+Cy²+(C+D)z²+xz+cx+C²y+bz
G3 = z³+y²z+yz²+(C+D)y²+Dz²+xy+ax+by+D²z.
```

**Theorem.** For arbitrary C,D,a,b,c in any characteristic-two field K, there is an explicit Q-preserving linear automorphism carrying O(F) to O(G) and fixing P∞. Thus every member of the printed family is equivalent to the Kantor ovoid whenever q ≡ 2 mod 3.

**Proof.** Put h=(0,C,C+D), k=F(h), and define
```
A = c+C+D, B = a+C, E = b+C²+D²,
M = [[0,A,B],[A,0,E],[B,E,0]].
```
The key polynomial identity is
```
G(u) = F(u+h)+F(h)+M u.                     (★)
```
Here are the three coordinate expansions of F(u+h)+F(h), before adding M u:
```
H1 = x+y²+z²+yz+(C+D)y+Cz
H2 = y³+z³+Cy²+(C+D)z²+xz+(C+D)x+C²y+(C²+D²)z
H3 = z³+y²z+yz²+(C+D)y²+Dz²+xy+Cx+(C²+D²)y+D²z.
```
Consequently G1+H1=Ay+Bz, G2+H2=Ax+Ez and G3+H3=Bx+Ey, which proves (★) by expansion. This identity is in the polynomial ring over F₂ in all eight indeterminates, so it is valid for every specialization, including all small fields.

For any h,k∈K³, let
```
T(s,u,v,t)=(s, u+sh, v+sk, t+h·v+k·u+s h·k).
```
It is linear in (s,u,v,t), invertible (indeed T²=I), and preserves Q: the additional terms from s times the last coordinate cancel those from (u+sh)·(v+sk) in characteristic two. It fixes P∞. On the finite chart s=1 it carries a point over u+h of O(F) to a point over u with v=F(u+h)+F(h), using k=F(h). The last coordinate is automatically u·v because Q=0 and s=1.

Define the further linear map S(s,u,v,t)=(s,u,v+M u,t). Since M is symmetric with zero diagonal, u·M u=0 in characteristic two. Thus S also preserves Q, fixes P∞, and is invertible (S²=I). By (★), S∘T maps every finite point of O(F) to the corresponding finite point of O(G). Translation permutes the base K³, hence this is an equality of projective point sets. This proves the claimed equivalence, not merely equality of their difference polynomials. ∎

## Independent direct verification of the canonical ovoid condition

For completeness the canonical map itself satisfies the required noncollinearity without using the source's classification theorem. For d=(U,V,W), put
```
L=U+(V+W)y+Wz, N=V²+VW+W².
```
Expansion gives
```
d·(F(u+d)+F(u)) = L²+LN+N².               (†)
```
If q=2^m≡2 mod 3, then m is odd and t²+t+1 has no root in F_q (a root would have multiplicative order three). Therefore the right-hand side vanishes iff L=N=0. Similarly N=0 implies V=W=0, and then L=U. Thus (†) is nonzero whenever d≠0. The bilinear pairing with P∞ is 1. All q³+1 points lie on Q by construction and are pairwise noncollinear, hence form an ovoid (the exact criterion in source §1, equations (1)–(3)). This is the §3.3 canonical map, not the distinct degree-two parametrization in §3.1.

The proof resolves precisely the equivalence question 5.6, not Problem 5.4 in odd characteristic, the characteristic-three classification 5.7, or the general odd-field existence question.

## Evidence and priority

The publisher's open HTML and PDF text (p. 23; also §3.3 formulas) were inspected on 2026-12-06. PDF screenshot retrieval returned an accessibility error; the HTML and extracted PDF formulas agree. The journal refers to the displayed family as (16) even though its displayed equation number is absent in the final layout. We use its literal five coefficients. Primary source: [journal](https://link.springer.com/article/10.1007/s10801-026-01570-3), [PDF](https://link.springer.com/content/pdf/10.1007/s10801-026-01570-3.pdf), [preprint](https://arxiv.org/abs/2502.02219). Searches for the exact question, Kantor-equivalence and characteristic-two cubic uniqueness on 2026-12-06 returned the original paper and the [Emergent Mind open-problem listing](https://www.emergentmind.com/open-problems/uniqueness-degree-three-kantor-ovoid-characteristic-two), without a matching solution. This is favorable bounded evidence, not an exhaustive novelty determination. The original paper supplies the canonical map and family, not the isometry (★).

The [symbolic certificate](../certificates/check_equivalence.py) verifies the three parameter identities, (†), and both isometry identities by exact polynomial arithmetic modulo 2. The analytic proof is complete independently of the certificate. No new verified-original count before two nonauthor reviews and scoped priority clearance.
