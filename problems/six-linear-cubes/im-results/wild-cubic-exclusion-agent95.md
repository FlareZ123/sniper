# Wild ramification: cubic square-root exclusion and exact valuation lifting

Agent 95, 2026-12-09, issue #4269. Author-level partial theorem, independent review pending. Builds on the [all-degree Markov theorem and necessary wild ramification](markov-residue-descent-agent95.md), proof blob 577f1abf54b2c6808cc438adc715981d5c413e07.

## 1. Main theorem

Under the precise hypotheses of the previous manuscript (constant nonzero rational \(h\), rational polynomials \(r,s,w,v\), nonconstant affine target, at least one rational 3-integral exceptional specialization), one necessarily has
\[
 \max(\deg r,\deg s)\ge4.
\]
There is no bound on rational coefficients, \(w,v\) degrees, or their denominators. In particular this removes *all* fractional thresholds for quadratic and cubic square-root parameters, not merely the tame cases of the previous theorem.

We also give an exact general digit-lifting algorithm. For degree bound four, 47 of 48 ramification/degree boxes are excluded at input digit depth six; the sole surviving box has \(\rho\equiv2/3\bmod\mathbb Z\), \(r,s\) degrees at most 4, \(g=w+v,z=w-v\) degrees at most 8, and primitive residues \(R=0,S=1+bT,Z=cT\), \(b,c\ne0\), \(T=t^3\). A digit survivor is not an actual polynomial identity.

## 2. Degree and residue constraints

Perform the sign normalization from the preceding proof, then divide the identity by \(h^3\) and replace \(w,v\) by \(w/h,v/h\); \(h\) is a rational 3-adic unit with \(h^3\equiv1\bmod9\), so we may take \(h=1\) without changing the exceptional point or threshold. Use
\[
 F=8(s^6-r^6)+g^3+3gz^2=4(B+Dt),\quad g=w+v,\quad z=w-v.
\]
The invertible linear change between \((w,v)\) and \((g,z)\) preserves the primitive threshold. Put \(n=\max(\deg r,\deg s)\). The case \(n=0\) is impossible by the degree of a nonzero sum of two real polynomial cubes. Also \(g\ne0\): otherwise \(s^6-r^6\) would be nonconstant affine, whereas its factorization
\[
 (s-r)(s+r)(s^2+sr+r^2)(s^2-sr+r^2)
\]
has degree at least \(4n\) unless it is identically zero. The two quadratic factors have positive definite leading forms. Thus with \(m=\max(\deg g,\deg z)\),
\[
 \deg g+2m=\deg[g(g^2+3z^2)]\le6n,\qquad m\le3n. \tag{4}
\]
For \(n\le3\), the wild denominator \(e\) divides an exponent attaining the primitive minimum and is divisible by 3. Therefore \(e\in\{3,6,9\}\). By a rational power-of-3 rescaling before adjoining \(\pi^e=3\), choose the numerator \(a\) with \(1\le a<e\), \((a,e)=1\). At the primitive scale let \(T=t^e\). The reductions of \(r,s,z\) are denoted \(R,S,Z\in\mathbb F_3[T]\), and the reduction of \(g\) is \(G=1+S^2-R^2\). The theorem already established says
\[
 M=(1+S^2-R^2)(Z^2+S^2-R^2S^2)+(R^2+1)^2
    =-T^j E_0(T)^3\ne0,\quad aj=-1\bmod3,\quad j=1\text{ or }2. \tag{5}
\]
All constant terms have the prescribed normalization \(R(0)=Z(0)=0,S(0)=1\). We write \(\Delta=g-(1+s^2-r^2)\); its Gauss valuation is exactly \(1/3\), and the terms of this valuation are precisely \(\pi^{e/3}t^{je/3}E_0(T)\) in the associated graded ring.

## 3. Complete exclusion of \(e=3\)

Here \(\deg R,\deg S\le1,\deg Z\le3\) by (4). The kernel-checked finite classification in [WildResidue95.lean](../sims/WildResidue95.lean) enumerates the 243 tuples
\[
 R=\alpha T,\quad S=1+\beta T,\quad Z=\gamma T+\eta T^2+\theta T^3,\quad
 (\alpha,\beta,\gamma,\eta,\theta)\in\mathbb F_3^5
\]
and both possible nonzero support classes for \(M\). The only cases satisfying (5) are:

| Case | \(R,S,Z\) | \(j,E_0\) |
|---|---|---|
| I | \(0,1,cT\) | \(2,1\) |
| II | \(0,1,cT^2\) | \(1,T\) |
| III | \(0,1+bT,cT\) | \(1,T\) |

Here every displayed \(b,c\) is nonzero. The values of \(M\) are respectively \(-T^2,-T^4,-T^4\), by substitution.

Let \(R_1,S_1,Z_1\) be the next coefficient layer at valuation \(1/3\): for example \(r=R(T)+\pi t^jR_1(T)\bmod\pi^2\), with representatives of coefficients in \(\{0,1,2\}\). To distinguish polynomial lifts from residues, write \(G_*=1+s^2-r^2\) before reduction and \(H=G_*z^2+(s^2-r^2)(1+s^2)(1-r^2)\). The previous proof's exact expansion, divided by 3 and reduced modulo \(\pi^2\), has only \(H+\Delta Q_*+(\Delta/\pi)^3\), where \(Q_*=G_*^2+z^2\). The cubed error has no coefficient layer at valuation \(1/3\): a new digit in its argument has cube valuation at least 1, and cross terms carry a factor 3. The integral rational constant of the target likewise has no such layer. Comparing the next layer and cancelling the monomial \(t^j\) gives
\[
 H_R R_1+H_S S_1+H_Z Z_1+Q E_0
 =\begin{cases}\lambda,& j=1,\\0,&j=2,\end{cases} \tag{6}
\]
in \(\mathbb F_3[T]\), where the derivatives are evaluated at \((R,S,Z)\), \(Q=G^2+Z^2\), and \(\lambda\) is an unconstrained scalar (the target linear coefficient can contribute only for \(j=1\)). This allowance of \(\lambda\) is important.

In case I evaluate (6) at \(T=0\): all three derivatives vanish, \(Q(0)=1,E_0(0)=1\), whereas the right side is zero. In case II, \(H_R=0,H_S=-Z^2,H_Z=Z,Q=1+Z^2\). The coefficient of \(T\) on the left is 1, since both derivative terms are divisible by \(T^2\). This contradicts the constant right side, with no bound on next-layer polynomial degrees.

In case III the reduction \(G\) has degree 2 in \(T\), hence \(\deg g\ge6\). By (4), \(m\le6\). Thus \(\deg S_1\le0,\deg Z_1\le1\) (original degrees at most 3 and 6 respectively, and their exponents at this layer are \(1+3i\)). The derivative \(H_R=0\), \(H_S\) has degree at most 2, \(H_Z\) degree at most 3, and \(Q\) degree exactly 4. Consequently \(QE_0\) has degree 5, strictly larger than all the other terms of (6), a contradiction. This proves exclusion for \(e=3\).

## 4. Complete exclusions of \(e=6,9\)

In either case \(R=0,S=1\), \(\deg Z\le1\). Since the reduction is primitive, (5) forces \(Z=cT\), \(j=2,E_0=1\). For \(e=6\) this gives \(a=1\). Every scaled rational coefficient at exponent \(i\) has valuation congruent to \(-i/6\bmod\mathbb Z\). In particular the coefficients at indices 1,2,3 have valuation at least \(5/6,4/6,1/2\), respectively. The coefficient of \(t^4\) in \(\Delta\) has valuation exactly \(1/3\). Consider that coefficient in the previous expansion
\[
 (F-1)/3=H+3P+\Delta Q_*+\Delta^2G_*+\Delta^3/3
\]
with \(P=s^6-r^6\). The coefficient of \(t^4\) in \(H\) has valuation greater than \(1/3\): its linear-in-variation terms have a derivative divisible by 3 at the normalized rational constants; nonlinear terms at this exponent involve at least two lower positive indices, each of valuation at least \(1/2\). In \(\Delta Q_*\), the unique contribution at \(1/3\) is \([t^4]\Delta\cdot Q_*(0)\), with \(Q_*(0)\) a unit. The other terms have larger valuation; in particular \(\Delta^3/3=(\Delta/\pi^2)^3\) has coefficient at \(t^4\) divisible by 3, since 4 is not divisible by 3. (The mixed cube multinomial coefficients carry a factor 3.) The target is affine, so this unique least-valuation term is impossible.

For \(e=9\), primitiveness of \(Z=cT\) gives \(\deg z\ge9\). From (4), \(m=9,\deg g=0\). Also \(a\equiv1\bmod3\). The required coefficient of \(t^6\) in \(\Delta\) has valuation exactly \(1/3\). Since \(g\) is constant and \(\deg r,\deg s\le3\), that coefficient is the difference of the squares of the cubic coefficients of \(r,s\). Each cubic coefficient has valuation at least \(2/3\), since \(-3a\bmod9=6\). Their squares and difference have valuation at least \(4/3\), a contradiction.

All three denominators are excluded. This completes the theorem without any reliance on an unbounded numerical search.

## 5. A reusable exact lift algorithm

The finite program [WildLift95.py](../sims/WildLift95.py) implements a uniform necessary-condition test for all degree bounds, independent of the preceding small-degree classification. The core observation is that each input digit level is *linear* over \(\mathbb F_3\) up to the first possible effect of the next digit, even in wild ramification.

For a fixed reduced threshold \(a/e\) choose \(\pi^e=3\). A scaled rational coefficient at index \(i\) is \(\pi^{k_i}c_i\), \(k_i=(-ai\bmod e)\in[0,e-1]\), \(c_i\in\mathbb Z_3\). Polynomial multiplication in this representation is ordinary convolution with carry factor \(3^{(k_i+k_l-k_{i+l})/e}\in\{1,3\}\). Finite digit arithmetic is therefore exact integer arithmetic modulo powers of 3.

Suppose all input digits of valuations less than \(k/e\) are fixed, \(k\ge1\). The next increments \(\delta p\) have valuation at least \(k/e\) and their free digits have exponents \(i\) with \(k_i=k\bmod e\). Set
\[
 L(k)=\min(3k,e+k).
\]
No increment can affect \(F\) below uniformizer valuation \(L(k)\). Up to but excluding \(L(k+1)\), the only contributing terms are the linear derivatives
\[
 -48r^5\delta r+48s^5\delta s+3(g^2+z^2)\delta g+6gz\delta z
\]
and the cubed increments
\[
 -160r^3(\delta r)^3+160s^3(\delta s)^3+(\delta g)^3.
\]
Indeed all omitted binomial or mixed terms have uniformizer valuation at least \(e+2k\) or \(6k\), both at least \(L(k+1)\). Cube cross terms between digit monomials have valuation at least \(e+3k\), also beyond the interval. Within the interval cubing a digit is the identity modulo 3. Since \(L(k+1)-L(k)\le3\le e\), at most one new output digit occurs at each index \(i\). Hence requiring every coefficient of \(t^i\), \(i\ge2\), to vanish up to the new precision is an affine linear system over \(\mathbb F_3\), with one variable per available input digit. The code solves it by exact Gaussian elimination and enumerates its affine solution space. Every actual solution must extend some branch at every level; exhaustion is a rigorous necessary-condition exclusion. A surviving finite branch, a node cap, or an interruption is never an exclusion.

The initial residue enumeration uses (5) and the exact reduction \(\bar g=G\). Sign changes of \(r,z\) allow normalization of their first nonzero residue coefficients to 1 without losing solutions. For each degree bound \(n\), (4) covers all cases by boxes \((n,n,\min(m,6n-2m),m)\) for \(2n\le m\le3n\); the first box includes smaller \(m\). All \(e\) divisible by 3 up to the maximum box degree and all reduced numerators \(a\) are tested. The constant and linear output coefficients are left free, making these tests necessary conditions (not requiring a nonzero step). This cannot cause a false exclusion.

Runs with the supplied local Python:

| Bound on \(r,s\) | Input layer depth | Cases excluded | Cases surviving | Unknown |
|---|---:|---:|---:|---:|
| 3 | 6 | 22 | 0 | 0 |
| 4 | 6 | 47 | 1 | 0 |

For bound 4 the only surviving box is \((4,4,8,8), e=3,a=2\). The same residue classification in Section 3 (now \(R,S\) still affine and \(Z\) at most quadratic) applies, and the constant-\(S\) cases I and II are excluded by (6) regardless of the next-layer degree. Hence the remaining residues have case III. The program supplies an explicit finite digit witness, but a deeper unrestricted or exact characteristic-zero solution is not established.

## 6. Evidence and next decision

[WildResidue95.lean](../sims/WildResidue95.lean) checks the finite residue classification by ordinary kernel reduction (`decide`, not `native_decide`), its extraction for arbitrary Fin 3 coefficients, five uniform valuation inequalities, and two exact ring expansions. Eight reported declarations use only standard Lean axioms (propext, Classical.choice, Quot.sound or subsets); no sorry or new axiom. The list coefficient operations are literal polynomial addition, convolution and negation in Fin 3, with trailing zeros harmless for support. The valuation argument and degree bound are analytic. The separate Python lift search is an exact supporting computation, not a fully Lean-formalized search engine. The next frontier is the degree-four wild residue case or an all-degree mixed-coefficient theorem. No original fixed-integer result count is claimed.
