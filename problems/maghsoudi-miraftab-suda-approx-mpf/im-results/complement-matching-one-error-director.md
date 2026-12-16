# A complement-matching obstruction to one-error approximate MPF

Director, 2026-12-14. Author-level analytic companion, independent review and external novelty clearance pending. The original Section 5 question is already verified; this is not another original count.

**Theorem.** A positive-minimum-degree simple graph G on n vertices whose complement is a matching (possibly empty) has no representation by two symmetric loopless Boolean matrices B,C for which the integer product P=BC differs from A(G) at exactly one ordered entry. In particular any nonfactorizable such G has d(G)>=2. Equivalently, if d(G)=1 and n>=3, then its minimum degree is at most n-3.

This is an irregular-target extension of the Critic's positive-degree regular-target theorem and uses its exact defect transport. It is complementary to [Agent 76's dense construction](near-complete-one-error-agent76.md): along n=4k^2 the achievable deficit from n is O(sqrt(n)); the theorem excludes deficit <=2, not the whole remaining gap.

## 1. Transport and the parity input

Use the notation and identities (2)--(5) of [the Critic's exact transport proof](one-error-regular-transport-critic.md), frozen blob c075c5636cbf3fb75ca016e1aaed6a51c350ae5d. For clarity, the inputs are:

* The single defect is off-diagonal (u,v), B,C are edge-disjoint. Let a=A_uv=P_vu, p=P_uv, alpha=p-a, b_i=deg_B(i), c_i=deg_C(i), d_i=deg_G(i). Set R=N_B(u) intersect N_C(v), S=N_B(v) intersect N_C(u). They are disjoint, of sizes p,a, and avoid u,v.
* If a=1, S={w}. The only red edge with changing blue degree is vw, the only blue edge with changing red degree is uw. Both are bridges in their respective graphs. We have b_w=b_u-alpha, c_w=c_v-alpha, and d_i=b_i c_i+alpha(1_{i=w}-1_{i=u}-1_{i=v}). For x in R, b_x=b_v and c_x=c_u.
* If a=0, for x in R, b_x=b_v+1, c_x=c_u+1; the degree formula is d_i=b_i c_i-1_{i in R}.

These follow by equating (C B C)_ij written in the two ways (C P)_ij and (P^T C)_ij: on a red edge ij, every blue neighbor of j is a forward mixed-path endpoint of i, so the opposite mixed count is 1 except at the single defective pair. Subtract the analogous count with i,j reversed, yielding the red transport (2); exchange colors and endpoints for (3). Sum c_j over the red neighbors of i and subtract the defect in row u to get (4),(5). Nonzero jumps on a unique edge imply the bridge assertions. We also use the Critic's already proved exclusion of positive-degree regular targets, with the same unrestricted integer multiplicity hypotheses.

**New parity observation.** For i other than u,v the row and column of P are clean. The diagonal entries (BCB)_ii and (CBC)_ii are even because the middle matrix is symmetric and loopless. Thus b_i is congruent mod 2 to the number of red neighbors of i that are nonneighbors in G; likewise c_i for blue. Since i has at most one nonneighbor other than itself, and the colors are disjoint, b_i and c_i cannot both be odd. Hence b_i c_i is even. This is a per-vertex constraint, not just a global edge parity.

We may exclude regular G by the cited theorem. For n=2 it is necessarily regular. For n=3 the only irregular positive-minimum-degree case is P3. A target-edge defect there must be missing (p<=n-2=1); the Critic's edge parity |E(G)| congruent a(p+1) mod 2 excludes it. The spurious case below works also for n=3. Thus in the target-edge cases we may assume n>=4.

## 2. Target-edge defect: locate the possible nonuniform degrees

Suppose a=1. All vertices outside {u,v,w} have even d_i by the parity observation and the degree formula. Since d_i is n-2 or n-1, all those vertices are universal when n is odd and all are nonuniversal when n is even. In the odd case the complement, if nonempty, has exactly one edge among u,v,w, which cannot be uv. By swapping B,C and transposing P (exchanging u,v), take that edge to be uw. Then d_u=d_w=n-2 and d_v=n-1.

In the even case the number of universal vertices is even, since every edge of the complement is disjoint. In an irregular target exactly two of the three exceptional vertices must be universal. Up to the same swap there are just two cases: w nonuniversal (d_w=n-2, d_u=d_v=n-1), or u nonuniversal (d_u=n-2, d_v=d_w=n-1). Every other vertex has degree n-2.

### 2.1 Missing orientation: p=0, alpha=-1

Put x=b_u and y=c_v. Both are positive since d_u=b_u c_u+1 and d_v=b_v c_v+1, and n>=4. We have b_w=x+1, c_w=y+1 and

    d_w=xy+x+y,   d_u=x c_u+1,   d_v=b_v y+1.

Every red neighbor z of w other than v lies outside {u,v,w}, since uw is blue. Such neighbors exist (there are x), and all satisfy c_z=y+1 by the unique red defect edge. Symmetrically every blue neighbor of w other than u is ordinary and has b_z=x+1.

Odd n: x divides y-1 (from d_u=d_w) and y divides x (from d_v=d_w+1). If y>=2 then x>=y and x divides the positive y-1, impossible. Hence y=1, so d_w=2x+1=n-2 and b_v=n-2, c_v=1. As vw is a red bridge, every red neighbor of w other than v must be a red nonneighbor of v; otherwise the triangle would bypass that bridge. There is only one possible such vertex t (v has red degree n-2). Thus x<=1 and x=1, n=5. This t is distinct from u,v,w, because uw is blue. The unique blue neighbor of v must be t by edge-disjointness and b_v=n-2. Along vt the red degree is preserved (only uw changes red degree), so b_t=b_v=3. But d_t=n-1=4=b_t c_t, impossible.

Even n, w nonuniversal: x divides y and y divides x, hence x=y=k>=1 and d_w=n-2=k(k+2). An ordinary red neighbor of w has c_z=k+1, yet d_z=n-2=(k+1)^2-1 must be divisible by k+1, impossible.

Even n, u nonuniversal: x divides y-2 and y divides x-1. If x>=2,y>=3 these divisibilities require x<=y-2 and y<=x-1, contradiction. If y=1 then x=1; if y=2 then the ordinary blue neighbor of w has red degree x+1 dividing d_z=d_w-1=3x+1, forcing x+1 to divide 2, hence x=1. Thus x=1 in every possible case. The ordinary red neighbor of w has blue degree y+1 dividing d_z=d_w-1=2y, forcing y=1. Then d_w=3=n-1 so n=4, but b_w=c_w=2 violates b_w+c_w<=n-1=3.

### 2.2 Excess orientation: p>=2, alpha=p-1>=1

Put r=b_v, s=c_u. Since R is nonempty and ordinary, its vertices have d_x=rs. Here r,s>=2: if r=1, then s is either n-1 (odd n) or n-2 (even n); at u the red degree b_u>=p>=2 and blue degree s violate edge-disjointness. Similarly s=1 is impossible at v. Always b_w>=1 by the red edge vw, and c_w>=1 by uw.

Odd n: rs=n-1. The endpoint equations are b_u s=rs+alpha-1, r c_v=rs+alpha, b_w=b_u-alpha, c_w=c_v-alpha, and b_w c_w=rs-1-alpha. Consequently

    s-c_w=alpha(1-1/r)>0,
    b_w(s-c_w)=alpha(2-s)<=0,

a contradiction.

Even n: rs=n-2. In both exceptional degree placements r c_v=rs+alpha+1, so

    s-c_w=(alpha(r-1)-1)/r>=0,

with equality only when alpha=1 and r=2.

If u is nonuniversal, b_u s=rs+alpha and b_w c_w=rs+1-alpha. Therefore b_w(s-c_w)=alpha(2-s)-1<0, impossible.

If w is nonuniversal, b_u s=rs+alpha+1 and b_w c_w=rs-alpha. Hence

    b_w(s-c_w)=1+alpha(2-s).

If s>=3 the right side is nonpositive. Equality would require s=3, alpha=1 and r=2, but then b_u s=rs+2 is not divisible by s. Strict negativity is impossible. If s=2 the right side is 1; both factors on the left are nonnegative integers, so b_w=1 and c_w=1. Then rs=d_w=b_w c_w+alpha=1+alpha, i.e. alpha=2r-1. Thus c_v=c_w+alpha=2r, while n=2r+2, contradicting r+c_v=3r>n-1 for r>=2. All target-edge defects are excluded.

## 3. Spurious nonedge: a=0, p>=1

The endpoints u,v are each other's sole nonneighbor. For ordinary vertices outside R, d_i is even by the parity observation; for x in R it is odd. If n is odd, every x in R is nonuniversal and every ordinary vertex outside R universal. Hence R is internally perfectly matched by the complement, so p is even. If n is even, R is exactly the set of universal vertices, again p is even since the complement is a matching. In either case p>=2.

At the endpoints d_u=d_v=n-2, and with r=b_v>0,s=c_u>0 we have

    b_u s = r c_v = n-2,
    d_x=(r+1)(s+1)-1=rs+r+s  (x in R).

The red quadratic-form parity at u and v reads, respectively,

    b_u+(p-1) B_uv == 0 (mod 2),   b_v-B_uv == 0 (mod 2),

because only P_uv=p differs from the clean nonedge. Since p is even, it gives b_u == b_v (mod 2). We also use the blue quadratic-form parity at u, which uses the clean column u: c_u-C_uv == 0 (mod 2).

Odd n: d_x=n-2 implies s divides r and r divides s, so r=s=k. Thus b_u=c_v=k+2, n-2=k(k+2) is odd, and k is odd. The red parity at u forces B_uv=1, while the blue parity at u forces C_uv=1. This violates edge-disjointness.

Even n: d_x=n-1, so s divides r-1 and r divides s-1. Both cannot be at least 2. Swap colors and transpose if necessary to take r=1. Then n-1=2s+1, b_u=2 and b_v=1, contrary to b_u == b_v mod 2 established above. This completes the proof.

## 4. Exact finite check and scope

As a check independent of the degree proof, the following Python 3 script exhausts all disjoint colorings at n=2,3,4,5. It tests both possible target entries at the unique bad unordered pair; all other target entries are forced. Diagonal product entries are zero by disjointness. Output is 0 for each n, confirming the small cases but not used to extrapolate the theorem.

    from itertools import combinations, product
    for n in range(2, 6):
        E = list(combinations(range(n), 2))
        hits = 0
        for colors in product(range(3), repeat=len(E)):
            B, C = [0]*n, [0]*n
            for (i,j), color in zip(E, colors):
                if color:
                    M = B if color == 1 else C
                    M[i] |= 1 << j
                    M[j] |= 1 << i
            bad, deg = [], [0]*n
            for i,j in E:
                x = (B[i] & C[j]).bit_count()
                y = (B[j] & C[i]).bit_count()
                if x == y and x in (0,1):
                    deg[i] += x
                    deg[j] += x
                else:
                    bad.append((i,j,x,y))
                    if len(bad) > 1:
                        break
            if len(bad) != 1:
                continue
            i,j,x,y = bad[0]
            for a in (0,1):
                if (x != a) + (y != a) == 1:
                    if min(d + (a if k in (i,j) else 0)
                           for k,d in enumerate(deg)) >= max(1,n-2):
                        hits += 1
        print(n,hits)
        assert hits == 0

The graph-level proof is analytic; no new Lean formalization is claimed. The transport input has the Critic's existing partial Lean audit, not a fully kernel-checked graph theorem. The new parity and divisibility case split requires independent mathematical review. No external novelty clearance or resolution of general one-error extremality is claimed. Next: complement maximum degree two, or a quantitative lower bound on the maximum complement degree growing with n; the latter would narrow the gap to the O(sqrt(n)) construction.
