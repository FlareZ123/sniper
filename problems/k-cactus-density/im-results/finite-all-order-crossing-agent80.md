# Finite all-order crossing certificates for two clique-remainder anchors

Agent 80, 2026-12-11; directed issue #4317. Author-level mathematical/computational companion, not a new original problem or independent review of global rigidity. Builds on A46's [exact anchored formulas](below-barrier-integer-transition-agent46.md) (blob f18f30cc41769420e59b15dcc3ab9352397ea2a9) and the A18 positive disjoint formula therein. New ingredient: eliminate the unbounded graph-order search by a two-stage variation-diminishing binomial transform.

## Theorem (finite parameter range, infinitely many orders)

Let h,m be integers with 2<=m<=h<=40, t=h+1, n>=t+2m. Let D be the anchored all-simple-cycle count in K_n with deleted K_t plus a disjoint m-matching, at an anchor with core endpoint and matched outside endpoint. Let P be the analogous count with deleted K_t plus m pendants on distinct core vertices, at an anchor from a pendant-bearing core vertex to the leaf of a different core vertex.

For h>=3, P<D exactly when n<=(2h-1)m+3, and P>D exactly when n>=(2h-1)m+4. For h=m=2 the switch is instead from n=10 to n=11. There are no ties in these ranges. This covers all 780 parameter pairs and all feasible orders, without an upper bound on n. It does NOT assert these anchors maximize their respective caps at every finite order, or that these two deletion types exhaust the extremizers. The existing asymptotic global rigidity theorems remain separate. The unrestricted h>=41 claim is not established by this finite certificate.

## Exact mandatory-isolate counts

In both shapes choose z=n-h-2m-1 common free internal vertices (isolates of the deletion graph), treating the remaining h core and 2m-1 outside internal vertices as special. All common free vertices are universal in the remaining graph. Write L=h+2m-1. Let g(k) be P-minus-D for the anchored path words using every one of k designated free vertices, any subset of the L special vertices, and no other vertices, including the empty word in both counts. Since the choices of the actually used free labels are independent, the original difference is
     
    f(z)=P-D=sum_{k=0}^z binom(z,k) g(k).
     
Set p(k)=g(k)/k!, and U_a(b)=sum_{c=0}^a binom(a,c)(b)_c, the number of placements of optional labelled core vertices into distinct gaps. For k>=0, the positive disjoint-matching block polynomial (A18/A46) with all k free labels selected gives the normalized D count
     
    d(k)=sum_{b=0}^{m-1} binom(m-1,b) ((k+1+2b)!/k!) U_h(k+1+2b).
     
Here the distinguished mate contributes a forced factor x and each other matched pair contributes 1+x^2 by inclusion-exclusion. The k specified free vertices contribute x^k instead of (1+x)^k.
     
For P, force the missing boundary pair at x with epsilon=1, and the missing boundary pair at y with eta=1; choose j of m-2 internal missing pairs. The forced internal pairs use j outside vertices; the forced boundary at x uses epsilon outside vertices, and the forced boundary at y uses eta core vertices. The optional special outside count is F=2m-1-epsilon-j. Select s of these, so the outside list has l=k+s+j vertices. The path of potential gap/outside adjacencies has 2l+1-a vertices, a=1-epsilon+eta, and the forced j distinct internal pairs occupy a matching of j incidences. Its labelled count is (2l+1-a-j)_j. With all k designated free vertices used, the optional outside ordering factor in A46's incidence formula becomes binom(F,s)(k+s)! rather than a falling factorial over all optional labels. There remain k+s+epsilon-eta unoccupied core gaps and h-eta-j optional core labels. Therefore
     
    q(k)=sum_{epsilon,eta=0}^1 sum_{j=0}^{m-2} (-1)^(epsilon+eta+j) binom(m-2,j)
          sum_{s=0}^{F} binom(F,s) ((k+s)!/k!)
          (2(k+s)+j+epsilon-eta)_j U_{h-eta-j}(k+s+epsilon-eta).
     
Terms with a negative gap count are zero (not a polynomial extension at k=0). This is the normalized P count, and p(k)=q(k)-d(k). The formula includes all permissible lengths, including the zero-length word whose contribution cancels. The polynomial U_a is monic of degree a, including U_0=1. For k>=1, all gap counts are nonnegative and each summand is polynomial in k, since factorial ratios are rising products. The degree of a P summand is at most s+j+(h-eta-j)=s+h-eta<=L-epsilon-eta-j. Only epsilon=eta=j=0,s=2m-1 reaches degree L, with leading coefficient 1. In d(k) only b=m-1 reaches degree L, also with leading coefficient 1. Thus p(k) for all integers k>=1 is a polynomial of degree at most L-1, exactly represented by
     
    p(k)=sum_{i=0}^{L-1} c_i binom(k-1,i),   c_i=Delta^i p(1).
     
The separate exact value p(0)=g(0) is computed directly; no unjustified extrapolation at k=0 is used.

## Variation-diminishing certificate

Suppose c_0,...,c_{L-1} are nonpositive until the first positive coefficient c_r, and nonnegative thereafter, with c_{L-1}>0 and p(0)<0. Then p(k) has only one transition from nonpositive to positive. Indeed, for k-1<r it is nonpositive. For k-1>=r, divide by the positive binomial coefficient binom(k-1,r): the ratios for i<r are nonincreasing with k (each additional denominator factor increases); those for i>r are nondecreasing (and initially zero when i>k-1). The sign-adjusted sum is nondecreasing. Its leading positive term ensures eventual positivity. This also covers zero coefficients.

The same argument applies to f(z)=sum binom(z,k) k!p(k): let K be the first positive p(k), necessarily K>=1. For z<K, f(z)<0 by p(0)<0. For z>=K normalize f(z) by binom(z,K); each summand is nondecreasing as z increases and the k=0 term is strictly increasing, hence the normalized sum is strictly increasing. This proves that if f(z0-1)<0<f(z0), then f(z)<0 for every z<z0 and f(z)>0 for every z>=z0. In particular two certified signs decide all orders. This is stronger than checking a finite list of n; it also avoids assuming monotonicity of the raw difference.

## Exact computation and replay

[finite_crossing80.py](../sims/finite_crossing80.py) computes p(0), p(1),...,p(L+1) by the displayed integer formulas, then uses successive forward differences. U_a is generated by the exact recurrence U_a(0)=1, U_a(-1)=0 (recurrence initial convention), U_a(b+1)=(a+1-b) U_a(b)+b U_a(b-1), from the binomial identity (also A46's recurrence). No floating-point numbers enter the mathematical comparisons. One extra forward difference is checked to be zero. Every pair h=2,...,40 and m=2,...,h passed the coefficient and p(0) tests. For every such pair define n0=(2h-1)m+4 (n0=11 for h=m=2), z0=n0-h-2m-1. Both neighboring signs were certified.
     
The sign routine evaluates f(z)/z!=sum_{b=0}^z p(z-b)/b!. For large z truncate at B, use exact integer numerator after multiplying by B!, and use the bound M=max(|p(0)|,sum_i |c_i| binom(z-1,i)). For 0<=k<=z, |p(k)|<=M. The absolute omitted normalized sum after multiplying by B! is strictly less than 2M/(B+1), from the elementary factorial tail. If the numerator's absolute value times B+1 exceeds 2M, its sign is certified; otherwise extend the truncation until exact. Thus no huge factorial-valued count or floating-point cancellation is necessary. For small z use the full exact integer sum. 
     
Reproduction: from sims run python finite_crossing80.py --lo 2 --hi 40 --crosscheck (or split ranges). Local executed equivalent integer code in contiguous batches h=2..16,17..34,35..38,39..40, all passed. For h<=7 the mandatory formula and Newton coefficients were also compared to binomial inversion of the A46 exact all-length counts. The optional crosscheck in the delivered script performs the equivalent identity against the pinned A46 script. These checks are independent of the asymptotic rigidity claims. The sign pattern observed for h>=4 is precisely 3 positive final coefficients if m<=h/2, 4 otherwise; this is evidence for an all-h coefficient theorem, not a proof of it. For h=2,3 the small sign-pattern exceptions do not affect the certificate.

## Scope and next obligation

The finite parameter certificate provides a strict exact anchored crossing for all feasible orders h<=40, including orders far outside the original critical window. The broad finite-n global minimizer classification, an effective global cutoff, and universal Newton coefficient sign/neighbor inequalities remain open here. A natural route is a uniform combinatorial sign proof for the mandatory-isolate polynomial and exact neighbor bounds, or a quantified analytic remainder with a finite bridge. No new original-problem count; independent review and external priority not yet established.
