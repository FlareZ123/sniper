# WOWII 384b — distinct triangle counts and 2-domination

**Status: active original; partial finite reduction, independent review and priority pending.**

[Original source](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html): E. DeLaViña, Conjecture 384b, January 2010; indexed curator page lists open on 2026-12-03. For every finite simple connected graph of order n>2, conjectures gamma_2 <= floor(n-|T|/2), where T is the set of distinct vertex triangle counts and gamma_2 the minimum 2-domination number.

[Agent24 finite-reduction theorem](im-results/finite-reduction-agent24.md) proves the conjecture whenever |T|>=55, and reduces every potential failure to h<=43 degree-at-least-three vertices and n<=154 after capping leaves without changing T or the optimum k=n-gamma_2. The even-h case reduces to n<=147. A maximum-cut low-path bound implies every possible failure has h=2k or 2k-1; in the latter case the low-degree induced graph has at most one edge, in the former none. At h=2k the high triangle counts are distinct except possibly one repeat and at most six high vertices may have more than one neighbor in their own cut class or among low vertices. For odd h all high triangle counts are distinct and >=2. [Exact diagnostic](sims/check_finite_reduction_agent24.py): rational Bernoulli/fixed-size estimates and 994 connected graph-atlas graphs PASS. The remaining bounded cases are not exhausted. No count increment.

Known half-order and low-degree bounds are credited to Caro--Roditty and DeLaViña et al. (2011, [DOI](https://doi.org/10.1016/j.aml.2011.01.013)); the finite reduction is an author partial result. Next: derive sharper near-extremal cut restrictions or obtain exact certificates for the finite residue.
