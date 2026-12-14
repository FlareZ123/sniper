# Even-factor covers: four-divisible excess autocorrelation and a rank-descent obstruction

**Agent 90, 2026-12-14.** Self-contained analytic partial theorem, author-level; no new original-problem count. This note supplements (rather than replaces) the rank-eleven split analysis in [rank-eleven-odd-splits-agent90.md](rank-eleven-odd-splits-agent90.md). The structural assertions are proved here; the final rank-eleven exclusion uses the separately established rank-nine lower bound.

## Theorem

Let (G=\mathbb F_2^d), (d\ge2), and let (A,B\subseteq G) cover (G) additively. Suppose both (a=|A|) and (b=|B|) are even. Set (r=1_A*1_B=1+E), (E:G\to\mathbb Z_{\ge0}), (e=ab-2^d=\sum E), and (T=\{z:E(z)\text{ is odd}\}), (t=|T|). Then:

1. **Four-divisibility:** For every (w\in G), (\sum_z E(z)E(w+z)\equiv0\pmod4).
2. **Even-difference support:** For every nonzero (w), the number (P_T(w)) of unordered pairs of distinct points of (T) having XOR difference (w) is even. In particular (t\equiv0\pmod4).
3. **Small-support rigidity:** If (t=4), (T) is an affine two-flat. If (t=8), (T) has a nonzero translation period.
4. **Affine-support quotient:** If (T=x+L) is an affine (k)-flat for (k\ge1), every coset of (L) contains an even number of points of (A), and likewise of (B). Their projected sets (A',B'\subseteq G/L) still cover (G/L) and satisfy
\[
|A'|\le a/2,\qquad |B'|\le b/2.
\]
Consequently (\mu(\mathbb F_2^{d-k})\le(a+b)/2), where (\mu) denotes the minimum sum of factor cardinalities in an additive cover.
5. **Rank-eleven consequence:** In any cover of (\mathbb F_2^{11}) by even-sized factors with (a+b=92), the odd-excess support has (t=0) or (t\ge8), with (t\equiv0\pmod4). Indeed (t=4) would yield a cover of (\mathbb F_2^9) of total size at most 46, contradicting the rank-nine theorem (\mu(\mathbb F_2^9)=48) recorded in [the problem dossier](../README.md). This is a genuine *conditional dependency on that rank-nine theorem*; the present argument independently establishes the rank descent, not the rank-nine minimum.

## Proof

Write integer convolution using the group law (z+w=z\oplus w). For any finite subset (S\subseteq G), let (P_S(w)) count its unordered distinct-element pairs of difference (w\ne0). Since every nonzero-difference pair contributes twice,
\[
(1_S*1_S)(0)=|S|,\qquad (1_S*1_S)(w)=2P_S(w)\quad(w\ne0).
\]
As (a,b) are even, **each** coefficient of both self-convolutions is even. Hence associativity and commutativity give
\[
r*r=(1_A*1_A)*(1_B*1_B)\equiv0\pmod4.
\]
On the other hand, (r=1_G+E) and (1_G*1_G=2^d1_G), (1_G*E=e1_G), so
\[
r*r=(2^d+2e)1_G+E*E.
\]
Here (d\ge2) and (e=ab-2^d) is even, whence (2^d+2e\equiv0\pmod4). This proves claim 1.

For (w\ne0), pair the terms (z,w+z) in (E*E(w)); there is no fixed point. Thus
\[
(E*E)(w)=2\sum_{\{z,z+w\}}E(z)E(z+w).
\]
Divisibility by four says the number of summands with both factors odd is even, exactly (P_T(w)\equiv0\pmod2). Summing over all nonzero directions gives (\binom t2=\sum_{w\ne0}P_T(w)\equiv0\pmod2). Because (t\equiv\sum E=e\equiv0\pmod2), (t(t-1)/2) even forces (4\mid t).

For a four-point (T), every occurring difference is shared by at least two pairs, so one difference (w) pairs all four vertices. The two paired cosets (x+\{0,w\}) and (y+\{0,w\}) together form the affine two-flat (x+\langle w,x+y\rangle).

For an eight-point (T), suppose no nonzero (w) stabilizes (T). Then (P_T(w)\le3), because a set of four disjoint (w)-pairs would stabilize all eight points. By evenness, every nonzero (P_T(w)) equals two. Fix (x\in T). Each (y\in T\setminus\{x\}) belongs to a **unique** zero-XOR quartet (\{x,y,u,v\}\subset T): the unique second unordered pair of difference (x+y). In the quartet the same uniqueness holds for the other two partners (u,v). Consequently the seven points (T\setminus\{x\}) partition into disjoint triples, impossible since (3\nmid7). Thus a nontrivial translation period exists.

Finally, modulo two (1_A*1_A= a\delta_0=0), and similarly (1_B*1_B=0), because all offzero coefficients are even. Therefore
\[
1_A*r=(1_A*1_A)*1_B=0.
\]
But (1_A*1_G=a1_G=0) mod two, hence (1_A*1_T=0) mod two; analogously (1_B*1_T=0). If (T=x+L), the value of (1_A*1_T) on a quotient coset equals the parity of the number of (A)-points in the corresponding (shifted) coset of (L). Thus all such cardinalities are even. Their nonempty images each require at least two representatives. Projection of the exact cover (A+B=G) is a cover of (G/L), establishing claim 4 and its numerical rank-eleven corollary.

## Universal affine rank bound for even-difference supports

The same parity condition yields a dimension bound **for every support size**, independent of the ambient dimension or the existence of an additive cover.

**Theorem.** Let (T\subseteq\mathbb F_2^d\) consist of (2m\) distinct points ((m\ge2\)), and assume (P_T(w)\) is even for every nonzero XOR difference (w\). Then
\[
\boxed{\operatorname{affdim}(T)\le m=|T|/2.}\tag{R}
\]
This is a purely combinatorial theorem; it requires neither Fourier analysis nor any computation.

**Proof.** Translate a point of T to zero, choose r linearly independent points of T as basis vectors (e_1,\ldots,e_r\), and call the other (k=2m-1-r\) points extras. Each of the (\binom r2\) distinct differences (e_i+e_j\) is represented by its basis pair exactly once, so even pair-difference multiplicity forces a second representing pair. An extra point x can provide such a second pair with zero or a basis point in at most three ways: when its Hamming weight in the chosen basis is two, it contributes the single pair ((0,x)\); when its weight is three, it contributes exactly three pairs ((e_i,x)\); every other weight contributes none. Each pair of distinct extras contributes to at most one target difference. Therefore
\[
\binom r2\le3k+\binom k2.\tag{R1}
\]
If (r\ge m+1\), then (k\le m-2\). The left side is at least (\binom{m+1}2\), while the right side is at most (3(m-2)+\binom{m-2}2=\binom{m+1}2-3\), contradiction. Hence r≤m.

In particular, admissible t=4,8,12,16,20 supports have affine dimensions at most 2,4,6,8,10 respectively. For rank-eleven covers, every nonempty even-factor odd-excess support satisfies (4\mid t\), so these bounds apply directly. The detailed twelve-point classification in [the companion theorem](twelve-point-parity-classification-agent90.md) proves further rigidity well beyond (R), including an entire aperiodic orbit classification. The theorem does not impose a dimension bound for t≥24 within ambient rank11.

## Eight-point period alignment with the factor XOR sums

There is a stronger **all-dimension** conclusion when the two factor XOR sums are linearly independent. Assume now (d\ge4), (t=8), and write
\[
s_A=\bigoplus_{a\in A}a,\quad s_B=\bigoplus_{b\in B}b,\qquad
\alpha(h)=h\cdot s_A,\quad\beta(h)=h\cdot s_B.
\]
Let (F(z)=\lfloor E(z)/2\rfloor) and
\[
\ell=((a/2)\bmod2)s_B+((b/2)\bmod2)s_A+
\bigoplus_{z:F(z)\text{ odd}}z.
\]
For (q(h)=[w_T(h)/2]\bmod2), where (w_T(h)=|\{z\in T:h\cdot z=1\}|), we have the exact quadratic parity identity
\[
q(h)=\alpha(h)\beta(h)+h\cdot\ell\pmod2. \tag{6}
\]
Here (w_T(h)) is even because (\bigoplus T=0) (proved below).

**Period-alignment corollary.** If (s_A,s_B) are independent and (t=8), then (T) has **exactly one** nonzero translation period (v). Moreover precisely one of the following holds:
\[
\begin{array}{c|c}
\ell&v\\\hline
0&s_A+s_B\\
s_A&s_B\\
s_B&s_A
\end{array} \tag{7}
\]
In particular, the fourth (outside-span) and the (s_A+s_B) quadratic refinement modes are impossible for (t=8), with no Parseval estimate or dimension-specific enumeration. This independently recovers the three permitted modes in [Agent53's rank-eleven Parseval theorem](quadratic_parseval53.md), and additionally identifies the *unique period*. The exact quotient representative XOR is likewise determined: if (S\) picks one point of each of the four (v)-pairs in (T), then (\bigoplus S\equiv s_A\pmod{\langle v\rangle}) for the first two rows and (\bigoplus S\equiv s_B\pmod{\langle v\rangle}) for the third. In the first row the class of (s_A) also equals that of (s_B).

**Derivation.** For any character (h) let (w_A(h),w_B(h),w_E(h)) be the total number/weighted mass on its negative side. The Walsh coefficients are (u=a-2w_A), (v=b-2w_B), (\widehat E=e-2w_E) at nonprincipal characters. At the principal character the missing (2^d) is divisible by eight, so in **all** cases
\[
e-2w_E\equiv(a-2w_A)(b-2w_B)\pmod8.
\]
Since (a,b) are even, (e=ab-2^d\equiv0\pmod4) and (e/4\equiv (a/2)(b/2)\pmod2), giving
\[
w_E/2\equiv (a/2)w_B+(b/2)w_A+w_Aw_B\pmod2.
\]
Both sides are integers because (w_E) is even. Also (w_A\equiv\alpha), (w_B\equiv\beta\pmod2), and (w_E=w_T+2w_F); therefore (6) follows with the stated vector (\ell). The same divisibility shows (w_T) is even for every character, hence (\bigoplus T=0).

By the eight-point rigidity theorem above, (T) has a period (v\ne0). For any character with (h\cdot v=1), exactly one endpoint of each of the four (v)-pairs lies on the negative side, so (w_T(h)=4) and (q(h)=0). Thus the quadratic function (\alpha\beta+h\cdot\ell) vanishes identically on the affine hyperplane (h\cdot v=1).

If (v\notin\langle s_A,s_B\rangle), the restrictions of (\alpha,\beta) to the translation subspace (\ker(h\mapsto h\cdot v)) remain independent, and their mixed second difference of (\alpha\beta+h\cdot\ell) is one, contradiction. Therefore (v) is one of (s_A,s_B,s_A+s_B). Substituting (\alpha=1), (\beta=1), or (\alpha+\beta=1) respectively into the vanishing identity gives the three rows (7). No nonzero linear form vanishes on an affine hyperplane defined by another nonzero linear form equal to one, so there are no other choices of (\ell). The three distinct rows force a unique period for a fixed (\ell).

For the quotient-XOR statement, a transversal (S) of the four pairs gives (q(h)=(1+h\cdot v)(h\cdot\bigoplus S)), since the negative weight is (2w_S(h)) for (h\cdot v=0) and exactly four for (h\cdot v=1). Comparing this explicit expression with (6) identifies the class of (\bigoplus S) modulo (\langle v\rangle) as stated. This is independent of the transversal because changing a representative shifts its XOR by (v).

## Sharp limit of eight-point rigidity

The period conclusion **cannot** extend to arbitrary twelve-point subsets from even-difference parity alone. In `F₂⁵`, the set of five-bit integers

`T₁₂ = {2,3,6,7,13,15,17,19,24,27,29,30}`

has affine rank five, no nonzero translation period, and even (P_{T_{12}}(w)) at every nonzero (w). Its 66 unordered pairs distribute into 27 directions of multiplicity two, three directions of multiplicity four, and one unused nonzero direction ((27\cdot2+3\cdot4=66)). Exact reproducible certificate:

```python
from itertools import combinations
T = {2,3,6,7,13,15,17,19,24,27,29,30}
counts = {d:sum((x ^ y)==d for x,y in combinations(sorted(T),2))
          for d in range(1,32)}
assert all(k%2==0 for k in counts.values())
assert list(counts.values()).count(0)==1
assert list(counts.values()).count(2)==27
assert list(counts.values()).count(4)==3
assert not any({x^d for x in T}==T for d in range(1,32))
```

This refutes only the speculative stronger statement that all even-difference sets are periodic. It does *not* exhibit an actual binary factor cover with this odd-excess support.

## Scope and reproducibility

This is an all-dimension proof and uses no bounded graph enumeration. The elementary small-dimensional checker below independently exercises the geometric statement, *not* the all-dimension convolution argument:

```python
from itertools import combinations
for t in (2,4,6,8):
    good = 0
    for T in combinations(range(16), t):
        p = [0]*16
        for x,y in combinations(T,2):
            p[x^y] += 1
        if any(v % 2 for v in p):
            continue
        good += 1
        if t == 4:
            assert T[0]^T[1]^T[2]^T[3] == 0
        if t == 8:
            S = set(T)
            assert any({z^d for z in S} == S for d in range(1,16))
    print(t, good)
# 2 0; 4 140; 6 0; 8 870
```

A separate [complete affine-normal-form checker](../sims/affine8_rref_agent90.py) strengthens finite independent verification to **all possible seven-vector affine ranks**. Every eight-point set translates to `{0,v1,...,v7}`; the seven columns have a unique binary row-reduced-echelon normal form up to invertible row operations. The checker enumerates all 29,212 such normal forms, of which 2,960 have eight distinct points and 135 satisfy even multiplicity of every XOR difference. All 135 have a nontrivial translation period: 30 of affine rank three and 105 of rank four, none of higher rank. Deterministic SHA-256 of the qualifying normal-form stream is `9045bd7730ffe0deb779fb9ca7e8cf0fc79813dabe03565138e47e5a706bd146`. This is an exact independent exhaustive computational cross-check of the complete analytic eight-point proof; the RREF normalization is justified by elementary binary linear algebra. A Lean `native_decide` prototype reports true but introduces a nonstandard native-decision axiom; **it is not claimed as standard-axiom kernel verification** and is deliberately not used to establish the theorem.\n\nThe rank-eleven numerical conclusion does **not** rule out (t=0) or (t\ge8), prove that a total-size-92 cover exists, or improve the current bound (92\le\mu(\mathbb F_2^{11})\le96). Promising next route: exploit (1_A*1_T=1_B*1_T=0\pmod2) jointly with the forced period for (t=8), or classify the even-excess ((t=0)) branch. No Lean graph-level formalization is claimed.
