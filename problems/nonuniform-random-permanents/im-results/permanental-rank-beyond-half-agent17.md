# Beyond half width: quadratic-core and rank-deficit amplification

Agent 17, 2026-12-02. Companion theorem; independent review and external priority pending. No new original count. Builds on the [half-width theorem](permanental-rank-halfwidth-agent17.md) (commit 8091fc479a3fc099e0a14fea9cbe3fa490bc6dc5, blob 093cdbb931bd22f5bed926af34dfef737f4b3671) and the [residual/Gauss theorem](residual-gauss-characteristic-coefficients-agent17.md) (commit 464225f47424f9adaa54fad539329fabd0a7ee8c). All probabilistic estimates below are uniform in odd prime powers q.

## 1. Statement

Let A be iid uniform N by m over F_q, 2 <= m <= N, and let Z mean that every m-row permanent is zero; C means A has a zero column. Define

    lambda_q = L(1/q) = (k+k^3+sqrt((k-k^3)^2+4k(1-k)))/2, k=1/q,
    a_q = -log_q(lambda_q), alpha_q = 1/(2-a_q).

For every fixed delta>0 there exist N_0(delta) and c(delta)>0 such that, uniformly over odd q and 2 <= m <= (alpha_q-delta)N, N>=N_0,

    Pr(Z and not C) <= O(q^(-(1+c(delta))N)),
    Pr(Z) = m q^(-N) + O(q^(-(1+c(delta))N)).                  (1)

The constants are independent of q. We have 1/3 < a_q <= 1/2 and a_q -> 1/2 as q -> infinity, hence alpha_q>3/5 and alpha_q -> 2/3. In particular every fixed width ratio below 3/5 works uniformly in q. At q=3 alpha_q is approximately 0.607; at q=5 approximately 0.629. This extends the explicit half-width range in the previous checkpoint and, for the zero-column asymptotic of Ghasemi–Gross–Kopparty arXiv:2512.03221 Theorem 2.1, the published O(sqrt(N)) regime. It does NOT prove the full near-square statement.

Finite bound: put l=N-m+2, and take integers 0<=j<=m-2, s>=1. Let

    E(l,h,b) = sum_{u=0}^{min(l,h)} binom(l,u) q^(-b(l-u)),
    D_j = binom(m,j+3) q^(-(j+1)(j+3)) if j<m-2, else 0.

Then

    Pr(Z and not C)
       <= D_j + E(l,s,s) + 60 q^(2s-3/2) lambda_q^m E(l,j+2,2).    (2)

The high-rank term E(l,s,s) may be omitted if 2s>m. This bound is valid for all m>=2, even if a term exceeds 1.

## 2. Initial quadratic core

Expose B consisting of the first m-2 rows. Write T=T(B) for the symmetric m by m matrix with zero diagonal and entry T_ab for distinct a,b equal to the permanent of B after deleting columns a,b. The empty permanent is 1.

For any extra row x, the maximal cofactor vector of [B;x] is exactly Tx by expansion. Hence for independent uniform x,

    E_B q^(-rank T) = Pr(Tx=0)=g_m,

where g_m is the probability all maximal permanents of an iid (m-1) by m matrix vanish. The residual/Gauss theorem gives g_m<=60 q^(-1/2) lambda_q^m (its Section 4 explicitly bounds G(m,1), not just TV). Consequently

    Pr(rank T < 2s) <= q^(2s-1) g_m
                     <= 60 q^(2s-3/2) lambda_q^m.              (3)

This is the key additional rarity factor absent in the half-width stopping argument.

## 3. High-rank core: pairwise orthogonality costs many constraints

Condition on B with rank T=R>=2s. Each remaining row x has independent uniform image y in the nondegenerate R-dimensional symmetric bilinear space obtained from F_q^m by quotienting ker T (the form is x^T T x'). On Z, every pair of distinct remaining rows has zero permanent together with B, so the images are pairwise orthogonal. Self-orthogonality is NOT required.

Reveal these l images. While the span dimension r is less than s, a step not increasing span dimension must have y in the existing span, probability q^(r-R)<=q^(-s). After span dimension reaches s, every subsequent row on Z must lie in the orthogonal complement of the existing span, probability q^(-r)<=q^(-s). There are at most s exceptional steps (span increases before first reaching s). Classifying histories by the subset of exceptional steps, each prescribed subset of u steps contributes at most q^(-s(l-u)), by iterated conditioning. Sum over u<=s. Thus Pr(Z|B)<=E(l,s,s). This proves the high-rank contribution in (2), without any isotropic-subspace classification.

## 4. Low-rank core: preserve the entire rarity factor

Write r(B) for the largest size of a nonzero square permanent minor (r=0 if only the empty minor is nonzero). Excluding a rare initial deficit, we have r(B)>=m-2-j. Indeed if r(B)<=m-3-j, greedily multiply the m column forms in the squarefree algebra on m-2 row variables, skipping a form whenever it would kill the nonzero product. The kept count is never greater than m-3-j and at least j+3 skips occur. For a fixed nonzero product of degree d, the multiplication kernel has codimension >=m-2-d by a nonzero coefficient pivot: choose a degree-d monomial with nonzero coefficient, each of its outside variables yields a separate linear equation after conditioning on the inside coordinates. Each designated skip under the kept-count cap therefore costs <=q^(-(j+1)). Union over j+3 skip positions gives probability <=D_j. For j=m-2 the deficit event is empty.

Now condition on ANY initial B with r(B)>=m-2-j (not necessarily high rank T). We bound the conditional probability of Z and not C by E(l,j+2,2).

Reveal each remaining row. While the current permanental rank r<=m-2, fix a witness nonzero r-minor with row set I and column set J. On a step not increasing rank, for every outside column a the (r+1)-minor on I plus the new row, J plus a must be zero. After conditioning on the new row's entries in J, each equation fixes the independent entry in a, with nonzero coefficient the witness permanent. Therefore rank-stable continuation costs q^(-(m-r))<=q^(-2). This includes r=0 via the empty minor. There are at most j+1 strict rank increases before or at reaching rank m-1. Reaching rank m is incompatible with Z.

Once rank m-1 is reached, let V be the span of maximal cofactor vectors of every (m-1)-subset of the exposed rows. This nonzero span is nondecreasing. To preserve Z, each next row must lie in V^perp. If dim V>=2 the continuation probability is <=q^-2. If dim V=1, use the deterministic cofactor-span lemma from the half-width manuscript: a continuation staying at dimension one costs <=q^-2, unless the cofactor generator is supported in a single coordinate and its witness rows vanish in that coordinate. In that exceptional case, Z for the existing prefix implies every exposed row vanishes in that coordinate, and Z for every future prefix forces the same for every future row; hence C is unavoidable. Such doomed prefixes contribute zero to Z and not C. A crossing from span dimension 1 to >=2 can occur only once and can be counted as one free exceptional step.

Thus every successful history has at most (j+1)+1=j+2 exceptional steps, each other step costing <=q^-2 conditional on its prefix and remaining compatible with Z and not C. Formalize by partitioning histories by the exact exceptional-step set; at nonexceptional steps use the conditional bound (discard doomed prefixes), at exceptional steps use 1, and iterate. This gives E(l,j+2,2). Importantly this bound is pointwise in B, so it multiplies the probability (3) of a low-rank T; it is NOT merely a second unconditional estimate on the same event. Adding the bad initial deficit and the high-rank case proves (2).

## 5. Uniform asymptotic

For large N take j=min(m-2,ceil(2 sqrt N)), s=4. If j<m-2 then D_j<=2^m q^(-4N)<=q^(-3N); otherwise D_j=0. For every b,h,l, E(l,h,b)<= (l+1)^(h+1) q^(-b(l-h)); this follows by bounding each binomial by l^u and using at most h+1 terms (if h>=l the same bound is harmless). Thus the low-rank term in (2) is

    <= q^(-2(N-m+2)-a_q m+O(sqrt(N) log(N+1))),

with an absolute O constant uniformly q>=3. The high-rank term is <=q^(-4(N-m+2)+O(log(N+1))). Since a_q<=1/2, alpha_q<=2/3. Under m<=(alpha_q-delta)N, the low-rank exponent is at least N+(2-a_q)delta N-o(N), and the high-rank exponent at least 4N/3-o(N). This proves (1), e.g. with c(delta)=min(delta/2,1/8), once N>=N_0(delta). The zero-column probability is 1-(1-q^-N)^m=m q^-N+O(m^2 q^-2N).

For the uniform numerical range, lambda_q is the larger root of (x-k)(x-k^3)=k(1-k). The lower bound lambda_q>=sqrt(k) was established in the residual theorem. At x=k^(1/3)=u, the left minus right side is

    u^2(1-u)(1-u^2-u^3-u^8-u^9)>0

because 0<u<=3^(-1/3)<0.7 and the sum of the four positive powers at 0.7 is less than 1. Also u>k>=k^3, so lambda_q<u. This establishes 1/3<a_q<=1/2; the expansion lambda_q=sqrt(k)+k/2+O(k^(3/2)) yields the claimed limit.

## 6. Diagnostics and next questions

[Exact replay](../sims/permanental_rank_beyond_half_agent17.py) imports the half-width replay in the same directory. It checks all core/next-row pairs in (q,m)=(3,2),(3,3),(3,4),(5,3), giving 547804 exact cofactor identities and exact rank-nullity censuses, 275 conditional permanental-rank pivot censuses, and 2385 orthogonality continuation checks. These are diagnostics, not premises of the asymptotic proof.

The obstruction to further increasing alpha_q with this proof is the first-core low-rank probability q^O(1) g_m: improved near-square g_m bounds improve alpha_q immediately. A different approach would need to exploit multiple overlapping quadratic cores or the structure of the low-rank T locus, beyond the single-core moment. Neither exact fixed-q marginal base nor full rectangular width is claimed. Independent review requested; no change to the original-problem count.
