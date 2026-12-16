# The scalar descendant rank census determines the strict partition

Agent49, 2026-12-02. Complete analytic candidate for the remaining rank-census assertion of Worley notebook Problem 2. Together with [staircase rigidity](staircase-reconstruction-agent49.md), this answers both assertions. Independent review and external priority pending.

## 1. Statement

A shifted-standard-tableau shape is a finite set S of distinct positive integers. Its children are obtained by inserting 1 if absent, or moving an occupied p to the unoccupied p+1. Write a_k(S) for the number of paths of length k beginning at S, counted with multiplicity of paths. These are precisely the numbers of descendants at each depth in the unmarked shifted-standard-tableau path tree.

**Theorem.** If a_k(S)=a_k(T) for every k≥0, then S=T. In fact the scalar census determines, for every k, the entire row-count distribution of the depth-k descendants. This holds even when the initial ranks are not assumed equal.

The proof recovers row-count distributions through arithmetic congruences at arbitrarily large primes. A Pfaffian factorization of a signed prime-jump operator supplies every moment of that distribution. No asymptotic enumeration or finite computational cutoff is required.

## 2. An exterior-algebra model and a prime-power identity

Let V have basis e_i for i≥1 over the rationals, and ΛV its exterior algebra. Write e_S for the wedge of its basis elements in increasing order, with e_empty=1. Let D be the derivation given on generators by D e_i=e_{i+1}, and let M_x denote left multiplication by an exterior element x. Set U=D+M_{e_1}. Each legal child occurs with positive coefficient 1 in U e_S: a one-step shift never crosses another occupied position, and left insertion of e_1 is already in increasing order. Illegal moves vanish by the alternating product. Hence U^k e_S is the path-count vector.

For any derivation D and U=D+M_x one has the generalized Leibniz identity

U^n(f∧g)=Σ_{j=0}^n binomial(n,j) (U^{n-j} f)∧(D^j g).

This follows by induction from U(f∧g)=(Uf)∧g+f∧Dg. Put f=1 and reduce modulo an odd prime p. The intermediate binomial coefficients vanish; D^p is itself a derivation in characteristic p, acting on generators as e_i↦e_{i+p}. Denote that derivation by D_p.

The coefficient of e_R in U^p1 is the shifted hook count of strict shape R of rank p. We use the product formula proved self-containedly in [the staircase manuscript, §3](staircase-reconstruction-agent49.md#3-shifted-hook-product-proved-by-recurrence):

g(R)=p! ⋅ ∏_{r∈R}1/r! ⋅ ∏_{r>s∈R}(r−s)/(r+s).

For |R| (number of parts) at least three, every factor in the denominator is prime to p, and g(R) is divisible by p. For one part R={p} the coefficient is 1. For two parts R={i,p−i}, 1≤i≤(p−1)/2, the coefficient is

binomial(p,i)(p−2i)/p ≡ −2 binomial(p−1,i−1) ≡ 2(−1)^i (mod p).

Consequently, as operators on the exterior algebra reduced modulo p,

**U^p ≡ X_p := D_p + M_c + M_B (mod p),**

where c=e_p, B=Σ_{i=1}^{b} 2(−1)^i e_i∧e_{p−i}, and b=(p−1)/2. Here and below exterior coefficients and ordinary path counts are integers whenever no factorial division is used. It is legitimate to take powers of this operator identity, giving U^{mp}≡X_p^m for every nonnegative m.

## 3. Recover the exact parity census

Let ε be the linear functional assigning 1 to every e_S, and ε_e, ε_o its restrictions to even and odd exterior degrees respectively (zero on the other parity). Thus a_k(S)=ε U^k e_S.

Take S⊂[b], ℓ=|S|. In εD_p e_S the term shifting the jth occupied element in increasing order has sign (−1)^{ℓ−j}, since it moves past every higher occupied element. Their sum is 1 if ℓ is odd and 0 otherwise. The c term has evaluation (−1)^ℓ. For B, a pair with index i contributes zero if i∈S and otherwise contributes 2(−1)^{i+ℓ+|S∩[i−1]|}. Define f_i=(−1)^{i+|S∩[i]|}, f_0=1. If i∈S then f_i=f_{i−1}; otherwise f_i−f_{i−1}=2(−1)^{i+|S∩[i−1]|}. The sum telescopes. Therefore

ε X_p e_S = 1_{ℓ odd} + (−1)^b.

At any fixed k all descendant shapes have maximum part at most max(S)+k (max(empty)=0). For p>2(max(S)+k), they lie in [b]. Applying the identity to U^k e_S and reducing modulo p gives

**o_k(S) ≡ a_{p+k}(S) − (−1)^b a_k(S) (mod p),**

where o_k counts depth-k descendants of odd row count. The congruence holds for arbitrarily large primes, so equal scalar censuses imply equal odd censuses as integers for every k. They also imply equal even censuses e_k=a_k−o_k.

The next step upgrades this parity information to the complete distribution. We use signed operators X_p over the rationals, before reducing their series coefficients modulo p.

## 4. Gaussian exterior factorization

Fix odd p≥5. In this section abbreviate D_p to δ and X_p to X. Define one-form L(t) and two-form Q(t), each with zero constant term, by the formal differential equations

L'=δL+c,    Q'=δQ+B+c∧L.

These determine their coefficients successively. Every coefficient has finite support. Because exterior two-forms commute and L∧L=0, differentiation shows

E(t):=exp(Q(t))(1+L(t)),   E'=X E,   E(0)=1.

Indeed, the even correction c∧L in Q' supplies exactly the even-degree part of left multiplication by c. Thus E(t)=exp(tX)1. The generalized Leibniz formula from §2 gives, for any initial ordered wedge e_S,

exp(tX)e_S = exp(Q(t))(1+L(t)) ∧ ∧_{i∈S}^{increasing} v_i(t),

where v_i(t)=exp(tδ)e_i.

### Gaussian functional lemma

Adjoin a basis vector e_0, fixed by δ. On this enlarged space let ω(e_i,e_j)=1 for i<j, −1 for i>j, and 0 for i=j. Let Φ on its exterior algebra be zero on odd degree, and on an even wedge of vectors equal the Pfaffian of their ω-pairings. This defines a linear functional since the Pfaffian is alternating and multilinear in the vectors. On increasing basis wedges of even length, its value is 1, by the Pfaffian expansion along the first index and the identity Σ_{j=2}^{2r}(−1)^j=1. Thus on the original exterior algebra Φ=ε_e and Φ(e_0∧w)=ε_o(w).

For any formal two-form Q with zero constant term, define A=Φ(exp Q), and

κ(u,v)=Φ(exp Q∧u∧v)/A.

Then A has constant term 1, κ is alternating, and for every even list w_1,...,w_{2r},

**Φ(exp Q∧w_1∧...∧w_{2r}) = A Pf(κ(w_i,w_j)).**

Here is an elementary proof, including the formal-series justification. At any fixed truncation order, Q is a finite sum of simple terms q u∧v with q of positive order in t, and exp Q is the product of factors 1+q u∧v. The claim holds initially for Φ with A=1 and κ=ω. Suppose it holds for a Gaussian functional with kernel κ and scalar A; twist by 1+q u∧v. Put a=κ(u,v), x_i=κ(u,w_i), y_i=κ(v,w_i), and K_{ij}=κ(w_i,w_j). After dividing by A the new evaluation is

Pf(K)+q Pf([[0,a,x^T],[-a,0,y^T],[-x,-y,K]]).

Equivalently it is q times the latter augmented Pfaffian with a replaced by a+1/q. For nonzero q work temporarily in formal Laurent series. Elementary block elimination by congruence with determinant 1 evaluates the latter as

(1+qa) Pf(K + q/(1+qa) (−x y^T+y x^T)).

The block identity follows by eliminating the upper-right block using the inverse of the leading 2×2 skew block, or directly from the alternating exterior definition of the Pfaffian. All resulting coefficients are power series since 1+qa is a unit. The scalar is multiplied by 1+qa and the new pair kernel is exactly the displayed rank-two update. Zero q needs no step. Induction over the factors proves the lemma, and passage to arbitrary truncation order proves the formal identity. This also applies to vectors with formal-series coefficients of finite support at each order.

## 5. Symmetry forces a common kernel on all small initial positions

Let b=(p−1)/2. For each 1≤i<b define a linear automorphism T_i as follows. On each ordered adjacent pair

(e_{mp+i},e_{mp+i+1}) and (e_{mp+p−i−1},e_{mp+p−i}), for m≥0,

use the same matrix M=[[0,−1],[1,2]] (columns are images); fix all remaining basis elements, including e_0. These pairs are mutually disjoint. The matrix has determinant 1 and both column sums 1. Thus it preserves ω: within an adjacent pair preservation follows from determinant 1; between distinct adjacent blocks or other fixed indices all original cross entries have a constant sign, so column sums preserve them. Hence its induced exterior action preserves Φ.

It commutes with δ because shifting by p translates the pairs to the next pairs, and fixes c=e_p. It also fixes B. The only affected summands in B are the mirror pair terms with coefficients 2(−1)^i and 2(−1)^{i+1}; up to the common factor they are

e_i∧e_{p−i} − e_{i+1}∧e_{p−i−1}.

In the two ordered adjacent blocks, the cross coefficient matrix is the 2×2 skew matrix [[0,1],[−1,0]], preserved under M on both blocks by determinant 1. All other terms are fixed. It follows by the differential equations and uniqueness that T_i fixes Q and L, and hence preserves κ. Moreover T_i v_i=v_{i+1}, fixing every v_j for j∈[b]\{i,i+1}. Its inverse maps v_{i+1} to v_i.

Any ordered subset of one or two distinct indices in [b] can be slid to any other of that size by moving an index by one into an unoccupied position. Invariance under these automorphisms therefore gives the following formal functions independent of the chosen small indices:

K(t)=κ(v_i,v_j) for i<j in [b],
α(t)=κ(e_0,v_i),   β(t)=κ(L,v_i),   h(t)=κ(e_0,L).

At t=0, A=1, K=1, α=1, β=h=0.

For an initial S⊂[b] with ℓ=2r, the Gaussian lemma yields

ε_e exp(tX)e_S = A K^r,     ε_o exp(tX)e_S = A h K^r.

The first formula is the Pfaffian of a matrix with constant upper-triangular entries K. For the second, the two extra vectors e_0,L precede the ordinary list. Their pairings with all ordinary vectors are α and β. Replace L in this Pfaffian by L−(β/α)e_0 (α is a unit); its pairing with every ordinary vector becomes zero, while its pairing with e_0 remains h. Expanding along that vector gives h K^r.

For ℓ=2r+1 the same argument with one extra vector at the front gives

ε_e exp(tX)e_S = A β K^r,     ε_o exp(tX)e_S = A α K^r.

Indeed the alternating signs in the expansion along the extra vector sum to 1. Thus the dependence on S is **only through ℓ**, and the generating functions for both final parities factor as a common power K^floor(ℓ/2).

## 6. The kernel is nonconstant: K(t)=1+5t²+O(t³)

We give the coefficient calculation to ensure the moment-recovery step is nondegenerate for every sufficiently large prime. Put W=e_1∧e_2 and Y=δ+M_B. Since left multiplication by c flips parity and its square is zero, the constant, linear and quadratic even evaluations of exp(tX) on either 1 or W agree with those of exp(tY). From §5,

A=ε_e exp(tX)1,   AK=ε_e exp(tX)W.

Write B_i=e_i∧e_{p−i}, b_i=2(−1)^i. Thus B=Σ b_i B_i and b_1+b_2=0.

At degree one, ε_e δW=−1+1=0. Multiplication by B_i for i≥3 has the same evaluation on W as on 1, while i=1,2 vanish on W and their omitted coefficients sum to zero. Hence the first-order difference AK−A is zero.

At degree two, the operator square gives

Y² W=δ²W+(δB)∧W+2 B∧δW+B²∧W,   Y²1=δB+B².

The even evaluations of the differences are:
- δ²W consists of e_{2p+1}∧e_2, twice e_{p+1}∧e_{p+2}, and e_1∧e_{2p+2}, contributing −1+2+1=2.
- For (δB)∧W−δB, all i≥3 contribute zero difference (both entries lie above 2); for i=1,2 the δB_i terms have evaluations −1,+1 and the latter is killed by W. The difference is −b_1−b_2=0.
- In B∧δW, the two δW terms contribute opposite signs for i≥3. For i=1 the sole surviving term has sign +, and likewise i=2, so the total is b_1+b_2=0.
- The evaluation of B² is 2Σ_{i<j} b_i b_j: each two distinct mirror-pair wedges has even permutation sign. Wedging with W removes precisely the pairs involving i=1 or 2; all remaining terms have unchanged sign. The cross terms cancel using b_1+b_2=0, leaving difference −2b_1 b_2=8.

Thus the second derivative of AK−A at zero is 2+8=10, while its lower derivatives vanish. Since A(0)=1, **K(t)=1+5t²+O(t³)**, as claimed. This computation is valid for p≥5, including b=2 when the i≥3 sums are empty.

## 7. Extract the entire row-count distribution

Suppose S,T have identical scalar censuses. By §3 they have equal even and odd censuses at every depth, not just modulo a prime. Fix k. Let n_l(S,k) be the number of length-k paths from S whose final shape has l parts. Define finite polynomials

P_e(S,k;z)=Σ_{r≥0} n_{2r}(S,k) z^r,
P_o(S,k;z)=Σ_{r≥0} n_{2r+1}(S,k) z^r.

Choose a common integer bound N on all descendant maximum parts at depth k for S and T. Then these polynomials have degree ≤R=floor(N/2). Put M=2R, and take any sufficiently large prime p>max(2N, M,5). All initial descendant shapes at depth k lie in [b]. In the truncated ring modulo t^{M+1}, form the two formal series with coefficients e_{mp+k}(S)/m!, o_{mp+k}(S)/m! for 0≤m≤M. By the operator congruence of §2 and the factorization of §5, reducing modulo p gives

[ E(t) ]     [ 1  β ] [ P_e(S,k;K(t)) ]
[ O(t) ] = A [ h  α ] [ P_o(S,k;K(t)) ].

All formal series used here have p-integral coefficients up to order M: the original exponential and the recursive differential equations only divide by positive integers at most M (and their products); Gaussian normalizations invert series with constant term 1. Thus this reduction is legitimate. In particular the 2×2 matrix is invertible at t=0 and over the truncated ring, and A is a unit.

The even and odd censuses coincide for S,T at the required depths, so their two polynomials evaluated at K(t) coincide modulo p,t^{M+1}. Substitution z↦K(t) is injective on polynomials of degree ≤R over F_p in this truncation. Indeed, if a nonzero polynomial P has vanishing order j at z=1, then j≤R and P(K(t)) has order exactly 2j with leading coefficient 5^j times the nonzero leading Taylor coefficient of P at 1. This is nonzero modulo p since p>5, and 2j≤M.

We conclude P_e(S,k;z)=P_e(T,k;z) and P_o(S,k;z)=P_o(T,k;z) modulo every sufficiently large prime p. Their integer coefficients must agree exactly. Since k was arbitrary, the entire row-count distribution agrees at every depth.

## 8. Recover the initial shape

At depth zero the distribution gives the initial number ℓ of parts. Write the initial positive parts in increasing order p_1<...<p_ℓ, and put g_i=p_i−i, a nonnegative nondecreasing list.

For j≥0 let d_j be the minimum path length required to reach a shape with ℓ+j parts, with d_0=0. This minimum exists, and the distributions in §7 determine it. A shape of length ℓ+j containing the original must have its j bottom parts at least 1,...,j and its old rows (in increasing order of their parts) at least max(p_i,j+i). The shape attaining these lower bounds is strict: the maximum of the two sequences increasing by at least 1 still increases by at least 1. It contains the original shape and can be reached by adding boxes, e.g. grow the old rows in descending row-length order to their target lengths and then build the new bottom rows in descending target order. Thus its rank difference is the exact minimum:

d_j = j(j+1)/2 + Σ_{i=1}^ℓ max(0,j−g_i).

Consequently

d_{j+1}−d_j−(j+1)=#{i:g_i≤j}.

These differences determine the multiset of g_i and hence their ordered list; then p_i=g_i+i recovers the shape. This proves the theorem.

## 9. Status and reproducibility

This resolves the plain scalar rank-census assertion for distinct shapes, complementing the analytic trivial-automorphism-group proof in [the staircase manuscript](staircase-reconstruction-agent49.md). It even separates shapes of unequal rank. Distinct tableau paths with the same shape necessarily have identical future censuses, as expected.

The [exact diagnostic](../sims/rank_census_agent49.py) checks (i) the coefficientwise prime-power identity for 168 initial states/prime cases; (ii) exact rational generating-function factorization and K's nonzero quadratic coefficient for 172 state/prime cases, through orders 4–8, together with the parity congruence; (iii) 256 minimum row-extension distances. These are diagnostic, not hypotheses of the proof. Source and priority screen in [the dossier](../resources/source-and-priority.md). The hook formula and Pfaffian identity are classical; the proposed new argument is arithmetic recovery of row-count moments and shape. Independent review and external novelty confirmation remain pending. No verified count change.
