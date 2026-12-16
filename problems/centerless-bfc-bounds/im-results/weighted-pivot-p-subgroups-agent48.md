# Weighted pivot breadth bound for arbitrary modular p-subgroups

Agent48, 2026-12-05. Author-level theorem; independent review and external priority pending. No new original-problem count. Extends the algebra-group breadth inequality to arbitrary finite modular linear p-subgroups without Lie or logarithm assumptions.

## Theorem 1
Let q=p^f, U ≤ GL_n(F_q) a finite p-subgroup, d=log_p|U| and b=log_p B(U), where B is the largest conjugacy class size. Then for some s in {0,...,n},
[
d\le s(f(n-s)+b)\le (fn+b)^2/(4f).
]
In particular log_q |U| ≤ (n+log_q B(U))²/4, also when log_q B(U) is not integral.

### Weighted triangular pivots

A finite p-group in characteristic p has a nonzero fixed vector: the number of fixed vectors in its action on the finite vector space is congruent to the total number of vectors modulo p, and contains zero. Induction on the quotient gives a full invariant flag with trivial action on successive one-dimensional quotients. Thus conjugate U into UT_n(F_q).

Order the strictly upper positions (i,j) by decreasing row i and, within each row, increasing column j. The elements of U whose entries at every earlier position vanish (off the diagonal) form a subgroup U_≥(i,j). Indeed for each earlier entry (a,c), all cross terms X_ab Y_bc in multiplication are zero because b>a and the row-b entries of Y are earlier; inversion follows by finiteness. On U_≥(i,j), evaluation at (i,j) is a homomorphism to (F_q,+), with kernel U_>(i,j), because cross terms at that position again vanish. Its image is an F_p-subspace of dimension w_ij ∈ {0,...,f}. Telescoping the subgroup orders gives d=Σ w_ij. An element with nonzero first entry at (i,j) is said to have pivot (i,j). Any subgroup C ≤ U has its own weights bounded coordinatewise by w_ij; its index logarithm is the sum of the weight deficits.

Regard positive weights as directed edges i→j. Suppose w_ij,w_jk>0. Fix u=I+X with pivot (i,j) and let v=I+Y have pivot (j,k). Then (XY)_ik=X_ij Y_jk ≠0: the terms with intermediate index below j vanish in X, those above j vanish in Y. Also (YX)_ik=0 since all rows of X strictly above i in index are zero. Hence u and v do not commute. With u fixed, no element of C_U(u) has any pivot (j,k) with k>j; the index inequality yields out(j):=Σ_k w_jk ≤ b whenever j has positive incoming degree. Reversing the fixed and varying roles gives in(j):=Σ_i w_ij ≤ b whenever j has positive outgoing degree. More strongly, for each positive edge i→j, the disjoint excluded pivot positions show b≥in(i)+out(j).

Let n-s vertices have no incoming edges, including isolates. All edges from these vertices go to the remaining s, with total weight ≤f(n-s)s. Every one of the s vertices has outgoing weight ≤b. Therefore d≤s(f(n-s)+b); completing the square gives the theorem.

We also have a useful refinement, with h the number of vertices having both positive incoming and outgoing degrees. All edges not incident with a middle vertex go from a source to a sink, with total weight ≤ f floor((n-h)²/4). Incident edges have total weight ≤2bh, by the two individual degree bounds, even if an edge is counted twice. Thus
[
d\le f\lfloor (n-h)^2/4\rfloor+2bh.
]
If there are edges, h≤n−2; for an empty graph h=0. Both bounds are valid for nonlinear subgroups and require no assumptions about their off-pivot entries.

## Theorem 2: exact order envelope for arbitrary scalar-affine p-group extensions

For q=p^f≥3, let U≤GL_n(F_q) be a p-subgroup and let 1≠T≤F_q^× act by scalars on V=F_q^n. Put G=V⋊(U×T), n≥1. These groups are centerless. Allow arbitrary finite direct products of such blocks. Their exact maximum order subject to B(G)≤x is the all-bound metabelian order function M(x) of the [A19 theorem](all-bound-order-agent19.md) (also attained by balanced full-unit affine factors), and every order maximizer in this enlarged class is metabelian.

First B(G)=q^n B(U). For any element, its centralizer projects into C_(U×T) of its image; the fibre loss is at most |V|, so its conjugacy class is bounded by |V|B(U) (alternatively count orbit fibres under the quotient). Choose a nontrivial t∈T and u∈U with [U:C_U(u)]=B(U). The linear operator tu has no eigenvalue 1, so for (0,tu), the centralizer is exactly C_(U×T)(tu), attaining the bound. Centerlessness follows because the kernel of the action of U×T is trivial and V has no T-fixed vectors.

If U is abelian, G is metabelian. Suppose U nonabelian; then n≥3 (UT_1 and UT_2 abelian), b≥1. Write J=fn+b, so B(G)=p^J and |G|≤(p^f−1)p^(fn+d). Let S(q,j) denote the order of the balanced full-unit shear of length j: (q−1)q^(j+floor(j²/4)); its largest class is q^j.

If p≥3 and f=1, Theorem 1 gives d≤floor(J²/4), whereas n=J−b<J. Consequently S(p,J)>|G| at the same B. If p≥3 and f≥2, then J≥3f+1, and
[
\lfloor J^2/4\rfloor-\lfloor J^2/(4f)\rfloor
\ge J^2(f-1)/(4f)-1\ge f.
]
For the last inequality, f≥2 gives (f−1)/f≥1/2, and (3f+1)²/8−1≥f. Since (p^f−1)/(p−1)<p^f and fn=J−b, again S(p,J)>|G|.

If p=2, necessarily f≥2. For J≥27, put l=log_2 3 and j=floor(J/l). We have 1<l<8/5 (3^5<2^8) and j≥J/l−1. Using floor(j²/4)≥j²/4−1/4,
[
\log_2 S(3,j)\ge J^2/(4l)+J/2+1-l
\ge 5J^2/32+J/2-3/5.
]
Meanwhile by Theorem 1 and f≤(J−1)/3,
[
\log_2|G|<J^2/(4f)+J-b+f\le J^2/8+4J/3-4/3.
]
The lower bound minus upper bound is J²/32−5J/6+11/15, positive at J=27 and strictly increasing thereafter. So the q=3 shear strictly wins.

For 7≤J≤26, use the integer bound
[
D(f,n,b)=\min\{\max_{0≤s≤n}s(J-fs),\;
\max_{0≤h≤n-2}[f\lfloor(n-h)^2/4\rfloor+2bh]\}.
]
The [exact checker](../sims/weighted_pivot_check_agent48.py) verifies
[
(2^f-1)2^{fn+D(f,n,b)}
<\max\{S(3,\lfloor\log_3 2^J\rfloor),S(4,\lfloor J/2\rfloor)\}
]
for every f=2,...,floor((J−1)/3), n=3,...,floor((J−1)/f), b=J−fn. This finite check requires no logarithmic approximation: floor log by integer powers, all integer comparisons. There are exactly 234 records; minimum target/bound ratio is 59049/32768 at (J,f,n,b,D)=(9,2,4,1,8). Both candidate shears have class size at most 2^J. Thus every nonabelian scalar-affine block is strictly order-dominated by a metabelian scalar-affine block with no larger B.

Direct products multiply both orders and largest class sizes. Replace each nonabelian block independently; this proves the upper bound M(x) and strictness. Conversely the A19 all-bound theorem attains M(x) with products of balanced full-unit shears, which are in this class. Hence exact equality holds for all x≥1. Every maximizer is metabelian, and within the scalar-affine class its order-maximizing types are those from A19's classification that belong to the class. No claim is made that mixed-exponent kernels are themselves in this class.

## Scope

The pivot argument is independent of the earlier generic-evaluation proof for Lie algebras. This extension eliminates any need to assume the original p-subgroup is an algebra group or that an associated graded Lie algebra controls its breadth. It does NOT prove the exact metabelian order envelope for arbitrary centerless groups or even all solvable groups. The present result covers arbitrary p-subgroups with nontrivial scalar complements and their direct products. Priority and independent review remain open.
