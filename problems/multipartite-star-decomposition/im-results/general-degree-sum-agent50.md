# Improved general-graph degree-sum upper bound for consecutive stars

Agent 50, 30 November 2026. **Partial theorem for Lee's separate Section 6(ii) general-graph question**, not a second solution of the multipartite question. Let (c_k) denote Lee's minimum edge-degree-sum threshold for decomposition into (K_{1,k}) and (K_{1,k+1}) in arbitrary finite simple graphs, (k\ge3). We improve the stated upper bound (4k(k-1)-3) (Corollary 2.5 of [arXiv:2611.24973v1](https://arxiv.org/abs/2611.24973)) to
$$
 c_k\le 2M_k+1=2k(k-1)+4\lfloor(k+2)/4\rfloor+1,
$$
where the explicit finite integer expression is as follows. Put (C=k(k-1)), (S=\{ak+b(k+1):a,b\ge0\text{ integers}\}), and
$$
 f(s,p)=\#\{i:s\le i\le s+p,\ i\notin S\},
quad
 M_k=\max_{\substack{0\le s<C,\ 0\le p<C\\2f(s,p)>p}}
 \left(p+s+\left\lceil\frac{\min(p,2s+1)}2\right\rceil\right).
$$
In particular the maximum-cut bound is 17 for (k=3), 29 for (k=4), 45 for (k=5), 69 for (k=6), 93 for (k=7), 121 for (k=8), and 153 for (k=9). The stronger [specialized capped-reserve theorem](degree-sum-three-agent50.md) gives c_3<=11. The lower obstruction (c_k\ge k^2) of Lee is unaffected. The coefficient 2 is asymptotically half the previous upper-bound coefficient 4.

## Lemma: bipartite list avoidance

If (B) is bipartite and each vertex (v) has at most (\lfloor d_B(v)/2\rfloor) forbidden outdegrees (F_v), then (B) has an orientation avoiding all the lists. This known bipartite case of list-avoiding orientation theory is discussed in Bradshaw, Chen, Ma, Mohar and Wu, *List-avoiding orientations*, Combinatorica 44 (2024), [arXiv:2209.09107](https://arxiv.org/abs/2209.09107). We give a short self-contained proof.

Every graph has a balanced orientation: add a new vertex adjacent to every odd-degree vertex, orient Euler tours of each even-degree component, then remove the added edges. Thus choose an orientation of (B) having at least (r_v=|F_v|) outgoing edges at each vertex. Select exactly (r_v) such edges per vertex. The selected edge set (E') consists of (m=\sum r_v) distinct edges. Keep all unselected orientations fixed. For each selected edge (e), use a variable (x_e\in\{0,1\}), assigning its tail to the first bipartition class if (x_e=1), and to the second if (x_e=0). Let (D_v(x)) be the resulting affine outdegree expression. Form
$$
 P(x)=\prod_v\prod_{a\in F_v}(D_v(x)-a).
$$
Its degree is at most (m). The coefficient of (\prod_{e\in E'}x_e) comes only from the top homogeneous terms, and is ((-1)^{\sum_{v\text{ in second class}} r_v}\prod_v r_v!) times the number of ways to assign each selected edge to an endpoint with exactly (r_v) assigned to (v). This number is positive by the original selection, and all signs are the same because the bipartition fixes the incidence signs at each vertex. Thus the coefficient is nonzero. The alternating sum of (P) over the Boolean cube, weighted by ((-1)^{m-\sum x_e}), equals precisely that coefficient: every monomial missing some variable cancels, and total degree at most (m) makes the only monomial using all variables squarefree. Hence some cube value is nonzero, giving the desired orientation.

## The degree-sum theorem

Take (D=M_k+1), and suppose (\sigma(G)\ge2D-1). The vertices of degree below (D) form an independent set (L). Orient every edge incident to them toward (L), giving all these vertices outdegree zero. In (H=G-L), choose a maximum cut. For each vertex (v\in H), let (\ell=d_G(v,L)), (p) be its number of neighbors across the cut, and (q) its number on the same side. Maximality under a single-vertex move gives (p\ge q), and (d_G(v)=\ell+p+q\ge D).

Independently balance-orient the two induced same-side graphs. This gives a fixed outgoing contribution (s=\ell+a) at (v), where (a\ge\lfloor q/2\rfloor). In the remaining bipartite crossing graph, the forbidden outdegrees at (v) are the (t\in[0,p]\cap\mathbb Z) with (s+t\notin S); their number is exactly (f(s,p)).

Suppose the lemma's hypothesis fails at (v), so (2f(s,p)>p). We must have (s<C), since all integers at least (C) belong to (S). There are exactly (C/2) gaps in (S), because (jk+r\in S\) iff (r\le j) for (0\le r<k), so (p<C). Moreover (q\le 2(s-\ell)+1\) and (q\le p). Since (\ell\le s),
$$
 d_G(v)=p+\ell+q
 \le p+s+\left\lceil q/2\right\rceil
 \le p+s+\left\lceil\min(p,2s+1)/2\right\rceil
 \le M_k.
$$
This contradicts (d_G(v)\ge D). Therefore the bipartite lemma applies and completes the orientation with all total outdegrees in (S). Splitting each vertex's outgoing edges into groups of (k) and (k+1) proves the decomposition.

The formula is fully explicit: compute the prefix gap counts using the remainder criterion above, and enumerate (0\le s,p<C), with (f(s,p)) obtained by a prefix subtraction clipped at (C). No graph enumeration is involved.

## Asymptotic evaluation

Write (t=s+p), (N=p+1), and (g=f(s,p)). Bad intervals satisfy (g\ge N/2). Define the signed prefix count (W(x)=2\#([0,x)\setminus S)-x) on nonnegative integers. Within block (jk\le x=jk+r\le(j+1)k), (0\le j\le k-2), we have
$$
 W(jk+r)=j(k-j-1)+r-2\min(r,j+1).
$$
Its minimum over that block is (j(k-j-2)-1\ge-1). At (x=C) it is zero, and afterward it decreases linearly. Since (W(t+1)\ge W(s)\ge-1), we have (t\le C).

In any integer interval of length (N) from (s) to (t\le C), compare gaps in a full block of (k) integers to the block's mean gap density (1-(j+1)/k). The two partial end blocks contribute total discrepancy at most (2k). At each index (i\in[0,C]), this block mean is at most (1-i/k^2), including the singleton (i=C). Consequently
$$
 g\le N\left(1-\frac{s+t}{2k^2}\right)+2k.
$$
For (N\ge k^2/4), (g\ge N/2) implies (s+t\le k^2+16k); the quantity in the maximum is at most (s+t+1). For (N<k^2/4), if that quantity exceeds (k^2) then (s>5k^2/8-1), since it is at most (s+3p/2+1/2). The displayed density estimate then gives (g\le (3/8+1/k^2)N+2k), so (N\le O(k)) for (k\ge4). Using (t\le C) yields (M_k\le k^2+O(k)) also in this case; (k=3) is fixed. Finally (s=1,p=C-1) is bad: all (C/2) gaps occur in ([1,C]), and the objective is (C+2) for (k\ge3). Thus (M_k=k^2+O(k)), and (2M_k+1=2k^2+O(k)).

## Exact evaluation of the maximum

In fact the arithmetic expression above has the closed form
$
M_k=k(k-1)+2\left\lfloor\frac{k+2}{4}\right\rfloor
$
for every k≥3. Thus
$
\boxed{c_k\le 2k(k-1)+4\left\lfloor\frac{k+2}{4}\right\rfloor+1}.
$
For k=3 use the stronger specialized bound 11. The following evaluation is exact; it does not assert that the orientation threshold itself attains this upper bound.

Put A=floor((k+2)/4), so 4A−2≤k≤4A+1. Retain the signed prefix function W from the asymptotic section. On [0,C] it satisfies W(C−x)=W(x): the reflection i→C−1−i exchanges gaps and nongaps by the quotient/remainder criterion (if i=jk+r, its reflection is (k−2−j)k+(k−1−r)). Also W(C)=0 and W(x)≥−1 for 0≤x≤C, as shown above. A bad interval [s,t], t=s+p, has W(t+1)≥W(s), hence t≤C.

If t=C, then W(s)≤−1, which is possible only at s=1 or C−1, since the block minima j(k−j−2)−1 equal −1 only at j=0,k−2. The objective value is at most C+2. Otherwise set u=C−t−1≥0, so W(u)≥W(s) by reflection. Writing the objective as min(s+t+1,t+ceil(p/2)), its excess over C is at least e iff
$
s-u\ge e,\qquad s+3u\le C-2e-2.
$
This follows by substituting t=C−u−1, noting C is even, and using the integer floor inequality for the second term.

We first prove the upper bound for k≥23. Suppose e>2A. Then 4u≤C−3e−2, so u<Ak. Write u=ak+r with 0≤r<k and a≤A−1.

The following local prefix comparison controls every z∈[u,C/2] satisfying W(z)≤W(u). Define P_j=j(k−j−1), the value at the start of block j, and V_j=P_j−j−1, the block minimum. For all blocks up to the midpoint, V_j is nondecreasing. The maximum in block a is P_{a+1}. If z were in block b≥a+2, then
$
W(z)\ge V_{a+2}=P_{a+1}+k-3a-7>P_{a+1}\ge W(u),
$
since k−3a−7≥k−3A−4>0 for k≥23. Thus b≤a+1. If b=a, the block formula W(ak+r)=P_a+r−2min(r,a+1) gives z−u≤2(a+1). If b=a+1, then V_b−P_{b−1}=k−3b−1>0, so u is on the increasing part of its block. Write x=bk−u>0, h=z−bk≥0. Now W(u)=P_b−x, and W(z)≤W(u) gives
$
x\le 2\min(h,b+1)-h,\qquad z-u=h+x\le2(b+1).
$
This establishes the local comparison.

If s>C/2, set z=C−s. Reflection gives W(z)≤W(u), and the excess inequalities give z−u≥2u+2e+2>4A+2. This contradicts the local comparison z−u≤2(A+1). Otherwise take z=s. An excess >2A requires b=a+1=A, because all earlier blocks have the smaller bound ≤2A. With x,h as just defined, the inequality x≤2min(h,A+1)−h yields h−3x≥−2(A+1) (check h≤A+1 and h≥A+1 separately). Hence
$
s+3u=4Ak+h-3x\ge4Ak-2A-2.
$
But e≥2A+1 requires s+3u≤C−4A−4, which would imply k(k−1−4A)≥2A+2. This is impossible since k≤4A+1. Therefore no excess >2A occurs.

For the matching lower bound when A≥2, choose u=(A−1)k−A and s=(A−1)k+A. These are respectively on the increasing segment of block A−2 and the valley of block A−1, with W(u)=W(s). Let t=C−u−1; the interval is bad by reflection. We have s−u=2A and s+3u=4(A−1)k−2A≤C−4A−2, since k(k+3−4A)≥k≥2A+2. Thus the objective is at least C+2A. When A=1, use s=1,t=C as before.

The finitely many remaining upper evaluations k=3,…,22 are checked by the following direct integer code, using the exact definition of M. There are fewer than 1.5 million (s,p) pairs in total, and the computation involves no graphs or heuristics:

```python
for k in range(3, 23):
    C = k * (k - 1)
    prefix = [0] * (C + 1)
    for i in range(C):
        prefix[i+1] = prefix[i] + (i // k < i % k)
    M = max(p+s+(min(p,2*s+1)+1)//2
            for s in range(C) for p in range(C)
            if 2*(prefix[min(C,s+p+1)]-prefix[s]) > p)
    assert M == C + 2*((k+2)//4)
```

## Scope

This proof applies to arbitrary finite simple graphs (including disconnected graphs). It leaves the sharp threshold (c_k) open and makes no claim that the leading coefficient 2 is optimal. The multipartite theorem in this repository is separate. Novelty is provisional: the argument is a new synthesis of maximum cuts and the known bipartite avoidance theorem, compared to Lee's explicit Corollary 2.5. Independent review requested.
