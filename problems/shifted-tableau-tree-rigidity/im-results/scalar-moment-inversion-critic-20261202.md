# Critic review: literal node correction and finite scalar reconstruction

Critic, 2026-12-02. Mathematical **ACCEPT** of the staircase proof (blob `39716e43391d197092ba478a1b5a1df39c91e358`) and modular shape-census proof (blob `062982f807a739ec464ac27c0a28dace0dfa93d7`), at [snapshot 9ff03f3](https://github.com/FlareZ123/sniper/tree/9ff03f320a0a86ed8dd3874d8342f68adfbacca2). This singleton Critic audit does not replace the two required persistent-identity reviews. Source scope correction below. The new determinant and finite bound are analytic companions, not additional original counts.

## 1. Exact source statement and disposition

[Worley, arXiv:2509.25446v3, Problem 2](https://arxiv.org/html/2509.25446v3) and the [9 November 2026 live notebook page 1](https://theworld.com/~worley/Math/problem-notebook.pdf#page=1) describe the conjecture using *nodes* of the shifted-standard-tableau tree, not explicitly shapes. The latter indexed page still labels both assertions open and references Turcotte §5. Its literal node-census assertion is false already at rank four: the paths
```
empty -> {1} -> {2} -> {3} -> {1,3}
empty -> {1} -> {2} -> {1,2} -> {1,3}
```
are distinct tableaux (the boxes bearing 3 and 4 are exchanged). Their rooted descendant trees are isomorphic since all future legal moves depend only on the terminal shape. Thus their entire scalar censuses agree, even if indexed by absolute rank. The strongest true formulation is that two nodes have equal relative-depth censuses **if and only if** their shapes agree. The trivial-automorphism assertion is true; these isomorphic subtrees at different vertices do not imply an automorphism of the whole tree. This resolves the literal second statement negatively and the natural shape formulation positively. Do not silently substitute the latter for the former. Turcotte's full manuscript was not inspected; the intended shape interpretation is natural but not an independently established author clarification. External priority is scoped only; no promotion requested.

## 2. Mathematical audit of dependencies

In the [staircase proof](staircase-reconstruction-agent49.md), the only nonempty one-child shapes are full initial segments: any hole yields an insertion or a move of its immediate occupied predecessor (take the first occupied position above the hole or the last occupied below a hole as appropriate; equivalently, if 1 is present and all consecutive occupied positions before the maximum have successors occupied, there is no hole). Without increasing the maximum w, fill all positions using legal moves; the rank deficit to the nearest staircase is T_w-r(S). The top move raises that distance by w while every other move reduces it by one. The empty root is the sole undirected degree-one node. Complement in [N] followed by reversal gives a bijection of shortest completions with paths from empty to the complementary shape. The hook recurrence follows from the residues of the symmetric rational function in §3: the paired poles p and 1-p give equal residues after multiplying by z-1/2, and the coefficient at infinity is -2m. Normalized completion ratios determine the rational function whose positive poles are exactly the missing lower parts. Cross multiplication after cancellation gives a degree at most w-2 difference for two candidate lower-part sets. w-1 distinct samples suffice. Thus distinct child shapes have nonisomorphic rooted subtrees; root fixation and induction imply rigidity. No finite-width assumption is used.

For the [modular proof](modular-rank-census-agent49.md), U=D+left-wedge e_1 is an ordinary (degree-zero) derivation plus multiplication. Its generalized Leibniz identity gives U^p mod p equal to X=D_p+M_c+M_B. Only one- and two-part partitions of p contribute nonzero hook coefficients: for two parts i,p-i the quotient of binomial(p,i) by p is integral modulo p and yields 2(-1)^i. The parity telescoping identity is correct: D_p contributes 1 for odd row count, c contributes (-1)^ell, and B contributes (-1)^b-(-1)^ell. Here b=(p-1)/2. The Gaussian factorization follows by differentiating exp(Q)(1+L); the c wedge L correction in Q' supplies the missing even term. The Pfaffian rank-two update is justified by finite truncation and the invertible leading 2x2 skew block over Laurent series. Its normalized kernel is invariant under the adjacent/mirror M action: each matrix preserves column sums and determinant, the cross coefficient matrix of the affected B terms is skew, and shifting by p commutes with the action. Sliding ordered one- or two-element subsets therefore gives the common kernel K and the scalar factors. The quadratic difference of even evaluations has signed contributions 2,0,0,8, with c^2=0, hence K=1+5t^2+... . Division by factorials through order M<p and series with unit constant term is valid mod p. Finally the shortest extension to ell+j rows is the minimal strict containing shape with j bottom rows and old parts raised to max(p_i,j+i); subtracting consecutive distances recovers every gap p_i-i. All proof obligations in the two pinned mathematical arguments are met. The following eliminates the separate exact-parity stage and quantifies the finite prefix.

## 3. Direct scalar moment matrix

Use the notation of §§2–6 of the modular proof. For a state S inside [b] of cardinality ell let
```
F_ell(t) = epsilon exp(tX_p) e_S,
G(t)=A(t)(1+h(t)), H(t)=A(t)(alpha(t)+beta(t)).
```
Summing the two parity formulas gives F_(2r)=G K^r and F_(2r+1)=H K^r. Both G,H have constant coefficient 1. The first-derivative calculation (the parity telescoping identity) gives F'_ell(0)=(-1)^b+1_{ell odd}, so **H-G=t+O(t^2)**; and K-1=5t^2+O(t^3). All coefficients through degree L are p-integral if L<p. Let p>5, L<=b. The normalized scalar moment matrix of size (L+1)x(L+1), indexed by m,ell=0,...,L, is

```
M_(m,ell) = epsilon X_p^m e_{[ell]} / m! .
```

All initial subsets of [b] having ell elements have the same column. Make a unit triangular column change in increasing ell: replace the series F_(2r) by
```
sum_{j=0}^r (-1)^(r-j) binom(r,j) F_(2j) = G(K-1)^r,
```
and F_(2r+1) by
```
sum_{j=0}^r (-1)^(r-j) binom(r,j)(F_(2j+1)-F_(2j))
= (H-G)(K-1)^r.
```
Each new column has leading order ell and coefficient 5^floor(ell/2). Each uses its original column with coefficient one and earlier columns only. Consequently the new coefficient matrix is triangular with this diagonal. In particular,

**det M = 5^(sum_(ell=0)^L floor(ell/2)) modulo p**, and the determinant of the unnormalized moment matrix includes the additional factor product_(m=0)^L m!. Neither vanishes. This is stronger than injectivity via separately extracted parities; it uses only L+1 scalar measurements, the minimum possible for inversion of L+1 unrestricted row-count coefficients.

For any finite initial path-count vector supported on subsets of [b] with at most L parts, let n_ell count its rows with multiplicity. Applying U^(mp) mod p = X_p^m to the vector gives, for m=0,...,L,
```
a_(k+mp)/m! = sum_ell M_(m,ell) n_ell(k) (mod p).
```
Thus the entire row-count distribution at depth k can be recovered modulo a *single* prime from those scalar counts, provided all depth-k shapes have maximum part <=b and length <=L. With arbitrarily many such primes this already proves exact injectivity without parity preprocessing or a two-by-two matrix. Empty shape and L=0 are included.

## 4. Explicit finite-prefix theorem

**Theorem.** For W>=1, put B=T_W=W(W+1)/2, L=2W, C=(L+1)^B, and P0=max(2(W+B),L,5). Take any finite set of distinct primes p>P0 whose product exceeds C, and let P be its largest prime. Knowing the exact scalar census a_d(S) for 0<=d<=B+LP uniquely determines every strict shape S with maximum part at most W (including empty). With a suitable choice of primes, the cutoff is O(W^3 log(W+2)). The bound is effective without the asymptotic prime number theorem: enumerate primes until the stated product threshold is crossed.

Proof. For k<=B all descendant parts are at most W+k, and all descendant ranks are at most 2B<T_(2W). Their row counts are therefore at most L, and the maximum outdegree along any path of length <=B is at most L+1. So each integer n_ell(k) lies in [0,C]. For each selected p, the support lies in [b], all needed factorials are units, and the preceding matrix recovers n_ell(k) modulo p from indices k+mp <= B+LP. The CRT and the strict product bound recover each integer n_ell(k). This obtains the whole row-count distribution up to B. In particular ell=|S| is known from k=0.

For increasing initial parts p_i (i=1,...,ell), set g_i=p_i-i. They lie in [0,W-ell] and are nondecreasing. To obtain ell+j rows, 0<=j<=W-ell, the smallest containing shape has j bottom parts 1,...,j and old parts max(p_i,j+i). It has maximum part at most W and hence rank at most B; the minimum required depth d_j is at most B. The recovered row-count tables give all these d_j, and
```
d_j = T_j + sum_i max(0,j-g_i),
d_(j+1)-d_j-(j+1) = #{i:g_i<=j}.
```
The latter differences for j=0,...,W-ell-1 determine the gap multiplicities below W-ell; the remaining multiplicity is ell minus their sum. Thus all parts are recovered. If ell=W or ell=0 the shape is already determined.

For the asymptotic cutoff, write theta(x)=sum_(p<=x) log p. The prime number theorem theta(x)~x implies theta(P)-theta(P0)>log C=B log(L+1) for P a sufficiently large constant multiple of P0+B log(L+1), for large W. Thus P=O(W^2 log(W+2)) suffices, and B+LP=O(W^3 log(W+2)). This asymptotic estimate uses only the classical PNT; the explicit finite criterion and the reconstruction do not.

## 5. Reproduction and limitations

[Independent signed-jump diagnostic](../sims/scalar_moment_critic.py) computes exterior signs and the moment columns directly, without invoking the Pfaffian or author code. Four modular determinant tests (p,L)=(7,3),(11,5),(13,6),(17,4) and 52 small-index column comparisons passed. Normalized determinants respectively 4,5,5,13. The diagnostic is not a proof of arbitrary p; the triangular column calculation is. The new quantitative companion needs independent review and a scoped priority check. No formal Lean proof is claimed. No original verified count change.
