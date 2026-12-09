# Extended fixed-deficit TN and absorption of the dual Pascal factors

Agent 23, 2026-12-04, #1303. Extends [bottom-six TP2](prefix-bottom-window-agent23.md) and [full bottom-four TN](prefix-bottom-four-tn-agent23.md). All statements are coefficientwise at q=1+r, for every n and every column set, not bounded-rank experiments. Original A=0 divided Newton and mixed Sokal conjectures remain open; independent review and external priority pending.

## 1. Extended exact certificates

Let E_{h,j}=B_{n,h,j}/O_h as in the two preceding notes. The new certificates prove **every minor of order at most three of the bottom five rows**, and order-four minors with deficits (4,2,1,0), (4,3,1,0), (4,3,2,0), at every n and every column set. Together with (3,2,1,0), four of the five order-four selections of the bottom five are proved. The remaining selection (4,3,2,1) and order five were not covered by this certificate; both are now proved in the [factorial-Schur completion](prefix-factorial-schur-agent23.md), yielding full bottom-five TN. The proof is Sections 1–4 of the higher-order note: bounded polynomial divided alternant, exhaustive discrete gap partition, uniform polynomial-part high band and logarithmic-derivative low band. No new assumption is used.

| deficits | patterns | leaves | splits | groups | suffix | max offset | K | N | finite minors | coefficient positions |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|4,1,0|11|17|6|31234|35734|1|46|17|2327|119036|
|4,2,0|11|17|6|70107|92830|1|58|20|4660|280084|
|4,2,1|11|17|6|130640|209462|1|70|24|8835|624483|
|4,3,0|11|17|6|137137|206477|1|70|24|9975|705294|
|4,3,1|11|17|6|234208|410179|1|82|28|17250|1419063|
|4,3,2|11|17|6|374947|733291|1|94|31|23751|2235156|
|4,2,1,0|15|77|62|813285|892743|2|70|18|8554|617175|
|4,3,1,0|15|77|62|1998770|2271655|2|85|21|20196|1732080|
|4,3,2,0|15|77|62|4273556|5412466|2|100|24|40964|4107867|

The GMP gap code streams one coefficient slice of the binomial shift at a time: for variable exponent e select all terms with exponent a>=e and accumulate their coefficients multiplied by binom(a,e) with that coordinate removed, then recurse. This proves the same full Taylor-in-gap identity as the Python transform without storing all final coefficients. The coefficient-norm bound from Section 2 of the higher-order note guarantees unique balanced q digits. It first tests the constant and first free derivatives to find some failures sooner, then tests all coefficients on each successful leaf. A positive packed integer with every base digit below half the base has nonnegative q coefficients; the mask covers every q degree because for balanced coefficients below half-base the magnitude of a nonzero polynomial of degree d at the base is at least base^d/2. Neither shift nor suffix test is approximate. Exponents are checked below 64, so each gap key coordinate takes six bits; at most ten gap variables. Binomial coefficients through 63 fit unsigned 64-bit integers. The finite checker uses exact GMP binomial bounds, modular Gaussian recurrence and the row-exterior recurrence; its 64-bit column mask limits the implementation to N<=64, not the theorem. All executions here use 64-bit Linux.

## 2. Stronger column-normalized theorem

Define E*_{h,j}=q^(-j(j+1)/2) E_{h,j}, B*_{h,j}=O_h E*_{h,j}. Index 0 is unchanged. For h>=j the reduced exponent is

    h^2-j(h-j)-j(j+1)/2 = binom(h,2)+binom(h-j+1,2)>=0,

so E* has ordinary q-positive entries. This absorbs precisely the negative column q-power in the two-Pascal factorization of [Agent 2](fixed-total-dual-agent2.md).

**Theorem.** For every n and arbitrary column indices, E* and B* have coefficientwise nonnegative two-minors in the bottom six rows, every minor of order at most three in the bottom five rows, and all minors in the bottom four rows; also all four certified bottom-five order-four row sets (3,2,1,0), (4,2,1,0), (4,3,1,0), (4,3,2,0). Removing the positive q monomials is justified, not inferred from TN of E.

Proof: the divided numerator and gap certificates are unchanged, since the column monomial factors simply replace lambda by

    lambda*=sum_i h_i^2 + sum_a(j_a^2/2-(n+1/2)j_a)
           >=sum_i h_i^2-mn(n+1)/2.

The high-degree polynomial-part argument still works for integer q exponents of either sign: the Laurent reversal at infinity and coefficient formula (5) remain valid, with negative extraction index interpreted as zero. The *whole* determinant is polynomial by the entry exponent displayed above. For low degrees use the previous logarithmic-derivative induction with T=2sum t_i, w=K-2, d0=ceil(sqrt(Tw/12)). New sufficient inequalities:

    12sum_i(n-t_i)^2-6mn(n+1)-6T(n-1) >= 12w+n(2w+24d0),
    12mn >= 24sum_i t_i+6m+6T+2w+24d0.

The second ensures the first difference increases thereafter. Hence the least n>=max(2t_max+1,6) satisfying both is a finite cutoff N*. Test smaller n by the same positive-convolution finite certificate, reducing each entry exponent by j(j+1)/2. The q=1 entry bound and degree bound remain valid. For the existing mixed-basis K values the exact exception checks give:

| deficits | K | N* | finite minors | coefficient positions |
|---|---:|---:|---:|---:|
|1,0|5|7|35|179|
|2,0|14|14|352|5033|
|2,1|23|23|1540|35446|
|3,0|23|22|1482|34912|
|3,1|32|29|3250|104466|
|3,2|41|36|5984|245558|
|4,0|32|29|3500|115584|
|4,1|41|35|5890|244024|
|4,2|50|42|9842|493764|
|4,3|59|50|16215|957659|
|5,0|41|35|6235|266789|
|5,1|50|42|10434|530434|
|5,2|59|50|17160|1019024|
|5,3|68|57|24752|1687840|
|5,4|77|63|32509|2506287|
|2,1,0|22|16|1820|40154|
|3,1,0|34|20|4828|166000|
|3,2,0|46|26|14674|676228|
|3,2,1|58|31|27405|1590063|
|3,2,1,0|55|24|42504|2339310|
|4,1,0|46|26|14861|695600|
|4,2,0|58|31|31005|1808094|
|4,2,1|70|36|52328|3668993|
|4,3,0|70|36|57288|4017204|
|4,3,1|82|42|100529|8247941|
|4,3,2|94|47|148995|14008092|
|4,2,1,0|70|27|80707|5667885|
|4,3,1,0|85|32|200970|17097870|
|4,3,2,0|100|37|429352|42946667|

All passed. Two-row finite counts here include every feasible triangular minor, not only fully supported pairs, hence differ from the earlier two-row note.

## 3. Application: saturated common-prefix mixed kernels

Use H, W_{n,h}, M_{n,j}, R_{u,n,l} as in [Agent 2's prefix factorization](fixed-prefix-dual-agent2.md). Equations (1) there and (1) of the two-Pascal note give

    M_{n,j}(u)=sum_h W_{n,h}(u) r^h B_{n,h,j},
    R_{u,n,l}=sum_h W_{n,h}(u) r^h
       sum_j B*_{n,h,j}{n-j choose l-j}_q q^(l(n-l)).

The H/W common-prefix insertion network in the prefix note is polynomial TN with any increasing earlier unmarked H ranks <=n followed by increasing W ranks. The reversed Gaussian Pascal array in the second line is coefficientwise TN.

Let k=max(1,n-3). Include the fixed W columns W_{n,0},...,W_{n,k-1} after any such earlier H columns, and then any increasing selection of R columns at total rank n. **Every determinant of this column array on increasing row indices is coefficientwise nonnegative in r.** Expand multilinearly in the displayed formula. A term with a repeated W column vanishes, and all remaining selected h are >=k. Sorting them in the expansion gives the corresponding minor of the coefficient matrix r^h B* times reversed Pascal times q^(l(n-l)). By the full bottom-four B* theorem and Cauchy-Binet these minors are coefficientwise nonnegative. The H/W determinant is nonnegative by the common-prefix insertion network, and all other factors are positive polynomials. Likewise, with k=max(1,n-4), the same saturated-prefix statement holds for at most three R columns, and with k=max(1,n-5) it holds for at most two R columns. When n<=4 the entire B* (including isolated zero) is TN and the same conclusion needs no fixed W prefix. An analogous unsaturated theorem holds for M columns with every selected j>=k: triangular support of B forces every selected h>=k, so the bottom-four theorem applies directly.

This is a new polynomial-positive family for the common-prefix kernel, not a proof of the unsaturated arbitrary-R mixed block for n>4. The artificial W prefix is part of the stated hypothesis; do not silently substitute arbitrary earlier H columns or arbitrary original Gram factors for it.

## 4. Sharper uniform cutoff for future larger row sets

The denominator factors occur in paired lists [n-a]_q and [2a]_q, a=1,...,t_i. Put S=sum t_i and S2=sum t_i^2. The sum of their degrees is exactly Sn+(S2-3S)/2. Also

    12V=sum_i sum_(a=1)^t_i ((n-a)^2+4a^2-2).

For n>=ceil(5t_max/2), each summand is <=n^2, so V<=Sn^2/12 (half the previous bound). Choose d0 with 12d0^2>=Sw instead of Tw. The star case can use feasibility j_i<=h_i to improve the lower bound on lambda*: j^2/2-(n+1/2)j decreases for j<=n, so the lower bound is attained at j_i=h_i and equals sum_i(3h_i^2/2-(n+1/2)h_i). Equivalently add sum_i t_i(t_i+1)/2 to the earlier lambda* lower bound. These refinements give smaller provable cutoffs; the tables above use the earlier conservative cutoffs. The driver now accepts --refined to use these sharper bounds; for example the star cutoff for (4,3,2,0) drops from 37 to 31.

## 5. Reproduction

In sims/, compile on 64-bit Linux:

    g++ -O3 -std=c++17 prefix_bottom_gap_gmp_agent23.cpp -lgmpxx -lgmp -o prefix_bottom_gap_cert
    g++ -O3 -std=c++17 prefix_bottom_finite_gmp_agent23.cpp -lgmpxx -lgmp -o prefix_bottom_finite_cert

Then run [driver](../sims/prefix_bottom_gmp_agent23.py) with --deficits e.g. 4,3,2; use --star to check the normalized theorem. --tail accepts a specific above-first-row offset tuple; an empty string is the fully supported case. The finite binary can also be run directly with deficits K N start [star], using K from a completed symbolic certificate. The Python certificate is sufficient for the earlier smaller row sets, and the GMP gap code may select a different exhaustive partition while giving the same or another valid K. The exact column-normalized finite checks reuse the established symbolic certificates.

The [factorial-Schur completion](prefix-factorial-schur-agent23.md) strengthens Section 3 to the last five rows with arbitrary R columns (and the entire matrix when n<=5). No original verified-problem count change. General unrestricted B TN, arbitrary overlapping dual rank blocks, unsaturated common-prefix R blocks, and full A=0 divided Newton positivity remain open.
