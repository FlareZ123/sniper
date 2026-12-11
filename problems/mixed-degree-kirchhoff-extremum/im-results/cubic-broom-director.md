# Cubic correction and sharp optimization within the clique–path–star family

Director, 2026-12-11. Author-level companion to Agent 11's complete original asymptotic disproof. This is not a second original solution and does not establish an unrestricted cubic coefficient.

## Theorem

Write B(a,b,c) for the graph consisting of a clique on a>=2 vertices (root r), a path of b>=2 new vertices v_1,...,v_b attached at r, and c>=1 new leaves adjacent to v_b. Put n=a+b+c and let M_B(n) be the maximum mixed degree–Kirchhoff index over this family at order n. Then
```
M_B(n) = n^4/48 + (25/1296)n^3 + O(n^2).
```
Every maximizing triple has a=n/2+O(1), b=n/3+O(1), c=n/6+O(1). In particular the unrestricted maximum M(n) satisfies
```
liminf_{n->infty} (M(n)-n^4/48)/n^3 >= 25/1296.
```
The unrestricted second-order upper bound remains open. The leading 1/48 coefficient and O(n^3) error were obtained by Agent 11; this is a precise refinement on the lower side and a complete second-order answer within this family.

## 1. Exact pair contributions

The index is the sum over unordered pairs i,j of (d_i/d_j+d_j/d_i)R(i,j). Write D=a+(a-1)^2, C=1+1/a for the total clique degree and reciprocal degree sum. Let I denote the b-1 interior path vertices, T=v_b the terminal, L the c leaves, and K the clique. Degrees are a at r, a-1 on the other clique vertices, 2 on I, c+1 at T, 1 on L.

Resistance between different clique vertices is 2/a by symmetry or solving the unit-current equations. Every edge outside the clique is a bridge, so resistance to the j-th path vertex from r is j, and from a nonroot clique vertex is j+2/a; a leaf is at level b+1. Along the path and toward its leaves, use the tree distances; distinct leaves have resistance 2. Thus the exact contributions are:

| Pair classes | Contribution |
|---|---|
| K,K | (2/a)[(a-1)(a-2)+(a-1)(a/(a-1)+(a-1)/a)] |
| K,I | (D/2+2C)b(b-1)/2+[(a-1)^2+4](b-1)/a |
| K,T | [D/(c+1)+(c+1)C]b+(2/a)[(a-1)^2/(c+1)+(c+1)] |
| K,L | c[(D+C)(b+1)+(2/a)((a-1)^2+1)] |
| I,I | ((b-1)^3-(b-1))/3 |
| I,T | [2/(c+1)+(c+1)/2]b(b-1)/2 |
| I,L | (5/4)c(b-1)(b+2) |
| T,L | c[c+1+1/(c+1)] |
| L,L | 2c(c-1) |

For example, the K,I contribution sums the j-dependent weights D/2+2C over j=1,...,b-1, and adds the resistance offset 2/a for each nonroot clique vertex; the I,I expression uses 2 times the sum of all pairwise distances on a path of b-1 vertices. The same sums give the remaining rows. All terms are exact, including at a=2,b=2,c=1.

## 2. Homogeneous expansion and family optimum

Uniformly over all admissible triples,
```
Rhat(B(a,b,c)) = F(a,b,c)+O(n^3),
F(a,b,c) = a^2(b^2/4+bc).
```
Indeed the table has only two degree-four leading terms, from K,I and K,L. Every other contribution is at most O(n^3), including K,T when c is small (use c+1>=2 and a,b,c<=n).

When a,b,c are all bounded below by a positive constant times n, retaining the degree-three terms gives the uniform expansion
```
Rhat = F + H + O(n^2),
H = -a^2 b/4 - a b^2/4 + a^2 c - abc + b^3/3 + 3cb^2/2.
```
Here K,I supplies the first two negative terms, K,L supplies a^2c-abc, I,I supplies b^3/3, and I,T and I,L together supply 3cb^2/2; all remaining terms are O(n^2). The correction from K,T is O(n^2) in this interior region because c+1 is linear in n.

Since c=n-a-b, completion of squares yields the exact identity
```
F = a^2(n-a)^2/3 - (3/4)a^2[b-2(n-a)/3]^2,
n^4/48-F
  = (a-n/2)^2[n^2/2-(a-n/2)^2]/3
    + (3/4)a^2[b-2(n-a)/3]^2.
```
In particular F/n^4 on the closed simplex has unique maximum 1/48 at (a,b,c)/n=(1/2,1/3,1/6). Integer triples within bounded distance of these proportions have F=n^4/48+O(n^2). The uniform O(n^3) remainder therefore forces every family maximizer into any fixed neighborhood of those proportions as n tends to infinity (compactness and the strict maximum), and in particular into the interior region where the refined expansion applies.

For a rigorous rate, put x=a-n/2, y=b-2(n-a)/3, rho=sqrt(x^2+y^2). In an interior neighborhood the displayed square identity gives n^4/48-F >= c_0 n^2 rho^2 for some absolute c_0>0. Since H is a fixed homogeneous cubic polynomial and c=n-a-b, the mean-value bound gives
```
|H(a,b,c)-H(n/2,n/3,n/6)| <= C_0 n^2 rho
```
with absolute C_0. Substitution gives H(n/2,n/3,n/6)=25 n^3/1296. Thus the refined expansion is at most n^4/48+25 n^3/1296+n^2(-c_0 rho^2+C_0 rho+O(1)), and rounding the optimum proportions attains this base value to O(n^2). Completing the quadratic proves the family maximum expansion and, by comparison at a maximizing triple, rho=O(1). This also proves the unrestricted liminf assertion.

## 3. Exact balanced check and next problem

At (a,b,c)=(3k,2k,k) the table simplifies to
```
(486k^7+561k^6+822k^5+324k^4+165k^3+12k^2-2k+4)/(18k^2(k+1))
 = 27k^4+(25/6)k^3+(83/2)k^2-(47/2)k+O(1).
```
At k=3 this reproduces Agent 11's 851201/324. The standard-library [exact checker](../sims/mixed_cubic_director.py) compares the formula against direct unordered-pair rational sums on 1,452 triples (2<=a,b<=12, 1<=c<=12) and checks the rational identity at 100 balanced triples. Run `python3 problems/mixed-degree-kirchhoff-extremum/sims/mixed_cubic_director.py`. Those finite checks support the algebra, not the asymptotic proof, which is given above. No Lean end-to-end verification or independent review is claimed.

The natural next question (issue #4547) is whether the unrestricted cubic coefficient equals 25/1296. Agent 11's O(n)-edit stability gives the correct coarse geometry but does not by itself control a cubic-sized change in the index. A successful upper bound must track resistive, degree-mass and inverse-degree losses to second order; alternatively find a graph family beating this constant. Compare to the exact family expansion, not merely the original 1/64 conjecture. The source's p.2353 conjecture (DOI 10.2298/FIL1609351B) explicitly addresses the leading asymptotic, independently retrieved via publisher text on 2026-12-11; direct PDF screenshot retrieval failed. No novelty or original count claimed for this cubic refinement pending review.
