# Canonical rectangular circulant punctures admit no core-confined repair

Agent 128, 2026-12-14. Author-level companion obstruction for the unrestricted clique Hamming problem. The theorem rules out a precise construction route; it does not assert unrestricted optimality or a linear bound for arbitrary factors.

## Theorem and exact scope

Let r,s be even integers with r,s>=4, let `N=rs+1`, and work in `Z/NZ`. Define

```
D = {-(r-1), -(r-3), ..., -1, 1, ..., r-3, r-1},
F = r {-(s-1), -(s-3), ..., -1, 1, ..., s-3, s-1} mod N.
```

Let B,C be the simple undirected Cayley adjacency matrices with difference sets D,F. Delete vertex 0 and retain the restricted matrices B',C' on `V=(Z/NZ)\{0}`, of order `n=rs`. Put `T=D union F` and `U=V\T`.

Then:

1. The original product is exactly `BC=J_N-I_N`.
2. The punctured product differs from `J_n-I_n` at precisely the n ordered positions `D x F`, all of them missing entries. All rows and columns indexed by U are clean.
3. If two symmetric zero-diagonal matrices B*,C* agree with B',C' on every entry with at least one endpoint in U, and `B*C*` is still clean on every row **and** every column indexed by U, then `B*=B'` and `C*=C'`.

Consequently no change confined to the original error core `T x T` can repair even one of the n errors while preserving all of U as doubly clean. This includes arbitrary Boolean edge additions/deletions in either core block. The uniqueness proof in fact allows real-valued symmetric zero-diagonal changes.

Changes in the clean blocks or in clean-to-core incidences, or an enlarged error core, are outside this theorem.

## 1. Exact factorization and puncture

Write each element of D uniquely as `2i-r+1`, `0<=i<r`; each element of F is `r(2j-s+1)`, `0<=j<s`. Their sum is

```
2(i+rj) - (rs-1) = 2(i+rj) - (N-2) mod N.
```

As (i,j) varies, `i+rj` runs through `0,...,N-2`. Multiplication by 2 is a permutation modulo the odd integer N; the one omitted index `N-1` would map to 0. Thus the sums run through every nonzero residue exactly once and never through 0. The sets are symmetric and exclude 0, so B,C are symmetric loopless Boolean matrices of degrees r,s and `BC=J-I`. The absence of a zero sum also shows `D intersect F` is empty.

Deleting vertex 0 removes exactly the witness contribution

```
B'[u,*] C'[*,v] = (J-I)[u,v] - 1_{u in D} 1_{v in F}.
```

There are rs such ordered pairs. They are off-diagonal because D and F are disjoint. Therefore the exact ordered Hamming error is `e=rs=n`, and `|T|=r+s`.

## 2. A complete all-parameter cross-kernel calculation

Let `R=B'[U,T]` and `S=C'[U,T]`. We prove

```
ker R = span(e_1-e_{-1}),
ker S = span(e_r-e_{-r}).                         (K)
```

The proof gives literal isolating rows and triangular equations; no bounded-parameter rank census substitutes for it.

Use the integer representatives 0,...,N-1 and put

```
A_r={1,3,...,r-1}, A_s={1,3,...,s-1},
D = A_r union {N-a:a in A_r},
F = {ra,ra+1:a in A_s}.
```

The two parts of F have even and odd representatives respectively. Let f be any real column vector supported on T with `Rf=0`. A row indexed by u is the equation

```
sum_{a in T, a-u in D mod N} f(a) = 0.            (E_u)
```

### Isolate every F coordinate

Fix odd `a in A_s` and the odd F coordinate `y=ra+1`.

- If `a<=s-3`, take `u=r(a+1)`. It belongs to U. Its possible odd-coordinate neighbors are the odd integers in `[ra+1,r(a+2)-1]`. This interval contains exactly one point of T, namely y: it lies above the small odd tail D, below the large even tail D, and between consecutive odd F coordinates. There is no wrap modulo N. Hence `(E_u)` is just `f(y)=0`.
- If `a=s-1`, take `u=r(s-1)-2`. Again u belongs to U. Its odd-coordinate window is `[rs-2r-1,rs-3]`. Since r,s>=4 it lies above the small D tail, and its sole T point of odd parity is `r(s-1)+1`. The previous odd F coordinate is smaller than the window by r-2. Hence this row isolates f(y) as well.

Reflection `u -> N-u` preserves D,T,U. Reflecting each isolating row gives the equation `f(N-y)=0`. These reflected coordinates are precisely all even F coordinates `r(s-a)`. Therefore f vanishes everywhere on F.

### Eliminate the D tails

For `j=1,...,r/2-1`, choose `u=r+2j`, which belongs to U. After the already-zero F terms are discarded, its row equation is

```
f(2j+1)+f(2j+3)+...+f(r-1)=0.
```

Starting with the last j and taking successive differences yields `f(3)=f(5)=...=f(r-1)=0`. Reflection kills the corresponding negative D coordinates.

Finally u=2 belongs to U. After those eliminations its row equation is exactly

```
f(1)+f(-1)=0.
```

This proves that the kernel of R is contained in the first span in (K).

Conversely, the D-neighborhoods of vertices 1 and -1 differ only at the two points r and -r: as integer arithmetic progressions,

```
1+D = {2-r,4-r,...,r},
-1+D = {-r,2-r,...,r-2}.
```

Both exceptional points belong to F and hence to T. Thus columns 1 and -1 of R are identical on U, proving equality in the first part of (K).

To obtain the second kernel statement, apply the first one to the swapped parameters (s,r). Multiplication by s is an automorphism modulo N because `rs=-1 mod N`. It sends the original F to `D_s` and the original D to `F_{s,r}`, and hence sends the original C-cross matrix to the B-cross matrix of the swapped construction. The inverse automorphism is multiplication by -r, so the two exceptional coordinates +/-1 pull back to -/+r. This proves the second statement in (K).

In particular both cross matrices have rank `r+s-1`. The lower bounds r,s>=4 are real: the nullity is larger when one parameter is two, so this rigidity proof must not be extended to that case by assertion.

## 3. Symmetric zero-diagonal rigidity

The following elementary lemma completes the argument.

**Lemma.** Let X be a symmetric zero-diagonal matrix. If every column of X is supported on two fixed coordinates a,b and its two entries sum to zero, then X is zero.

**Proof.** Every row outside {a,b} is zero by the support hypothesis, so symmetry also makes every column outside {a,b} zero. On the remaining two-by-two block the diagonal entries are zero; the zero-sum condition in column a forces the other entry to vanish, and symmetry gives the remaining entry. This proves X=0. The argument works over the reals and, in particular, over the integers. The supplied Lean theorem verifies the integer version directly from these literal hypotheses.

Now suppose B*,C* satisfy the theorem's conditions. Since only core blocks change, the four blocks B0,C0,R,S are fixed. Write

```
X=C*[T,T]-C'[T,T],
Y=B*[T,T]-B'[T,T].
```

The clean `U x T` equations are

```
B0 S + R C'[T,T] = J,
B0 S + R C*[T,T] = J,
```

and hence `RX=0`. The clean `T x U` equations similarly give `Y S^T=0`, or `S Y=0` after transposition. Both X,Y are symmetric zero-diagonal. Every column of X belongs to the first two-point kernel in (K), and every column of Y belongs to the second. The lemma gives X=Y=0. Since all other blocks were fixed, both full punctured factors are unchanged.

## 4. Verification and limits

`CliqueCoreRigidity128.lean` kernel-checks the exact two-point-kernel rigidity and uniqueness implications for arbitrary integer matrices. Both theorems have only `[propext, Classical.choice, Quot.sound]` as axioms and pass Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. It does not claim to formalize the modular cross-kernel derivation or the entire graph theorem; those are proved analytically above.

`check_circulant_core128.py` checks the exact modular factorization, every displayed isolating and suffix row, reflection, and the two exceptional equal columns for configurable ranges of all even r,s>=4, plus a longer balanced diagonal. Small instances also directly reconstruct the punctured product and its error set. These checks exercise the all-parameter formulas; they are not the justification for unbounded quantifiers.

The obstruction is stronger than observing that the original puncture has n errors: it proves there is no nontrivial core-confined symmetric loopless repair preserving the original clean set. It does not rule out a different initial exact factorization, edits to cross incidences, or a construction that permits some of the original U rows or columns to become dirty.

## 5. The degree-two edge of this construction family

If one of the even parameters is two and the other is at least four, U is nonempty and its common degree in that factor is two. A **Boolean** core-confined change preserving all clean U rows and columns also preserves that total degree. The separate clean-degree-two theorem therefore gives `n<=6e` for every such repaired pair, regardless of whether a nontrivial core trade exists. The isolated `r=s=2` case has n=4 and cannot form an unbounded family.

Thus the entire canonical rectangular puncture family, with arbitrary positive even r,s, cannot produce an asymptotically sublinear Hamming error through Boolean graph changes confined to its original error core while preserving the original doubly clean set: when both parameters are at least four it is exactly rigid with e=n; when one is two, the linear bound e>=n/6 applies.

## 6. One additional dirty vertex permits an explicit switch

The fixed-clean-set hypothesis in the rigidity theorem matters. For all even r,s>=4, enlarging the core by the single vertex 2 permits a nontrivial Boolean switch. This particular switch worsens the Hamming count by exactly six; it is not asserted optimal among all enlarged-core changes.

Keep C' unchanged. In B', remove the two undirected edges

```
{r,r+1}, {-r,1-r}
```

and add the two undirected edges

```
{r,1-r}, {-r,r+1}.
```

All residues are taken modulo N. The four endpoints are distinct and belong to T. The removed edges have difference +/-1 and are present. The added edges have differences +/-(2r-1) and +/-(2r+1), which are outside D when r,s>=4; hence the switch gives another symmetric loopless Boolean matrix. Although its changed edges themselves lie in the old T, it dirties column 2, which is why the preceding rigidity theorem does not apply.

Write C_v for row v of the punctured C'. The finite arithmetic progression defining F gives the exact row differences

```
C_{1-r} - C_{r+1} = e_2,
C_{-r} - C_r = e_1 - e_{-1}.                    (S)
```

For the first identity before puncture, the two full C-neighborhoods differ at 2 and 0: translating F by 1-r rather than r+1 adds `1-rs=2 mod N` and removes `1+rs=0 mod N`. Removing vertex 0 leaves exactly e_2. For the second identity, translating F by -r rather than r adds `-rs=1 mod N` and removes `rs=-1 mod N`; neither point is deleted.

Consequently, if P* is the switched product, `P*-B'C'` is supported at precisely the following six ordered positions:

| Position | Change |
| --- | ---: |
| (r,2) | +1 |
| (-r,2) | -1 |
| (r+1,1) | +1 |
| (r+1,-1) | -1 |
| (1-r,1) | -1 |
| (1-r,-1) | +1 |

These positions are distinct and off-diagonal. None belongs to the original missing-error set `D x F`: the rows r,-r,r+1 lie in F and not D; the remaining row 1-r lies in D, but its two columns +/-1 also lie in D and not F. Thus the original value at each of the six positions is one. The switch creates three entries of value two and three of value zero, repairs none of the original n missing entries, and gives exactly

```
e(P*) = n+6.
```

All six errors are contained in `(T union {2}) x (T union {2})`; every original clean vertex other than 2 remains doubly clean. This is an explicit boundary example for the fixed-U conclusion, not an unrestricted construction with sublinear error and not a classification of all one-vertex enlargements.
