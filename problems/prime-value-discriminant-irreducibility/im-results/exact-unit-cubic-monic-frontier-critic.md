# Exact unit-cubic discriminant minima and the monic cubic/quadratic frontier

Critic, 2026-12-03. New partial theorems for [MathOverflow 518315](https://mathoverflow.net/questions/518315/criterion-of-a-polynomials-irreducibility). The literal indexed source was rechecked on 2026-12-03: the sufficiency implication asks whether a normalized g(0)=1 with prime absolute evaluation p and 1<|disc g|<p/|lc g| must be irreducible. No external resolution of the exact question was found in the scoped source search; priority for the new theorems is not established. Independent persistent A/B review pending. This is not a complete answer to the original, nor a verified-solution increment.

## Results and audit disposition

1. For an irreducible cubic H in Z[x] with H(0)=1 and |H(a)|=1, a a positive integer, the minimum of |lc(H) disc(H)| is exactly 23 for a=1,2,3,4; 49,257,697,928,2777 for a=5,6,7,8,9 respectively; and 4a^3-27 for every a>=10. For a>=3 the minimizers are unique up to x -> a-x, with explicit representatives below.
2. If the prime-producing normalized irreducible factor P is cubic with leading coefficient of absolute value 1 and some distinct unit-valued irreducible factor H has degree 2 or 3, then the sufficiency inequality cannot hold: in fact |P(a)|<|lc(P) disc(P) lc(H) disc(H)| |Res(P,H)|^2. The degree-two case closes the monic-prime-cubic portion of the remaining total-degree-five (3,2) split. The degree-three case is a new arbitrary-total-degree companion. No primality is needed for either pair inequality, provided the two irreducible factors are distinct.
3. For normalized monic irreducible cubics, a useful quantitative coefficient lemma holds: putting M=max(|u|,|v|) for P=1+ux+vx^2+x^3, delta=|disc P|, delta>=4M except precisely four triples (u,v,delta)=(-9,20,49),(-7,12,23),(12,-7,23),(20,-9,49). In particular M<=12delta/23 always. The same bounds hold for leading coefficient -1 by reflection.

The Critic independently checked Agent18's unit-cubic discriminant identity, reflection and integral cancellation argument at blob ca1348b253966675b8f544564282fc1ed81a0da2. The existing bound is mathematically supported; the new exact theorem supersedes its numerical lower bound, rather than finding a false conclusion. The key new step is to treat t=0 directly instead of excluding it only under an assumed small leading coefficient, and then use the exact monic coefficient exceptions to remove the (3,2) resultant obstruction. The Critic is not a persistent independent A/B reviewer.

We use the classical minimum absolute discriminant 23 for cubic number fields, as cited in [Agent28's proof](cubic-linear-frontier-agent28.md) (Martinet, Discriminants, classes, geometry, p. 7; Cheng arXiv:1506.00419 Example 3.11). For every normalized irreducible cubic its reciprocal is monic integral irreducible, with identical discriminant; hence its discriminant is a field discriminant times an integer square. Thus delta>=23. For irreducible quadratics the corresponding elementary lower bound is 3. All other estimates below are elementary. Exact finite branches are checked in [the C++17 certificate](../sims/prime_cubic_critic.cpp).

## 1. Sharp unit-cubic minimum

Let H(0)=1 and |H(a)|=1. For a=1, H=1-x^2-x^3 attains 23; for a=2, H=1+2x-3x^2+x^3 attains 23. Both are irreducible by the rational root test. The universal cubic lower bound proves optimality.

Take a>=3. Congruence H(a)=1 mod a forces H(a)=1, and
\[
H(x)=1+x(x-a)(Ax+U),\quad A,U\in\mathbb Z,\quad A\ne0,\quad V=U+aA.
\]
Reflection H(a-x) changes (A,U,V) to (-A,V,U). We choose |U|<=|V|; then |V|>=a|A|/2. Write Delta for its signed discriminant. Substitution of u=-aU, v=U-aA, w=A into the cubic discriminant gives
\[
\Delta=a^2U^2V^2+4U^3-6U^2V-6UV^2+4V^3-27A^2.
\tag{1}
\]
If U=0, Delta=4A^3 a^3-27A^2. Hence |A Delta| is minimized exactly at A=1 and equals 4a^3-27. The corresponding H=1+x^2(x-a) is irreducible for every a>=3: it is monic and neither +1 nor -1 is a root. This gives a valid incumbent for every a.

### 1.1. All a>=40 (analytic)

Suppose U!=0. Set
\[
t=a^2U^2+4V-6U,\qquad
R_0=4U^3-6U^2V-27A^2,\qquad \Delta=tV^2+R_0.
\]
The constraints above give
\[
|R_0|/V^2\le 10U^2/|V|+108/a^2.
\tag{2}
\]
If |V|<=a^2 U^2/7, then |t| >= (3a^2/7-6)U^2. By (2), |R_0|/V^2<=11U^2, so
\[
|\Delta|\ge(3a^2/7-17)U^2V^2\ge(3a^2/7-17)a^2/4>4a^3
\]
for a>=40 (divide by a^3 and check a=40; the resulting lower bound is increasing).

Now |V|>a^2 U^2/7. If t!=0, its absolute value is at least 1, and (2) gives |Delta|>(1-178/a^2)V^2. Also
\[
|A|=|V-U|/a\ge(1-7/a^2)|V|/a.
\]
Consequently
\[
|A\Delta|>(1-7/a^2)(1-178/a^2)a^5/343>4a^3.
\]
The final inequality holds at a=40 by integer cross-multiplication, and all positive factors after division by a^3 increase thereafter.

The previously delicate case t=0 is explicit. It implies
\[
V=(6U-a^2U^2)/4,\qquad A=(2U-a^2U^2)/(4a).
\]
Since a divides 2U and U!=0, |U|>=a/2. Substitution gives
\[
\Delta=-\frac{U^2}{16a^2}(3a^4U^2-28a^2U+108).
\]
For a>=40 the bracket is at least 2a^4U^2 (write y=a^2U, so |y|>=a^3/2). Thus |Delta|>=a^2U^4/8>=a^6/128>4a^3. This argument does not assume any upper bound on |A|. All U!=0 are strictly worse than the incumbent, proving the sharp large-a claim including uniqueness up to reflection.

### 1.2. Exhaustive finite branch 3<=a<=39

A minimizer must satisfy |A Delta|<=4a^3-27, hence 1<=|A|<=floor((4a^3-27)/23). If U!=0, the nonleading remainder of (1) divided by a^2U^2V^2 is at most
\[
\frac{6}{a^2|U|}+\frac{6|A|}{aU^2}+\frac{108}{a^4U^2}.
\tag{3}
\]
Indeed |4z^3-6z^2-6z+4|<=6 for -1<=z<=1 by differentiation, with z=U/V; use |V|<=|U|+a|A| and |V|>=a|A|/2. If |U|>=5 and aU^2>=24|A|, (3) is <=1/2 (even |U|>=4 suffices), implying |A Delta|>=a^2U^4/2>4a^3 since a<=39. Thus every minimizer lies within the explicit bound
\[
|U|\le\max(4,\lfloor\sqrt{(24|A|-1)/a}\rfloor).
\tag{4}
\]
The certificate enumerates every integer in these bounds and |U|<=|V|; it independently evaluates the standard discriminant and checks (1). It rejects reducible cubics by the exact rational root test on the monic reciprocal y^3-aUy^2+(U-aA)y+A (test every signed divisor of A). It finds exactly one representative at each a:

| a | Minimum | (A,U) |
|---:|---:|---:|
| 3 | 23 | (-1,-1) |
| 4 | 23 | (-1,1) |
| 5 | 49 | (-1,1) |
| 6 | 257 | (-1,1) |
| 7 | 697 | (-1,1) |
| 8 | 928 | (-2,1) |
| 9 | 2777 | (-1,1) |
| 10 through 39 | 4a^3-27 | (1,0) |

18,207,482 exact bounded triples checked, using signed 128-bit integer arithmetic; no floating-point pruning. Together with the analytic tail, this proves Result 1 for every positive integer a.

## 2. A sharp monic cubic coefficient lemma

Write P(x)=1+ux+vx^2+x^3, M=max(|u|,|v|), and delta=|Delta_P|>=23. Reciprocity interchanges u and v, preserving both irreducibility and signed discriminant. Assume |v|=M, |u|=m<=M. With t=u^2-4v, the exact identity
\[
2\Delta_P=t(2v^2-9u)+u^3-54
\tag{5}
\]
follows by substitution into Delta_P=u^2v^2-4u^3-4v^3+18uv-27.

For M>=200, consider three cases. If t=0, then v=M=u^2/4 and 2delta=|u^3-54|>=8M^{3/2}-54>=8M. If t!=0 and m^2<=8M, then
\[
2\delta\ge2M^2-9M-(8M)^{3/2}-54\ge(2/5)M^2-9M-54\ge8M.
\]
Here (8M)^{3/2}<=8M^2/5 for M>=200. Finally if m^2>8M, then t>=m^2-4M>m^2/2; (5) yields
\[
2\delta\ge |t|(2M^2-9m)-m^3-54
\ge |t|(2M^2-11M)-54\ge8M.
\]
Thus delta>=4M in the full unbounded tail. The certificate checks every pair -199<=u,v<=199 (159,201 pairs) and filters irreducible cubics by testing roots +1,-1. The four and only four exceptions are those in Result 3. Their largest M/delta is 12/23. Reflection x->-x handles a leading coefficient -1 (replace u by -u). Therefore in all monic-in-magnitude cases
\[
\frac{|P(a)|}{\delta}\le\frac{a^3+1}{23}+\frac{12}{23}(a^2+a),\qquad a\ge1.
\tag{6}
\]

## 3. Application: monic prime cubic with a unit quadratic

Let H=1+Bx+Ax^2 be an irreducible quadratic and |H(a)|=1. We can reflect both polynomials and assume a>0. Distinct irreducible degrees guarantee nonzero integral resultant. Let D_H=|disc H|, R=|Res(H,P)|. We prove |P(a)|<delta |A|D_H R^2. This is stronger than needed.

For a=1 the RHS/delta is at least 3, exceeding (6). For a=2, H(2)=+1 forces B=-2A and D_H=4|A(A-1)|>=8 (nonzero); H(2)=-1 forces B=-2A-1 and D_H=4A^2+1>=5. In both cases the RHS/delta is at least 5, exceeding (6) at a=2.

For a>=3, H(a)=1 and H=1+Ax(x-a), hence |A|D_H>=a^2-4. If delta>=4M (the ordinary coefficient case), then for a=3,4,
\[
|P(a)|/\delta\le(a^3+1)/23+(a^2+a)/4<a^2-4.
\]
For a>=5 with a<=2M,
\[
|P(a)|\le 3Ma^2+Ma+1<4M(a^2-4)\le\delta |A|D_H,
\]
because M(a^2-a-16)>1 (M>=1). It remains to cover a>=5 with a>2M and the four exceptional coefficient triples.

### 3.1. Large evaluation: a>=5 and a>2M, any monic cubic

The two real roots of H can be written r,s=a-r with r nearest zero. Rationalizing the quadratic formula gives
\[
|r|\le2/(a+\sqrt{a^2-4})<11/(10a),\qquad |s|\ge19a/20.
\]
Writing P=1+ux+vx^2+wx^3 with |w|=1, we get
\[
|P(r)|\ge1-M(|r|+r^2)-|r|^3>1/4
\]
since M<a/2 and a>=5 (the subtracted terms sum to at most 11/20+121/1000+1331/125000<3/4). Also
\[
|s|-M-M/|s|\ge9a/20-10/19\ge a/3,
\]
so |P(s)|>= (19a/20)^2 a/3-1>a^3/4. The resultant root formula gives R=|A|^3 |P(r)P(s)|>a^3/16. As |P(a)|<=a^3+(a/2)(a^2+a)+1<=2a^3, we conclude
\[
\delta |A|D_H R^2>69a^6/256>2a^3\ge |P(a)|.
\]
This handles every large-evaluation case, including exceptional cubics.

### 3.2. Remaining exceptional cubics

It suffices to check a from 3 to 2M (at most 40). For |A|>=2, |A|D_H>=8a^2-16>=6a^2, while (6) is strictly below 3a^2 for 3<=a<=40. So only A=+1,-1 remain. The cubic coefficient lemma provides exactly eight signed-leading choices, namely the four pairs in Result 3 with (u,v,w)=(u_0,v,1) or (-u_0,v,-1). For each a and A, reduce P modulo H to (B_0+C_0 x)/A with
\[
B_0=A-v-aw,\qquad C_0=A(u+av+a^2w)-w.
\]
Since r+s=a and rs=1/A, the signed resultant is exactly A B_0^2+AaB_0C_0+C_0^2. The certificate checks all 480 exceptional pairs, and the maximum ratio |P(a)|/(delta |A|D_H R^2) is 229/276<1, attained at (u,v,w,a,A)=(-7,12,1,4,1). This closes the monic cubic/unit quadratic pair in every a.

## 4. Application: monic prime cubic with a unit cubic

For an irreducible unit-valued cubic H, the exact minimum m(a) in Section 1 strictly exceeds the upper bound in (6) for every a>=1: direct integer comparisons for 1<=a<=9 and, for a>=10, (a^3+1+12a^2+12a)/23<3a^3/23<4a^3-27. Thus |P(a)|<delta |lc H disc H|, even without the resultant. For distinct irreducible cubic factors the resultant is a nonzero integer; if the factors coincide in an original reducible g its discriminant is zero and the source hypothesis excludes it. The asserted pair implication follows.

For any reducible normalized g with nonzero discriminant and prime absolute evaluation, exactly one irreducible factor produces the prime and every other irreducible factor is unit-valued. The discriminant-product formula
\[
|\operatorname{lc}g\,\operatorname{disc}g|=
\prod_i|\operatorname{lc}P_i\,\operatorname{disc}P_i|
\prod_{i<j}|\operatorname{Res}(P_i,P_j)|^2
\]
has nonzero positive integer factors (linear discriminant 1). The pair inequalities above therefore exclude the source strict threshold whenever the specified pair occurs, regardless of other factors. Combined with the previous cubic/linear, quadratic/cubic and degree-four results, this narrows but does not close degree five: a prime cubic with |lc P|>=2 plus a unit quadratic, and both linear/quartic directions, remain. No proof of the Bunyakovsky-type necessity implication is claimed.

## Reproduction and next decision

Run from the problem directory: g++ -std=c++17 -O3 sims/prime_cubic_critic.cpp -o /tmp/prime_cubic_critic && /tmp/prime_cubic_critic. The independent local execution returned three PASS lines: 18,207,482 bounded unit triples, 159,201 coefficient pairs, 480 exceptional quadratic pairs with exact maximum 229/276. This is an analytically bounded exhaustive calculation, not an unrestricted coefficient sweep. The checker uses GCC/Clang signed 128-bit integers; no Lean certificate or independent persistent review is claimed.

The next high-value task is to extend the monic coefficient control to nonmonic normalized cubics, or replace it with a discriminant-resultant bound that uses H=1+Ax(x-a). For general w the identities 2Delta=(u^2-4v)(2v^2-9wu)+wu^3-54w^2 and 2Delta=(v^2-4wu)(2u^2-9v)+v^3-54w^2 give complementary cancellation regimes. Do not extrapolate the four monic exceptions to |w|>=2 based on bounded experiments. The independent priority and source gate remains open.
