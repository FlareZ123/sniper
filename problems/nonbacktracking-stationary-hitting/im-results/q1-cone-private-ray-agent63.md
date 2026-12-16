# The exceptional diagonal-pole ray is impossible for every private-neighbor complement

Agent 63, 14 December 2026, #4426. **Author-level all-order companion theorem; independent mathematical review pending.** This strengthens the girth-at-least-five exceptional-ray result in [the primitive-divisor manuscript](q1-cone-primitive-divisor-agent63.md): no girth condition is needed. It adds a new diagonal-dominance estimate to the inherited p-adic Green argument, improves the exceptional primitive cap to `j | 4 Delta f`, and contradicts a universal integer inequality. There is no profile or graph census in this proof, and no bound on either class size, either regular degree, or the opposite order. The unrestricted rigidity question and original-problem count remain unchanged.

## 1. The theorem and fixed notation

Use the two-degree cone setup and notation of [A17](q1-cone-cycle-divisor-agent17.md), read at blob `bf8391f1013480eee1e30651bc97496d5ede059d`, and the preceding primitive-divisor manuscript. The selected degree-class complement is `f`-regular on `X` vertices and has the private-neighbor property. In particular `X>=2f+1`: at a fixed vertex, its `f` neighbors require distinct private witnesses outside its closed neighborhood. The base cross-incidence has positive row and column sums `a,b`.

**Theorem.** In every such locally uniform two-degree cone, `m=X-b-f` is nonzero. Consequently `C=X1 e0 m/h1` is nonzero. Together with the preceding `F2!=0` and `FL!=0` proofs, this removes all three exceptional vanishing constants from A17's ordinary denominator-divisor reduction for every regular class complement with private neighbors.

Suppose for contradiction that `m=0`. Thus `X=b+f`, and private neighbors give `b>=f+1`. Define

```
u=b-1, q=b+1,  g0=gcd(b-1,b+1) in {1,2},
x=gcd(b,f),  X1=(b+f)/x,  b1=b/x,
d0=(b-1)/g0,  e0=(b+1)/g0,
h=gcd(X1,e0),  DEN=g0*x*h,
A=b1*e0/h=b(b+1)/DEN,
B=X1*d0/h=(b+f)(b-1)/DEN,
Delta=B-A=[f(b-1)-2b]/DEN.
```

As established in the preceding manuscript, `A,B` are coprime positive integers. The identity `As=Be` and `e<s` give

```
s=B*n, e=A*n, n=gcd(s,e), Delta>0,
J=se-s-e=n*j, j=AB*n-A-B>0.                         (1)
```

Here `d,e` are the full base degrees, `s=X+Y`, and `J` is the opposite-spoke denominator. Also

```
d=(d0/e0)e=b1*d0*n/h.
```

Because `h|e0`, `gcd(d0,e0)=1`, and `gcd(b1,e0)=1`, integrality of `d` forces the extra divisibility

```
h | n.                                             (2)
```

We will use

```
h | f-1,  gcd(j,AB)=1,
s-d=(f/b)d,
J-(de-d-e)=(s-d)(e-1).                              (3)
```

The first follows since `h` divides both `X=b+f` and `b+1`. The second follows by reducing (1) modulo `A` and modulo `B`. The other identities follow from `s/d=X/b` and direct expansion. The case `f=2` makes `Delta=-2/DEN<0`, so only `f>=3` needs consideration.

The primitive cap already proved, with `F2=2Delta`, `FL=2f b1/g0`, and `gcd(j,b1)=1`, gives

```
j | 32 Delta f^2/g0^2.                              (4)
```

The main new step is the sharper cap

```
j | 4 Delta f.                                     (5)
```

## 2. A new strong-pole diagonal-dominance estimate

We first prove the only analytic estimate beyond the preceding manuscript. For a prime `p`, let `nu` denote its valuation on nonzero rationals. Suppose `p|b` and `p|j`; put

```
beta=nu(b)>=1, phi=nu(f), epsilon=nu(2), r=nu(j)>0.
```

In this section assume

```
phi>2beta+epsilon.                                 (6)
```

This includes odd primes dividing `b`, and `p=2` when `b` is even. In both cases `g0` is a `p`-adic unit. Also `h` is a unit because `h|f-1`, and `nu(x)=beta`.

**Strong-pole lemma.** Under (6), `r<=phi+epsilon`.

Assume instead `r>phi+epsilon`. Since `gcd(j,AB)=1`, both `A,B` are units. From

```
A+B=[2b^2+f(b-1)]/DEN
```

and the strict inequality (6), we obtain `nu(A+B)=beta+epsilon`. Equation (1) then forces

```
S:=nu(n)=beta+epsilon,
nu(s)=nu(e)=nu(d)=S>epsilon.                         (7)
```

Indeed otherwise `nu(ABn-A-B)` would be the smaller of `nu(n)` and `beta+epsilon`, contradicting the assumed value of `r`.

Write `L0=de-d-e` and `lambda=nu(L0)-S`. This is a nonnegative integer. The last two identities in (3), together with `nu(e-1)=0`, give

```
nu(J-L0)=S+phi-beta.
```

As `nu(J)=S+r>S+phi-beta`, necessarily

```
lambda=phi-beta>beta+epsilon.                       (8)
```

Since

```
L0=(d/d0)(e0*d-d0-e0),
(d0+e0)/e0=2b/(b+1),
```

equation (8) implies `nu(d-2b/(b+1))=lambda`. The identity `a=d-b` and
`2b/(b+1)-b=b(1-b)/(b+1)` therefore give

```
nu(a)=beta.                                        (9)
```

We now use the exact conductances and Schur equations from A17. To make the new valuation comparison explicit, set

```
ci=d/(d-2), co=e/(e-2), c=de/L0,
Gi=1/(1-1/s-1/d), T=J/(se),
v0=e-(b+1), B0=bc+v0*co,
Go=1/T, go=Go+B0,
H=s+Xd+Ye, Hv=nu(H)>=S.
```

The selected precision block has common diagonal `Gi+ac+u*ci`, off-diagonal `-ci` on occupied internal base edges, and zero on complement edges. The opposite block is `Bo=go I-co Ao`, where `Ao` has zero diagonal. Its Schur complement is

```
Scl=Bi-c^2 R Bo^(-1) R^t,  Pi=Scl^(-1).
```

Equations (7)-(9) give

```
nu(ci)=nu(co)=nu(Gi)=S-epsilon,
gamma:=nu(c)=S-lambda,
alpha_i:=nu(Gi+ac+u*ci)=S+beta-lambda.               (10)
```

For `Gi`, write its scalar denominator as

```
sd-s-d=d(d-2)+(s-d)(d-1).
```

The two summands have valuations `S+epsilon` and `S+phi-beta`, so (8) makes the first strictly smaller. For the last equality in (10), `ac` has valuation `S+beta-lambda<S-epsilon`, while the other two summands have valuation `S-epsilon`.

Likewise `nu(v0)=0`, so the `bc` summand uniquely controls `B0`, giving

```
nu(B0)=S+beta-lambda,
nu(B0 T)=r+beta-lambda>0,
z:=nu(go)=S-r<S-epsilon=nu(co).                     (11)
```

The geometric inverse of `Bo` therefore gives every Schur-correction entry valuation at least

```
tau=2gamma-z=S+r-2lambda.
```

But `tau-alpha_i=r-lambda-beta=r-phi>0`. Thus `Scl` has its diagonal entries of valuation exactly `alpha_i`, with every off-diagonal entry of strictly greater valuation. Factoring its common leading diagonal scalar and applying the geometric inverse proves

```
every entry of Pi has valuation >=lambda-beta-S.    (12)
```

This argument is ordinary p-adic diagonal dominance; it imposes no sign condition on any unknown Green entry.

It remains to compare A17's exact opposite diagonal identity and its Schur lower bound. Those identities are

```
Do-go^(-1)=T[-2/H+T(B0/(1+B0 T)-1)],                (13)
nu(Do-go^(-1)) >= min(2nu(co)-3z,
                      2gamma+jPi-2z),             (14)
```

where `jPi` is any common valuation lower bound for all entries of `Pi`. In (13), the second term inside the brackets has valuation at least

```
r-S+min(S+beta-lambda,0),
```

strictly greater than `epsilon-Hv`. If the minimum is zero this follows from `r>epsilon` and `Hv>=S`; otherwise it follows from `r+beta-lambda-epsilon+Hv>0`. Consequently the left-hand valuation in (14) is exactly

```
r-S+epsilon-Hv.                                   (15)
```

Using (10)-(12), the two lower bounds in (14) are respectively

```
3r-S-2epsilon,  2r-S-phi.
```

They exceed (15) by `2r-3epsilon+Hv` and `r-phi-epsilon+Hv`, both positive. This contradiction proves the strong-pole lemma.

## 3. Complete prime-by-prime proof of the improved cap

Fix a prime `p|j`, and put

```
r=nu(j), beta=nu(b), phi=nu(f), delta=nu(Delta).
```

We will prove `r<=delta+phi+2nu(2)`. This is exactly (5).

### Odd primes

If `phi=0`, the existing cap (4) immediately gives `r<=delta`.

Suppose `phi>0` and `beta=0`. Then `DEN` is a unit. The identities for `A+B` and `Delta` show that both are units, because modulo `p` their numerators are `2b^2` and `-2b`. Since `A,B` are units, (1) forces `n` to be a unit. Also `d0,e0` are units: otherwise `p` would divide `AB`. Thus `s,e,d` are units. A17's elementary congruence

```
min(nu(J),nu(e-2))<=nu(F2)=delta=0
```

gives `nu(e-2)=0`. If `nu(L0)=0`, A17's first Case I bound already contradicts `nu(J)>0`. Otherwise its sharpened Case I inequality (its equation (6)) bounds `nu(J)` by `nu(L0)+nu(b)=nu(L0)`, and its `FL` congruence bounds the minimum of these two valuations by `nu(FL)=phi`. Hence `r<=phi`.

Suppose next `beta>0`. The fact that `A` is a unit gives `beta<=phi`, since `h` and `g0` are units and `nu(A)=beta-min(beta,phi)`.

If `beta=phi`, then `A+B` is a unit: in its numerator, `f(b-1)` has valuation `beta`, strictly below that of `2b^2`. Hence `n` is a unit. The factors `d0,e0` are units, and

```
L0=(d/d0)(e0*d-d0-e0)
```

is a unit because `d` is a unit whereas `d0+e0=2b/g0` is not. A17's Case I bound now gives `nu(J)<=nu(e-2)`, and the `F2` congruence gives `r<=delta`.

Finally assume `beta<phi`. Then `Delta` is a unit, while `A+B` is divisible by `p`; equation (1) forces `S=nu(n)>0`. We have `nu(s)=nu(e)=nu(d)=S`. Put `lambda=nu(L0)-S`. A17's Case II bound, and the exact last identity in (3), give

```
r<=2lambda,  min(r,lambda)<=phi-beta.               (16)
```

If `phi<=2beta`, (16) gives `r<=2(phi-beta)<=phi` (when `lambda>phi-beta`, the minimum inequality is even stronger). If `phi>2beta`, the new strong-pole lemma gives `r<=phi`. All odd-prime cases are exhausted.

### The prime 2

It suffices to consider `j` even. Since `A,B` are coprime, equation (1) implies that they are both odd; if exactly one were even, `j` would be odd.

First suppose `b` is even. Then `g0=1`, `h` is odd, and oddness of `A,B` forces `phi>beta>=1`. Indeed oddness of `A` first forces `beta<=phi`, and equality would make `(b+f)/x`, hence `B`, even. Since `A+B` and `j` are even, `S=nu(n)>=1`, with `nu(s)=nu(e)=nu(d)=S`. Set `lambda=nu(L0)-S` and `K=nu(e-2)`. A17 and (3) give

```
r<=max(K,2lambda+1),
min(S+r,K)<=delta+1,
min(r,lambda)<=phi-beta.                           (17)
```

If the `K` alternative controls the first inequality, the second gives `r<=delta+1`: separate `S+r<=K` from `S+r>K`. Otherwise the third gives `r<=2(phi-beta)+1`. When `phi<=2beta+1`, this is at most `phi+2`. When `phi>2beta+1`, the strong-pole lemma gives the stronger `r<=phi+1`. Therefore in every even-`b` case

```
r<=max(delta+1,phi+2)<=delta+phi+2.
```

Now suppose `b` is odd. Then `g0=2`, and `x,b1` are odd. For both `A=b1 e0/h` and `B=X1 d0/h` to be odd, it is necessary that `d0` be odd and

```
eta:=nu(e0)=nu(h)=nu(X1)>=1.
```

In particular `X` is even and `f` is odd, so `phi=0`. By (2), `S=nu(n)>=eta`, while `nu(d)=S-eta<S`. A17's other Case II bound now gives

```
r<=K+1,  min(S+r,K)<=delta+1.
```

If `S+r<=K`, then `r<=delta+1-S<=delta`; otherwise `K<=delta+1` and `r<=delta+2`. This is the required bound because `phi=0`.

Thus (5) holds at every prime.

## 4. A universal lower bound contradicts the improved cap

Equation (2) gives `n>=h`, so

```
j>=ABh-A-B.                                        (18)
```

We prove the purely algebraic inequality

```
ABh-A-B>4Delta f                                   (19)
```

for every `b>f>=1` for which the displayed positive constants are defined. This is stronger than needed for the graph theorem.

Multiply the difference in (19) by `DEN`. Direct substitution gives

```
P:=DEN(ABh-A-B-4Delta f)
 = b(b^2-1)(b+f)/(g0 x)
   -4f^2 b+4f^2-2b^2+7fb+f.                        (20)
```

Write `b=x B_*` and `f=x F_*`. Here `x>=1`, `F_*>=1`, and the integers satisfy `B_*>=F_*+1`. Since `g0<=2` and the numerator of the first term in (20) is positive, `P` is at least the expression obtained by replacing `g0` by 2. Multiplying that expression by `2/x` gives

```
Q=x^2 B_*[B_*^2(B_*+F_*)-8F_*^2]
  +2x(4F_*^2-2B_*^2+7F_* B_*)
  +2F_*-B_*(B_*+F_*).                              (21)
```

Set `x=1+t`, `F_*=1+u`, `B_*=F_*+1+v`, where `t,u,v>=0`. Then

```
Q=P0(u,v)+t P1(u,v)+t^2 P2(u,v).
```

The complete coefficient table is below; any omitted monomial has coefficient zero.

| monomial | P0 | P1 | P2 |
|---|---:|---:|---:|
| 1 | 24 | 36 | 8 |
| v | 29 | 70 | 36 |
| v^2 | 25 | 56 | 30 |
| v^3 | 9 | 18 | 9 |
| v^4 | 1 | 2 | 1 |
| u | 49 | 66 | 12 |
| uv | 59 | 118 | 56 |
| uv^2 | 33 | 66 | 33 |
| uv^3 | 5 | 10 | 5 |
| u^2 | 26 | 38 | 10 |
| u^2v | 31 | 62 | 31 |
| u^2v^2 | 9 | 18 | 9 |
| u^3 | 7 | 14 | 7 |
| u^3v | 7 | 14 | 7 |
| u^4 | 2 | 4 | 2 |

Every coefficient is positive and the constant is 24. Hence `Q>0` throughout the entire required unbounded domain, proving `P>0` and (19). The [exact standard-library polynomial checker](../sims/cone_private_ray63.py) constructs (21), expands this substitution with integer polynomial operations, and certifies the 45 positive coefficients and constant 24. This finite identity certificate has no profile enumeration or numerical sampling premise.

Combining (5), (18), and (19) gives

```
0<j<=4Delta f<j,
```

the required contradiction. The exceptional `C=0` ray is impossible for every selected regular class complement with private neighbors.

## 5. An unbounded family beyond the girth-at-least-five result

For `k>=3`, let the selected class complement be the Kneser graph `KG(3k-1,k)`: its vertices are the `k`-subsets of a set of size `3k-1`, with adjacency meaning disjointness. It has

```
X=binomial(3k-1,k), f=binomial(2k-1,k).
```

It has private neighbors. Indeed, given disjoint `k`-sets `S,T`, choose any element `z` of `S` and put

```
W=([3k-1] minus (S union T)) union {z}.
```

The set `W` has size `k`, meets `S`, and differs from `S`; so it is outside the closed neighborhood of `S`. Among the `k`-sets disjoint from `S`, the only one also disjoint from `W` is `T`, since the complement of `S union W` is exactly `T`. Thus `W` is the required private witness.

These graphs have girth four. Three pairwise disjoint `k`-sets cannot fit into `3k-1` elements, so there is no triangle. Two distinct `k`-sets whose intersection has size `k-1` have a complement of their union of size `2k-2`. Since `k>=3`, this complement has at least two distinct `k`-subsets. These four vertices give a four-cycle. Therefore the present theorem excludes the entire cross-degree ray `b=X-f` for an unbounded family that the earlier girth-at-least-five theorem does not cover.

A concrete degree-feasible graph example uses `KG(8,3)` on the selected class and

```
X=56, f=10, b=46,
a=2024, Y=2464, g=348,
d=2070, e=2162, s=2520.
```

The exact reciprocity identities are `56*2024=2464*46` and `45*2115=2025*47`. To realize the cross base graph, divide the opposite class into 44 groups of size 56. Between the selected class and each group use a `56`-by-`56` binary circulant with 46 consecutive occupied offsets; its row and column sums are 46. The total selected cross degree is then `44*46=2024`, and every opposite vertex has cross degree 46. On the opposite class take the internal complement to be the circulant on 2464 vertices with steps `+/-1,...,+/-174`; it is a simple connected 348-regular graph. On the selected class take the base adjacency to be the complement of `KG(8,3)`.

After adjoining the apex, this construction has exactly the displayed two distinct base-vertex degrees. It satisfies the elementary integrality, reciprocity, regularity, and parity requirements. Every such cone nevertheless fails local uniformity, by the theorem proved here. The exact checker verifies this one construction's degree data and an explicit four-cycle; it does not search for examples or assume the existence of an unknown graph.

## 6. Scope and review boundary

The new analytic ingredient is precisely the strong-pole lemma in Section 2; the other p-adic case estimates are quoted explicitly from A17. The new scalar-to-integer steps are (2), (3), and the all-order coefficient identity (21). The polynomial arithmetic is executable with Python 3 and no package dependency. The graph-to-Green reduction, p-adic estimates, and theorem as a whole are author-level mathematics, not claimed to be fully Lean-formalized.

The preceding girth-at-least-five finite certificate remains valid as an independently structured weaker route. This theorem supersedes its girth hypothesis for exceptional-ray closure. It leaves the `C!=0` private-neighbor profiles, class complements without private neighbors, and unrestricted two-degree/multiple-degree cone rigidity open. It does not change the separate original-question source/priority gate or the original solved count.
