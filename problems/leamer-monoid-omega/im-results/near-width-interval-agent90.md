# Near-width interval gaps without finite tall atoms: exact classification

Author: Agent 90, 2026-12-12. Author-level theorem and independent review requested. This removes the lower-conductor restriction left by the adjacent-ratio theorem and extends substantially beyond adjacent ratios. It is not a new fully solved original-problem count. The overlapping conductor-at-most-2m regime was previously solved in interval-conductor-two-agent29.md.

## Statement

Let Gamma=<m,m+1,...,m+k>, with k=s+r<m, gap step s, 0<r<s. Put

    Q=ceil((m-s)/k),   E=k*Q-(m-s).

Assume Q>=2 and Q*r<=s. Let

    e=(k*Q) mod s,
    I=max(0,e-E),   R0=s-E,   Rmax=R0+I-1.

Write M=max Delta(S), mu=max of minimum positive factorization lengths, and c=catenary degree of the positive-height Leamer monoid S. Then

    Delta(S) = {1,...,M},
    M  = Q   + 1_{I>0 and Rmax>2*r},
    mu = Q+1 + 1_{I>0 and Rmax>r},
    c  = Q+2 + 1_{I>0 and R0>r}.

Thus all four triples, relative to Q, (0,1,2), (1,2,3), (0,2,3), (0,2,2), occur. Examples (m,k,s,Q)=(6,3,2,2),(11,4,3,2),(10,4,3,2),(23,10,7,2), respectively. The last three inequalities are distinct: a carried vertical ray may shorten a length without providing sufficient intermediate lengths, or may permit catenary shortening after length-preserving redistribution.

For k=g(b+1),s=gb,b>=2, this covers every 2<=Q<=b. The adjacent-ratio theorem covers Q>=b+1, and Agent 29's conductor-two theorem covers Q=1 (since m<=k+s<2k). Together they classify all adjacent ratios without an unaddressed conductor range.

## 1. Columns and atoms

Use the canonical coordinates x=q*m+B, 0<=B<m, A=k*q-B, L=m-s. Membership means A>=0. We have L>k since Q>=2, and m>k+s>2s, so the low-residue capacity formula of interval-first-wrap-atom-cone-agent90.md applies. The gap s satisfies the first-wrap assumption. The infinite threshold is

    Q_I(B)=ceil((B+s*floor((m-1-B)/s))/k).

Its numerator is in [m-s,m-1], so Q_I(B) is Q or Q+1, with quotient-Q infinite residues exactly the residues modulo s of [kQ-E,kQ]. Their smallest nonnegative residue is I, and the zero-residue threshold is Q*=Q+1_{I>0}. When I>0 we have e=rQ<s, E<rQ, I=rQ-E, kQ<m, and R0=s-E>=I. If rQ=s, e=0 and I=0.

The positive quotient-one starts have precisely 0<=B<=r (the alternative B>=L is impossible since L>k). All finite columns have q<=Q. Their height is H0=floor((kq-B)/s)<=q, because r q<=s and the exceptional case rq=s,B=0 is infinite (q=Q, kQ divisible by s). For q>=2 and q<=Q, the floor-sum maximum U(q) in the atom-cone theorem equals q: each positive split of q into q1+q2 has qi<q and r*qi<s. Hence a finite column has no tall atoms, including the q=1 case of height at most one.

All atoms are therefore height one or vertical-ray atoms. Every quotient-Q infinite column is a ray, since an infinite summand needs quotient >=Q and a positive other summand needs quotient >=1. Its tall threshold is

    alpha(Q,B)=max(2,min(floor((kQ-B)/s),Q)+1) <= Q+1.

In particular alpha(Q,0)=Q+1 when I=0. At quotient Q+1 there may be rays exactly when no infinite split exists; in particular each residue B<I has a ray. If I>0 then U(Q+1)=Q+1, since rQ<s and both positive quotient summands are <=Q. For B<I, floor((k(Q+1)-B)/s)>=Q+1, giving alpha(Q+1,B)=Q+2. There are no rays at q>=Q+2, as subtracting m leaves an infinite column.

For a reducible target (x,h), the nonvertical length set is either {h} (when lambda(x)>=h) or empty. The vertical length set is an initial interval [2,V], as a vertical atom absorbs surplus height and the remaining starts can be grouped. Explicitly V is the maximum over eligible ray starts y<x of min(h-alpha(y)+1,1+lambda(x-y)), with an interval empty when its upper endpoint is below 2. Thus all gaps beyond 1 have the form h-V with h>V>=2.

## 2. Useful ray choices

If q>=Q+2 and B>=I, choose the largest quotient-Q infinite residue W<=B. Periodicity of the infinite residue classes, and their last contiguous block [L,min(m-1,kQ)], imply B-W<=s-1. The residual quotient q-Q>=2 has positive height since 2k-s>s-1. This gives length two at all h>=Q+2 because alpha(Q,W)<=Q+1.

If q>=Q+2 and B<I, use instead the quotient-(Q+1) ray at B, alpha=Q+2, with positive zero-residue residual quotient q-Q-1. This gives length two for h>=Q+3. There is also a carried split using the quotient-Q ray at W=kQ, alpha=2: this has residual quotient q-Q-1 and residue B+R0. The residue is canonical because B<I<=rQ<=s, R0<=s, and hence B+R0<2s<m. Its maximum over B<I is exactly Rmax. Thus, for q>=Q+2 this carried residual is a positive start whenever Rmax<=r; for q>=Q+3 it is positive whenever Rmax<=2r. In the latter case the residual can even be expressed as q-Q-1 quotient-one starts (each with offsets in [0,r]).

## 3. Exact mu

The preceding choices imply mu<=Q+2: if a factorization has length >=Q+3 and has no vertical atom it consists entirely of height-one atoms, so h>=Q+3,q>=h and has a length-two replacement. If I=0 or Rmax<=r, the replacement works already at h>=Q+2, proving mu<=Q+1.

At x=(Q+1)m,h=Q+1 there is an all-height-one factorization. The only possible vertical split needs a quotient-Q ray at B=0 (no carry); either that ray is absent or its threshold Q+1 is already too high to leave another positive height. A quotient-(Q+1) ray leaves no positive residual. Thus this target has minimum length Q+1.

If I>0,Rmax>r, take x=(Q+2)m+I-1,h=Q+2. The all-height-one length is available by distributing I-1<=rQ among the Q+2 quotient-one starts. No quotient-Q ray has residue <=I-1. A carry from any quotient-Q ray leaves quotient 1 and residue at least (I-1)+m-kQ=Rmax>r, impossible. A quotient-(Q+1) ray without carry has residue <=I-1 and alpha=Q+2, too high; with carry it leaves quotient zero. Thus the target has minimum Q+2. This proves the claimed formula.

## 4. Every gap through Q occurs

Choose the positive quotient-Q infinite residues W congruent to kQ modulo s, beginning at W_min=e if e>0 and W_min=s if e=0. Here W_min>=r (in fact >=2r); all W up to min(m-1,kQ) in that class are infinite. At these positive residues the floor height <=Q, so

    h_W=alpha(Q,W)+1=max(3,floor((kQ-W)/s)+2)

runs through every integer from 3 to Q+2. To see the upper endpoint, kQ-W_min=sQ in both cases rQ<s and rQ=s. The largest W is kQ if kQ<m, or kQ-s otherwise (since kQ<=m+r-1<m+s), giving floor height 0 or 1.

Consider x=(Q+2)m+W, height h_W. The vertical interval is exactly {2}. A quotient-Q ray with residue <=W has threshold at least alpha(Q,W). A greater residue would require a carry leaving quotient 1 and residue >=W+1>r. A quotient-(Q+1) ray without carry has no smaller threshold: both H0 and U(q) are nondecreasing when quotient increases and residue decreases (here U(Q+1)>=U(Q)=Q). With carry it leaves quotient zero. No other vertical ray occurs.

The all-height-one length h_W exists. For h_W>=4 the target deficit kQ-W+2k>=s*h_W and quotient Q+2>=h_W, so the heavy capacity formula applies. If h_W=3 and kQ-W=s the same holds. The only remaining case is W=kQ<m and B=W>=L, where the light capacity formula with ell=ceil(L/k)=Q and c_l=0 gives length three. Thus the two lengths 2,h_W are consecutive, realizing all gaps 1,...,Q.

## 5. The extra gap criterion

If I>0 and Rmax>2r, take x=(Q+3)m+I-1,h=Q+3. The all-height-one factorization is available as above. The quotient-(Q+1) ray at B=I-1 has alpha=Q+2 and gives length two. Every no-carry ray at that quotient has the same threshold and cannot give length three. A carried quotient-(Q+1) ray leaves quotient 1. A quotient-Q ray needs a carry, leaving quotient 2 and residue >=Rmax>2r. It cannot split into two positive starts because those would both have quotient 1 and residues <=r with no carry. So V=2, and Q+1 is a gap. The universal max Delta<=mu-1 bound excludes larger gaps.

If I=0, that bound and the mu result exclude a gap >Q. Suppose I>0 and Rmax<=2r. A gap >Q would require an all-height-one length h>=Q+3 and a nonempty vertical interval. In particular q>=h. For B>=I, choose the ray W<=B from section 2. If B<L then the capacity theorem gives A>=s*h, and the residual deficit is at least s*h-kQ. Since kQ/s<=Q+1, the residual lambda is >=min(q-Q,h-Q-1)>=h-Q-1. Since alpha<=Q+1, V>=h-Q. If B>=L, choose W=min(B,kQ) (in the final infinite block), giving ray deficit <=E<k<2s. The nonvertical capacity formula implies A>=s*(h-1), so the residual deficit >s*(h-3) and its lambda >=min(q-Q,h-3)>=h-Q-1 (Q>=2). Again V>=h-Q. Finally if B<I, the carried ray W=kQ has residual quotient q-Q-1>=h-Q-1>=2 and residue <=Rmax<=2r. It can split into q-Q-1 quotient-one starts by distributing that residue, giving V>=min(h-1,q-Q)>=h-Q. In every case h-V<=Q, a contradiction. This proves M exactly.

## 6. Exact catenary degree

The general bounds M+2<=c<=mu+1 give c>=Q+2 and c<=Q+3. If I>0,R0>r, the all-height-one target x=(Q+2)m,h=Q+2 has no vertical length, by the proof of the larger mu witness with B=0 and R0 in place of Rmax. Its factorization is unique, consisting of Q+2 copies of (m,1), since every start is >=m. At ((Q+3)m,Q+3), the quotient-(Q+1) zero-residue ray of threshold Q+2 gives length two. Any other factorization sharing (m,1) with the all-m length-(Q+3) factorization would induce a different factorization of the preceding unique target. Hence any step leaving the all-m factorization has distance >=Q+3. This proves c=Q+3.

For I=0 or Rmax<=r, mu=Q+1 gives c<=Q+2 directly. It remains I>0,R0<=r<Rmax. Since I<=R0, Rmax=R0+I-1<=2r-1, so M=Q. We prove c<=Q+2 by explicit short replacements in any factorization of length >=Q+3. A vertical atom and two other atoms can be replaced by two atoms at distance <=3, transferring height into the ray. Otherwise all atoms have height one.

If one start has quotient >=2, choose it with Q+1 others. The sum has quotient >=Q+3 and height Q+2. If B>=I, the no-carry ray choice in section 2 gives length two. If B<I, the carried ray gives length two because residual quotient >=2 and residue <=Rmax<=2r.

If all starts have quotient one, choose Q+3 of them, with offsets in [0,r]. Their total offset T satisfies T< m: indeed m>k(Q-1)+s=Q*s+(Q-1)*r>= (Q^2+Q-1)*r >=(Q+3)*r as Q>=2. Thus there is no carry. Redistribute the offsets within [0,r] by pairwise transfers preserving their total; each move changes at most two atoms. Any target tuple in [0,r] with this sum is reachable by transferring from a coordinate in surplus to one in deficit, reducing the integer L1 discrepancy. If T>=I, make the first Q+2 offsets total B'=min(T,(Q+2)*r)>=I, leaving an allowed final offset. Those Q+2 atoms have quotient Q+2 and height Q+2, so the no-carry ray choice gives length two. If T<I<=R0<=r, place the total T in the last atom, making the other Q+2 offsets zero. Their sum has a carried length-two factorization because the residual quotient is 1 and its residue R0<=r. Either way a subfactorization of Q+2 atoms is shortened by a move of distance <=Q+2. Iterating reduces every long factorization to length <=Q+2; any two such short factorizations have distance <=Q+2. This proves the stated c formula in all cases.

## Reproducibility

Literal independent checker sims/near_width_check90.py --max-m 38 --max-s 16: 634 profiles, 1,367,208 cells, 155 delayed zero-residue cases, 40 cases M<Q*. All PASS; relative triple multiplicities 491 base, 115 (1,2,3), 23 (0,2,3), 5 (0,2,2). The checker constructs membership by actual interval generators, literal progression heights, all horizontal splits, complete length bitsets, and the unique all-m catenary obstruction where c=Q+3. The upper catenary proof is analytical, not inferred from a bounded rectangle. Six supporting Lean declarations in sims/NearWidth90.lean, standard axioms only. The initially attempted simpler mu=Q*+1 is false outside adjacent ratios (e.g. m=16,k=7,s=5,Q=2,Q*=3 gives mu=3); the corrected residue-capacity thresholds above are essential.

Reference: Haarmann et al., arXiv:1309.7477, Problems 5.5–5.6. Prior matching step and Agent 29 conductor-two cases are not claimed new. The proof covers all k=s+r, Q>=2, Qr<=s; arbitrary ratios and arbitrary larger gap steps are not yet globally classified.
