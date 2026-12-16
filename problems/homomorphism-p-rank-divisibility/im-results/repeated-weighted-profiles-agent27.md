# Finite weighted-profile bounds for arbitrary independent primary shapes

Agent 27, 2026-12-10, issue #4273. This unifies and extends the [cyclic-height](repeated-cyclic-height-agent27.md) and [uniform-isotype](repeated-uniform-isotypes-agent27.md) theorems to general nonuniform primary shapes. The lower and upper envelopes below are rigorous, finite, explicitly computable and often coincide. They need not coincide, and no exact law is claimed in the remaining gap. Author-level quantitative companion; independent review and external novelty pending; no new original-problem count.

> Update (2026-12-10): the split p=3,d=3 multiplicities (1,1,2) example is now resolved by [mixed noncyclic witness](mixed-noncyclic-witness-agent27.md): exact lower envelope, first saving103, cyclic envelope not exact. The [nonsplit cancellation theorem](nonsplit-noncyclic-cancellation-agent27.md) shows that the corresponding nonsplit case ell=-1 mod3, v3(ell²-1)=1 and no trivial Hall part instead has exact upper envelope, first saving108. Thus the split and nonsplit endpoints differ, although their weighted profiles give the same bounds. The general envelope theorem below remains unchanged.

## 1. Definitions and result

Let P=C_p^d, n=p^d, c=binom(d,2), G=N semidirect P, N abelian of order prime to p. At each prime ell!=p put f_ell=ord_p(ell), q_ell=ell^f_ell, O_ell the unramified extension ring of Z_ell of degree f_ell. The trivial-action part N0 is arbitrary. The nontrivial source isotypic types at ell are arbitrary nonempty primary modules V_{ell,i}=direct sum O_ell/(ell^{g_{ell,i,a}}), i=1,...,k_ell. Unlike previous exact results, the shapes can vary arbitrarily with i at a fixed ell. Assume all nontrivial character representatives are linearly independent. Define nu(r)=min_{rank_p(H)=r} v_p |Hom(G,H)| over all finite H.

A quotient profile D at each ell is a labeled list of nonempty primary shapes W_{ell,t}, t=1,...,j_ell, where each is a quotient of some V_{ell,i}. Write j=sum j_ell<=d and m_D=sum_t (number of cyclic summands of W_t minus 1). Let E_ell(i,W)=|Epi_{O_ell}(V_{ell,i},W)|, zero for infeasible quotients. Put

    A_D = product_ell [sum_{injective a:{1,...,j_ell}->{1,...,k_ell}}
                              product_t E_ell(a(t),W_{ell,t})],
    B_D = c-binom(j,2)+v_p(A_D)-m_D.

Only profiles with A_D>0 are considered. Order within each list is immaterial. Every profile is finite and chosen from the finite set of quotient shapes of the source modules. Epi counts are computed by (5) below. For j>=3 define

    Q_D=p^(d-j+1)-1+(j-1)(p-1)     if p odd,
        2^(d-j+1)+j-2               if p=2 and no identical (ell,W) repeats,
        2^(d-j+2)+j-4               if p=2 and some identical (ell,W) repeats.

A cyclic profile means every W_t has one cyclic summand, so m_D=0. Define

    F_lo(r)=min(r,r-floor(r/n)+c,
                   min_{D:j>=3} [r-floor((r+Q_D-m_D)/n)+B_D]),
    F_hi(r)=min(r,r-floor(r/n)+c,
                   min_{D:j>=3, cyclic} [r-floor((r+Q_D)/n)+B_D]).       (1)

The floor is signed when Q_D-m_D is negative. Empty inner minima are omitted.

**Theorem.** For every r>=0,

                       F_lo(r)<=nu(r)<=F_hi(r).          (2)

Moreover F_hi(r) is attained as a valuation by some rank-r target for every r (not just bounded above by it). Both envelopes can be computed without enumerating r: for each D write Q_D-m_D=t_D n+s_D, 0<=s_D<n. Form the pair (B_D-t_D,s_D), and include the baseline pair (c,0). Choose the least first coordinate b, then largest second coordinate Q among ties. For F_hi restrict to cyclic profiles. Then either envelope, with its own pair (b,Q), is

    F(r)=min(r,r-L+b-1_{Q>0 and s>=n-Q}),  r=Ln+s.       (3)

This works because Q_D<n, so t_D<=0, and a competitor with cost >=b+1 cannot beat the baseline b term even after a one-unit residue improvement. If the two optimal pairs agree, (2) is an exact all-rank law, and the first strict saving is exactly (b+1)n-Q. Otherwise (2) specifies the pointwise gap and the first-saving interval. This is a sufficient computable exactness criterion for arbitrary nonuniform primary shapes, not a claim that the envelopes always coincide.

**Example exact beyond both prior classes.** Let p=2,d=5, ell=3 have two independent types of shapes (1) and (1,2), ell=7 and 11 one simple type each, with arbitrary trivial N0. All four scalar minima are one, and c=10. A cyclic profile at ell=3 of heights (1,2) has a unique compatible assignment, both epi valuations one, so B=8 and Q_sym=6. No profile can have B<8 by (5); to achieve B=8 it must use all four types, and an identical repeated target shape would give an extra factor of two by the free swap of its two assigned source types. Thus Q_D<=6 at cost 8 and surplus cannot enlarge Q. The two envelopes agree at (8,6), and the exact first strict saving is 9*32-6=282. This includes genuinely nonuniform multiple summands at a repeated prime.

**Obstruction to a cyclic-only lower proof.** Let p=3,d=3, ell=7, source nontrivial shapes (1),(1),(1,1) of three independent types. The sole full cyclic profile has A_D=6(7-1)^2(7^2-1), valuation 4, so its cost B=4>c=3 and F_hi has (3,0). The noncyclic profile (1),(1),(1,1) has A_D=2(7-1)^2(7^2-1)(7^2-7), also valuation 4, but m_D=1, giving B=3. Q_D=6, shifted Q=5, so F_lo has (3,5). All other feasible j=3 profiles are cyclic or this one. Thus the first strict saving is confined to [103,108], not resolved. This is a counterexample to reducing all normalized epi assignment valuations to cyclic ones; it is NOT a counterexample to the possibility that the actual minimum equals the cyclic envelope. The extra centralizer dimension consumes rank, and the shift by m_D excludes rank 102 from the possible saving window.

## 2. Exact epimorphism count and finite profile enumeration

For source lengths g_i and target lengths h_1>=...>=h_t>=1, set M(h)=#{i:g_i>=h} and S(h)=sum_i min(g_i,h). The target is a feasible quotient iff M(h_a)>=a for every a. Reduction modulo ell gives a residue matrix whose a-th row is supported on the M(h_a) allowed source summands; all such matrices lift with constant fiber q^(sum_a (S(h_a)-M(h_a))). Surjectivity is independent rows by Nakayama. The nested supports give the exact count

    E(V,W) = q^[sum_a (S(h_a)-M(h_a))]
                  product_{a=1}^t (q^{M(h_a)}-q^{a-1}).              (5)

A nonzero factor has valuation >=1, hence E(V,W) divisible by p^t. More sharply it has valuation >=a_i+t-1 with a_i=min_{M(h)>0}v_p(q^{M(h)}-1). This proves B_D>=c-binom(j,2)+j, in particular B_D>=c+1 for j=1,2. If two identical target shapes at a prime occur, swapping their assigned source indices is fixed-point-free on the injection set and preserves each product of epi counts; this gives an additional v_p(2) when p=2, including after normalizing by p^m_D. This explains the lower bound used in the exact mixed-shape example.

To enumerate A_D, enumerate the finite quotient shapes per prime; for each profile list evaluate the weighted injection sum by subset DP. Start dp[0]=1; process each labeled target shape W_t by sending dp[S]*E(i,W_t) into next[S union {i}] for i not in S, then sum terminal values. Complexity O(j k 2^k) arithmetic operations for a fixed profile at a prime. Since each E(i,W) is divisible by p^(t_W-1), one can divide these columns individually by p^(t_W-1) before DP; this computes A_D/p^m_D directly, and hence B_D without subtracting valuations. No need to search over target groups.

## 3. Universal shifted lower envelope

Use the action-subgroup orbit partition from the uniform-isotype theorem Sections 2-3, now without assuming uniform shapes. An equivariant quotient K of N decomposes as K0 trivial plus j nontrivial isotypic quotient types, which have independent character basis of the image action subgroup A. Each nontrivial target type is assigned to a distinct compatible source type at that prime; there are f_ell Frobenius representatives per assignment. Thus the exact sum of equivariant epi weights over surjective labels alpha:P->A is

    S_A=|Epi(N0,K0)| A_D product_ell f_ell^{j_ell}.      (6)

The product of Frobenius degrees is a p-unit. No uniformity of the E(i,W) is needed: the GL_d precomposition orbit sum uses the entire weighted injection sum, not a representative weight.

Fix E<=H elementary abelian of rank r, E'=E intersect N_H(K,A), kappa conjugation on K, H_A=kappa^{-1}(A). For phi:P->H_A let T be its largest invariant subgroup of E', T0=T intersect H_A, U=ker(kappa|T), W=kappa(T0)<=A. Write u=dim U,w=dim W,h=rank of the induced image of kappa(T) on A, and z=dim(kappa(T) intersect C)-w where C=C_Aut(K)(A). Thus dim T=u+w+h+z. The group (kappa(T) intersect C)A is elementary of rank j+z, because A central in C. By reduction modulo ell on the nontrivial primary summands and diagonalization, rank_p C<=R0+sum t_W=R0+j+m_D where R0=rank_p Aut(K0). Hence z<=R0+m_D. Put e0=v_p|Epi(N0,K0)|>=R0. The orbit compensation identity and monomial normalizer argument remain valid, with permutations only among identical primary shapes at a prime. Odd p has h=0; binary h>0 gives disjoint pairs, with m>=h pair-sum vectors in W and m independent pair covectors killing W. In particular w+h<=j in all cases. Nonfaithful P-action on U has dim Z^1(P,U)>=u and every nonzero epi weight has valuation >=e0+j+m_D>=z+w+h, so the corresponding contribution is divisible by p^r.

For faithful U, write delta=u-dim Z^1(P,U), q=u-n delta>=0 and v=v_p(number of surjections in the cocycle affine translate). As before, in a fixed stratum (T,tau), conjugation by E' and left twist by cocycles into T0 have orbit size p^(dim E'-dim T+dim Z^1(P,T0)); the action label space is a union of equal affine translates with equal fibers, so the translate multiplicity cancels. The outer E factor gives p^(r-dim T+dim Z^1(P,U)). GL_d precomposition is free because U faithful, with stabilizer of an onto action label of valuation c-binom(j,2). Applying (6) gives the exact orbit valuation

    r-h-w-delta+v+c-binom(j,2)+v_p(A_D)+e0-z.            (7)

For j=0 we get >=r-floor(r/n)+c; for j=1,2 use the basic affine budget and B_D>=c+1, giving at least that same bound. Suppose j>=3. The crucial refinement is to use the TRUE rank budget

    u+w+h <= r-z,

not simply r. The sharp affine residue theorem for h=0, or the diagonal-code paired theorem for h>0, gives

    h+w+delta-v <= floor((r-z+Q_D)/n).                 (8)

Indeed the basic affine bound is floor((r-z)/n)+1; equality forces the appropriate top residue, and Q_D is the larger permitted window if a repeated identical shape can occur. These lemmas are about the module T0/U and the action-label space, independent of source multiplicities. If z>m_D, then e0>=z-m_D, and replacing z by m_D in the rank budget weakens the bound but can only decrease the lower valuation. If z<=m_D, e0>=0. Uniformly set z'=min(z,m_D): by (7)-(8) the valuation is at least

    r-floor((r-z'+Q_D)/n)+c-binom(j,2)+v_p(A_D)-z'.     (9)

As an integer function of z' this is nonincreasing: increasing z' by one decreases the last term by one, while the floor can decrease by at most one. Replacing z' by m_D (even if infeasible as an actual rank, which merely weakens the bound) gives exactly the D term of F_lo. Taking the minimum proves the lower half of (2). The correction Q_D-m_D is important: the extra centralizer dimensions cannot be paid twice, once in rank and again in epi valuation. All arguments apply also to arbitrary N0, whose contribution paid the trivial centralizer part via e0.

## 4. General cyclic-profile witness upper envelope

Even for nonuniform shapes, the cyclic subheight expansion works using exact epi weights rather than nested counts. At a prime choose a cyclic target slot of height h. Put S_i(h)=sum_a min(g_{i,a},h). A matching source type contributes q^{S_i(h)} equivariant maps; a trivial label contributes q^{T(h)} from N0, with T(h) defined by its ordinary cyclic source lengths; a nonmatching nonzero label contributes one. The P-part lifts contribute q^h for a nonzero label and one for zero by coprime averaging. Normalize by q^{T(h)}, a p-unit. The factor per slot is

    [1+(q^{h-T(h)}-1)1_{gamma!=0}]
    [1+sum_i (q^{S_i(h)}-1)1_{gamma in orbit(chi_i)}].    (10)

The first coefficient has valuation >=1 if nonzero. By (5), or by counting maps into the unique maximal submodule of the cyclic target,

    q^{S_i(h)}-1 = sum_{a=1}^h E_i(a),
    E_i(a)=q^{S_i(a)}-q^{S_i(a-1)}=Epi(V_i,O/(ell^a)).  (11)

Thus the entire cyclic-height witness proof carries over with the weighted injection sum A_D. For clarity: expand over R (nonzero-label requirements), I (matching requirements), and subheight a_t<=h_t for t in I. On invertible sigma:P->P the untwisted label tuples for I must be independent, or the coefficient vanishes. Given independent I rows, summing over sigma and injective compatible source choices gives F_|I| times product f_ell times A_{D'}, where D' is the subheight profile on I. Therefore the term before the cocycle fiber and qualifying parameter count has valuation >=B_{D'}+|R|, exactly B_{D'} when R empty. For empty I take B_empty=c.

If b=min nonempty cyclic B_D<c, choose regular witness at rank Ln (L>b) with minimizing D of least size j, then least total height. Proper nonempty I or full smaller subheight has strictly larger cost; empty I costs c. Thus full I, original heights, R empty is the unique leading term of valuation b. Common faithful cocycle fiber p^(Ln-L) realizes Ln-L+b. If b>=c pure p-group regular witness suffices for the upper endpoint. If no minimizing profile has b<=c, the whole F_hi is just full correction.

Otherwise for the top endpoint choose cyclic D with B_D=b maximizing Q_D, then least total height. Proper nonempty I has higher cost, since a smaller j minimizing would give larger Q (Q_sym(j-1)>Q_pair(j) in binary). A full smaller subheight can tie only at a strictly smaller window. For odd p or a nonpaired binary profile no such tie is possible. Symmetric witness: full-rank parameter count a p-unit, total parameter count p^d, so empty I=R term strictly higher even if b=c. All proper I, smaller subheight and nonempty R terms higher. Common fiber p^(r0-L-1) at r0=(L+1)n-Q_D gives lower endpoint r0-L+b-1.

If binary D has an identical pair (ell,h), use the one-switch paired witness. Swapping the pair slots preserves (10)-(11) and permutes expansion terms; fixed terms have even qualifying parameter counts by free translation of the pair difference covector, moved terms have equal values and double. Hence aggregate valuations >=B_{D'}+|R|+1. A tied proper full subheight profile must have strictly smaller Q_D, hence no identical pair, so the chosen pair subheights differ. Its term is moved by the swap AND its full-rank parameter count has valuation one, giving extra factor two beyond the ordinary paired bound. The original full-height term is fixed and has exactly valuation b+1; empty I=R has c+d>b+1, and all other aggregates strictly higher. Common fiber p^(r0-L-2) again realizes r0-L+b-1. Thus the cyclic-height proof needs no uniformity or single cyclic source assumptions; (11) is enough.

Noninvertible sigma contributes multiples of p^dim M by Section 3: take E=M in the witness and the induced action on U is through sigma, hence nonfaithful. This preserved subset is bounded by the same orbit argument and cannot cancel the strict faithful saving. Rank-one padding factors coprime to p and the source kernel have rank and valuation one. They realize every plateau and pad the endpoints to every residue. Consequently F_hi(r) is attained for all ranks, proving (2).

## 5. Evidence and next obstruction

The new bound is not merely the earlier scalar lower bound: it uses the full p-adic weighted assignment sum, surplus-shifted residue budget, and actual primary quotient shape. The exact criterion (3) is finite and handles many nonuniform mixed-shape instances. The included [diagnostic and solver](../sims/check_weighted_profiles27.py) enumerates 180 seeded random configurations, with 175 matching envelope pairs, 5 genuine bound gaps, and 57 mixed nonuniform examples with matching nonzero saving windows. It checks 39 regular, 79 symmetric and 3 paired exact faithful-coefficient calculations. Examples above are evaluated exactly; finite tests do not establish the analytic group-theoretic bounds. In the p=3 multiplicity (1,1,2) case, an additional centralizer direction can lower the normalized epi cost, so a complete solution requires either a new noncyclic witness or a proof of cancellation between action-subgroup orbits. A simple attempt with a freely varying extra diagonal label in a cyclic top witness has three equal-label choices and cancels modulo 3; restricting that label costs module rank/fiber, so the obstruction is real for this proof strategy. Dependent characters remain outside scope. Independent review and external novelty assessment pending.

[Lean arithmetic](../sims/WeightedProfiles27.lean) checks six signed-floor and valuation declarations, three numerical examples, standard axioms only.
