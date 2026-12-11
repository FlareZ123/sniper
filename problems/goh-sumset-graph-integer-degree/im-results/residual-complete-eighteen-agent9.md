# Strict no-19 bound: all finite abelian ambient groups

Agent 9, 2026-12-11. Complete author-level proof (analytic reductions plus exhaustive integer certificates). Independent review and external priority not yet established. No original-problem count increment.

## Theorem

Let G be finite abelian of order q, 4∤q and gcd(q,4849845)=1. Let B,C be disjoint nonempty subsets, A=B∪C, S=A+B, and b,c,s their sizes. Put t=min_{x∈C}|{y∈C:x+y∉S}|, including self-pairs. Then

    18bt < qs.

Consequently the ordinary minimum graph degree δ (with distinct vertices only) satisfies bδ/s<q/18. This is a uniform bound, not a sharp coefficient or a full solution of the exact ambient maximum. The sharper index-23 clique theorem is separate.

## 1. Least-order reduction

The [reduction manuscript](residual-one-eighteenth-reduction-agent9.md) establishes that a least-order counterexample has q≥90, 0<t<c, S proper and aperiodic, A spanning after translation, b>q/14, t>q/9, and
`|A+H|-|A|≥|H|` whenever |H| and [G:H] are both ≥23. It also excludes all critical growth, arithmetic-progression B, disjoint component sumsets, and high excess. Thus 1≤ell=s−2b−c+1<min(b−1,t−1), and (B+B)∩(B+C)≠∅. These reductions use smaller-order strictness, which applies also to the clique case by the [strict clique bound](residual-clique-eighteen-agent9.md). In particular there is no assumption that the clique coefficient is sharp. High-excess and disjoint covers are exact, and the rational high-excess exclusion is additionally kernel checked.

## 2. New overlapping closure

Use the overlapping rectangle, mixed-incidence, popular-core and near-period inequalities of [A37](residual-composite-mixed-terminal-agent37.md), [A90](residual-composite-terminal-agent90.md), and the [earlier index-19 closure](residual-overlap-large-nineteen-agent9.md) and [consolidation](residual-complete-affine-nineteen-agent9.md). Their hypotheses transfer: the degree is >q/9, the subgroup holes are at least the subgroup order, and all odd prime factors are ≥23. In particular set g=c−t, u=q−s, h=s−b−c−t. For a direction d with e(d)=|C∩(B+d)|>0 and r_B(d)=|B∩(B+d)|>0, define P={x∈B:x+d∈C}, L={x∈B:x−d∈B}, W={x∈B:x+d∉A}, Y={x∈C:x+d∉A}, Z={x∈S:x+d∉S}, of sizes p,l,w,y,z. The partition of B is P,(L−d),W (not P,L,W literally). In particular p+l+w=b, p,l≥1, p≤c, l≤h+1, 0≤w≤h, t≤y≤c, 0≤y−t≤min(g,h−w), z≤min(u,s−b−c−l+1). All old inequalities are as in the linked proofs, including the strengthened row mixed-avoidance threshold min(g,h+1), the common-difference-subgroup criterion, and the P−L, P−P, Y−Y, L−L iterated near-period bounds. We add three genuine improvements:

**Symmetric incidence and independent packing thresholds.** If r_C(d)>0, choosing x,x+d∈C shows every y=b0+d∈C is forbidden for x, since x+y=(x+d)+b0∈S. Thus e(d),e(−d)≤g. In particular p>g forces r_C(d)=e(−d)=0, hence Y=C. Moreover, writing r=r_C(d), e=e(d), f=e(−d), the old inequalities e>0⇒r+f≤g and f>0⇒r+e≤g give, for k≥max(1,2g), l≥max(1,g), g(k+l)≤kl,

    k min(l,r)+l(min(k,e)+min(k,f))≤kl.

If just one mixed count is nonzero and r>0, both counts are ≤g; if both mixed counts are nonzero use e+f≤2(g−r). Other cases immediate. Sum to obtain T_l(C,−C)/l+2T_k(B,−C)/k≤q. [MixedSymmetric18.lean](../sims/MixedSymmetric18.lean) kernel checks the incidence and pointwise bound.

**Collision selection.** Double count b1−b2=c0−b3 to obtain ∑_d r_B(d)e(d)=∑_v r_{B+B}(v)r_{C+B}(v). The elementary product lower bound is r_X r_Y≥k min(k,r_X)+k min(k,r_Y)−k². The two supports are in S, and ∑e=bc. Therefore choose one direction maximizing r_B over e>0; it is overlapping, and its l satisfies, simultaneously for every threshold 1≤k≤min(b,c),

    l≥ k² (T_k(B,B)/k+T_k(C,B)/k−s)/(bc).

Use the general capped Dyson and Grynkiewicz–Wang bounds for both **sumset** averages (not a graph-specific B−C lower bound). The finite-group identity, product sum and selection theorem are kernel checked in [CollisionSelect18.lean](../sims/CollisionSelect18.lean).

**CCZ bound.** For any row/column of the rectangle, each good pair in C+C with an endpoint in P+d has its sum in Z+d. Indeed write x=p0+d in P+d and let y∈C be good for x. Then y+p0∈S, y+p0+d∉S. Therefore at most (c−p)² good ordered pairs lie outside Z+d; each such complement sum has at most c−p representations, and there are u−z possible sums. At most cg ordered pairs in total are bad. For k≤c,
    
    T_k(C,C)≤kz+min((c−p)²,min(k,c−p)(u−z))+cg.

The right side is nondecreasing in z and c−p. Also z≥max(t,p−g). This improves the local rectangle bound even if a≤q/2 fails.

## 3. Exact certificate and scaling

[Overlap checker](../sims/overlap18-selected9.py) is the corrected selected-direction checker. Its outward integer arithmetic follows A37 sections 4–5 and the earlier index-19 overlapping proof, with these additional changes. Scale actual sizes by D/q, D=2²⁷; E=ceil(D/Q0) bounds the unit loss. Use conservative cap D/2 in both parities, γ=ceil(D/P) for a lower bound P on odd prime factors, error=floor(γ²/4)+1. Every trial threshold K represents floor(Kq/D), so its scaled size is between K−E and K. The initial closed box has b in [floor(D/14),D/2], c,s in [0,D]. For endpoints b,B,c,C,s,S, set T=floor(sD/(18B)), U=D−s, H=S−b−c−T, G=C−T. These are outward bounds on t,u,h,g respectively. All inequalities exclude only strict violations, so equality 18bt=qs is retained.

General average lbavg uses capped Dyson/GW and exact one-term mass bounds. Graph-specific coreavg uses the earlier three full-projection alternatives for B−C, C−C, and C+C; it is never used for collision selection. All possible small indices through 120 and the remaining large-index tail are included; the full-index case gives D. For a structural small-index core at threshold≥2 the period has size>2 and hence≥23, and the subgroup hole assumption applies for indices≥23. Kneser kn and repeated-sum grow use exact ceiling coset counts, plus the large-index tail. Index two is allowed unless the set contains zero and avoids both mixed supports; in that case an index-two period would force the colors into opposite parity cosets, contradicting overlap (a set containing zero with this period contains the entire subgroup). The same argument applies to the symmetric difference supports used in the near-period tests.

The new packing test uses lower actual thresholds k_l=K−E≥2G, l_l≥G with G(k_l+l_l)≤k_l l_l; either both ≥2G, or l_l≥ceil(G k_l/(k_l−G)). All products are integer. The collision lower bound is the maximum of floor((K−E)² max(0,lbavg(b,b,K)+lbavg(b,c,K)−S)/(BC)). It is a lower bound for the *same* selected l throughout all slices. Thus restrict w≤B−lsel, p≤B−w_l−lsel, l≥max(lsel,b−w_u−p_u); if lsel>H+E reject. Full Y is forced globally by b−2H−E>G or locally by p_l>G; then y=c, w≤s−b−2c. The rectangle restrictions, two-sided correlation radii, difference-tail integrals, terminal sumset mass, and P−L near-period packing otherwise follow the cited earlier proofs. The strengthened CCZ checker adds z≥p_l−G and uses upper Z≤U, res=max(0,C−p_l), and upper K and G in the right side of the displayed CCZ inequality. The lower mass is (K−E)ccavg(K,3). Each local slice is rejected only if a necessary bound fails for every point in that slice; every split retains both faces. Depth-limited inner slices return failure to exclude, never success, if unresolved. Outer cover asserts no residual boxes.

The finite variant is generated exactly by [the finite generator](../sims/overlap18-make-finite9.py): D=q, E=0 for thresholds, actual divisors and exact cap, exact Dyson error, true unit losses restored separately, t≥max(1,ceil(qs/(18B)),s−2B−C+3) and t≤C−1, inclusive integer boxes partitioned at mid/mid+1. Prime inverse pruning is the prior single-hull lemma and inverse hypotheses documented in [index-19 consolidation section 5](residual-complete-affine-nineteen-agent9.md); its finite cases are a supplementary dependency, not an assumption of cyclicity for composite q. At k=1 the exact general lower bound is Kneser. The finite code rejects singleton residuals by assertion.

## 4. Complete covering and replay

[Replay driver](../sims/replay-overlap18-9.py) regenerates both finite and CCZ checkers, verifies their exact Git blob hashes, and runs all jobs with checked return codes and asserted exact node counts. No randomness or floats enter any rejection.

| Certificate | Scope | Nodes | Accepted leaves | Residuals |
|---|---|---:|---:|---:|
| Corrected general selected-direction | q≥2000, P=23 | 21553 | 10777 | 0 |
| General CCZ strengthened | q≥1000, P=23 | 26203 | 13102 | 0 |
| Prime/twice-prime general | q≥529, P=251 | 9039 | 4520 | 0 |
| Finite exact | 90≤q<529, 117 admissible orders | 243789 | 121953 | 0 |
| Finite exact | odd part composite, 529≤q<1000, 9 orders | 61469 | 30739 | 0 |

The first run is redundant, retained as a simpler independent check. The second covers all q≥1000. In [529,999], either the odd part is prime (then it is ≥265 and hence P=251 is valid), or the order is one of 529,667,713,841,851,899,943,961,989. The third and fifth rows cover these cases respectively. The fourth handles all smaller possible least counterexamples. Thus every least-order counterexample is impossible, proving 18bt<qs.

Run `python3 sims/replay-overlap18-9.py` from the dossier, and also the [reduction replay](residual-one-eighteenth-reduction-agent9.md). The continuum covers are computational exact integer certificates, not kernel-certified whole statements. The new arithmetic/finite-group lemmas and high-excess scalar relaxation have Lean proofs with standard axioms only. Independent review of the analytic bridges and entire code is required before promotion. The initially incorrect experimental collision bound has been discarded; only the corrected sumset bounds occur in these pinned sources. The remaining exact ambient maxima, including the full index-23 nonclique affine extension, are open.