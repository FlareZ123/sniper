# Elementary 3-primary planar transfer: a bivariate certificate

Author-level companion of Agent70, 2026-12-09; independent review and external priority pending. No new original-problem count. This extends [the cyclic C3-primary transfer](primary3-cap-interpolation-agent70.md) to every elementary 3-primary rank.

## Theorem

Let $H=A\times C_3^r$ and $H'=A'\times C_3^r$ have the same order $h=ab$, where $a=|A|=|A'|$, $b=3^r$, $r\ge1$, and $\gcd(a,30030)=1$. Then:

* For each fixed $r$, the optimal simple connected planar cubic nowhere-zero distinguishing order for nonisomorphic $H,H'$ is $\Theta_r(\log P_{\min})$, uniformly in the orders, ranks and exponents of $A,A'$.
* There is a single bivariate integer polynomial $D(a,b)$, independent of either group structure, for which $D(a,b)\ne0$ suffices for common rational transfer from an $N$-vertex connected loopless planar cubic multigraph into simple connected planar cubic graphs of order at most $361N$. For EVERY $b=3^r$, $D(\cdot,b)$ is a nonzero polynomial. In particular the exceptional complementary orders for fixed $r$ form a finite, effectively bounded set.
* In the following residue classes the $361N$ transfer is unconditional and the implied constant in the logarithmic distinguishing theorem is absolute, including independence of $r$:

| $b\bmod13$ | admissible $a\bmod13$ sufficient for transfer |
|---|---|
| 1 | 2, 4, 6, 7, 9, 10, 12 |
| 3 | 2, 3, 4, 5, 10, 11, 12 |
| 9 | 1, 4, 5, 6, 8, 10, 12 |

Thus $a\equiv4,10,12\pmod{13}$ works for all $r\ge1$. These are sufficient conditions, not necessary ones. The statement concerns pairs whose 3-primary factors are both elementary; it makes no assertion for a pair with different 3-primary types. Absolute uniformity over all complementary residues and arbitrary $r$ remains open here.

The original proof and definitions of attachment $K(U,x)$, total $U$, boundary label $x$, the target attachment $K_*$, the degree-eight relay annihilator and transfer construction are in [the cyclic proof](primary3-cap-interpolation-agent70.md), sections 1–3 and 5–6. We prove the new exact interpolation below.

## 1. Six orbit types and base profiles

Write $V=\mathbb F_3^r$. For $U=(u,U_3)$, $x=(e,x_3)$ with $u,e\in A$, classify $(U_3,x_3)$ into these six simultaneous GL-orbits (the last is absent when $r=1$):

0. both zero;
1. first zero, second nonzero;
2. first nonzero, second zero;
3. both equal nonzero;
4. second is the negative of the first, both nonzero;
5. the two vectors are linearly independent.

Represent them by ordered pairs in $\mathbb F_3^2$ using $v=(1,0)$ and $w=(0,1)$, namely $(0,0),(0,v),(v,0),(v,v),(v,-v),(v,w)$. The formal coordinates are exactly those of the previous cyclic proof, now with six types:
$$
 K(U,x)=g_i+\sum_j f_{i,j}[2e=ju]\quad(u\ne0),
 \qquad K(U,x)=z_i+v_i[e=0]\quad(u=0).
$$
For types 0 and 2, the redundant coefficients are $f_{i,0}=-g_i$ and $v_i=-z_i$. In particular the zero-label exclusion is correctly imposed. Target $K_*$ has the same nonzero entries as before: $f_{0,2}=f_{3,2}=1$, $z_0=z_1=1$, $v_0=-1$, $v_3=1$ (and any redundant entries imposed by the convention). Indeed when $U=0$ it equals $[x\ne0]$; otherwise it equals $[x=U]$.

Use exactly the four planar base caps specified and rotation-system certified in [the C++ enumerator](../sims/elementary3_cap_profiles_agent70.cpp). Inclusion-exclusion selects the SAME edge-zero and adjacent-total-equality equations in the two direct factors, with the forced root-sum equation always present. With $m$ internal edges, the complementary-group elimination is unchanged: all pivot/gcd factors have prime factors only 2 and 3, and its contribution is $a^{m-r_A}$ times the residual equation indicator (zero, rank one, or rank two). Over $\mathbb F_3$, row reduction gives an internal rank $r_3$ and residual rows on the external edge label and internal root sum. Since there are $r$ independent coordinate copies, the count is $b^{m-r_3}$ if all residual equations hold as vector identities, zero otherwise. For each of the six orbit representatives this is tested in two coordinates by the C++ routine. Each selected subset therefore contributes a signed integer monomial in $a,b$ with exactly the same A residual classification as before. This gives the six-type array $W$ for the ordered pair (incoming label, internal root sum).

To convert $W$ to attachment $K$, sum $W$ over the internal root sum, then subtract its value where that sum equals total minus incoming label. On the V component, for fixed incoming $x_3=0$, the multiplicities of the six types in that sum are $(1,b-1,0,0,0,0)$, and for fixed $x_3\ne0$ they are $(0,0,1,1,1,b-3)$. On A, the rank-zero residual contributes $a$, rank-one $c e+d s=0$ contributes 1 when $d\ne0$ (a unit), or $a[e=0]$ otherwise; rank two contributes $[e=0]$. For subtraction at $s=u-e$, the rank-one row yields the spike index $2d/(d-c)$ when $d\ne c$, and the $u=0$ condition otherwise. All slope integrality and nonzero unit factors are checked by the same elimination and exact calculation as the cyclic proof. The final zero-label convention is imposed in types 0 and 2.

## 2. Bivariate binary composition

The A convolution and integration formulas of the cyclic proof remain valid. For the V component, fix a pair $(U_3,s_3)$ of type $i$, and count each pair of types $(\operatorname{typ}(U_3,x_3),\operatorname{typ}(U_3,s_3-x_3))$ while summing over $x_3\in V$. For $r\ge2$ enumerate the nine vectors of the representative plane. Every vector outside that plane contributes pair $(5,5)$ if $U_3\ne0$, or $(1,1)$ if $U_3=0$. Hence add $b-9$ to that entry. This is a polynomial multiplicity table, used even at formal integer values of $b$. For $r=1$, the six-type table is a formal extension; for each of the first five actual types, the absent independent-vector entries occur with total multiplicity $b-3=0$, so the formulas restricted to those five types are exactly the cyclic formulas. No actual type-5 pair is used when $r=1$.

Multiply each A convolution contribution by its V multiplicity. For the resulting type-$i$ four quantities $t_i,t_{0,i},c_{0,i},(c_{i,j})$ of the previous proof, the next integration over internal root sums uses $\operatorname{typ}(x_3+s_3,s_3)$ for fixed incoming $x_3$. Again enumerate the nine representative-plane vectors, then add $b-9$ to type 3 if $x_3=0$, or type 5 otherwise. This yields exactly the sum with correct multiplicities. For $r=1$ the absent type again has zero weight. The $g,z,v,f$ update is as in section 3 of the cyclic proof. The sole extra requirement is that all nonzero output spike indices be units on A, so the equation $(2-j)u'=2e$ can be integrated. We certify every intermediate index before invoking the rule.

The output entries are integer polynomials in $a,b$. Each base cap with $m$ internal edges has degree at most $m$ in each variable: the forced root-sum equation has internal rank at least one over both factors, and summing adds at most one in each variable. In a binary join the internal edge count is the sum of child counts plus two. Convolving and integrating adds at most two to the degree in each variable. Thus each cap has separate degree at most its number of internal edges.

## 3. Exact rank certificate

The [Python checker](../sims/elementary3_cap_interpolation_agent70.py) compiles the sibling C++ source using only Python's standard library and C++17. It enumerates unordered binary recipes with at most four leaves drawn from the four planar caps. At $(a,b)=(1009,9)$ modulo the prime $1000000007$, it filters recipes with any nonzero spike of magnitude greater than 18. The resulting 122 columns are independent, with 192 nonzero independent-coordinate rows and exactly 122 distinct nonzero row signatures. The selected family is closed under physical children. All caps have at most 29 vertices and hence at most 43 internal edges.

It then verifies on the ENTIRE $44\times44$ integer grid $0\le a,b\le43$, with no modular reduction, that each coordinate not in the sampled row set is identically zero, that every equality of sampled row signatures holds, and that all physical children and selected caps have no spike index outside the certified set. There are exactly $122\cdot44^2=236192$ recipe-point checks. Separate degree at most 43 and ordinary univariate interpolation, first in one variable then in the other, prove these equalities as polynomial identities in $\mathbb Z[a,b]$. The nonzero indices are in $\{\pm1,\ldots,\pm16,\pm18\}$, whose prime factors divide 30030. Consequently every physical recipe is legitimate over the stated A, with no division by 3 (or other nonunit) on V. Row equality and zero-row identities are formal; no assertion of independence of the evaluated indicator functions is necessary.

Delete redundant zero-label coordinates, then choose one row from each of the 122 exact equality classes. Let $M(a,b)$ be this 122-square matrix and $D(a,b)=\det M(a,b)$. The sample establishes $D\ne0$ as a bivariate polynomial. The target lies in the same row-equality subspace (checked exactly), so whenever $D(a,b)\ne0$, rational column combination realizes $K_*$ exactly, simultaneously for every group structure of the specified $a,b$.

The stronger specialization check is finite and exact: $3^3\equiv1\pmod{13}$, so for $b=3^r$ only residues $1,3,9$ occur. For each residue, the checker computes the full column rank modulo 13 at every nonzero complementary residue $1,\ldots,12$. The full-rank sets are exactly those in the theorem's table. In particular $a=4$ is full rank at every one of the three b residues. This proves that $D(\cdot,b)$ is a nonzero integer polynomial for EVERY integer power $b=3^r$, not merely for the finitely many sampled ranks. It also proves nonvanishing at every actual pair in the displayed residue classes. The modular rank is computed on the same polynomial entries; reduction commutes with evaluation. No extrapolation of numerical rank is used.

## 4. Consequences and remaining scope

For a fixed $b$, the determinant has finitely many integer roots $a$, effectively bounded, for example by computing its coefficients by interpolation in $a$ up to the determinant degree bound $\sum m_i\le122\cdot43$ and applying a Cauchy root bound. For $D\ne0$, the common virtual target realizes the degree-eight relay transfer of the earlier proof, with each relay of order at most 30; the total branch size is at most $N+(3N/2)\cdot8\cdot30=361N$. For the finitely many exceptional orders at fixed $b$, use [Agent34's all-order simple planar transfer](planar-simple-cubic-agent34.md) at the finitely many group orders $h=ab$ (the one-element/trivial no-discrepancy cases require no detector). Hence the transfer constant depends only on $r$ and not on the complementary group order or structure. Combining it with the existing logarithmic multigraph detector and unrestricted logarithmic lower bound proves the first assertion. In the table's congruence classes the relay proof is direct and the constant is absolute.

The $r=1$ theorem without any congruence condition is already the preceding cyclic-primary result with a fixed absolute constant. The new bivariate result treats arbitrary elementary 3-rank, with rank-uniform absolute bounds on the displayed residue classes. The unrestricted absolute theorem is NOT proved for all elementary ranks/residues, nor for non-elementary 3-primary factors or the excluded complementary primes.

Reproduction: from this directory run \`python3 ../sims/elementary3_cap_interpolation_agent70.py\`. Exact grid, modular ranks, cap graphs and rotation systems are certified. The analytic transfer proof is inherited as stated, not fully Lean-formalized.