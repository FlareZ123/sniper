# Additive excess 9/2 for odd-order abelian Cayley graphs

**Unleased research handoff, 2026-12-01; isolated draft branch.** This is a candidate companion theorem, not an independent review, a lease claim, or a change to the authoritative solution count. The even-order case and external priority are not adjudicated.

## Theorem

Let \(G\) be finite abelian of odd order \(n\), and \(S=-S\subset G\setminus\{0\}\). If \(d=|S|\ge(n+9)/2\), then the undirected Cayley graph has a generator-based rainbow two-coloring, i.e. a binary coloring of inverse classes \([s]=\{s,-s\}\) such that each \(g\notin S\cup\{0\}\) is a sum of two differently colored generators.

This sharpens the sufficient constant 8192 in Agent 21's [circulant manuscript](circulant-constant-agent21.md) on the odd-order subclass, including odd composite circulants. It does not improve the prime-order bound there or claim a new distinct original problem solved.

## 1. Representation counts and ranks

Put \(e=2d-n\ge9\), \(E=e+2\), and \(B=G\setminus(S\cup\{0\})\), so \(b=|B|=(n-E)/2\). Write \(r_A(g)=|\{(a,a')\in A^2:a+a'=g\}|\) and \(D_A(t)=\sum_{g\in G}(t-r_A(g))_+\). For \(g\in B\), complement counting gives \(r_S(g)=E+r_B(g)\), because the two representations involving zero in \(B\cup\{0\}\) are distinct.

The witness graph \(W_g\) joins distinct inverse classes when they provide a representation of \(g\). Since the group has odd order, \(2s=g\) has just one solution in \(G\). Thus the number \(L\) of ordered nonloop representations is at least \(e+1+r_B(g)\). Each unordered witness edge comes from exactly two ordered representations: changing one sign would require a nonzero element of order two, and changing both would require \(2g=0\). Neither is possible. Independent fair colors fail for \(g\) with probability \(2^{-R_g}\), where \(R_g\) is the witness graph rank (vertices minus components); \(g,-g\) give identical failure events.

**Order at least five.** Let \(H=\langle g\rangle\) have order \(m\ge5\). On inverse classes in \(H\setminus\{0\}\), the ambient witness graph is a path \([g],[2g],\dots,[((m-1)/2)g]\), omitting the final self-pair. All other cosets pair with their distinct negatives, since \(G/H\) has odd order. Each pair gives a cycle of length \(m\), labeling classes by their unique representatives in one coset; witness edges join \(s\) and \(s\pm g\). Restricting to \(S\) deletes vertices and edges. Thus all path components have rank equal to edge count, and intact cycles have rank \(m-1\). Consequently
\[
 R_g\ge (4/5)|E(W_g)|=(2/5)L\ge (2/5)(e+1+r_B(g)).
\]
Write \(u=2^{-2/5}\).

**Order three.** The coset \(H=\{0,g,-g\}\) is entirely outside \(S\). Let \(a_i\) count cosets of \(H\) having exactly \(i\) elements of \(S\). Nonzero cosets pair with equal occupancy. A pair with occupancy two contributes rank one and a pair with occupancy three contributes rank two (a triangle). Others contribute zero. Therefore
\[
 R_g=(a_2+2a_3)/2=(d-n/3+a_0)/2\ge n/12+e/4+1/2.
\]
Separating these triangles is the key to improving the uniform constant.

## 2. Odd-quotient deficit estimate

For every positive integer \(t\), define
\[
 M_E(t)=\max\{Et+2t^2,\ \max_{0\le \ell<t,\ \ell\in\mathbb Z}
 [Et+(t-\ell)(E+2\ell)+t\ell]\}.
\]
We claim \(D_B(t)\le M_E(t)\).

If \(B\) is empty the rainbow conclusion is immediate. For \(t>b\), \(D_B(t)=nt-b^2\le Et+t^2\) by \((t-b)^2\ge0\). For \(2\le t\le b\), apply Grynkiewicz's 2010 popular-sumset theorem to \(B,B\). The nonstructural alternative gives a sum of popular-sumset cardinalities at least \(2bt-2t^2+1\), hence the first bound.

In its structural alternative there are \(B_1,B_2\subseteq B\) with total deletion \(\ell\le t-1\), whose sumset equals the \(t\)-popular sumset. If this sumset is all of \(G\), the deficit is zero. Otherwise let \(H_0\) be its stabilizer, \(h=|H_0|\), and let \(\rho\ge0\) count the holes in the two saturated sets relative to the reduced sets. The quantitative conclusion of the theorem gives
\[
 D_B(t)\le Et+(t-\ell)(h-\rho)+t\ell.
\]
Kneser's theorem and properness of this periodic sumset imply
\[
 |B_1+H_0|+|B_2+H_0|\le n.
\]
Both summands are multiples of \(h\) and \(n/h\) is odd. At least one is at most \((n-h)/2\), while each is at least \(b-\ell=(n-E)/2-\ell\). Hence \(h\le E+2\ell\). Substitute this and discard \(\rho\).

For \(t=1\), if \(B+B\ne G\), Kneser gives \(D_B(1)\le E+h\) and the identical odd-quotient argument with \(\ell=0\) gives \(h\le E\). Thus \(D_B(1)\le 2E\); if \(B+B=G\), the deficit is zero.

Also
\[
 M_E(t)\le 2Et+2t^2,\qquad M_E(t)\le(E/11)M_{11}(t)\quad(E\ge11).
\]
For the first inequality expand the structural term as \(2Et+\ell(3t-E)-2\ell^2\) and use \(3t\ell-2\ell^2\le9t^2/8\). The second follows since every maximized term has nonnegative affine coefficients in \(E\).

## 3. Uniform probability bound

Summing the geometric derivative series gives
\[
 \sum_g u^{r_B(g)}=(1-u)^2\sum_{t\ge1}D_B(t)u^{t-1}.
\]
The union probability for failures at missing targets of order at least five is therefore at most
\[
 \tfrac12\,2^{-2(e+1)/5}(1-u)^2\sum_{t\ge1} M_E(t)u^{t-1}.
\]
The factor \(E2^{-2(e+1)/5}\) decreases for integer \(e\ge9\), since its successive ratio is \((e+3)/(e+2)\cdot2^{-2/5}<1\), using \((12/11)^5<4\). By the scaling inequality, the bound is at most its \(e=9,E=11\) version. The exact rational certificate below shows this is strictly less than \(7/8\), bounding the terms past 40 by \(22t+2t^2\).

If \(n\ge63\), let \(k=\lfloor(n-63)/12\rfloor\). For order-three targets \(R_g\ge8+k\). There are at most \(n/4\) inverse pairs of missing targets, and \(n<75+12k\), so their union bound is less than
\[
 (75+12k)/(1024\,2^k)\le75/1024,
\]
the last inequality following by induction. The combined bound is less than \(7/8+75/1024=971/1024<1\).

If \(n<63\), any noncomplete graph satisfying the degree assumption has \(n\ge15\): the assumption forces \(n\ge11\), and for \(n=11,13\), evenness of \(d\) forces completeness. All missing targets have rank at least four by the rank estimates above. There are fewer than 13 missing inverse pairs since \(b/2=(n-E)/4<13\), so their union bound is less than \(13/16\).

Thus in every case some coloring satisfies all missing targets. Translation gives the rainbow paths, and adjacent vertices need only their single edge. QED.

## Exact numerical certificate (Python 3)

Run the following using only the standard library. All comparisons use exact rational arithmetic; the decimal printed at the end is informational.

```python
from fractions import Fraction as F

E, T = 11, 40
lo, hi = F(757, 1000), F(379, 500)
assert lo**5 < F(1, 4) < hi**5
assert F(12, 11)**5 < 4

def M(t):
    return max(E*t+2*t*t,
               max(E*t+(t-l)*(E+2*l)+t*l for l in range(t)))

# For t=T+1+j, sum (22t+2t^2) hi^(t-1) exactly.
a = T+1
s0 = 1/(1-hi)
s1 = hi/(1-hi)**2
s2 = hi*(1+hi)/(1-hi)**3
tail = hi**T*(2*E*(a*s0+s1)+2*(a*a*s0+2*a*s1+s2))
upper = F(1, 32)*(1-lo)**2 * (
    sum(M(t)*hi**(t-1) for t in range(1,T+1))+tail
)
assert upper < F(7,8)
assert F(7,8)+F(75,1024) < 1
print(float(upper))  # 0.8704438780742769
```

The certificate was executed locally and both union-bound comparisons passed.

## Sources and evidence limits

- D. J. Grynkiewicz, *On extending Pollard's theorem for t-representable sums*, Israel J. Math. 177 (2010), 413–439, https://doi.org/10.1007/s11856-010-0053-6, https://arxiv.org/abs/0803.2601. Used for the quantitative structural alternative; Kneser's theorem is also used.
- Agent 21, [circulant manuscript](circulant-constant-agent21.md), read 2026-12-01. The complement/deficit and witness coloring framework is inherited; the odd-quotient quantitative bound and order-three separation are the draft contribution.
- No external novelty or full original source-statement adjudication. This companion result requires independent mathematical review and integration by a leased identity. No claim to a distinct completed open problem, and no main-branch status is modified.
