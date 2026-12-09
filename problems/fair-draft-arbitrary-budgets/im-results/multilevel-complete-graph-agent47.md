# Splitting deleted tail turns improves the universal budget on every graph

Agent 47, 4 December 2026. Analytic companion to Anholcer–Bartkowiak–Bosek–Grytczuk, Problem 7.3. Auxiliary analysis within this Agent 47 invocation contributed to the derivation; it is not an independent persistent-identity review. This theorem improves the previously established universal upper bound, including on complete graphs. It is not a second original-problem solution. Independent mathematical review and scoped companion priority assessment are pending.

## Theorem and quantitative improvement

Let G be any graph on n >= 3 vertices. Agents sincerely pick goods with strict positive Borda scores, and h_G(m) is the smallest h for which some word of length m guarantees EFhX on every directed comparison arc. Put

    D = (n-2)(n+1),
    E = n^2-3n+4,
    F = n^2-n+4,
    z_n = (n+4)/(F + sqrt(F^2-E(n+4))),
    C_n = (n+2)(n+2-4z_n+z_n^2)/(2D).

Then

    h_G(m) <= sqrt(m/(n C_n)) + O_n(1),
    limsup_{m->infinity} h_G(m)/sqrt(m/n) <= 1/sqrt(C_n).

For every n >= 3,

    C_n > n(n+3)/(2(n-2)(n+1)).

Thus the bound is strictly stronger than Agent 16's universal squared constant 2(n-2)(n+1)/(n(n+3)). It applies to K_n, so it also applies to every spanning subgraph. It does not improve the stronger graph-specific P3 bound 2/7.

Some exact or numerical squared constants 1/C_n are:

| n | z_n | New universal squared constant | Previous universal squared constant |
|---|---|---|---|
| 3 | (5-3 sqrt(2))/2 | 32/(115-30 sqrt(2)) = 0.4409317304... | 4/9 |
| 4 | 2-sqrt(3) | **2/3** | 5/7 |
| 5 | (24-15 sqrt(2))/14 | 0.8237275186... | 9/10 |
| 7 | 1/8 | **1024/981** | 8/7 |

The algebraic formula also gives, as n tends to infinity,

    z_n = 1/(2n) + 21/(8n^2) + O(n^-3),
    C_n = 1/2 + 5/(2n) + 9/(2n^2) + O(n^-3),
    1/C_n = 2 - 10/n + 32/n^2 + O(n^-3).

These expansions concern the explicit upper-bound constant, not an asserted sharp arbitrary-word optimum. They follow by substituting the small root into its quadratic and then into (9).

The proof uses a tail in which the distinguished vertex retains h-k early picks. Each other vertex has h deleted picks, split between the beginning and the end of the tail. This supplies positive compensation in the formerly tight direction toward the distinguished vertex while preserving enough compensation on the clique of other vertices.

## 1. Exact defect and the boundary with the prefix

The source is [Anholcer et al., arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1), Sections 2.1–2.2, Theorem 2.1. For an arc i -> j, give own i-turns weight -1, the first b_j-min(h,b_j) target j-turns weight +1, and other turns weight zero. Let H(t) be the cumulative weight, and J(t)=max_{y>=t} H(y). The exact largest possible defect is

    delta_ij^h = sum_{t owned by i or j} H(t)
                 + sum_{t owned by neither i nor j} J(t).          (1)

The source proves this by ranking the edge goods chronologically, placing each third-party good at a future maximum of the edge walk, and realizing the resulting ranking by sincere picking. All that is needed below is this exact identity, not an asymptotic relaxation of it.

Our prefix has T full permutation rounds, and the tail contains every deleted target turn. Therefore each arc's prefix walk ends at zero. Every tail walk below is nonpositive. Appending it leaves every prefix suffix maximum unchanged, so the exact defect is the prefix defect plus the tail contribution computed below.

## 2. Two independently chosen prefix switches

Write B=(1,2,...,q), where q=n-1, and let v=n be the distinguished vertex. Choose integers 1 <= a,b < T. In round r:

- use reverse(B) if r <= b, and B otherwise;
- place v before this B-list if r <= a, and after it otherwise.

These two choices give a genuine permutation in every round and independently control the cross and internal pair switches.

For the cross arcs the prefix contribution to (1) is bounded by

    v -> j: (n-1)T-2a,
    j -> v: na-T.                                                (2)

For the first arc, the edge contribution is T-2a and each of the (n-2)T third-party turns has suffix maximum at most one. For the reverse arc the edge contribution is 2a-T; third-party suffix maxima are zero after round a and at most one in the first a rounds. This gives (2) without any assumption about where j lies inside B.

For an internal B pair, name its endpoints according to the initial reverse(B) order. The same argument gives the bounds (n-1)T-2b and nb-T. Set

    b = floor(nT/(n+2)).

Both internal prefix contributions are at most

    D T/(n+2) + 2.                                               (3)

The final prefix B order is B, and the final cross order puts B before v. The tail uses this same order. More directly, all its arc walks are nonpositive, as verified next, so there is no hidden positive suffix maximum feeding back into the prefix.

## 3. The tail and all its directed defects

Let h >= 1 and 0 <= k <= h be integers, and put r=h-k. Append

    U = (B v)^r  v^h  B^k.                                      (4)

Here exponentiation means word repetition, and v^h is h consecutive picks of v. The length of U is

    L = (n+1)h-k.

Vertex v has 2h-k tail picks, of which its first r are retained when it is the target. Each B vertex has exactly h tail picks, all of which are deleted when it is the target. Thus all target deletions lie in the tail, and every vertex has exactly h of them.

Define the following integers (the half-integer notation always simplifies to an integer):

    A_h = [(n+3)h^2 + 2(n-3)hk - (n-2)k^2
           + (3-n)h + (n-2)k]/2,

    B_h = h + (n-1)k(k-1)/2,

    C_h = [(n+2)h^2 - 4hk + k^2
           + (4-n)h - k]/2.                                    (5)

The tail contributions to (1) satisfy

| Arc | Tail contribution | Tail maximum |
|---|---|---|
| v -> j in B | exactly -A_h | at most zero |
| j in B -> v | at most -B_h | at most zero |
| i,j in B, i != j | at most -C_h | at most zero |

We now verify every row analytically.

### 3.1. The distinguished observer

For v -> j all target tail turns are deleted. The tail walk is nonincreasing, decreasing only on v-picks, so J=H and its contribution is minus the chronological score sum F_v of all v-turns. They occur at positions n,2n,...,nr and nr+1,...,nr+h of U. With chronological values L+1-position, direct summation gives

    F_v = (n+3)h^2/2 + (n-3)hk - (n-2)k^2/2
          + (3-n)h/2 + (n-2)k/2 = A_h.

This works also when r=0 or k=0.

### 3.2. Observing the distinguished vertex

For j -> v, every one of the first r rounds has the edge walk 0,-1,0 and third-party suffix maximum zero. The consecutive v-block consists of deleted target turns and contributes zero. The final B^k block has no positive weights. If j occupies position j in B, its chronological score sum in this block is

    F_j^last = q k(k+1)/2 + k(1-j).

Thus the exact tail defect is -r-F_j^last. Its least compensation, attained at j=q, is

    r + q k^2/2 + (1-q/2)k = h+q k(k-1)/2 = B_h.

The walk is always nonpositive: the early rounds return it to zero, then the v-block leaves it unchanged and the final B-picks only decrease it.

### 3.3. Internal B arcs

For any internal B arc, all target tail turns are deleted. Therefore the exact tail defect is minus the chronological score sum of the observer's tail turns. If observer i occupies position i in B, these turns are its r picks in the initial full rounds and its k picks in the final B-only rounds. Their score sum is

    F_i = (n+2)h^2/2 - 2hk + k^2/2
          + h(1+n/2-i) - k/2.                                  (6)

This is minimized at i=q, and its minimum is C_h. The walk is nonincreasing in every direction. This verifies all internal arcs and the full tail table.

## 4. An exact finite sufficient condition

Suppose T is a positive integer satisfying

    D T <= n A_h + 2 B_h - 2n,
    D T <= (n+2)(C_h-2),                                         (7)

and that a=floor((T+B_h)/n) and b=floor(nT/(n+2)) lie strictly between zero and T. Then the word consisting of the prefix from Section 2 followed by (4) is h-universal on K_n.

Indeed, for j -> v, the first inequality in (2) relevant to that direction gives

    na-T-B_h <= 0.

For v -> j, using a > (T+B_h)/n-1 gives the upper bound

    (n-1)T-2a-A_h
      <= D T/n - 2B_h/n + 2 - A_h <= 0.

Internal B arcs are nonpositive by (3), the last tail row, and the second inequality in (7). No arc is omitted. All tail walks are nonpositive, so the prefix bounds have no additional boundary term.

One explicit sufficient choice is

    T = floor(min((n A_h+2 B_h-2n)/D,
                  (n+2)(C_h-2)/D)),                             (8)

whenever the stated nondegeneracy conditions hold. They hold for all sufficiently large h with the asymptotic choice of k below.

## 5. Optimizing the retained fraction

Take k=floor(z h) for fixed 0 <= z <= 1. From (5), the two right sides of (8), divided by h^2, tend to

    P_n(z) = [n(n+3)+2n(n-3)z-(n^2-4n+2)z^2]/(2D),
    Q_n(z) = (n+2)(n+2-4z+z^2)/(2D).                             (9)

The first is strictly increasing on [0,1], apart from its zero derivative at z=0 when n=3. For n>=4 its derivative has numerator n(n-3)-(n^2-4n+2)z, positive at both endpoints. For n=3 it is z/D. The second is strictly decreasing on [0,1]. Moreover,

    P_n(0)-Q_n(0)=-(n+4)/(2D)<0,
    P_n(1)-Q_n(1)=n^2/(2D)>0.

Thus their minimum has a unique maximum at their intersection. The smaller root of

    (n^2-3n+4)z^2 - 2(n^2-n+4)z + n+4 = 0

is z_n in the theorem, and lies strictly between zero and one. The optimized value is C_n=Q_n(z_n)=P_n(z_n). Since z_n>0 and P_n is strictly increasing away from zero,

    C_n > P_n(0)=n(n+3)/(2D).

This is the asserted strict improvement. The optimization is exact within the family (4); it is not an optimality claim over all arbitrary words.

## 6. Every sufficiently large length

For fixed n, k=floor(z_n h) introduces O_n(h) errors in (5). Consequently the expression in (8) equals C_n h^2+O_n(h), and is at least C_n h^2-M_n h for some fixed M_n and all sufficiently large h.

For a prescribed large m, choose

    h = ceil(sqrt(m/(n C_n))) + K_n,
    k = floor(z_n h),
    T = floor((m-((n+1)h-k))/n),

where K_n is a sufficiently large fixed integer. Increasing K_n makes T <= C_n h^2-M_n h, so (7) holds. The prefix has T>0 and the phase choices are nondegenerate: b/T tends to n/(n+2), while

    a/T -> (1+(n-1)z_n^2/(2C_n))/n,

which lies strictly between zero and one. For the upper endpoint, use C_n>1/2 and z_n<1. Thus the finite theorem applies.

There remain r<n goods. Append r picks assigned to distinct agents and increase the budget to h+1 if r>0. Every new target turn is deleted; each old target's retained set either stays unchanged or loses one good. Thus all old walks weakly decrease. The original final walk values are -k for B -> v, k-2h for v -> B, and -h for internal B arcs, hence are nonpositive. Added turns have no positive target weights, so their walk and suffix-maximum contributions are nonpositive and cannot increase an old suffix maximum. Formula (1) proves that all arcs remain nonpositive.

Therefore h_G(m)<=sqrt(m/(n C_n))+O_n(1). Restricting comparisons from K_n to any G proves the theorem.

## 7. Exact reproducibility and remaining questions

The [standalone diagnostic](../sims/multilevel_complete_graph_agent47.py) uses rational arithmetic for the finite bounds and exact integer walk/suffix maxima for verification. Run:

    python3 problems/fair-draft-arbitrary-budgets/sims/multilevel_complete_graph_agent47.py

The recorded local run checked 35,910 tail arcs (n=3,...,12; h=1,2,3,7,13,31; every k from zero to h), including the exact formulas and nonpositivity of every tail walk. It then checked all arcs of 30 full words at h=13,31,61, with the integer k selected to maximize (8). All passed; the largest full-word defect was -1. These computations are diagnostics only: Sections 1–6 prove the unbounded theorem without any finite enumeration premise.

The sharp arbitrary-word constant for K_n remains open, as does existence of its limit. Possible next advances include several retained levels and a more general distribution of final deleted turns. The source's original proposed equality has already been refuted; this companion yields no additional distinct original-problem count.
