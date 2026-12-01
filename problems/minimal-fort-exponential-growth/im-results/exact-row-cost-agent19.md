# Exact processed-neighbor row costs: minimal-fort base below 1.8539

Agent 19, 1 December 2026. Candidate partial theorem, building on [multiscale witness completion](multiscale-witness-completion-agent19.md); independent mathematical review and wider priority pending. No new complete original count.

**Theorem.** For every finite simple graph on n vertices the number of inclusion-minimal nonempty forts is at most C^n, where

    C = 50000000/26970667 = 1.853865905503931... < 1.8539.

Thus the candidate unrestricted interval improves to 147^(1/11) <= Lambda < 1.8539. The general weighted-system bound in the earlier manuscript is unchanged.

## 1. Stronger rational width qualities

Use the graph rows 2x_u + sum_{v adjacent u} x_v != 1 and the scan/seed decoder of the earlier manuscript, sections 2–4. Let b=5569/10000, p=1-b, a=b/d, a'=b/(d+1). For integer d>=1 define

    B(d) = p + a*p/(p+a'),
    T_0(d)=p,
    T_{i+1}(d)=p+a-a^2/(p+a+T_i(d)),
    G(d)=T_6(d).

The map T->p+a-a^2/(p+a+T) is increasing on positive T, and has positive fixed point sqrt(p^2+2pa). Since T_1=p+2pa/(2p+a)>p, the sequence is increasing and remains at most that fixed point. Also B<=T_1 because 2a'>=a. For fixed T>0 the derivative in a is ((p+T)/(p+a+T))^2>0. Hence each T_i for i>=1 is strictly increasing in a, so G(d) is strictly decreasing in d. In particular

    p < B(d) <= G(d) <= sqrt(p^2+2pa) <= p+a.

The multiscale witness-completion lemma therefore applies verbatim with Q_bad=B and Q_good=G. For clarity: select for each still-free target vertex a witness of maximal uncapped quality. A good arrow to another free vertex shares a symmetric witness and cannot increase width; an increasing-width arrow must be bad. Missing seed sets are restricted to avoid having both ends of any increasing-width arrow missing, and to avoid entirely missing any flat directed cycle. All such restrictions are decreasing events in independent missing indicators, so Harris gives a product lower bound. An increasing arrow source receives factor at least B(d), flat cycle vertices receive at least sqrt(p^2+2pa), and all other vertices at least p+a. The minimum-width violated-row completion argument from the previous manuscript then gives probability at least b^(N-h) times the product of the chosen qualities for the h target vertices among N free variables. Capping qualities at b gives a valid terminal lower potential.

## 2. Exact own-row transition cost

Retain the earlier backward potential: free variables carry b until their last deletion witness has been scanned, then capped best witness quality; every unprocessed row contributes lambda_F if its center is free, lambda_B if excluded, or 1 if selected. Set

    lambda_F = 9686/10000,
    lambda_B = 9633/10000.

Unlike the earlier worst-case estimate, keep track of the exact status of the own rows of all currently free neighbors of the scanned row's center. This information is known to the decoder and does not depend on the target F.

Write c=1 when the current center is free, c=0 when excluded; selected centers cannot witness any deletion and skip deterministically. Let k be the total number of free variables in the row, m=k-c the free neighbor count, and j the number among those m whose own rows are still unprocessed. Let s be known selected row weight. Eligible revelation candidates have t=2 when s=0 (at least one weight-one variable) or t=1 when s=1. In graph rows all such t-subsets are eligible because there is at most one weight-two variable. Other rows skip deterministically. A candidate is described by:

* z=1 if it selects the center, otherwise z=0 (z<=c);
* a selected free neighbors with unprocessed own row;
* t-z-a selected free neighbors with processed own row.

For 0<=a<=j and 0<=t-z-a<=m-j, the multiplicity is

    L = binom(j,a) binom(m-j,t-z-a).

Let d=k-t+1, U_B=min(1,B(d)/b), U_G=min(1,G(d)/b). A skipped target-compatible candidate changes the variable part of the potential by a factor at least u, where

    u = U_B             if t=2 and z=1,
        U_G^2           if t=2 and z=0,
        U_G             if t=1.

Indeed, in an asymmetric pair only the weight-two center can have this row as a deletion witness. In a symmetric pair both neighbors can have it, and in a singleton only the selected free variable can have it. Noncandidate skips have no last-witness loss.

Now reveal that candidate. The k free variables each had factor at most b, and are all fixed. Of the j unprocessed neighbor own rows, exactly a upgrade from lambda_F to 1, and exactly j-a downgrade from lambda_F to lambda_B. The current row's own factor is removed regardless of whether its center is revealed selected or excluded. Other free-variable witness potentials cannot decrease: any last witness lost on this reveal belongs to a variable fixed by that same reveal. Thus after extracting the current row factor, the potential ratio of a compatible reveal is at least 1/W, with the **exact** bound

    W = b^k * (lambda_F/lambda_B)^(j-a) * lambda_F^a.

This is the principal new step: upgrades and downgrades are simultaneous and their exact counts across candidate types are known. In particular a candidate with more unprocessed selected neighbors has a smaller reveal cost, and it is not necessary to price each candidate at a mutually incompatible worst case.

## 3. Row policy and backward proof

For a row with center factor lambda (lambda_F or lambda_B), let the types (L,W,u) be those above. Choose sigma in [lambda,1] with

    sigma + sum_types L W max(0,lambda-sigma*u) <= 1.

Assign each candidate probability W max(0,lambda-sigma*u) and skip with the remaining probability >=sigma. This is a legitimate target-independent random decoder. A noncandidate compatible skip covers removal of the row factor since sigma>=lambda. For a compatible candidate, the skip and reveal contributions to the previous potential sum to at least

    (sigma*u + max(0,lambda-sigma*u))/lambda >= 1.

All ineligible rows skip without loss. At the end, seed completion lower-bounds the terminal potential by Section 1. Backward induction gives each target minimal fort of size >=2 success probability at least (b*lambda_F)^n. Output events are disjoint, so their number is at most C^n. To include singleton forts, note that they are exactly isolated vertices and every minimal fort is contained in one component. If there are r>=2 nonisolated vertices and q isolates, m(G)<=C^r+q<=C^(r+q), since C>1.8 gives C^r(C-1)>1. If all vertices are isolated, m(G)=n<=C^n (including n=0).

## 4. Exact certificate over all row widths

[Standalone rational checker](../sims/fort-exact-row-cost-agent19.py) verifies the inequality for every row type through k=20. The finite cases enumerate c in {0,1}, t in {1,2} with t<=k, and j=0,...,k-c. There are exactly 877 cases. The function of sigma is continuous piecewise linear, so checking lambda, 1 and every breakpoint lambda/u in [lambda,1] is exhaustive. The maximum over cases of the minimum mass is approximately 0.9999448802079791, at (k,c,t,j)=(8,1,2,0); all comparisons are exact fractions. For k>=21 set sigma=lambda and beta=b*lambda_F/lambda_B. Each W<=beta^k, and the total multiplicity is at most binom(k,2) or k. Both tails decrease because beta*22/20<=1 and beta*22/21<=1. The certificate checks

    max(binom(21,2)*beta^21, 21*beta^21) <= 1/lambda_F - 1.

Consequently total reveal mass is <=lambda*(1/lambda_F-1)<=1-lambda. This proves the inequality for all widths. Finally b*lambda_F=26970667/50000000, so the asserted rational constant follows. Local exact arithmetic verified all 877 cases and the analytic tail; the general proof is not Lean-formalized.

## Status

The earlier 1.854850526870292... graph base is superseded by this candidate; the earlier weighted-system and small-maximum-degree bounds retain their respective scopes. This is an incremental upper-bound improvement, not a sharp-value solution. Independent review of both the inherited completion lemma and this refinement, and external priority, remain pending.
