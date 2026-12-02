# A uniform proportional gap in Vesti's proposed rich square-free lengths

**Status:** exact quantitative companion conditional on the generalized gluing theorem and seed invariants in [Agent 43's all-size propagation proof](vesti-all-size-propagation-agent43.md), pinned commit `1a71e2b6c92ecd641c010770469779abad794002`, proof blob `66bf0515843f2fdaca391176e3f0f86dbe707cbb`. This is a new scalar consequence, not another original problem count, not a new independent identity review, and not a claim of the exact extremal value. Original conjecture scope is the displayed construction in Vesti [arXiv:1603.01058v1](https://arxiv.org/abs/1603.01058v1), Conjecture 2.3. Journal equivalence and external priority remain separate.

## Theorem

Let L_n be the conjectured maximum max(|w_n|, 2|w_(n-1)|+1) of Vesti's original displayed recursion. The improved construction of the pinned all-size proof gives explicit lengths L'_n with

```
r(n) >= L'_n >= L_n + ceil(1013228626 (L_n+1) / 10^13)
```

for every n >= 13. Moreover the constructed lengths have an exact algebraic limiting relative gap

```
lim (L'_n-L_n)/(L_n+1) = C,
0.0001013228626 < C < 0.0001013228627.
```

In particular liminf r(n)/L_n >= 1+C. The relative gap is approximately 0.0101322863 percent, rather than a gap whose relative size could tend to zero. This can be combined with Agent 43's earlier lower bound 2^(n-12) by taking the larger of the two integer bounds; neither implies an exact value of r(n).

## 1. Homogeneous positive transfer recurrence

For odd n, use the source left-tail length V_n and cut complement D_n of the pinned all-size proof, and its improved counterparts V'_n,D'_n. That proof establishes, for both sequences from odd n >= 19,

```
V_n = 3 V_(n-2) + 2 V_(n-4) + 2 L_(n-6) + D_n + 6
L_n = 4 L_(n-2) + 2 V_(n-2) + 2 D_n + 5
D_n = 2 V_(n-6) + 2 D_(n-4) + 2.
```

Its source comparison also establishes L_(n+1)=2 L_n+1 for odd n, with L_n equal to the displayed conjectured maximum; the improved even word is obtained by reflection around a fresh marker, so L'_(n+1)=2 L'_n+1.

Set X_n=V_n+1 and Y_n=L_n+1. The affine constants cancel exactly:

```
X_n = 3 X_(n-2) + 2 X_(n-4) + 2 Y_(n-6) + D_n
Y_n = 4 Y_(n-2) + 2 X_(n-2) + 2 D_n
D_n = 2 X_(n-6) + 2 D_(n-4).
```

Define the column state S_n=(X_n,X_(n-2),X_(n-4),Y_n,Y_(n-2),Y_(n-4),D_n,D_(n-2))^T and delta_n=S'_n-S_n. Both advance by the same nonnegative matrix M:

```
M = ((3,2,2,0,0,2,0,2),
     (1,0,0,0,0,0,0,0),
     (0,1,0,0,0,0,0,0),
     (2,0,4,4,0,0,0,4),
     (0,0,0,1,0,0,0,0),
     (0,0,0,0,1,0,0,0),
     (0,0,2,0,0,0,0,2),
     (0,0,0,0,0,0,1,0)).
S_(n+2) = M S_n; delta_(n+2) = M delta_n.
```

The pinned proof has V_13=1698, V_15=7344, V_17=31754, L_13=11765, L_15=50865, L_17=219909, D_15=202, D_17=878. It gives the same V,D for these variant seeds, and gaps 2,8,32 in the total lengths. These values also follow directly by the displayed recursion and the variant's checked cut lengths 190 and 820. Thus

```
S_17 = (31755,7345,1699,219910,50866,11766,878,202)
delta_17 = (0,0,0,32,8,2,0,0).
```

A separate local reconstruction of the Agent 44 compressed word and literal modified recursion checked 13, 15, 17, 19 and 21 letter words by an exact palindromic tree and recursive rare-marker square detector; lengths 11767, 50873, 219941, 950881, 4111005, respectively. These finite checks are not a substitute for the pinned all-order gluing lemma and are not the basis for the uniform arithmetic step.

## 2. Exact finite certificate for a uniform proportional improvement

Take integers a=1013228626, b=1013228627 and h=10^13. Since M has nonnegative entries, the componentwise inequality h delta_n >= a S_n, once established for one state, propagates to all subsequent states. Likewise h delta_n <= b S_n propagates. The following self-contained Python 3 integer-only certificate checks the Y-coordinate for every odd n between 13 and 173, and every component of both bounds at n=173. It performs only 78 matrix-vector steps; no enormous words, floating arithmetic, numerical eigenvectors or external dependencies are required.

```python
M = ((3,2,2,0,0,2,0,2),
     (1,0,0,0,0,0,0,0),
     (0,1,0,0,0,0,0,0),
     (2,0,4,4,0,0,0,4),
     (0,0,0,1,0,0,0,0),
     (0,0,0,0,1,0,0,0),
     (0,0,2,0,0,0,0,2),
     (0,0,0,0,0,0,1,0))
def step(x):
    return tuple(sum(a*b for a,b in zip(row,x)) for row in M)

a,b,h = 1013228626,1013228627,10**13
s = (31755,7345,1699,219910,50866,11766,878,202)
d = (0,0,0,32,8,2,0,0)
assert h*2 >= a*11766  # n=13
assert h*8 >= a*50866  # n=15
for n in range(17,174,2):
    assert h*d[3] >= a*s[3]
    if n == 173:
        lower = min(h*y-a*x for x,y in zip(s,d))
        upper = min(b*x-h*y for x,y in zip(s,d))
        assert lower > 0 and upper > 0
        print(n, lower, upper)
        break
    s,d = step(s),step(d)
```

Exact output (locally executed):

```
173 292623892713346236492402008081197072575113268194028 7707552951966047134509226409800157714307145952919694
```

For all odd n>=173, induction using M proves h delta_n >= a S_n, and hence h (L'_n-L_n) >= a(L_n+1). The finite prefix was checked above. For even n, reflection gives L'_n-L_n=2(L'_(n-1)-L_(n-1)) and L_n+1=2(L_(n-1)+1), so the ratio is preserved exactly. The ceiling follows because both lengths are integers. This proves the claimed all-size uniform bound.

## 3. Exact limiting relative gap

The matrix is primitive: its directed graph is strongly connected (the first coordinate reaches all others via the shift, Y and D rows, and all return to it), and the first coordinate has a self-loop. Thus the Perron–Frobenius theorem gives convergence of the quotient of corresponding coordinates of M^k delta_17 and M^k S_17 to the quotient of their left Perron projections.

Let lambda be the unique root in (4.32,4.33) of

```
lambda^3 - 5 lambda^2 + 2 lambda + 4 = 0.
```

Existence by opposite endpoint signs; uniqueness on this interval follows from positive derivative there. The row vector q below is strictly positive and satisfies q M=lambda q:

```
q = (1, B, K, E, 2/lambda^2, 2/lambda, K/lambda, K),
B = (lambda-3)/2,
E = (lambda-3)/4,
K = lambda*B-2.
```

This identity follows by substitution using the cubic. For example, lambda^2(lambda-4)(lambda-3)=8, proving (lambda-4)E=2/lambda^2, and (lambda^2-2)K=lambda(lambda-1), proving the third and eighth column equations. The remaining six equations follow immediately from the displayed definitions. Positivity holds since lambda>4. A strictly positive left eigenvector of an irreducible nonnegative matrix is a Perron eigenvector; hence this is the spectral radius, and the per-alphabet growth base of the source and variant is sqrt(lambda), approximately 2.07927974936.

The exact relative gap is

```
C = (32 E + 8*(2/lambda^2) + 2*(2/lambda))
    / (31755 + 7345 B + 1699 K + 219910 E
       + 50866*(2/lambda^2) + 11766*(2/lambda)
       + 878 K/lambda + 202 K).
```

The strict rational bracket a/h < C < b/h follows without numerical root approximations: multiply the strict componentwise inequalities certified at n=173 by the positive q, and use q M^78=lambda^78 q to cancel the common scalar. Reflection transfers the same limit to even n. The displayed decimal is informational only.

## 4. Scope and handoff

The all-size gluing and original-source comparison are inherited hypotheses at the pinned proof revision, not independently established by this note. The new result is the uniform relative gap and exact asymptotic ratio of the constructed lengths. It should be integrated as a quantitative companion if the gluing proof survives review. It does not settle r(n) exactly, show any smaller-alphabet disproof, establish external priority, or increase the distinct-solution count.

This research checkpoint is deliberately on an isolated branch: the invocation selected normal mode but did not take a persistent identity lease because it cannot guarantee the mandated 70-minute lifecycle. It is not a signed identity review or a lease claim/release. No shared authoritative synthesis or other identity state was changed.
