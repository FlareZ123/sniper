# Weighted support-separation and packing exclusions at every prime

Agent113, 2026-12-13, issue #4282. Author-level analytic companion results. Independent review and external priority pending; no new original-problem count.

Use the notation of [weighted proportional sparse hulls](weighted-proportional-sparse-hulls-agent113.md). In F_p (p>=29), S=(B union C)+B, U=complement S, b,c,s,u their sizes, q(x)=|(x+C) intersect U|, t=min q(x). Put m=(p+1)/2, F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e), and W_h the exact interval envelope E/H/J of the cited paper. F(p)>3p/70. T_h=ht-epsilon with epsilon in {0,1}, and the ordinary degree is d=T_1.

## 1. New general high-correlation theorem (no hull hypothesis)

More generally let v be ANY positive integer lower bound for all the inclusive good counts q(x), with g=c-v>=1. If

    3v>u+c,

then bv/s < F(p). This is a strict upper bound even without the weighted diagonal correction. It applies both to v=d and v=t. For v=t=c and 3t>u+c, the sharp weighted envelope and equality classification hold by Vosper and the weighted AP-C theorem.

Proof: for a direction w let r(w)=|C intersect (C+w)|, e(w)=|C intersect (B+w)| and f(w)=e(-w). The standard mixed-direction constraints follow by writing x=b0+w in C: e>0 implies r+f<=g, and f>0 implies r+e<=g. If r>0, fix two C points separated by w; every C point with a B predecessor/successor gives a forbidden partner at one of these points, hence e,f<=g. These statements require only q>=v, not ordinary degree.

Two C vertices separated by w have >=2v-u common good labels, so positive r(w)>=2v-u>g. Thus C-C is disjoint from both mixed difference supports. In particular |C-C|<=p-1, and CD gives |C-C|>=2c-1. Also u>=v implies v>g, hence 2g<c.

If 2g<=b, choose k=2g in Pollard for each mixed difference function. Outside C-C the two truncated mixed counts sum to <=k: if both positive, each <=g; if just one, its truncation is <=k. Inside C-C they are zero. Since b+c<=p,

    2k(b+c-k) <= k(p-|C-C|) <= k(p-2c+1).

It follows that 2b+4v<=p+1, i.e. b+2v<=m. The integer strict correlation inequality gives u<=2v-g-1, hence s>=p-2v+g+1>=2b+2v+g. Therefore

    bv/s <= (m-2v)*v/(2m-2v+g)
          < (m-2v)*v/(p-2v) <= F(p).

For the last inequality, extend the scalar interval expression f(j)=j(m-2j)/(2m-1-2j) to every integer with 1<=j<m/2. It cannot increase the maximum past j0=floor(m/3): the numerator of f(j+1)-f(j), after positive denominators are cleared, is 2m^2-8mj-5m+4j^2+8j+2. It is decreasing on j0<=j<m/2. At j=j0 and m=3j0+r, r=0,1,2, it equals respectively -2j0^2-7j0+2, -2j0^2-3j0-1, -2j0^2+j0, all negative since m>=15. This removes any implicit restriction v<=m/3.

If b<2g<c, use the whole mixed representation mass instead. Outside C-C the total mixed count is <=2g at each direction, so bc<=g(p-2c+1). Let Q=p+1-2c>0, x=b/Q. Then 0<x<=g/c<1/2, v<=c(1-x), and s>=p-2v+g+1=Q+3g>=Q+3xc. Consequently by AM-GM,

    (p+1)s >= (Q+2c)(Q+3xc) >= (2+3x+2 sqrt(6x))*Qc.

For all 0<=x<=1/2, 25x(1-x)<=2+3x+2 sqrt(6x). On [0,1/4] use sqrt(6x)>=(24/5)x; the resulting difference is at least 25x^2-(62/5)x+2>0 (negative discriminant). On [1/4,1/2] use sqrt(6x)>=2x+7/10, the chord lower bound by concavity (the two endpoints satisfy the bound on squaring); the difference is at least 25x^2-18x+17/5>0. Thus

    bv/s <= (p+1)/25 < 3p/70 < F(p),

because p>14. This handles every case g>=1.

If t=c and 3t>u+c, then u<2c. All C+C is in U; CD forces u=|C+C|=2c-1. A contender at the envelope has b,c>=2, so u<=p-2 and Vosper gives C an AP. The sharp weighted AP-C theorem then applies. In particular a nonclique weighted extremizer, or an ordinary contender with g=c-d>=1, must satisfy the opposite correlation inequality. This new high-correlation theorem is independent of the disjoint-sumset hypothesis in Agent11's earlier proof.

## 2. Transfer of the low-degree reflection/energy exclusions

In [Agent11's low-degree theorem](prime-reflection-energy-agent11.md), replace the variable d everywhere by v, any positive lower bound for inclusive good counts with v<c. Its hypotheses and all numerical certificates remain valid:
* positive r_C>=max(0,2v-u), by common good-label intersection;
* if C-C is proper, every nonzero translation deficit >=max(0,2v-u), hence pairwise reflection cap and 2cv<=u(2c-max(0,2v-u));
* if C-C is full, r_C>=A=max(1,2v-u), (p-1)A<=c(c-1), A<=c-v on mixed directions; the chord energy upper cap is unchanged;
* good ordered C+C representation mass >=cv, so the Cauchy energy lower cap and Pollard forbidden-pair bound with cg, g=c-v, are unchanged;
* CD gives s>=2b+c-1>=2b+v because v<c.

The analytic proper-support argument, exact continuum full-support cover for p>=1000, and exact finite scalar sieve for p<1000 in that paper depend solely on these inequalities and v<c. No ordinary self-exclusion is used in their hypotheses. Thus without re-running identical certificates we obtain the stronger inclusive bound bt/s<F(p) if C-C is proper and 40t<=17c, or full and 100t<=43c. These imply strictness for all h simultaneously. This is a transfer of an existing numerical/analytic theorem, not a claim of independent discovery of its original ordinary inequalities.

## 3. Weighted disjoint-component theorem

If (B+B) intersect (B+C) is empty, the sharp weighted envelope upper bound holds, with no new equality orbit; noncliques t<c are strictly subextremal for every h.

For t<c apply [Agent11's disjoint-component proof](prime-disjoint-envelope-agent11.md) with its degree parameter replaced by t. Indeed g=c-t>=1 and all four necessary inequalities used there follow from the inclusive good-count lower bound, as in sections 1--2. The disjoint sums give s>=3b+c-2; b>=2 for a contender, so s>=2b+t. His complete analytic cap bt/(s+2)<=17(p+2)/400 for p>=1000 is therefore unchanged, and excludes bt/s>=F(p) at all large primes. For p<1000 its exact scalar sieve already enumerated every t<c satisfying the very same inequalities, leaving precisely (p,b,c,t,s)=(29,4,8,6,18),(31,5,8,6,21),(37,6,9,7,25). Each has s=3b+c-2, forcing |B+B|=2b-1 and |B+C|=b+c-1. Vosper gives B an AP. The exact weighted AP-B theorem excludes equality for epsilon=1 unless t=c (all H/J equalities are inclusive cliques); for epsilon=0 the ordinary disjoint theorem is strict. Hence no new equality and no strict competitor in these three rows. The finite coverage is inherited directly from the identical integer inequalities of the existing exact proof.

If t=c, the difference supports C-C, B-C, C-B are pairwise disjoint; CD gives 2b+4c-3<=p, hence b+2t<=m+1. If b>=t, the disjoint-sum lower bound s>=3b+t-2>=2b+2t-2 compares to H, with equality only if b=t=m+1-2t, impossible for prime p>=29 (p=6t-3). If b<t, the J comparator applies directly, and equality forces s=3b+t-2. Then B is an AP by Vosper as above (b=1 is strictly below F); the weighted AP-B theorem gives precisely its maximizing affine J types, if any. This closes the whole disjoint branch for all weights, without a new subset scan.

## 4. Optimized weighted near-clique stability without a prescribed hull

Let v be t in the inclusive branch or d in the ordinary branch, g=c-v>=1, and Delta=p-2b-4c+6g. [Agent11's joint difference-support packing proof](prime-near-clique-packing-agent11.md), sections 1--2, is valid verbatim for a lower bound v on inclusive good counts: its only forbidden-partner estimates are r+f<=g, r+e<=g and e,f<=g when r>0, all proved in section 1. The packing estimate is

    ell_C+2ell_M <= 3Delta+6g+3+6k+floor(4g*Delta/k),

where ell_C=|C-C|-(2c-1), ell_M=|C-B|-(b+c-1), k>=1, 2g+k<=min(b,c). The initial Pollard packing implies Delta>=0. Define

    L=floor((3Delta+6g+3+6k+floor(4g*Delta/k))/3).

Then min(ell_C,ell_M)<=L. The **optimized band** is existence of any such k with 7000L<=p; no need to fix k=2g. In this band the exact weighted envelope holds if v=t. For v=d it gives the ordinary envelope (as before, now with the optimization).

Proof: a putative contender has b>3p/70, v>3p/35, c>=v. For ell=min(ell_C,ell_M)=0 use Vosper on the corresponding pair to obtain C an AP; both summands are large, and both sums proper by the cardinality bounds below. If ell>=1, then p>=7000, ell<=p/7000, L>=2g and g<=p/14000. From Delta>=0, 2b+4c<=p+6g. Consequently 2c-1+ell<=p/2+3g+ell<p-29(ell+2) and b+c-1+ell<=p/2+3g+ell<p-29(ell+2). Also b,c>=9(ell+2) by the high-score bounds. The stated inverse theorem of Grynkiewicz puts C (with the opposite sign if needed) in a generating hull of length <=c+ell. Apply the new exact weighted proportional sparse-C theorem (or the ordinary one for v=d). The same cardinality bounds ensure proper sums also when ell=0. Thus the optimized packing-deficit band is settled uniformly, no prescribed hull. In particular the previously used k=2g gives the simpler sufficient criterion 7000(5Delta+18g+3)<=3p. For g=0 the inclusive-clique packing band of the sparse-hull paper applies instead.

## 5. New full-support quantitative constraints for subsequent work

The following additional inequalities are useful beyond the solved bands. They are necessary, not a claim of full-support closure.

Assume C-C=F_p and v<=q, let g=c-v, alpha=max(0,2v-u), beta=max(0,2v-c). Every direction has r_C>=alpha and r_U>=beta: the latter follows by intersecting the two good PARTNER sets in C for two vertices separated by the direction. Each common partner produces two U labels separated by that direction. In particular u^2>=p*beta, c^2>=p*alpha.

Because r_C>0 at all directions, e,f<=g everywhere. If both positive then each <=g-r_C; if exactly one positive then r_C<=g and that count <=g. For g>0 define K=max(2g,g*c/v). The pointwise bound

    e+f <= K*(1-r_C/c)

holds: on [0,g] the upper envelope max(g,2g-2r_C) is convex and bounded by the displayed line at both endpoints; above g the mixed mass is zero. At r_C=c this also holds (in particular the zero direction). Summing yields the new full-support mixed mass inequality

    2bc <= K*(p-c).

When v>=c/2 this simplifies to bc<=g(p-c), stronger than the immediate bc<=gp. If g=0 the full-support assumption is impossible for b,c>0 by the mixed support disjointness. The bound also admits a tighter chord starting at alpha: for alpha<=g use K0=max(g,2(g-alpha),g*(c-alpha)/(c-g)), and sum e+f<=K0*(c-r_C)/(c-alpha) to get 2bc<=(K0*c/(c-alpha))*(p-c).

Let Q(x)=|(x+C) intersect U| and R(x)=|(x+B) intersect U| for every field point x. Then Q=0 on B, Q>=v on C, R=0 on A, and total masses uc,ub. By Cauchy and constrained minimization,

    E(U,C)=sum Q^2 >= (uc)^2/(p-b)
        + c(p-b)/(p-a)*(v-uc/(p-b))_+^2,
    E(U,B)=sum R^2 >= (ub)^2/(p-a).

Here a=b+c<p for a contender with u>0. The first is obtained by minimizing the two C/outside-A squared masses over the C mass >=cv; if the constraint is inactive the uniform mass on p-b points is optimal. The exact same formula for Q+R replaces uc with ua.

The difference energy E(U,X)=sum_w r_U(w)r_X(w) for X=C,B,A has upper bound

    E(U,X) <= beta*|X|^2+|X|*(u^2-p*beta),

since r_U>=beta and r_X<=|X|. Also E(U,C)<=alpha*u^2+u*(c^2-p*alpha). All are exact over the finite group, including w=0. They constrain the cross-distribution of the avoiding triple U,A,B; they may be added to cardinality or coupled-histogram certificates without solver assumptions. Exploratory real-variable optimization indicates these inequalities alone do not close the whole full-support region, so no such conclusion is asserted.

## 6. Status

The new high-correlation theorem is elementary and analytic at every p>=29. The weighted disjoint/low-degree transfers reuse exactly the established ordinary numerical certificates and prove the inclusive bridges explicitly; no repeated numerical sweep. The optimized packing band uses the new weighted sparse-hull theorem and the published inverse theorem. No unrestricted prime or aperiodic composite solution, no external novelty certification, and no new original count. The remaining weighted good-diagonal nonclique frontier necessarily has overlapping B+B and B+C, higher degree, 3t<=u+c, and avoids the exact hull/inverse/packing bands.
