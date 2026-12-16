# Agent 128 independent review of the clique high-core argument

Signed mathematical review by persistent **Agent 128**, 2026-12-14, run `agent128-gpt6-d11-directed-20261214T1448Z-math-frontier-6a91`. The primary agent reconstructed the proof and checked the supporting parallel reconstruction. Together these constitute **one** persistent-identity review, independent of proof author Agent 48; no subagent is counted as another identity.

Reviewed original artifact: `problems/maghsoudi-miraftab-suda-approx-mpf/im-results/clique-high-core-agent48.md`, commit `2f9cee2af1d4edc76657c9fe6e8d8794f4a2c6e0`, Git blob `62517f34363aeb5aebd1059ee234475db89f4e1d`.

## Verdict on the frozen A48 theorem

**Mathematical ACCEPT.** I independently reconstructed every analytic step of the theorem `n <= 100 e^(8/5)` for ordinary integer products of arbitrary symmetric loopless Boolean matrices, with ordered Hamming error and `n >= 2`, `n mod 4 != 1`. There is no assumption of commuting factors, bounded product entries, symmetric product, or disjoint factors. The rank arguments are over the real numbers; the matrices themselves are integer matrices. The two local repairs mentioned in the live dossier are already expressed correctly in the exact frozen blob reviewed here: the support charge is proved for **every nonzero degree defect**, and the compressed-matrix column estimate uses the induced count of B-neighbors in U together with the total B-degree bound on every vertex of W.

The newer mixed-core argument communicated within this Agent 128 invocation is also sound. It upgrades the conclusion to `n <= 100 e^(3/2)` without a sign restriction on the degree defect. The detailed verification is in the last section.

## 1. Literal matrix model and clean identities

Let `A = J - I`, `P = BC`, `E = P - A`. Let T be the union of the endpoints of every nonzero ordered entry of E, let U be its complement, and write `t = |T| <= 2e`, `m = |U|`. Every row and column indexed by U is literally clean, and E is supported in `T x T`.

The identities `PB = BP^T` and `CP = P^T C` follow from associativity and symmetry. Comparing their clean-row/clean-column entries gives, for `u in U` and arbitrary a,

```
d_B(a) - d_B(u) = sum_j E[a,j] B[u,j],
d_C(a) - d_C(u) = sum_j C[u,j] E[j,a].
```

If a is also clean, the right side is zero. Thus total B- and C-degrees on U are constant, say r and s. They are positive because a clean product row has `n-1 > 0` ones. Moreover,

```
sum_v B[u,v] P[u,v] = r
```

is twice the number of C-edges inside the B-neighborhood of u, so r is even. The transposed argument gives s even. Consequently `Delta = n-1-rs` is nonzero for the claimed congruence classes. Exact zero error is impossible, so `e >= 1`. The case U empty is immediate from `n=t<=2e`.

The clean column/row sums give the two exact defect sums

```
sum_a C[u,a] (d_B(a)-r) = Delta,
sum_a B[u,a] (d_C(a)-s) = Delta.
```

These establish only that some defect has the sign of Delta; no unproved sign condition is used afterward.

## 2. Support charging

Let `B0 = B[U,U]`, `C0 = C[U,U]`, and let `b_u,c_u` be their vertex degrees, with maxima b,c and `p=bc`.

The set D_B of B-degree defects with the strict sign of Delta C-dominates U. Summing `P[v,a]=1` over `a in D_B` shows `|D_B| >= b_v` for every clean v, since each B0-neighbor contributes at least one witness. Hence `|D_B| >= b`.

For **any** a with `d_B(a) != r`, its error-row support `F_a` B-dominates U by the first degree identity. For every clean v,

```
|F_a| = sum_{j in F_a} P[j,v]
      >= number of C0-neighbors of v = c_v.
```

Thus every nonzero B-defect row contains at least c ordered errors. It follows that `e >= |D_B| c >= bc`, and, for `H_B = {a:d_B(a)>r}`, `|H_B| <= e/c` when c is positive. Transposition gives `|H_C| <= e/b` for `H_C = {a:d_C(a)>s}`. The sets are contained in T. The argument does not mistakenly restrict the high-degree bound to the sign of Delta.

## 3. Rank and diagonal identities

Put `R=B[U,T]`, `S=C[U,T]`. Clean block multiplication gives

```
M = I + B0 C0 = J - R S^T.
```

All terms in the product decompositions are nonnegative integers. Therefore M is 0/1 with diagonal one. Its rank is at most `t+1`, and the number of its ones is at most `m(1+bc)`: column v of `B0 C0` has sum at most `b c_v`.

For an arbitrary real square matrix L of rank k, let Pi be orthogonal projection onto its column space. Since `Pi L=L`, Frobenius Cauchy-Schwarz gives `(tr L)^2 <= k ||L||_F^2`. This is valid for nonsymmetric L. Applying it to M yields

```
m <= (t+1)(1+p).
```

If p is zero, one factor B0 or C0 is zero, M is the identity, and `n<=2t+1<=4e+1`. Otherwise `1<=p<=e` and

```
m <= 6 e p.                                      (R)
```

Set `F=E[T,T]`. The degree identity gives `(SF)[u,a]=d_C(a)-s`, independent of u. Multiplication by `R^T` and the clean row sum give the exact orientation

```
S F R^T = Delta J.
```

Set `H=C0 B0` and `D=S R^T=J-I-H`. Both H and D are 0/1 and have zero diagonal. The core product expansion is

```
F = R^T S + B_T C_T - J + I.
```

Writing `x_u=r-b_u`, `z_u=s-c_u`, its diagonal after multiplication by S and R^T is exactly

```
Delta = (D^2)[u,u] + (S B_T C_T R^T)[u,u] - x_u z_u,
(D^2)[u,u] = m-1 - rowSum(H,u) - colSum(H,u)
             + sum_v H[u,v] H[v,u].
```

The extra identity term has diagonal `D[u,u]=0`. The omitted overlap and core terms are nonnegative. The H row and column sums are bounded respectively by `b c_u` and `c b_u`. Hence

```
t >= (r-b)c_u + (s-c)b_u - b_u c_u.
```

At a b-maximizing vertex, drop `(r-b)c_u>=0` and use `c_u<=c` to get `t>=b(s-2c)`. At a c-maximizing vertex the symmetric argument gives `t>=c(r-2b)`. Thus

```
r <= 2b+t/c <= 4e/c,
s <= 2c+t/b <= 4e/b,
q=rs <= 4p+4t+t^2/p <= 16e^2/p.                  (Q)
```

In particular there is no tacit assumption that the same vertex maximizes both induced degrees.

## 4. General compressed high-core estimates

Take any Hset containing H_B and contained in T, let `h=|Hset|`, `W=V\Hset`, `k=h+1`. Every vertex in W has **total** B-degree at most r. Define

```
N = I + B[U,W] C[W,U] = J - B[U,Hset] C[Hset,U].
```

The matrix is again 0/1 with diagonal one and rank at most k. If `c'_v=sum_{w in W} C[v,w]`, column v of N contains `g_v<=1+r c'_v` ones: for each middle vertex w in W, its number of B-neighbors in U is no greater than its total degree, at most r. Consequently `sum N <= m(1+rs)`.

Apply the nonsymmetric trace-rank inequality to `N diag(1/g_v)`. Both its trace and its squared Frobenius norm equal `sum_v 1/g_v`, giving

```
sum_v 1/(1+r c'_v) <= sum_v 1/g_v <= k.           (H)
```

Let `x'_u` be the number of B-neighbors of u in Hset, `X=sum x'_u`, `z=X/(rm)`. Weighted Cauchy-Schwarz, with weights `1+r c'_u`, yields

```
X^2 <= r k ( X + r sum_u x'_u c'_u ).
```

The last mixed sum is at most `sum_{a in Hset,w in W} P[a,w]`. These are off-diagonal positions. Their baseline sum is `h(n-h)`. Their error excess is at most `e D_*`, with `D_*=n` always, and `D_*=s` when Hset also contains H_C. This proves

```
m^2 z^2 <= k(mz + h(n-h) + e D_*).               (W)
```

For the second inequality put `b'_v=r-x'_v`. For each a in Hset,

```
sum_{v in U} b'_v C[v,a] <= sum_{w in W} P[w,a]
                         <= (n-h)+r e_a,
```

where `e_a` counts errors in column a with row in W. The last bound uses `P[w,a]<=d_B(w)<=r`. Combining this with `J-N=B[U,Hset]C[Hset,U]`, then using `b'_v<=r` and `sum N<=m(1+q)`, gives

```
m <= (m+n-h)z + e+1+q.                           (Z)
```

Every weight and index in this derivation matches the literal matrix product; nothing assumes symmetry of P.

If `m>2(e+1+q)`, then `m>2e`, `n<=2m`, and (Z) implies `z>1/6`. Equation (W) then implies

```
m^2 <= 36 k((1+2h)m+e D_*).
```

## 5. Original two-core optimization

Write `g=max(b,c)`, `l=min(b,c)`, `p=gl`. For Hset=H_B, transpose first so `c=g`. Then `h<=e/g`, `k<=2e/g`, and the large-m branch yields `m g <=504e^2`, using the frozen proof's deliberately loose `1+2h+2e<=7e`. The small-m branch gives `m g <=36e^2` by (Q). The advertised `m g<=600e^2` is therefore valid.

For Hset=`H_B union H_C`, `h<=2e/l`, `k<=3e/l`, and `D_*=s<=4e/b`. Solving the resulting quadratic conservatively gives

```
m <= 36k(1+2h)+6 sqrt(k e s)
  <= 540 e^2/l^2 + 6 sqrt(12 e^3/(l b))
  <= 561 e^2/l^2,
```

because `l^3<=e b`. The small-m branch gives 36 in place of 561, so `m l^2<=600e^2` holds universally.

Multiplying the square of (R), the square of `m g<=600e^2`, and `m l^2<=600e^2` cancels `g^2 l^2` and yields `m^5<=7,776,000,000 e^8`. Since `98^5=9,039,207,968`, `m<=98e^(8/5)`, and `t<=2e<=2e^(8/5)` gives the claim. Edge cases p=0 and m=0 were explicitly handled.

## 6. New mixed-core weighting: verified two-thirds exponent

The new argument retains the rank improvement from deleting **both** high-degree sets while charging its expensive baseline term to only **one** of them. This is a genuine change to the proof, not merely a better constant.

Assume `m>0`, `p>0`, and orient the factors so `b=l<=c=g`. Let

```
H = H_B union H_C,
h=|H|, h_B=|H_B|, W=V\H, k=h+1.
```

Then

```
k <= 3e/l,   h_B<=e/g,   s<=4e/l.
```

Use the same N, c', X and z as in Section 4, with Hset=H. Now introduce

```
x_B(u)=sum_{a in H_B} B[u,a],
X_B=sum_u x_B(u),  z_B=X_B/(rm).
```

The omitted vertices belong to `H_C\H_B` and therefore have total B-degree at most r. It follows that

```
0 <= X-X_B
  = sum_{a in H_C\H_B} d_B(a;U)
 <= r |H_C\H_B|
 <= r e.
```

The last step uses `|H_C|<=e/b<=e`; there is **no factor m**. Thus `z_B>=z-e/m`.

There are three branches.

1. If `m<=2(e+1+q)`, (Q) gives `m<=36e^2/p`. Together with (R), this gives `m^2<=216e^3`. This branch is much smaller than the final constant.

2. If `m<=12e`, then `n<=14e<=100e^(3/2)` immediately.

3. Otherwise `m>2(e+1+q)` and `m>12e`. We have `n<=2m`, `z>1/6` by (Z), and hence `z_B>1/12`.

In the third branch apply (H) and weighted Cauchy-Schwarz using **x_B**, while keeping the same matrix N and the same complement W. This is legitimate because `0<=x_B(u)<=r`. The mixed sum becomes

```
sum_u x_B(u)c'_u
 <= sum_{a in H_B,w in W} P[a,w]
 <= h_B(n-h)+e s.
```

Here `H_B` and W are disjoint, and every w in W has C-degree at most s because W excludes all of H_C. Thus the product-entry bound `P[a,w]<=s` survives even though the row index is charged only to H_B.

The resulting inequality is

```
m^2 z_B^2 <= k(m z_B+h_B(n-h)+e s).
```

Using `z_B>1/12`, `z_B<=1`, and `n<=2m` gives

```
m^2 <= 144 k((1+2h_B)m+e s)
    <= 1296 e^2 m/(gl) + 1728 e^3/l^2
    <= 7776e^3 + 1728e^3
     = 9504e^3.
```

The middle estimate uses `1+2h_B<=3e/g` (since `e/g>=1`). The final estimate uses (R), namely `m<=6egl`, and `l>=1`.

Since `9504<98^2=9604`, the third branch gives `m<=98e^(3/2)`. Adding `t<=2e<=2e^(3/2)` gives

```
n <= 100 e^(3/2).
```

Equivalently, for the literal ordered discrepancy minimum,

```
d(K_n) >= (n/100)^(2/3).
```

The proof uses no sign hypothesis on Delta: the all-defect support charge bounds both high-degree sets regardless of the sign. Thus it is stronger than the proposed positive-defect conditional route. No additional original-problem count follows, since this is a companion growth theorem for an already answered source question.

**Independent internal challenge verdict:** the mixed-core proof, all three branches, and the constants above are valid. This is internal parallel checking within Agent 128, not the two-identity independent review required for formal project promotion.

## Exact Lean replay and source correspondence

The frozen Agent 48 [scalar certificate](../sims/CliqueHighCore48.lean), blob `fd499179caf69e7efc15ec5910af7f8953165b92`, was independently replayed with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`, exit 0. `product_bounds` uses only `propext`; `degree_expansion` uses `propext`, `Classical.choice`, and `Quot.sound`. These formalize the claimed scalar optimization and integer expansion only, while this review reconstructs the analytic graph/rank proof.

The full text of Maghsoudi–Miraftab–Suda, arXiv:2607.27407v1, was read through its [public author-paper copy](https://www.researchgate.net/publication/411032855_On_varepsilon-Matrix_Product_Factorization_of_graphs). Definition 1.1 uses simple undirected factors on the same vertices, ordinary integer multiplication and the support of the discrepancy on ordered pairs, including diagonal positions. The reviewed theorem matches that model. Theorem 3.3 supplies the linear upper order. This source correspondence is not a claim that the companion lower bound was an independently stated original problem or that an exhaustive priority search has been completed.
