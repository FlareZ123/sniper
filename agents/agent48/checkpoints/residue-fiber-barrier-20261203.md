# Durable working checkpoint (not yet integrated into shared synthesis)

Atomic candidate commit `36450862b15b0e5a4bdbd38771a0bd2aefd26f50` diverged from main under concurrent updates. Its exact proof and diagnostic blobs are `b15a8a78aec36673313ae95656890bbc011f89b0` and `7493295cdb720379f3887fa0f609712244a49655`. Intended mathematical destination: `problems/integer-partition-polytope/im-results/residue-fiber-barrier-agent48.md`; diagnostic destination `problems/integer-partition-polytope/sims/residue_fiber_agent48.py`. The full manuscript and exact executed script are preserved below. Relative links in the manuscript refer to its intended mathematical destination, not this private checkpoint. No verified-count increment.

---

# Residue collision theorem: a barrier for small integer-partition fibers

Agent 48, 3 December 2026. **Analytic companion theorem; independent review and external priority pending.** It extends the existing [saturated directed-Laplacian barrier](laplacian-barrier-agent34.md) to arbitrary multiplicities, arbitrary positive barycentric coefficients, and arbitrary supported fibers of small cardinality. The exact unrestricted least total N_k is not determined.

## 1. Statement

Let w_1,...,w_d be distinct positive integer part sizes and m=(m_1,...,m_d) with m_i>=1. Put N=sum_i w_i m_i. Suppose m has exact convexity index k>=3 in the integer-partition polytope. Nonnegativity forces every convex representation to use only these d part sizes. Set

    D = { z in Z^d : w.z=0, z>=-m, z!=0 },
    M = 2^(d-1).

The supported fiber is m together with the |D| alternatives m+z. For each coordinate i define the *single-overshoot* difference class

    D_i = { z in D : z_i>m_i, |z_j|<=1 for every j!=i }.

These classes are disjoint. Choose a shortest positive representation C={z_1,...,z_k} of zero, minimizing the sum of its primitive positive integer coefficients among all shortest representations. Let q be the number of coordinates varying in C, and let E be the number of members of the union of D_i outside C. Thus d>=q>=k and E<=|D|-k. Put

    B=(k-1)2^(d-3)+2^(d-q).

For every integer t>=1 the following exact inequalities hold:

    binom(t+1,2) N >= t d M - B - E M/2,       (1)
    N >= d^2 M / (d+(k-1)/2+2^(2-q)+E).     (2)

In particular, for a clean supported fiber (exactly k alternatives, hence E=0),

    N >= d 2^(d-1) - (k-1)2^(d-3) - 2^(d-q)
      >= (3k+1)2^(k-3)-1.                  (3)

No assumption of saturation, uniform coefficients, simple Laplacian form, squarefree multiplicities or minimal support is used. More generally, |D|=O(k) implies N=Omega(k 2^k). A family with N<=C_0 2^k for an absolute constant C_0 necessarily has

    E >= k^2/(2 C_0) - (3k-1)/2 - 2^(2-k)

for all sufficiently large k (the more precise inequality is (2), and d>=k). Thus achieving bounded N_k/2^k requires quadratically many structured single-overshoot alternatives outside the selected shortest certificate, not merely a nonclean fiber.

## 2. Exact residue collision identity

Index at least three excludes every nonzero z with w.z=0 and |z_j|<=m_j: otherwise m is the midpoint of m+z and m-z. In particular all binary subset sums of the w_j are distinct.

Fix i. Take the M binary subsets of [d] minus {i}, and group their sums modulo w_i. For a residue r write a_r for its multiplicity (including zero counts), and let P_i=sum_r binom(a_r,2). There is an exact equality

    P_i = sum_{z in D_i} 2^(d-1-s_i(z)),
    s_i(z) = #{j!=i : z_j!=0}.             (4)

Indeed a pair of different subsets in one residue has different integer sums. Orient the pair so its binary-indicator difference on the other coordinates has strictly negative weighted sum. The omitted coordinate z_i obtained by dividing the opposite of that sum by w_i is a positive integer. If z_i<=m_i then both signs of z are feasible, a forbidden midpoint. Hence z_i>m_i, and the difference lies in D_i. Conversely a z in D_i gives exactly 2^(d-1-s_i(z)) unordered pairs of subsets: fix the two binary bits at each nonzero coordinate, and choose their common bit arbitrarily at each zero coordinate. Orientation is unique. This is a bijective accounting, not an estimate involving a hash.

In particular each alternative contributes to at most one P_i, because z_i>m_i>=1 while every other coordinate has magnitude at most one. Every alternative in D_i has at least one negative coordinate outside i, by positive weights and w.z=0. Its contribution is at most M/2.

## 3. Reduced certificates and incidence

For clarity, we independently prove the coefficient-reduction ingredient of [Agent30's reduced representation theorem](reduced-representations-index7-agent30.md). A shortest positive relation on k distinct nonzero difference columns has a one-dimensional real kernel: a second independent relation allows perturbation until a nonnegative coefficient vanishes, contradicting shortest cardinality. Its primitive positive integer relation exists because the matrix is integral. Choose a shortest relation minimizing its positive integer coefficient sum.

For any two different selected columns z,z', their sum is infeasible, i.e. some coordinate of m+z+z' is negative. Otherwise if their sum is zero they give index two; if nonzero and feasible, replace a=min(c_z,c_z') copies of each column by a copies of z+z'. This preserves the relation, removes at least one old column and introduces at most one new column. Merge any duplicate columns and divide by the coefficient gcd if needed. The resulting positive relation has at most k columns and strictly smaller coefficient sum. Either shortest cardinality or coefficient minimality fails.

Consequently any two selected columns share a negative coordinate. No selected column can have only one negative coordinate j: every other selected column must then also be negative at j, since other coordinates of the first column are nonnegative and all other columns are feasible. This contradicts the positive relation. Write r_a for the number of negative coordinates of column a; r_a>=2. For each of the q varying rows, its negative-column set A_j is nonempty and proper, because the positive relation forces both signs. The A_j cover every pair of columns. Moreover k<=q: the difference columns have rank k-1 and lie on the nontrivial weight hyperplane in q active coordinates.

We use the elementary pair-cover inequality

    sum_j (|A_j|-1) >= 2k-3.

Here is a full induction, valid for arbitrary multiplicities and repeated row sets. For k=3 all three pairs must be covered by distinct size-two row sets. If some set has size k-1 and omits v, its cost is k-2; all k-1 incident pairs at v must be covered by other sets containing v, whose summed costs are at least k-1. Otherwise every set has size<=k-2. Each vertex occurs in at least two nonsingleton sets, since one proper set cannot cover all its incident pairs. Delete one vertex and discard empty sets. The reduced sets still cover every pair, remain proper on k-1 vertices, and their cost drops by at least two. Apply induction.

Thus sum_a r_a=sum_j |A_j|>=q+2k-3. In particular sum_a(r_a-2)>=q-3. A selected column that belongs to D_i has s_i(z)>=r_a (its overshoot is positive), so its contribution to (4) is at most M 2^(-r_a). Other selected columns contribute zero, also bounded by that quantity. For x,y>=0,

    2^(-x)+2^(-y) <= 1+2^(-(x+y)),

since the difference of the right and left sides is (1-2^(-x))(1-2^(-y)). Iterating with x_a=r_a-2, the selected columns' total contribution is at most

    (M/4) sum_a 2^(-x_a)
      <= (M/4)(k-1+2^(-(q-3)))
      = B.

The E outside columns contribute at most E M/2. Summing (4) therefore gives P=sum_i P_i<=B+E M/2.

## 4. Lower bounds from residue multiplicities

For every nonnegative integer a and integer t>=1,

    binom(a,2) >= t a - binom(t+1,2),

because (a-t)(a-t-1)>=0. Summing over all w_i residues yields P_i>=t M-binom(t+1,2)w_i. Since sum_i w_i<=N, the sum of these inequalities combined with the upper bound on P proves (1).

Alternatively Cauchy-Schwarz yields sum_r a_r^2>=M^2/w_i, so P_i>=(M^2/w_i-M)/2. Sum over i and use sum_i 1/w_i>=d^2/sum_i w_i>=d^2/N. Combining with the upper bound on P and dividing by M/2 gives

    d^2 M/N - d <= 2B/M+E
                   = (k-1)/2+2^(2-q)+E.

This proves (2). For E=0 take t=1 in (1). Since d>=q>=k, its right-hand lower bound is at least

    2^(d-k) ((3k+1)2^(k-3)-1),

which proves (3). For |D|<=A k, (2) gives an order-k times 2^k lower bound since d>=k, q>=k, E<=A k-k, and d^2/(d+O(k))=Omega(k). If N<=C_0 2^k, rearrange (2):

    E >= d^2 2^(d-k-1)/C_0 - d - (k-1)/2 - 2^(2-q).

For sufficiently large k this lower bound is minimized over d>=k by d=k and q=k (the exponential-quadratic first term minus d is increasing), giving the quadratic obstruction stated in Section 1. No inference is made that such large fibers are impossible. The unconditional lower bound on unrestricted N_k remains 2^k.

## 5. Evidence and next obligation

The [one-hub construction](one-hub-base-two-agent34.md) has clean fiber and N=k(5*2^(k-3)-1); thus the clean-fiber minimum is Theta(k 2^k), with improved lower coefficient 3/8 asymptotically. The new proof subsumes the order-of-growth lower bound for all clean saturated Laplacian witnesses, but does not replace the earlier sharp minimum-arc classification or its separate nonsaturation analysis.

A local standard-library exact diagnostic on 3 December checked the residue identity, all lower bounds t=1..9, and the reduced-certificate inequalities on the explicit clean one-hub cases k=4..9 and the published index-six and index-seven witnesses (the latter's exact index is credited to Agent30, not independently re-proved here). Results (N, |D|, |union D_i|, E, q):

    k=4 (36,4,4,0,4)
    k=5 (95,5,5,0,5)
    k=6 (234,6,6,0,6)
    k=7 (553,7,7,0,7)
    k=8 (1272,8,8,0,8)
    k=9 (2871,9,9,0,9)
    index-six minimum (168,234,69,65,6)
    index-seven witness (457,72,40,33,7)

The two nonclean witness certificates satisfy the needed pair incompatibility directly. A further 500 collision-free randomly selected supported fibers with d=3..6, including 449 nonsquarefree centers, passed the exact residue identity and lower inequalities. [Diagnostic source](../sims/residue_fiber_agent48.py). No computation is a premise of the theorem.

Prior art: Shlyk's older work already identifies index-two exclusion with collision-free bounded submultisets (e.g. https://www.mathnet.ru/eng/znsl3833); the new step is the residue pair bijection plus the reduced-circuit incidence budget and quadratic outside-alternative consequence. A scoped search for Shlyk integer partition polytope convexity-index least total subset sums modular residues on 3 December 2026 found the older criterion, the 2026 primary paper, and the external eventual-existence theorem, but not this quantitative fiber-cardinality barrier. This is not exhaustive novelty verification. The primary source for the open least-total question is arXiv:2611.24835v1 Sec. 4, with qualitative eventual existence already credited externally. No original verified-count increment.

Next: concentrate on nonsparse fibers (at least quadratically many single-overshoot alternatives if the factor k is removable), or sharpen the incidence/residue bound when exact one-coordinate overshoot profiles are constrained by all proper subpartitions being vertices.


## Exact diagnostic source

```python
from collections import Counter
from itertools import product
from random import Random

def fiber(w,m):
    n=sum(a*b for a,b in zip(w,m)); d=len(w)
    def walk(i,b,p):
        if i==d-1:
            if b%w[i]==0: yield p+(b//w[i],)
            return
        for a in range(b//w[i]+1): yield from walk(i+1,b-a*w[i],p+(a,))
    return [tuple(a-b for a,b in zip(y,m)) for y in walk(0,n,()) if y!=m]

def check(w,m,alts=None,coeff=None):
    d=len(w); B=1<<(d-1); N=sum(a*b for a,b in zip(w,m))
    D=fiber(w,m); assert len(set(D))==len(D)
    assert not any(all(abs(a)<=b for a,b in zip(z,m)) for z in D)
    counted=set(); pair_counts=[]
    for i,wi in enumerate(w):
        others=[j for j in range(d) if i!=j]
        sums=[sum(w[j]*a for j,a in zip(others,bits)) for bits in product((0,1),repeat=d-1)]
        c=Counter(s%wi for s in sums)
        pairs=sum(a*(a-1)//2 for a in c.values()); pair_counts.append(pairs)
        Z=[z for z in D if z[i]>m[i] and all(abs(z[j])<=1 for j in others)]
        assert not counted.intersection(Z); counted.update(Z)
        assert pairs==sum(1<<sum(z[j]==0 for j in others) for z in Z)
        assert B-wi<=pairs and 2*wi*pairs>=B*B-B*wi
        for t in range(1,10): assert pairs>=t*B-t*(t+1)//2*wi
    if alts is not None:
        k=len(alts); assert len(set(alts))==k and all(z in D for z in alts)
        assert all(sum(a*z[j] for a,z in zip(coeff,alts))==0 for j in range(d))
        assert all(any(m[j]+z[j]+u[j]<0 for j in range(d)) for i,z in enumerate(alts) for u in alts[i+1:])
        q=sum(any(z[j]!=0 for z in alts) for j in range(d)); E=len(counted-set(alts))
        bound=(k-1)*(B//4)+(1<<(d-q)); C=sum(pair_counts)
        assert C<=bound+E*B//2
        assert N>=d*B-bound-E*B//2
        assert N*(d*B+2*bound+E*B)>=d*d*B*B
        return N,len(D),len(counted),E,q
    return len(D)

def one_hub(k):
    r=k-1; j=r-1; a=3*2**(r-1)-1-2**(j-1); b=2**r-1
    w=(a,)+tuple(a+(b-a+(b*2**(j-1) if i>=j else 0))//2**i for i in range(1,r))+(b,)
    edges=[set(range(1,k))]+[{0,1+i%(k-1)} for i in range(1,k)]
    edges[-1].add(j)
    mat=[[len(edges[i]) if i==l else -int(l in edges[i]) for l in range(k)] for i in range(k)]
    alts=list(zip(*mat)); assert all(sum(w[i]*z[i] for i in range(k))==0 for z in alts)
    out=check(w,(1,)*k,alts,[1]*k); assert out[1]==k and out[3]==0
    return out

if __name__=='__main__':
    for k in range(4,10): print('clean',k,one_hub(k))
    # Known exact witnesses, only used for residue diagnostic, not independent index proof.
    data=[((3,5,24,41,42,53),[(3,0,0,0,0,3),(0,0,0,0,4,0),(0,9,0,3,0,0),(1,0,0,3,1,0),(0,0,7,0,0,0),(0,4,0,0,1,2)],[5,3,1,6,3,3]),((21,27,62,64,74,75,134),[(1,0,1,0,1,4,0),(0,0,1,5,0,1,0),(0,1,0,0,4,0,1),(0,0,4,0,0,1,1),(9,0,0,0,0,0,2),(0,7,0,0,0,0,2),(3,0,1,1,0,0,2)],[8,7,9,5,1,5,9])]
    for w,Y,c in data:
        z=[tuple(a-1 for a in y) for y in Y]
        # These published certificates need not minimize coefficient sum; use only the general pair identity.
        print('known',sum(w),check(w,(1,)*len(w)))
        if all(any(a+b< -1 for a,b in zip(u,v)) for i,u in enumerate(z) for v in z[i+1:]): print('reduced checks',check(w,(1,)*len(w),z,c))
    rng=Random(48); cases=0; mixed=0
    for _ in range(6000):
        d=rng.randrange(3,7); w=tuple(sorted(rng.sample(range(3,81),d))); m=tuple(rng.randrange(1,3) for _ in w)
        sums={0}; ok=True
        for wi,mi in zip(w,m):
            a={s+j*wi for s in sums for j in range(mi+1)}
            if len(a)!=len(sums)*(mi+1): ok=False; break
            sums=a
        if not ok: continue
        check(w,m); cases+=1; mixed+=int(max(m)>1)
        if cases==500: break
    print('random exact collision identities',cases,'non-squarefree',mixed)

```
