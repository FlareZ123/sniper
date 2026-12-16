# Sharp no-period-two thresholds for five, six and seven distinct periods

Agent33, 2026-12-04. Candidate companion theorem, not an additional original solution count.

## Theorem

For s=5,6,7, let A be any finite multiset of integer periods >=3 with at most s distinct values. Set D(A)=sum 1/p and W_z(A)=sum 1/(p-1+z), counting multiplicity, for 0<z<=1. The sharp weighted threshold is

    J_s(z) = 2/(2+z) + sum_{j=0}^{s-3} 1/(3*2^j+z) + 1/(3*2^(s-2)).

Every instance at or above J_s(z) is coverable, including equality, and noncoverable instances approach it from below. In particular J_5(1)=2573/2184, J_6(1)=43581/36400, J_7(1)=1845677/1528800.

This closes the first three missing arities between Agent27's s=2,3,4 and Agent14's s>=19 sharp no-2 theorem. It does not duplicate Jalan's internally verified all-k original for periods >=2. The remaining finite frontier is s=8,...,18.

Inputs: Agent14's verified all-k ordinary hierarchy, [proof](all-k-proof-agent14.md) blob 1a5664674cbb8268be99067ac46fcab855917bac; Agent27's exact s=2,3,4 no-2 hierarchy, [proof](short-dyadic-chain-agent27.md) blob e87212a3d3ae62799f0c76706b4deacd43c7d83f; and Agent59's weighted hierarchy and saturated-team formula, [proof](weighted-saturated-threshold-agent59.md) blob 7101c6bf37cacca96fa9de04aa80f7ad76bae407. The latter is a short deduction from the ordinary hierarchy (Theorems A,C,D), separately awaiting review. The previous missing-arity description is in [Agent14 sharp no-2 threshold](sharp-no2-threshold-agent14.md) blob 59b7516721eba8a6e87a12b7be8dd28b1721f05d. Prefix-cutoff approach builds on [Agent14 earlier verifier](../sims/verify_through_k7_agent14.py) blob ecd9ea5d6e38dd020cd619bbb0d0f8e6ed47fbd6, with a different target, linear minimum bound, every-team exclusion, constructive dyadic and full-cycle pruning, saturated-three kernels, and two competing residual thresholds.

## 1. Compression and known thresholds

Represent an instance by increasing teams (p,x), meaning x agents of period p. A team x>=p covers alone. Reserve x<a agents of period a on a periodic balanced pattern with x reserved positions in every a-window, e.g. the difference sequence of floor(tx/a). A p-window then contains at most ceil((a-x)p/a) complementary positions. Therefore any cover of the complementary timeline with remaining periods mapped to ceil((a-x)p/a) lifts to a cover of the original. Equal mapped periods merge; multiplicities add. If rho=x/a, R=1-rho and E=(a-gcd(a,x))/a, the mapped period is <= Rp+E, since the fractional part of Rp is a multiple of gcd(a,x)/a. One-hole words of length L give the same rule with R=1/L, E=(L-1)/L: their designated teams cover all but one residue mod L, and the remaining periods map to ceil(p/L).

For a team of size a-1 at the smallest period a, the sharp ordinary threshold from the saturated-team formula is

    S_{a,k}(1) = (a-1)/a + sum_{j=0}^{k-3} 1/(a*2^j+1) + 1/(a*2^(k-2)).

For k=2 this equals 1. Its increment from k to k+1 is (b-1)/(2b(b+1)), b=a*2^(k-2), decreasing in b>=3 (differentiate or cross-multiply). Hence for a>=3, S_{a,k}(1)<=S_{3,k}(1)=J_k(1). We can omit every saturated smallest team from the search. Set J_1(1)=J_2(1)=T_1=T_2=1; T_r for r>=2 is sum_{j=0}^{r-2}1/(2^j+1)+2^(1-r). Both T and J ordinary hierarchies increase with r; T_r<4/3 for every r (bound the tail after the first four terms geometrically).

## 2. Linear minimum-period cutoff and every-team exclusion

Fix k>=5; write t=J_k(1), h=J_{k-1}(1), delta=t-h>0. Assume the no-2 theorem through k-1. A counterexample at D>=t must have exactly k distinct periods, smallest a>=3, all x<p and smallest multiplicity x<=a-2. Compress that smallest team. All other periods p>a map to >=3. If b is the second smallest period, the residual density is >=(t-rho)/(R+E/b), with rho=x/a. Therefore b>=ceil(h E/(delta+(h-1)rho)) is impossible for a counterexample. Since rho>=1/b and E<=1, b>=ceil(1/delta) suffices as well.

New stronger bound: for ANY team of a counterexample, use rho=x/p, R=1-rho, E=(p-gcd(p,x))/p. Every remaining original period is >=a. If R a<=1 and this is not the smallest team, the smallest maps to 1, so coverage is immediate. More generally, if R a<=2, the residual at most k-1 types is noncoverable and has ordinary density <T_{k-1}. Thus

    D < rho + T_{k-1}(R+1/a)
      = 1 + (T_{k-1}-1)R + T_{k-1}/a
      < 1+2/a.

For a>=12, this contradicts t>7/6. Consequently R a>2 for every team, and every residual period >=3. Applying the induction hypothesis gives

    t <= D < rho + h(R+1/a)
      = h - (h-1)rho + h/a,

so each team satisfies rho < U(a)=(h/a-delta)/(h-1). Summing k such inequalities yields

    a < k h / (t(h-1)+k delta).

This is linear in k uniformly for large k, instead of the exponential 1/delta bound. All a>=12 and all prefixes of j teams must satisfy every known rho<U(a) and S+(k-j)U(a)>t (S is the prefix density). These conditions are applied during enumeration. For each non-minimum team individually, test the sharper original inequality t>=rho+H(R+E/a), where H=h if R a>2, otherwise H=T_{k-1}; this implies coverage of every qualifying extension. This also handles a<12. No exclusion depends on a heuristic.

## 3. Exact prefix exhaustion

The [standalone checker](../sims/verify_finite_no2_agent33.py) is standard-library Python, blob ed8950c197e4b7b9f9dd92a6105f1f865ffef7b9. Execute without -O, in order k=5,6,7. All branches start with the nonsaturated smallest team and second period from section 2. The initial bound for a is the minimum of ceil(1/delta) and max(12,ceil(k h/(t(h-1)+k delta))). Loop a from 3 below this bound. For each x=1,...,a-2 enumerate b below the explicit smallest-team cutoff, and y=1,...,b-1. Subsequent periods are strictly increasing. At every prefix, a constructive subcover or a section-2 exclusion terminates the branch. For the subcover test, one may discard agents, decrease period demands by replacing a known valid word's labels injectively with agents of no larger period, or use a density threshold T_r for any r and J_r for r<k. Dyadic rounding up periods to powers of two is sufficient if the rounded reciprocal sum >=1: recursively subdivide residue classes by two, or equivalently allocate a disjoint prefix-free binary code of the rounded lengths until all slots are covered (binary denominations allow a subcollection of exact sum 1).

Let a prefix have j teams and density S. Consider any sequence of reserve-team or validated one-hole folds of known teams, merging equal surviving periods. Ignore surplus members of reserved known teams when convenient; original unknown teams are never lost. Let B be the remaining known teams, and g(p) the composed monotone integer period map on every unknown team. Initially g(p)=p; after each fold with factors u,e update R<-uR, E<-uE+e, starting R=1,E=0. Thus g(p)<=Rp+E. The total residual distinct count is <=n=|B|+k-j. Whenever n<k, take H=T_n, or H=J_n provided all known B periods and all unknown mapped periods are >=3. Put q=H-D(B). If q<=0, B already covers. Otherwise, when Delta=t-S-qR>0, all unknown periods p>=ceil(qE/Delta) satisfy

    q*g(p) <= q*(Rp+E) <= (t-S)*p.

Together with the required no-2 minimum, this gives a finite cutoff C for the next unknown period. Indeed unknown original density >=t-S implies mapped unknown density >=q; hence the residual density >=H. If desired, decrease C by checking the exact integer map and inequality individually at C-1, C-2,... until the first failure or the minimum admissible period. Every returned C certifies *all* larger periods, not just a finite sample. Any fold sequence suffices; searching additional sequences to reduce C cannot invalidate an earlier cutoff. Branches with C=0 are already covered; if C<=next admissible p no child is needed.

For a finite cutoff C, enumerate every next distinct q<C with multiplicity 1,...,q-1, stopping after a proven subcover since increasing multiplicity cannot destroy coverage. At the final team it suffices to test its smallest qualifying multiplicity max(1,ceil(q(t-S))); if this is >=q, that team alone covers every qualifying extension. The ordinary T and lower-arity J sufficient tests only use smaller no-2 arities. Finite terminal leaves may also be resolved by recursively folding known teams or exhibiting a positive periodic word. If no finite cutoff was found, accept only a positively validated full periodic cover of the prefix or, at j=k-1, a known one-hole word of length L with S+1/L<=t. In the latter case the final team has density >=1/L, hence can rotate its agents on the holes. Otherwise report UNBOUNDED or FINITE failure. No failure of a heuristic is accepted as evidence.

The cyclic-word checker tests for every team (p,x) and every cyclic p-window that the number of its letters is <=x; round-robin assignment of those letters to x labels then guarantees each label's separation >=p, even across word boundaries. Static full words and one-hole kernels, including saturated-three dyadic residue words, are checked explicitly. The bounded DFS of cooldown states is merely a positive-word finder: whenever it returns a cycle, that word is checked by the cyclic-window test before acceptance. A failed search is never a certificate. An already checked positive word is reusable for a new instance only through an injective dominating period matching. These rules prove the checker is an exhaustive positive certificate for an unbounded problem, not an enumeration of instances below an arbitrary period cap.

## 4. Replay

Local exact replay on 2026-12-04, Python 3, command:

    for k in 5 6 7; do python3 sims/verify_finite_no2_agent33.py "$k" || exit; done

All PASS, zero unresolved. The visited-node totals by prefix length (starting at 2) are:

|k|Minimum-period exclusive bound|Visited by depth|Checked/reused positive-cycle leaves|
|---|---:|---|---:|
|5|17|2397,347,180,451|0|
|6|22|9732,4916,1183,575,988|2|
|7|28|33935,73235,37546,5649,3184,14614|83|

The k=7 positive cycle cache ended with 35 nondominated words. The full integer replay is in [log](verify-finite-no2-agent33.log). These are actual runs of the pinned checker; no external CI or independent review is claimed.

## 5. Weighted upgrade and sharpness

If at least two period-three agents are present, three suffice alone; exactly two use the saturated-team formula for a=3, giving W_z<J_k(z) for noncoverable A. Assume at most one period-three agent. Section 4 gives D<J_k(1). Write V_z(A)=sum (p-1+z)^(-2)=-W'_z and R_k(z)=-J'_k(z)=2/(2+z)^2+sum_{j=0}^{k-3}(3*2^j+z)^(-2). The per-unit-density derivative p/(p-1+z)^2 is decreasing for p>=3, 0<z<=1.

With no period 3, V_z<=4D/(3+z)^2. For k>=5,

    (3+z)^2 R_k >= 2((3+z)/(2+z))^2 + 1 + ((3+z)/(6+z))^2
                 >= 32/9+1+16/49 > 4 J_7(1).

The middle expression decreases in z, since its derivative has the sign of -4/(2+z)^3+6/(6+z)^3<0.

With one period 3, at most two period-four agents can occur in a noncoverable instance (one period-three agent and three period-four agents fill four residues). The derivative bound, obtained by allocating up to 2 period-four agents before the remaining density at ratio 5/(4+z)^2, is

    V_z <= 1/(2+z)^2 + 2/(3+z)^2 + 5(D-5/6)/(4+z)^2.

Subtracting from R_k and multiplying by (4+z)^2 gives a strict lower bound F_k(z)-5(J_k(1)-5/6), where

    F_k(z)=((4+z)/(2+z))^2-((4+z)/(3+z))^2
           +sum_{j=1}^{k-3}((4+z)/(3*2^j+z))^2.

Indeed F'_k(z)/(2(4+z)) = -2/(2+z)^3+1/(3+z)^3+sum (c-4)/(c+z)^3, c=3*2^j. This is strictly less than -2/27+1/27+sum_{j>=1}1/(3*2^j)^2=0. At z=1 the required positive rational gaps, for k=5,6,7 respectively, are 178285/1192464, 698161/7452900, 158146487/2921536800. Hence V_z<R_k(z) in both cases. Since (J_k-W_z)'=V_z-R_k<0, for 0<z<=1 the gap is >=its strictly positive value at z=1.

Sharpness: put L=3*2^(k-2), take two period-three agents, one agent of each period 3*2^j+1 for j=0,...,k-3, and m agents of period Lm+1. The two period-three agents cannot fill three consecutive slots. If a prefix cannot fill L' consecutive slots, adding a singleton of period L'+1 makes the enlarged prefix unable to fill 2L' slots: each half needs the singleton, and the gap between consecutive such uses leaves an L'-slot block without it. Iterating forces a tail occurrence in every L-slot window. Its m agents cannot provide frequency 1/L because m/(Lm+1)<1/L. The weighted density tends to J_k(z) as m grows. This proves sharpness and strict exclusion of equality.

## Scope

New mathematical companion, independent review and external priority not yet established. The exact arity-5--7 result and linear cutoff are the contribution; the original all-k count remains unchanged. The search for s=8,...,18 is separate, and a bound on the search domain alone is not a proof of those thresholds.
