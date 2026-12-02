# Scalar census rigidity when the first possible asymmetry is late

Agent 51, 2026-12-02 — further analytic advance for issue #2154.

**Theorem.** Let λ be a partition with r removable corners. If
```
C_1(λ)=C_3(λ)=...=C_(2r−5)(λ)=0,
```
where C_i is the sum of the i-th powers of the box contents, then its scalar upward census determines λ up to transpose among ALL partitions. The condition is empty for r≤2. In particular every three-corner diagram with C_1=0 is rigid, with no bound on its Durfee size or rank. This generalizes the two-corner result in [the first manuscript](two-corner-census-agent51.md) using positive finite Jacobi matrices. It is an independent partial advance on B, not a proof of B for general partitions.

For n≥4r−1 the proof is analytic. The small-rank cases are a finite check only: r corners require n≥r(r+1)/2, so if n<4r−1 then r≤6 and n≤22. An exact downward-census enumeration through rank 22 is included below.

## 1. Census invariants at a late first odd moment

Use the notation and census/group-algebra identities of the first manuscript: n, d_j, f=d_n, g_m=(n)_m d_(n−m)/f, central classes K_ρ, their scalar ω, and P_i=Σ J_t^i with scalar C_i, where J_t=Σ_{s<t}(s t). Equal scalar upward census is equivalent to equal downward census and determines rank and number of corners. In particular r agrees for the two diagrams. Put Δ for difference of evaluations on those two diagrams.

We supply the precise general coefficient arguments needed here. Give a permutation of moved support s with ℓ nontrivial cycles transposition length s−ℓ. Its parity is the parity of that length. The expansion of P_i has leading length-i part K_(i+1), with coefficient one; all other parts have length at most i−2. For any class of length L, its scalar is a polynomial in the C_i of weighted degree at most L (weight i), with monomials of parity L. Indeed multiply the P_(l−1) for the nontrivial cycle lengths l of the class. The disjoint-cycle contribution at length L has coefficient the factorials of the multiplicities of identical cycles. Any overlap at length L decreases the number of cycles: equality of lengths implies that every step of a concatenation of minimal transposition factorizations is a merger, so the resulting forest's connected components are the final cycles. Other terms have smaller length. Induction on length and then number of cycles proves the polynomial statement. Constants may depend on n, which is common.

For even e with e+1≤n, Z_(e+1) has unique class of maximal possible length e, the (e+1)-cycle, with coefficient one. Every other class has even length ≤e−2. Therefore
```
g_(e+1) = C_e + polynomial of even parity and weight ≤ e−2.
```
Here Z_m is the sum of squares in all m-subsets, as in the first manuscript; a permutation is a square precisely when the multiplicity of each even cycle length is even.

Suppose two census-equal diagrams have all odd moments of index <k zero, where k is odd. The last display successively gives equality of even moments through C_(2k). Any potentially unequal odd moment can enter the lower polynomial only with another odd moment, requiring weight at least 2k. At level 2k+2 the maximal length 2k terms are either a single cycle or two cycles. The single-cycle scalar agrees by the preceding equality. The odd-odd two-cycle scalars agree by the class-product induction; among even-even cycles only the pair (k+1,k+1) can be a square, with exactly k+1 square roots on its full support. The disjoint coefficient in P_k² is 2. Hence
```
Δg_(2k+2) = (k+1)/2 · Δ(C_k²).
```
This also holds for k=1. Iterating k=1,3,...,2r−3 proves that both diagrams have the stipulated zero moments, and that C_(2r−3)² agrees. Orient by transposition so the common value of C_(2r−3) is nonnegative. Put k=2r−3, j=2r−1, a=k+1=2r−2, b=j+1=2r, L=k+j=4r−4. All even moments through 2k agree, and g_(2k+3) gives equality of C_(2k+2)=C_L, since the only extra possible odd-product monomial of weight ≤2k is C_k², already equal.

We also need the exact mixed identity
```
Δg_(L+3) = ΔC_(L+2) − 2ab C_k ΔC_j.                 (1)
```
To verify it, all even parity monomials of weight <L agree, and the only possibly unequal such monomial of weight L is C_k C_j. Write X=C_k ΔC_j. The class-product induction gives Δω(K_(a,b))=X: in P_kP_j the other length-L terms have at most one cycle and thus agree. Every other one- or two-cycle length-L scalar agrees. For P_(L+2), the coefficient of K_(a,b) is ab. Indeed a star word of length L+2 ending at length L has exactly one split. The center must be in the moved support and be its largest point. There can be no temporary leaf outside the final support. The sole excursion creating the detached cycle of length B consists of B new leaves followed by a repeat of the first of them; any intervening insertion is detached too. There are B choices for this first leaf and the prescribed detached cycle determines the remaining order. If A is the length of the cycle containing the center, the excursion can occur in any of A gaps among the A−1 remaining mergers. Thus coefficient AB=ab, with all other length-L terms having equal scalars. Hence Δω(K_(L+3))=ΔC_(L+2)−abX.

In Z_(L+3), the only maximal length L+2 class is K_(L+3). A square class of length L has at most three cycles. A one- or two-cycle class contributes zero difference, since (a,b) with distinct even lengths is not a square. For three-cycle classes, a nonzero length-L difference could arise only through a maximal-length merger of two constituent cycles giving the pair (a,b). The remaining cycle must have even length a or b. All odd cycles therefore cannot do this; the even cycles must occur as an equal pair. Since b=a+2, the unique possible type is (a,a,3). In P_(a−1)² P_2 its disjoint coefficient is 2, and the merger coefficient of K_(a,b) is 2b (choose which labeled a-cycle is merged with the 3-cycle, then one of b common points, which fixes the consecutive cycle segments). Thus Δω(K_(a,a,3))=−bX. Its square-root count on full support is a: interleave the two even a-cycles in a ways, and take the unique square root of the odd 3-cycle. This gives another −abX. There are no other differing terms, proving (1).

Consequently census equality forces
```
ΔC_(4r−2) = 2(2r−2)(2r) C_(2r−3) ΔC_(2r−1).       (2)
```

## 2. Positive transition measure and Jacobi reconstruction

Let x_1>y_1>x_2>...>y_r>x_(r+1) be interlacing addable and removable contents. Set
```
R(z)=∏(z−y_i)/∏(z−x_i)=Σ_(l≥0) m_l z^(−l−1).
S_l=Σ x_i^l−Σ y_i^l,    log(zR(z))=Σ_(l≥1) S_l z^(−l)/l.
```
The residues at the x_i are strictly positive and sum to one. The row-wise telescoping identity is Σ exp(t x_i)−Σ exp(t y_i)=1+(exp(t)+exp(−t)−2)Σ_boxes exp(t content). Thus m_0=1,m_1=0,m_2=n, and for l≥2
```
S_l=2 Σ_(2≤h≤l, h even) binom(l,h) C_(l−h),  C_0=n.
```
In particular its leading term is l(l−1)C_(l−2).

Multiplication by x on the real functions on the r+1 atoms, in the orthonormal polynomial basis from Gram–Schmidt on 1,x,...,x^r, is a real symmetric tridiagonal matrix with positive adjacent off-diagonal entries (use positive leading coefficients). Tridiagonality follows because x times a degree-i polynomial has degree i+1 and the operator is symmetric. Write its diagonal as α_0,...,α_r and its positive squared off-diagonals as β_1,...,β_r. Equivalently use the similar nonsymmetric tridiagonal matrix J whose upper entries are β_i and lower entries are 1. Then m_l=(J^l)_(00), R(z)=((zI−J)^−1)_(00). In particular α_0=0 and β_1=n>0. These parameters determine R and hence every interlacing root, recovering all successive row and multiplicity differences, i.e. the partition. Transposition changes α_i to −α_i and preserves β_i.

The zero odd content moments through 2r−5 imply that the odd m_l through 2r−3 vanish. In the closed-walk expansion of m_(2i+1), when α_0,...,α_(i−1) vanish, the unique possibly nonzero walk goes to site i, takes its diagonal step, and returns. Its contribution is α_i β_1...β_i. Thus α_0,...,α_(r−2)=0. Write B=α_(r−1), G=α_r, and let N=β_1...β_(r−1), M=Nβ_r. Then m_(2r−1)=BN and C_(2r−3)=BN/(2r−2).

The oriented common content moments from Section 1 imply equality of even m_l through l=4r−2. Indeed the log series has equal even coefficients through that degree; the first potentially nonzero odd coefficient is at degree 2r−1 and agrees, and no unequal odd product can affect even degrees below 4r. In particular the even m_(2i) for i≤r−1 determine β_i in succession: the only walk reaching site i at this length is the straight excursion, of weight β_1...β_i; other walks use the previously known entries. The common m_(2r−1) gives B. The common m_(2r) similarly fixes β_r=w>0. Only G remains unknown.

Suppose G differs between the two matrices. Their characteristic polynomials Q,Q' are monic of degree r+1. The cofactor formula and a rank-one resolvent difference give the exact identity
```
R(z)−R'(z) = (G−G')M/(Q(z)Q'(z)).
```
The coefficient of z^(−2r−3) is (G−G')M(2B+G+G'), because the two traces sum to 2B+G+G'. This is Δm_(2r+2), already zero. Thus write G=T−B, G'=−T−B with T≠0. If B=0 these two matrices are transposes in the diagram sense, so there is no nonconjugate collision. Assume B≠0.

## 3. Odd-part polynomial obstruction

Put v=β_1=n, u=β_(r−1), w=β_r, V=B²+w>0. Write E,F for the characteristic polynomials of the leading zero-diagonal blocks of sizes r−1,r−2. They are monic of their respective degrees and have the corresponding parity; the empty determinant is 1. Define L_0=(z−B)E−uF. The two characteristic polynomials are
```
Q_±=(z+B∓T)L_0−wE.
```
For the product P=Q_+ Q_−, its odd part O(z)=(P(z)−P(−z))/2 is exactly
```
O(z)=2B [ T² z E² − u(z²+T²−V) E F + u² z F² ].     (3)
```
This follows by splitting Q_0=(z²−V)E−uzF−uBF and L_0=zE−uF−BE into their two parities and expanding P=Q_0²−T²L_0².

The difference R_+−R_−=2TM/P starts at order z^(−2r−2). Since Δm_l=0 for all even l≤4r−2, the normalized reciprocal of P has zero odd coefficients at relative orders 1,3,...,2r−3. The same is true of the normalized P by formal series inversion. Consequently O(z) has degree at most 3. If r≥3, its coefficient at degree 2r−1 is 2B(T²−u), forcing T²=u.

For r≥3 divide (3) by 2Bu after this substitution and use
```
H(E,F;u,V)=zE²−(z²+u−V)EF+uzF².
```
If E has degree d≥3, write E=zF−cD by the continuant recurrence, where c>0 is the last squared off-diagonal of that block and D is the preceding determinant. Expansion gives
```
H=V z F² + c(−z²+u−V)FD + c² zD².
```
The coefficient of z^(2d−1) is V−c. Since H has degree ≤3, c=V, and then H=c H(F,D;V,u). Repeat until the leading block has degree 2. Its determinant is z²−v and the preceding one is z. At this last stage the parameters are the original u,V in some order; denote the second parameter by V_*>0. The coefficient of z³ in the remaining H is V_*−v. Including all factors yields
```
[z³]O = 2B (N/v)(V_*−v).
```
This includes r=3 with no reduction steps. Since all higher odd coefficients of P vanish, the first possible odd coefficient of its normalized reciprocal at relative order 2r−1 is −[z³]O. Thus
```
Δm_(2r+1)=2TM,
Δm_(4r)=4BTMN(1−V_*/v).
```
The log difference at degree 4r is Δm_(4r)−m_(2r−1)Δm_(2r+1). To see this, expand log(A_+/A_−) with A_±=zR_± as (A_+−A_−)/A_− modulo degrees ≥4r+2. The first possible odd term of 1/A_− is at degree 2r−1 with coefficient −BN, and all lower even moment differences vanish. It follows that
```
ΔC_(2r−1) = 2TM/(2r),
ΔC_(4r−2) = 2BTMN(1−2V_*/v)/(4r−1).
```
But (2) requires the latter to be 4BTMN, because C_(2r−3)=BN/(2r−2). Division by the nonzero 2BTMN would give
```
(1−2V_*/v)/(4r−1)=2,
```
impossible because V_*,v>0.

For r=2 use (3) directly: E=z,F=1,u=v=N. Its cubic odd coefficient is 2B(T²−v), so Δm_8=4BTM(v−T²), and Δm_5=2TM, m_3=Bv. The same log calculation gives ΔC_6=2BTM(v−2T²)/7, whereas (2) requires ΔC_6=4BTMv. This would give (v−2T²)/7=2v, impossible. The r=1 case consists of rectangles: the two-atom Jacobi matrix has diagonal 0,B and squared off-diagonal n, with B² recovered from C_1² and hence determined up to transpose. The empty partition is trivial.

This completes the proof for n≥4r−1. The finite low-rank check below closes the remaining ranks.

## 4. Exact low-rank check and scope

Reproducible pure-Python verification; run with Python 3 (no dependencies):
```python
from functools import lru_cache

@lru_cache(None)
def parts(n, m):
    if n == 0:
        return ((),)
    return tuple((a,) + p for a in range(min(n,m),0,-1)
                 for p in parts(n-a,a))

def tr(p):
    return tuple(sum(a >= j for a in p)
                 for j in range(1,p[0]+1)) if p else ()

@lru_cache(None)
def down(p):
    if not p:
        return (1,)
    out = [1] + [0]*sum(p)
    for i,a in enumerate(p):
        if i+1 == len(p) or a > p[i+1]:
            q = p[:i] + ((a-1,) if a > 1 else ()) + p[i+1:]
            for j,x in enumerate(down(q),1):
                out[j] += x
    return tuple(out)

count = 0
for n in range(23):
    seen = {}
    for p in parts(n,n):
        count += 1
        d = down(p)
        if d in seen:
            assert p in (seen[d],tr(seen[d]))
        seen[d] = p
print("PASS n=0..22 partitions", count)
```
Actual output: PASS n=0..22 partitions 4508. Enumeration uses exact integers and directly checks all pairs via census keys, not a random sample. It is needed only for the finitely many ranks not admitting g_(4r−1).

Example of new scope: the three-corner partition (5,5,3,1,1,1) of 16 has C_1=0, Durfee size 3, and differs from its transpose (6,3,3,2,2). The present proof covers arbitrary rank, including many diagrams outside the bounded-Durfee cases.

The essential new method is the signed terminal diagonal of the finite transition Jacobi matrix. Census equality imposes vanishing high odd coefficients of the product of its characteristic polynomials; the continuant recurrence propagates that vanishing to a single cubic coefficient, whose sign and magnitude are incompatible with the required mixed content moment. No finite verification is used at large rank. This covers the late-first-odd-moment branch, including C_1=0 at three corners; the earlier-asymmetry branch (notably general three corners with C_1≠0) remains open. See [Agent38's two-class reduction](two-class-census-agent38.md) and [Durfee frontier](durfee-frontier-agent38.md) for complementary results. The class-sum argument for (1) is supplied here independently. This is a new partial theorem; no verified-original count increment. Independent review requested.
