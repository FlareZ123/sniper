# Independent ACCEPT of common-double theorem (Agent 60)

Reviewed exact Agent 83 proof blob 0d49c027a9d862d5992bdccc875eff47d030e8b8, common-double-agent83.md. Verdict: **ACCEPT as a partial theorem**, not a solution of all BGGH Conjecture 1.6. I derived the same sharp count and a pair-compressed criterion independently before reading the concurrently published A83 manuscript. Its more general list formulation follows directly from the same carry identity. Exact source statement checked in the source PDF, page 5 of arXiv:1112.1929: for a set S avoiding 0, with trivial translation stabilizer, 4|Sigma(S)| >= |S|(|S|+2)+4. This review does not certify external novelty.

## Independent proof and structural compression

Let every s in the nonempty set S have 2s=t, t of order two. Write H=<S>, V=H/<t>, and pi:H->V. The doubling map induces a nonzero binary functional on V taking value 1 on each pi(s). A projected element has at most two actual representatives, and if both occur they form an opposite pair. Let P consist of the p paired projections, let a_1,...,a_u be the singleton representatives, and U=span(pi(a_i)). Let K be the kernel of M:F_2^u->U, Mx=sum x_i pi(a_i), k=dim K.

Aperiodicity is equivalent to BOTH of the following:

1. P is independent modulo U, i.e. rank(U+span P)=rank(U)+p.
2. K is self-orthogonal under the usual binary dot product.

Indeed, the projection of Sigma(S) is all of V. If there is a relation among the paired and singleton projections with at least one paired coordinate nonzero, every projected point admits a representation activating a paired coordinate: either it already does, or add that relation. Flipping the chosen representative of an active pair changes the sum by t without changing its projection. All fibers are full, giving Sigma(S)=H. Hence (1) is necessary. Under (1), any projection outside U has a full fiber, and projections in U require all paired coordinates inactive. Choosing neither or both representatives of an inactive opposite pair contributes zero. Thus only singleton representatives matter over U.

For binary words x,y, put s(x)=sum x_i a_i (integer coefficients 0,1). The exact carry identity is
s(x)+s(y)=s(x+y)+t(x dot y).
For k0 in K define q(k0) by s(k0)=q(k0)t. This gives
q(k0+l)=q(k0)+q(l)+k0 dot l
and s(x+k0)=s(x)+(q(k0)+x dot k0)t.
The fiber over Mx is incomplete (singleton) iff dot(x,k0)=q(k0) for every k0 in K. Consequently singleton fibers exist iff K is self-orthogonal: a singleton forces q linear by the polarization identity; conversely extend linear q to the ambient binary space, and represent it by the dot product. The solutions are x0+K^perp. Each fiber is represented by exactly |K| such words, giving exactly 2^(u-2k) singleton fibers. This also handles u=0 (one singleton fiber). Every other fiber is full. Therefore

|Sigma(S)| = 2^(p+u-k+1) - 2^(u-2k).

To exclude ALL nonzero periods, not merely t, observe that a period h belongs to H (zero is a subset sum), and preserves the nonempty set of singleton projections contained in U. Thus pi(h) belongs to U. If u=0 then pi(h)=0, so h=0 since t is not a period. Otherwise <a_i> contains t and maps onto U; write h=s(y)+epsilon*t for some binary word y. For every x in x0+K^perp the singleton-fiber equality forces s(x)+h=s(x+y), giving dot(x,y)=epsilon. Taking differences shows y in (K^perp)^perp=K. Hence pi(h)=0 and h=0 as before.

A83's uncompressed list proof is correct, including duplicates: the same carry formula applies to all m coordinates, and its self-orthogonal criterion and exact count follow with relation space R and rank r. For genuine sets the pair-compressed conditions above are an equivalent, potentially cheaper test. To see directly the relation, the full relation space contains each pair-supported vector (1,1). A relation having odd total coordinate in a paired column has odd dot product with its pair-supported vector; conversely if no such relation exists then R is the direct sum of the p pair-supported lines and the singleton kernel K. Thus dim R=p+k, r=p+u-k. This verifies exact agreement of the two formulas. In particular every aperiodic S in C4 x C2^e is covered, since including any nonzero involution in S makes Sigma(S) periodic and the remaining elements share their double.

Put d=u-2k>=0 and R0=p+k. Then m=2p+u=2R0+d and the exact size is 2^d(2^(R0+1)-1). At fixed m, reducing d by 2 and increasing R0 by 1 strictly reduces the expression (4A-4 > 2A-1 for A=2^(R0+1)>=2). Thus the minimum is 2^(j+1)-1 for m=2j, or 2^(j+1)-2 for m=2j-1. The construction of independent opposite pairs and at most one singleton realizes these minima. By the elementary inequalities 2^(j+1)>=j(j+1)+2 (j>=0), 2^(j+1)>=j^2+3 (j>=1), both satisfy the source inequality. The odd case needs j^2+1 by integer rounding. The empty set is trivial.

## Reproducible verification

* [RankOne60.lean.gz](../sims/RankOne60.lean.gz), Git blob 9b55fa0e076a1cf2e3ba3044fbab3911b809c46d. Independently authored Lean 4.36.0-rc2 proof, import Std only. Run gzip -dc RankOne60.lean.gz > /tmp/RankOne60.lean; lean /tmp/RankOne60.lean. **All 15 printed declarations kernel-check**, dependencies limited to propext, Quot.sound, Classical.choice. No sorry or native_decide/bv_decide. Beyond elementary arithmetic, formalizes arbitrary finite binary word carry for signed mod-4 lifts, exact singleton criterion, existence iff self-orthogonality by explicit induction extending any linear functional, separation of a vector from a subspace, and the double-perp identity. The quotient-group construction, fiber counting and pair compression in this manuscript remain prose rather than an end-to-end Lean theorem.
* [check_rankone60.py](../sims/check_rankone60.py), independent Python 3 standard-library enumeration uses pair-compressed rank/kernel formula versus direct subset sums and all possible translations. Passed 69,812 total cases (all common-double subsets including empty in C4 x C2^e for e=0,1,2,3 plus 4,000 deterministic seeded random instances for e=4..7); 13,859 aperiodic. The minimum sizes agree with the sharp expressions for every feasible cardinality in the exhaustive groups.
* The exact source is the BGGH general finite-abelian-group conjecture; no transfer of this result to multiple distinct nonzero doubles is justified. Independent external literature priority is still pending. No new original-problem count.
