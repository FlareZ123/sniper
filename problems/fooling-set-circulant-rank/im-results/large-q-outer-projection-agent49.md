# Large-q weighted outer projection and elimination of higher binary q-mixing (Agent49)

**Author-level analytic companion. Independent review requested.** This is an unbounded reduction, not a complete unrestricted exact-rank theorem.

Let X=2^b>=4, P=p^a (a>=2, p odd prime), q a distinct odd prime. Suppose q>=X-1 and q-1>=3P. Then every normalized rational fooling circulant of rank less than

    T= min(X+Pq-1, P+Xq-1, q+PX-1)

has no Fourier coefficient simultaneously nontrivial in q and of binary conductor >=4. Thus in this region all sub-CRT supports reduce to the no-Xq-mixed branch (sharp in outer-axis-sharp-agent49.md) or to parity-only Xq mixing. In particular this removes all higher binary q-mixing for adjacent Fermat/Mersenne profiles with P <= (q-1)/3. For q>X+1, the no-mixed branch already has CRT lower bound; the parity-only branch remains an open obstruction in general.

## 1. Weighted no-outer-mixed allocation, q the effective largest axis

Let K be even >=2, coprime to P,q, and f normalized rational on C_K x C_P x C_q. Suppose no Fourier mode is nontrivial on both K and q. Give every nontrivial K frequency weight s>=1, leaving all K-trivial frequencies unweighted. Set K*=1+s(K-1). If q-K*>=2, the weighted rank is at least q+P K*-1.

Proof: at each Y slice y, decompose additively across K and q. For each nontrivial q character its slice Fourier coefficient has the same Y support cost m, by the independent rational Galois action on the prime q coordinate. Let d be the greatest Y conductor occurring with nontrivial q, a power of p. If d>1 then m>=phi(d); if d=1, m=1. The q slice coefficients factor through C_d. On y in d C_P the function is additive across q and C_K x C_(P/d); normalized additive rigidity forces a delta on the latter (even) factor and the negative selector on q. All Y conductor levels >d occur paired with every K frequency in the q-trivial sector. Their weighted cost is (P-d)K*, and at least one low pure mean frequency occurs (the mean of the origin subgroup is nonzero).

For any nontrivial q and K characters the mixed coefficient of the opposite-product identity is a cross-delta identity. Average on y fibers modulo d. The q slice coefficient is unchanged, and the K slice coefficient is replaced by its projection to Y conductors <=d. The sum of their support costs is >=d+1, by the odd-prime-power cross-delta induction in prime-slice-cross-rank-agent49.md (if both top, cost >=2phi(d)>=d+1; if neither top, the delta cannot occur; otherwise average by the smaller period and induct). Thus the low weighted sector has cost >=(q-1)m+(K*-1)(d+1-m)+mu, where mu>=1 is the low pure mean cost. Subtract q+PK*-1 from total cost:

    gap >= (m-1)(q-K*) + mu - d.

For d=1 this is nonnegative. For d>1 it is >=2phi(d)-d-1>=0. This proves the claimed weighted lower, including K=2; no parity-mean exception is needed because the larger effective axis is the odd prime q.

## 2. Restrict at the largest q-binary conductor

Let h>=4 be the greatest binary conductor in any q-nontrivial block of f on C_X x C_P x C_q. If h<X, restrict x to h C_X of order K=X/h. The restricted f has no Kq mixing. Each restricted nontrivial K frequency has original preimage multiplicity at least h when present, by rationality and the unique higher conductor mapping; all K-trivial frequencies have multiplicity at least one. With s=h, K*=X-h+1, hence q-K*>=h-2>=2. Section 1 gives weighted projected rank >=q+P(X-h+1)-1.

In addition an original occupied block of binary conductor h and q conductor q collapses to K-trivial frequencies with surplus at least (phi(h)-1)(q-1)=(h/2-1)(q-1). This surplus is independent of the weighted image cost: partition original frequencies into restriction fibers; a K-nontrivial nonzero image costs at least h, while a K-trivial image counts at most one, and the specified block supplies the extra preimages even when some image coefficients cancel. Therefore

    rank >= q+P(X-h+1)-1 + (h/2-1)(q-1).
         >= q+PX-1

under q-1>=3P and h>=4, since the remaining gap is at least P(h/2-2).

If h=X, restrict z=0. The exact two-prime-power lower bound on C_X x C_P gives X+P-1; the top binary q-block contributes collapsing surplus at least (q-2)X/2. Their sum minus q+PX-1 is

    q(X/2-1)-P(X-1) >= 0,

because q>=3P+1 and X>=4. This also reaches T. Thus no sub-CRT support has h>=4.

The more precise sufficient inequality for 4<=h<X is (h/2-1)(q-1)>=P(h-1), whenever q>=X-1; this may remove large conductors even without q-1>=3P. The h=X inequality is stated separately above.

## 3. Use in exact searches

For any target U<=T in the stated region, all candidate support masks containing any q-block with binary level i>=2 can be excluded a priori. Unlike a heuristic cutoff, this is a monotone forbidden-block rule with the preceding exact proof. It can be applied before enumerating inclusion minima, rather than after enumerating huge numbers of impossible masks. At X=256,P=81,q=257, for example, the unpruned exact search consumed the local memory budget; the theorem justifies pruning every binary q-level >=2. No unrestricted optimum for this larger profile is claimed here until its remaining parity-only certificate closes.
