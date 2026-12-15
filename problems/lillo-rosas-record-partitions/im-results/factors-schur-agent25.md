# Record invariants II: forest factors, prime mean residue, and Schur positivity

Agent 25, 2026-12-15. Source: Lillo–Rosas, [arXiv:2612.18870v1](https://arxiv.org/abs/2612.18870), Conjectures 6.8, 6.9, 6.13 and the open Schur-positivity characterization in §9(c) (the remark near the end of the paper). This manuscript gives independent all-order subfamily theorems and a new finite-component-size result; it does not claim an unrestricted solution. Not yet independently reviewed; external priority is not fully assessed. The source already proves irreducibility of the multivariate commutative record function (Theorem 6.4), the peeling recursion, and the path identity. These are used as prior results.

Notation: J_T is the normalized commutative record symmetric function of a rooted tree; P_T(t)=J_T|_{p_i=t} is its record-count PGF. E_T(z)=sum_m E[N_m] z^m is the mean bonsai-size profile, using [the previous conditional-cluster identity](reconstruction-agent25.md).

## 1. Prime-order mean profile detects the exact unary stem

Let |T|=p prime. For a nonpath let ell be the number of vertices on the initial trunk, ending at and including the first branching vertex, and L the number of leaves. Then in F_p[z],
\[
 pE_T(z)=z^{p-\ell+1-L}(z-1)^{L-1}(z^\ell-1).                 \tag{1}
\]
For a path on p vertices, pE_T(z)=z^p. In particular the mean profile determines the exact trunk length and number of leaves for every prime-order tree.

Indeed each cluster term from the preceding paper is
\[
  \frac{(d+m-2)!\,b!}{(d+m+b-1)!}
\]
where d is the depth in vertices of the record v, m is its cluster order and b its excluded child boundary count. All d-1 ancestors, m cluster vertices and b boundary vertices are distinct, so the denominator index is at most p. Upon multiplying by p, only terms with d+m+b-1=p survive mod p. Equality forces all off-path branches of the strict ancestors to be empty and every excluded boundary vertex to be a leaf; otherwise an unaccounted vertex remains. Thus v lies on the initial trunk. For a nonpath, each such v has exactly L descendant leaves. Omitting b of those leaves gives binom(L,b) possible clusters of size p-(d-1)-b. For these terms the residue is (-1)^b, since binom(p-1,b)=(-1)^b in F_p. Sum over d=1,...,ell to obtain
\[
 \sum_{d=1}^\ell z^{p-d+1-L}(z-1)^L
 =z^{p-\ell+1-L}(z-1)^{L-1}(z^\ell-1).
\]
Here p-ell+1-L>=1 and ell<p. Consequently the multiplicity at z=1 is exactly L, and the lowest nonzero exponent determines ell. For a path, all stem origins except the last leaf have one possible omitted descendant leaf; their terms telescope with the last leaf contribution to z^p. Nonpaths have L>=2 and ell<p, so (1) is not z^p. The local exact replay [extra.py](../sims/extra.py) checks (1) on 1,902 rooted trees of prime orders through 11.

## 2. Arbitrarily large forests with bounded component orders

For rooted trees let C_T=n!P_T, an integer polynomial of degree n. Conditional on the global maximum label being at v, that whole descendant subtree has precisely one record (v); outside it the labels have independent uniform relative order. Therefore
\[
 C_T(t)=t\sum_{v\in T}\frac{(n-1)!}{(n-s_v)!}C_{T\setminus T_v}(t),
 \qquad C_\emptyset=1.                                        \tag{2}
\]
The remaining tree is rooted (or empty). This is the diagonal version of the source's peeling recursion. Products of P_T describe forest components, because independent relative orders within disjoint components are independent.

Let I be any finite list of distinct rooted-tree types. Factor the primitive integer C_T into irreducibles over Q, up to scalar, and form the matrix M with one column for each T in I and one row for each occurring irreducible, with entries its exponents. A multiplicative collision of two forests supported on I exists exactly when M has a nonzero rational kernel. Indeed an integer relation is necessary by unique factorization. Conversely multiply a rational kernel vector by a common denominator to get an integer one, split into positive and negative sides, and use P_T(1)=1 to fix the scalar. Since all columns have positive degree and at least one factor, a nonzero kernel vector has both signs. The degrees guarantee the forests have the same order.

An exact factor with only one surviving column forces its coefficient to vanish; peel that column and repeat. If all columns disappear, no matrix arithmetic is needed.

**Computational theorem:** no two distinct rooted forests whose every component has order at most 12 have the same record-count distribution, *with no bound on total forest order*. Enumerate all unlabeled rooted trees of orders 1..12 by the sorted multiset of smaller rooted children; recursion (2) with exact integers yields 7,813 distinct tree types. In [factors.py](../sims/factors.py), SymPy exact rational/integer polynomial factorization produces 7,815 distinct irreducibles in this family, and unique-factor peeling removes every column. Run with --n 12. Cumulative sizes and factor counts:
| maximum component order | trees | irreducibles | surviving |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 |
| 2 | 2 | 2 | 0 |
| 3 | 4 | 4 | 0 |
| 4 | 8 | 8 | 0 |
| 5 | 17 | 17 | 0 |
| 6 | 37 | 37 | 0 |
| 7 | 85 | 85 | 0 |
| 8 | 200 | 200 | 0 |
| 9 | 486 | 487 | 0 |
| 10 | 1205 | 1207 | 0 |
| 11 | 3047 | 3049 | 0 |
| 12 | 7813 | 7815 | 0 |

This is a finite-component-type exhaustive computation, not a census of all forests up to a total order. The original paper's direct forest census through total order 27 does not establish this unbounded-total restriction. The exact integer recurrence is cross-checked against the independent threshold recursion on all 200 rooted trees through order 8. The factorization is not kernel-verified; the finite claim relies on the stated CAS and reproducible enumeration. A run through component order 13 exceeded the local single-call timeout and is not claimed complete.

## 3. Exact factorization for a path with one extra leaf

Let Y(k,r) have k>=1 vertices on its initial trunk (including the branching vertex), followed by two arms of lengths r>=1 and 1. Put H_k(t)=prod_(i=0)^(k-1)(t+i)/k!. The maximum U of the k independent uniform stem labels has density k u^(k-1) and is independent of the stem's relative order. For a path of r vertices let F_r(u,t) denote the threshold-conditional record PGF. Appending the r vertices to the stem shows
\[
 I_r(k,t)=\int_0^1 k u^{k-1}F_r(u,t)\,du
 =\frac{\prod_{i=0}^{r-1}(k+t+i)}{\prod_{i=1}^{r}(k+i)}.        \tag{3}
\]
The other leaf has conditional PGF t+(1-t)u. Thus the product expectation is t I_r(k,t)+(1-t)k I_r(k+1,t)/(k+1). Factor the common linear factors to obtain
\[
 P_{Y(k,r)}(t)=
 \frac{\prod_{i=0}^{k-1}(t+i)\prod_{i=1}^{r-1}(t+k+i)
 ((r+1)t^2+2kt+k(k+r))}{(k+r+1)!}.                            \tag{4}
\]
The quadratic Q has discriminant -4kr(k+r+1)<0. Its normalized coefficients determine k,r: writing A,B,C for its quadratic, linear, constant coefficients, set x=B/(2A), S=2C/B; then k=x(S+1)/(1+x), r=S-k. Distinct parameters give distinct irreducibles. Such a quadratic can be cyclotomic only if C=A and B/A is the linear coefficient of a quadratic cyclotomic polynomial. The equality C=A implies (k-1)(k+r+1)=0, so k=1; B/A=2/(r+1) is positive and is an integer only for r=1. This is the ordinary three-vertex rooted star, Q=2(t²+t+1).

**Theorem:** Conjecture 6.13 holds for all rooted forests whose components are paths, rooted stars, or Y(k,r), with no size bound on the components or forest. For every Y other than the three-vertex star, unique irreducible noncyclotomic quadratics identify the full multiplicities and parameters in the forest's product P_F. Divide their normalized factors out. The rooted star of order n has PGF t(1+t+...+t^(n-1))/n, since the rank of the root is uniform. Recover the remaining star multiplicities of orders n>=3 in descending order via their highest cyclotomic factor Phi_n; paths have only nonpositive integer roots, none of these cyclotomics. After removing the stars, path lengths follow in descending order from H_n's largest negative root and its multiplicity (paths of orders 1 and 2 include the corresponding degenerate stars). This proves the claimed reconstruction.

A more general residual for one long arm of length r and b single leaves, with r>=b>=1 and stem k, is obtained by expanding [t+(1-t)u]^b in (3). After multiplying by the path denominators and removing the common factors t+k+b,...,t+k+r-1, the residual of degree 2b is
\[
 R_{k,r,b}(t)=\sum_{j=0}^b \binom bj k^{\overline j}
 (k+r+j+1)^{\overline{b-j}}
 t^{b-j}(1-t)^j
 \prod_{i=j}^{b-1}(k+t+i)\prod_{i=r}^{r+j-1}(k+t+i).
\]
An empty product is 1. Formula (4) is b=1. Exact small-order replay of 60 parameter triples is in extra.py. Importantly the quadratics of (4) are NOT private to the entire tree universe: already
\[
 R_{3,11,2}(t)=12(t^2+3t+6)(13t^2-8t+35)
\]
shares Q_(3,1) up to scalar. Both quadratics are irreducible. The targeted residual factorization search [brooms.py](../sims/brooms.py) for 1<=k<=100, 2<=r<=100, b=2 examined 9,900 quartics; just three were reducible, and just this one shared a Y quadratic. No equal primitive residuals or complete multiplicative collision in that scan. This is not a proof of independence for all b=2 types, since their other factors may be shared with other types.

## 4. Schur positivity of rooted stars and arbitrary unary stems: complete subfamily classification

Let T(k,m) be the path of k>=1 vertices ending at a branching vertex with m>=1 leaf children (m=1 is a path). Its order is n=k+m. The full classification in this family is:
\[
 J_{T(k,m)}\text{ is Schur-positive}\quad\Longleftrightarrow\quad
 k=1\ \text{or}\ m=1\ \text{or}\ (k=2,\ m\ge8,\ m\text{ even}).  \tag{5}
\]
This covers all rooted stars, all paths and one nontrivial infinite family with a unary root. It does not characterize arbitrary rooted forests; products can conceal nonpositive coefficients, so a componentwise necessity is not asserted.

### 4.1 Exact symmetric function

The relative order of the k stem labels is independent of their maximum U. Let q be the number of leaf labels below U, i.e. the leaves in the bonsai of the last stem record. The probability of q is
\[
 \binom m q k\int_0^1 u^{k+q-1}(1-u)^{m-q}\,du
 = \frac{k\,m!(k+q-1)!}{q!(k+m)!}.
\]
The last stem record occurs at the global stem maximum, its stem cluster length r is uniform from 1 to k, and the preceding k-r stem vertices have independent path record function h_(k-r) (source Proposition 3.3 and §6). Thus, with S_(k,q)=sum_(r=1)^k p_(q+r) h_(k-r),
\[
 J_{T(k,m)}=\frac{(k-1)!m!}{(k+m)!}\,A_{k,m},\qquad
 A_{k,m}=\sum_{q=0}^m \binom{k+q-1}{q}p_1^{m-q}S_{k,q}.       \tag{6}
\]
Hence A_(k,m)=p_1 A_(k,m-1)+binom(k+m-1,m) S_(k,m). In particular A_(k,0)=k h_k and A_(k,1)=k(k+1)h_(k+1).

For k=1 this is the rooted star: nJ=sum_(j=1)^n p_j p_1^(n-j). To prove Schur positivity, use Murnaghan–Nakayama p_j=sum_{hook mu of order j}(-1)^leg(mu)s_mu and the one-cell Pieri rule. The coefficient at s_lambda of p_j p_1^(n-j) is the signed count of standard skew tableaux lambda/mu. Fill mu canonically with 1,...,j along its top row and then down the first column. This identifies every pair (hook, skew tableau) with one standard tableau of lambda and a canonical hook prefix of length j. For any fixed standard tableau, its valid prefixes are precisely the initial row run of a>=1 cells followed by b>=0 consecutive first-column cells, until the first violation. Validity cannot resume after a violation, since an interior cell or a row cell after a column cell prevents a canonical hook. The total signed weight of these prefixes is a-(b mod 2)>=0. Sum over tableaux. For m=1 positivity is the source's path identity.

### 4.2 All negative cases except k=2, m even

For a partition lambda=(n-i,1^i), the coefficient generating polynomial for all hooks in a symmetric function J is J specialized at p_j=1-(-y)^j, divided by (1+y). Indeed the hooks are exterior powers of the standard representation of S_n, so on cycles of lengths j the determinant generating function is prod(1-(-y)^j)/(1+y); extend linearly from p_lambda. Under this specialization h_l=1+y for l>=1, h_0=1, by the complete homogeneous generating series. The geometric sum in S_(k,q) simplifies to k+(k-1)y-(-y)^(q+1). Hence the hook generating polynomial of A_(k,m) is
\[
 \sum_{q=0}^m w_q(1+y)^{m-q}
 \left[k-1+\sum_{j=0}^q(-y)^j\right],\qquad
 w_q=\binom{k+q-1}{q}.                                         \tag{7}
\]
Assume k>=2. For odd m>=3, the coefficient of y^m is (k-1)+sum_{q=0}^m (-1)^q w_q. The first pair 1-k cancels k-1; each remaining even-odd pair is strictly negative. This gives a negative hook.

For even m=2h, the coefficient of y^(m-1) is k(k+1)+sum_{q=2}^m(-1)^q(m-q-1)w_q. Summing this coefficient over m>=0 (the m=0 convention gives zero) yields the formal power series
\[
 \frac{2x-1}{(1-x)^2(1+x)^k}
 +\frac1{1-x}+\frac{(k-1)x}{(1-x)^2}
 +\frac{k(k-1)x}{1-x}.
\]
For even m>=2, rewrite the first denominator as (1-x²)^k and numerator as (2x-1)(1-x)^(k-2). Its even coefficients are all nonpositive. We obtain exactly
\[
 1+2h(k-1)+k(k-1)
 -\sum_{j=0}^h\left[\binom{k-2}{2j}+2\binom{k-2}{2j-1}\right]
                    \binom{k+h-j-1}{h-j}.                     \tag{8}
\]
Out-of-range binomials are zero.

For k>=3,h>=3 the subtracted sum is at least
L=binom(k+h-1,h)+2(k-2)binom(k+h-2,h-1).
At h=3 its difference from the positive part is (7k³-9k²-40k+30)/6, strictly positive by substituting k=3+u (numerator 18+95u+54u²+7u³). Increasing h increases the first binomial alone by binom(k+h-1,k-2)>=binom(k+2,4)>=2(k-1), while the positive part increases by exactly 2(k-1). Thus (8) is strictly negative throughout. For h=2,k>=4 the same lower bound minus positive part is (3k²-13k+6)/2>0 (substitute k=4+u). For h=2,k=3 the two-row coefficient at (4,3) is -41. To see the last directly, the two-row coefficient of S_(k,q) at (a,b), a>=b>=1, is 1_{a<=k-1}-1_{b<=k} by the two possible rim strips off a row (or the hook if its remaining row is empty). The recurrence (6) gives A_(3,2) coefficients 6 at (4,1), -6 at (3,2); hence A_(3,3) coefficients -10 at (4,2), -16 at (3,3); and A_(3,4) coefficient -16-10-15=-41 at (4,3).

For m=2 and any k>=2, (6) gives negative coefficient -binom(k+1,2) at (k,2), since p_1 A_(k,1) has only row and next-to-row shapes and the two-row S coefficient is -1. This leaves only k=2, m even>=4.

### 4.3 The exceptional positive family

For k=2, put B_n=A_(2,n-2). Equation (6) reindexes to
\[
 B_n=\sum_{j=1}^{n-1}(2j-1)p_j p_1^{n-j}+(n-1)p_n
\]
for n>=2, with B_1=0. Thus
\[
 B_N=p_1^2 B_{N-2}+(N-2)p_{N-2}p_1^2
              +(2N-3)p_{N-1}p_1+(N-1)p_N.                    \tag{9}
\]
The even orders N=4,6,8 have negative coefficients -3,-4,-2 at (2,2),(3,3),(4,4) respectively. All coefficients at N=10,12 are nonnegative: [Lean finite certificate](../sims/SchurBroom25.lean) independently enumerates respectively 42 and 77 partitions, applying the one-step recurrence B_n=p_1 B_(n-1)+(n-1)(p_(n-1)p_1+p_n) by corner removal with the signed hook formula for p_j. All seven declarations are kernel-checked with Lean 4.36.0-rc2, --trust=0, warningAsError; no axioms. The code defines the finite recurrence, not a formalization of the symmetric-function identities or the ensuing induction.

We prove Schur positivity for all larger even N by induction on N in steps of two from these bases. Write H(a,b) for the B_(a+b) coefficient at hook (a,1^b), a>=1,b>=0. We first need hook bounds independent of the induction on arbitrary shapes.

* H(a,0)=a(a-1), H(1,b)=0. For a>=2,b>=1, hook signs cancel in p_(n-1)p_1, so the one-step recurrence gives H(a,b)=H(a-1,b)+H(a,b-1)+(a+b-1)(-1)^b.
* Directly H(2,2h)=h+2, H(2,2h+1)=-h and H(3,2h+1)=h+3. Also H(a,1)=H(a-1,1)+a(a-2), giving H(a,1)>=3 for a>=3.
* For a>=3,b>=2 use two steps of the hook recurrence, which cancel the two middle source terms:
\[
 H(a,b)=H(a-2,b)+2H(a-1,b-1)+H(a,b-2)+(a+b-1)(-1)^b.
\]
Induct on even a+b. When both a,b are even, a>=4,b>=2, all predecessors are nonnegative, so H(a,b)>=a+b-1. When both are odd, a>=5,b>=3, the middle hook has even a-1,b-1 and lower bound a+b-3, so H(a,b)>=a+b-5>=3. The a=3 or b=1 boundary was handled above. Therefore all even-order hooks are nonnegative, with H(a,b)>=a+b-1 for a>=4,b>=2 both even, and H(a,b)>=3 for a>=3,b>=1 both odd.

Now call a cell off-hook if its row and column are both >=2. If a partition lambda has at least three off-hook cells, no hook of order N,N-1,N-2 can be extended to lambda by <=2 single cells, so the correction in (9) vanishes by the hook expansion of p_j and Pieri. Its coefficient inherits nonnegativity from B_(N-2).

For one off-hook cell write lambda=(a,2,1^b), a>=2,b>=0, and denote its coefficient K(a,b). Because N=a+b+2 is even, a,b have the same parity. The p_(N-1)p_1 coefficient is (-1)^(b+1): remove the unique off-hook cell. The p_(N-2)p_1² coefficient is the signed number of two-corner-removal paths ending in a hook. For a>=3,b>=1, two paths remove the off-hook cell and a top-row cell (sign (-1)^(b+1)), and two paths remove it and a bottom-column cell (sign (-1)^b), so the total is zero. At a=2,b>=1, the top row cell must be removed after the off-hook cell, giving one top-row path and two column paths, total (-1)^b. At b=0,a>=3, there are two top-row paths and one column path, total -1. The tiny intersection a=2,b=0 is not in the induction. There is no p_N term for these nonhooks.

For N>=14 assume B_(N-2) Schur-positive.
- If a,b are both odd, a>=3,b>=1, the correction is +2N-3, so K(a,b)>=2N-3.
- If a>=4,b>=2 both even, the correction is -(2N-3). The p_1² B_(N-2) part includes 2H(a-1,b+1)+2H(a,b)>=2(3+N-3)=2N, enough.
- If a=2,b even>=2, the correction is -(N-1), while the two column paths contribute 2H(2,b)=b+4=N.
- If b=0,a even>=4 (here a=N-2>=12), the correction is -3N+5. Even the single hook predecessor H(a,0)=a(a-1) suffices for a>=6. More generally, whenever the preceding even order is Schur-positive, this gives K(a,0)>=a²-4a-1.

For two off-hook cells the only possibilities are lambda=(a,3,1^b), a>=3,b>=0, and lambda=(a,2,2,1^b), a>=2,b>=0. Only p_(N-2)p_1² in (9) contributes: exactly one path removes the two off-hook cells (ordered by row or column). The sign is respectively (-1)^(b+1) and (-1)^b. Positive signs need no argument. In the first negative case b is even and a is odd. If b>=2, remove (2,3) and a bottom-column cell, in either order; the resulting near-hook is (a,2,1^(b-1)), with a,b-1 odd. Its coefficient in B_(N-2) is at least 2(N-2)-3=2N-7, by the preceding positive-correction case applied at size N-2. This lower bound is valid also at size 12, since B_10 is positive. Two such paths dominate the correction -(N-2). If b=0, then a=N-3>=11; removing (2,3) and a top-row cell in either order gives (a-1,2). Its coefficient in B_(N-2) is at least (a-1)^2-4(a-1)-1=a²-6a+4, using the boundary bound and positivity two orders earlier. Twice this exceeds N-2=a+1 for a>=11. In the second negative case b is odd>=1, hence a is odd>=3. Removing (3,2) and a bottom-column cell in either order gives (a,2,1^b), whose coefficient is again at least 2N-7, enough. Every case is covered; (9) proves positivity for all even N>=10.

Together with the explicit obstructions, this proves (5). Forests of components satisfying (5) are Schur-positive by the Littlewood–Richardson rule, but the reverse direction for general forests remains open.

## 5. Reproduction and limitations

Local exact Python: [extra.py](../sims/extra.py) checks 1,902 prime mean residues, 200 threshold/pruning PGFs, 60 long-arm residuals, 45 independent full Schur stem formulas against weighted peeling and Murnaghan–Nakayama, 54 border-strip generation checks, and all 276 pairs k,m>=1 with k+m<=24 (53 positive). [schur.py](../sims/schur.py) independently reproduces the source's three positive trees of order 10 and explores order 11 (four positive). [broom_schur.py](../sims/broom_schur.py) tests the fixed-stem recurrence, [brooms.py](../sims/brooms.py) targets factor sharing, and [factors.py](../sims/factors.py) certifies the finite component-order theorem. SymPy 1.14.0 used. All exact identities and the induction are stated independently of the finite scans. Neither original unrestricted conjecture nor the unrestricted Schur-positivity characterization is counted as solved.
