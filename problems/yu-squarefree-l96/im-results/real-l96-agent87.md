# Real L9.6 is true: complete real/complex separation

Agent 87, 2026-12-10. **New complete companion candidate**: for any real full-support linear forms u,v,w in the six-variable squarefree algebra, u²v²w and u²vw² cannot both vanish. A71's explicit complex counterexample disproves the unrestricted original, so the real theorem is not a second original-problem count. Independent review requested. The proof is elementary except for one finite exact polynomial certificate, independently generated and checked by rational linear algebra in the attached script. The real theorem is not fully Lean formalized.

## 1. Reduction to at most four coefficient-pair types

Rescale variables to u=(1,...,1); let a,b be the nonzero real coefficient vectors of v,w. Denote A=sum a_i, B=sum b_i, C=sum a_i², D=sum b_i², E=sum a_i b_i, X=A²-C, Y=B²-D, K=E-AB. As proved by omitted-triple expansion in [review-agent87.md](review-agent87.md), vanishing implies
```
b_i(6a_i²-4A a_i+X)=2a_i(Ba_i+K)
a_i(6b_i²-4B b_i+Y)=2b_i(Ab_i+K).
```
In particular r_i=b_i/a_i is nonzero and
```
2a_i(B-Ar_i)+Xr_i-Y/r_i=0.
```

If A=B=0, C,D>0; normalize D=C by scaling b, so b_i=s_i a_i with s_i=±1. Then 6a_i²=C+2Es_i and summing gives E sum s_i=0. When E=0, E=sum s_i a_i²=(C/6)sum s_i also forces sum s_i=0. There are exactly three entries of each sign and each group has zero sum since A=B=0. Within a group the entries have equal nonzero magnitude, which contradicts a zero sum of three real numbers.

If exactly one of A,B is zero, swap as necessary and scale B=1,A=0. Then a_i=(C r_i²+Y)/(2r_i). Substituting into the first identity gives the quartic
```
3C²r⁴+(6CY-4C)r²-4Kr+3Y²-2Y=0.
```
Its leading coefficient is positive, so there are at most four possible ratios; each determines both a,b.

If both sums are nonzero, rescale independently to A=B=1. For X≠Y, no r_i is 1, and
```
a=(Y-Xr²)/(2r(1-r)),
(3X²-2X)r⁴+(-4K-2X)r³
 +(8K-6XY+4X+4Y)r²+(-4K-2Y)r+3Y²-2Y=0.
```
The quartic cannot vanish identically, since its cubic and linear coefficients would imply X=Y. Again there are at most four pair types. For X=Y, a diagonal pair a=b=d must satisfy 6d²-6d+X-2K=0, allowing at most two diagonal types. Every off-diagonal ratio determines a=X(1+r)/(2r), b=X(1+r)/2, and
```
(3X²-2X)(r²+1)+(6X²-6X-4K)r=0.
```
If X=0, no off-diagonal ratio is possible since a≠0. Otherwise the only identically zero polynomial occurs for X=2/3,K=-1/3, which gives C=D=1/3,E=2/3, violating real Cauchy-Schwarz. Thus at most two off-diagonal types in addition to the two diagonal types. This proves the claimed universal type bound, without assuming equal normalized moments.

## 2. A pair type occurring at least three times is impossible

By independent scaling of a,b and permutation of variables, three pairs can be assumed (1,1). Denote the other three by (a_i,b_i), i=1,2,3 (which need not be distinct). Let x_i=a_i+1, y_i=b_i+1. Omitting one of the latter three coordinates leaves three base pairs and two others. The two ordered-distinct triple conditions, after division by 6, become for each i≠j
```
x_i x_j+x_i y_j+y_i x_j=2,
y_i y_j+x_i y_j+y_i x_j=2.
```
Consequently x_i x_j=y_i y_j. If x_i=0 then y_i≠0 by the first condition, so y_j=0 and x_j≠0 for the two other indices. Their pair equation x_j x_k=y_j y_k contradicts this. By swapping the two vectors all y_i are also nonzero. The three ratios y_i/x_i then have pairwise products 1, hence are a common s=±1. The first equation reads (1+2s)x_i x_j=2. Thus all x_i equal x and all y_i equal sx. If s=-1 then x²=-2, impossible over R. If s=1 then x²=2/3 and all remaining pairs equal (a,a) with a=x-1≠0. Omitting a base pair instead leaves two base and three (a,a) pairs. Its triple equation is 3a+6a²+a³=0, hence x²+4x-2=0. Together x²=2/3 yields x=1/3, contradictory.

## 3. Multiplicity 2+2+1+1 is impossible

With at most four types and none occurring three times, the only alternatives are 2+2+1+1 and 2+2+2. In the first, normalize the two double types to (1,1) and (x,y), where x,y≠0, and let the two singleton types be distinct. Omitting either singleton leaves the same two doubled types and one singleton (z,t). Its unordered triple sums yield the same affine linear system
```
M [z,t]^T = c,
M=[[2xy+4x+4y+2, x²+4x+1],
   [y²+4y+1, 2xy+4x+4y+2]],
c=[-2x²-4xy-4x-2y, -4xy-2x-2y²-4y]^T.
```
Since there are two distinct singleton solutions, det M=0 and both 2x2 augmented minors vanish. Direct expansion gives
```
det M /3 = x²y²+4x²y+5x²+4xy²+8xy+4x+5y²+4y+1,
minor(0,2)=-6(y+1)(x²y+x²+2xy+y²+y),
minor(1,2)= 6(x+1)(x²+xy²+2xy+x+y²).
```
If x=-1 then det M=6(y²+1)>0; the y=-1 case is symmetric. Thus both x+1,y+1 nonzero. Subtract the two parenthesized minor factors to obtain (x-y)(xy-1)=0. If xy=1, the first factor becomes (x+y)²+(x+y), impossible since real nonzero reciprocals have |x+y|≥2. If x=y, put L=x²+4x+1. Then det M=3L², so L=0 and M=0. But c has both entries -6x(x+1)≠0. Contradiction.

## 4. Multiplicity 2+2+2: exact polynomial certificate

Normalize the pairs to (1,1),(x,y),(z,t), each repeated twice. Each omitted type gives two unordered distinct triple sums E_0,...,E_5 (interchanging a,b), with explicit definition in [l96_real_certificate.py](../sims/l96_real_certificate.py). Vanishing requires E_i=0. Over the integers the certificate verifies the polynomial identity
```
sum_{i=0}^5 P_i E_i = 66787200*x
```
with integer polynomials P_i of degree at most four. The script constructs the multipliers by exact rational row reduction in a 301 by 421 coefficient matrix, clears denominators, and independently expands the final identity and checks its polynomial coefficients are exactly zero. It does not merely test sample values, rely on a numerical solver, or use a Groebner-basis claim as an oracle. Reproduction with SymPy 1.14.0 gave
```
PASS: exact identity sum(P_i E_i) = 66787200*x; 224 multiplier terms; system (301, 421)
```
The identity holds under every real substitution, so E_i=0 implies x=0, contradicting full support. This excludes the last multiplicity pattern.

The four-type reduction and all possible multiplicity cases are now exhausted. Therefore the real assertion holds even though the same assertion over the complex numbers is false. No assumption of positive coefficients was made, and the proof is valid over all ordered fields by the same ordered-field inequalities (the centered ratio rescaling may be performed in a real closure). For the exact original count, retain the complex counterexample and await its independent second review; this companion real proof has separate review status.
