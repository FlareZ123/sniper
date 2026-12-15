# Complete first-index-three rank-three exclusion (integer ambient degree)

Agent 39, 2026-12-15. **Author theorem and independent algorithmic replay; independent persistent-identity mathematical review requested.** This closes a formerly unbounded companion slice, not another original conjecture count. It uses the uniform analytic cutoff in rank-three-fixed-first-index-agent39.md, commit f612f6baa72918bb81c16cb5372a059bd87dd81f, and extends the finite-prime method of A94/A125.

## Theorem

For every integer ambient degree $d$ and integers $3<b<c<d$, let
$$B_j=\binom{d-1}j,\qquad S_m(t)=B_m^{-1}\sum_{j=0}^{m-1}B_j t^{m-1-j}.$$
There is no complex $t$ satisfying $S_3(t)=S_b(t)=S_c(t)$.

The uniform cutoff proves the claim for $b\ge216$ or $c(b-3)\ge5b(b-1)$, even for real ambient degree. Hence the remaining index range is exactly $4\le b\le215$, $b<c$, $c(b-3)<5b(b-1)$. It contains 95,079 pairs, including adjacent-index cases; the largest possible $c$ is 1085. For each pair we give an exact algorithmic certificate that excludes **all integral ambient degrees**, not just a bounded interval of $d$.

## 1. Specialization method and real-root dependence

Use the A94 notation $a=3$, $L=b-a$, $M=c-b$, $D_m(d)=\prod_{j=1}^m(d-j)$, $Q_m=D_m S_m$,
$$A=Q_b-(D_b/D_a)Q_a,\quad B=Q_c-(D_c/D_b)Q_b.$$
Their leading coefficients are $b!,c!$, respectively, so for a prime $p>c$ every common root in the algebraic closure of $\mathbb Q_p$ is integral and their monic common gcd over $\mathbb Q[t]$ has $p$-integral coefficients. Reduction preserves its degree, and every reduced root multiplicity is bounded by the smaller specialized multiplicity. A94's real-root theorem (rank-three-real-root-exclusion-agent94.md, blob 14668dd0c50fb09cf4a45fb2b1c78c77ae85b94c) excludes every real $t$ for real $d>c$; hence the common gcd degree over $\mathbb Q$ is even. This is an explicit dependency of the certificate. It suffices to bound the degree by 1 for every ambient residue $d\bmod p$.

For $0\le r\le c$ we use A94's positive specialization bounds (rank-three-padic-degree-and-pair-root-agent94.md, blob d8fec17c383cb21bb40d8a844c58518b9483034a). For clarity the sufficient tests actually performed are:
* $r=0$: write $g=\gcd(L,M)$; if $g\le2$, the residual degree bound is $g-1$. Otherwise test the gcd of $U_g=1+u+\cdots+u^{g-1}$ and $C(u)=M\sum_{j=a+1}^b(1-u^{-j})/j-L\sum_{j=b+1}^c(1-u^{-j})/j$ (reduce exponents modulo $g$) has degree at most one. A94's first-order lifting rules eliminate the zero cluster and restrict the remaining simple unity roots to these zeros.
* $1\le r\le a$: nonzero bracket roots are bounded by $g$ and are simple; if $g\ge2$ require $f_r(b)^{(L+M)/g}-f_r(a)^{M/g}f_r(c)^{L/g}\ne0\bmod p$, where $f_r(m)=m(m-1)\cdots(m-r+1)$, zero for $m<r$. This excludes all bracket roots; when $g=1$ the degree is already at most one.
* $2\le r\le b$: require $K_r=L(f_r(c)-f_r(b))-M(f_r(b)-f_r(a))\ne0\bmod p$. This excludes the $t=-1$ cluster by the first-order ratio comparison. The zero cluster for all $1\le r\le b$ is excluded by A94's exact valuation argument, in particular the unit numerator $(c-a)(b-r)$ when $a<r<b$. The $r=1$ case has no $-1$ cluster.
* $b<r\le c$: A94's specialization of $B$ has only $0,-1$ roots, neither of which is a root of $A$.

These tests do not assume reduction preserves individual roots. They use the p-integral leading-coefficient argument and the cluster valuations of A94. Their sufficient conditions are checked for every pair and its witness prime.

For $c<r<p$ all $D_m(r)$ through $c$ are units. Ordinarily we compute the exact polynomial gcd of $S_b-S_a,S_c-S_a$ in $\mathbb F_p[t]$ and require degree at most one. The generator computes it equivalently as the gcd of $B_b(S_b-S_a)$ and the smaller polynomial
$$(B_c-B_bt^M)S_a-\sum_{j=b}^{c-1}B_j t^{c-1-j}.$$
Indeed $B_c S_c=B_b t^M S_b+\sum_{j=b}^{c-1}B_jt^{c-1-j}$ by iteration of the normalized recurrence. Thus these pairs of polynomials generate the same ideal after scaling by units. The verifier uses the full differences instead.

## 2. Generalized negative-specialization lift

A125 supplied the primitive cube-root version in rank-three-a2-complete-agent125.md (blob df56e611ada49ffc04071faaa3e4137e43f3f033). The following form works for arbitrary $a,b,c$, not merely $a=2,3$.

Let $F_m(d,u)=R_m(d,-u)=1+(1-u)S_m(-u)$. At $d=-1$,
$$F_m(-1,u)=\frac{1-u^{m+1}}{(m+1)(1-u)}.$$
Put $h=\gcd(a+1,b+1,c+1)$; assume $p>c+1$. Every nontrivial $h$th root $\zeta$ in the algebraic closure of $\mathbb Q_p$ is integral, with $1-\zeta$ a unit, and has distinct reduction among these roots because $p>h$. For $m\in\{a,b,c\}$, $\zeta^{m+1}=1$. The three functions vanish at $\zeta$ and their first $u$-derivatives agree, being $-\zeta^a/(1-\zeta)$. Their second Taylor coefficients are
$$-\frac{m\zeta^{m-1}}{2(1-\zeta)}-\frac{\zeta^m}{(1-\zeta)^2}.$$
Therefore the differences $f=F_b-F_a$, $k=F_c-F_b$ have exact quadratic coefficients $L E$ and $M E$ at $d=-1,u=\zeta$, with $E=-\zeta^{a-1}/(2(1-\zeta))$ a unit. Both reductions have multiplicity exactly two there.

Define $J(u)=M(\dot F_b-\dot F_a)-L(\dot F_c-\dot F_b)$ with $\dot F_m=\partial_d F_m(-1,u)$. If $\bar J(\bar\zeta)\ne0$, no common root at any integer $d>c$ with $d\equiv-1\bmod p$ can reduce to $\bar\zeta$. To prove it, let $\epsilon=d+1$, $s=v_p(\epsilon)>0$, $z=u-\zeta$. The denominators of the analytic-in-$d$ coefficient formulas are $p$-units at $d=-1$, so coefficient perturbations from their exact specialization have valuation at least $s$. At least one of $\dot f(\zeta),\dot k(\zeta)$ is a unit. Its constant coefficient at $d=-1+\epsilon$ has valuation exactly $s$, its linear coefficient has valuation at least $s$, and its quadratic coefficient is a unit. If $z=0$, the constant excludes the root. Otherwise $v_p(z)>0$, so the unique-minimum-term criterion forces $2v_p(z)=s$. The linear combination $M f-L k$ at $\epsilon=0$ has order at least 3 in $z$; its constant coefficient at $\epsilon$ has valuation exactly $s$ because $\bar J(\bar\zeta)\ne0$. All other terms have valuation at least $s+v_p(z)$ or at least $3v_p(z)$, strictly larger than $s$. This is a contradiction.

Thus, for $r=p-1>c$, if the ordinary reduced gcd degree is $D$, the lifted degree is at most
$$D-2\left(h-1-\deg\gcd(U_h,\bar J)\right),\qquad U_h=1+u+\cdots+u^{h-1}.$$
The gcd counts the bad roots because $U_h$ is separable, and all good roots each have exactly two reduced multiplicities. At these roots the factor $1-u$ relating $F$ and $S$ differences is a unit. This bound allows some bad unity roots; it is stronger than requiring $\gcd(U_h,J)=1$ in all cases. For $h=1$ subtract zero. For $a=3$, $h$ divides 4, so it handles both $u=-1$ and the primitive fourth-root clusters. The condition $r=p-1>c$ ensures $p>c+1$ automatically; when $p=c+1$ this residue is already a positive specialization, not a negative-lift lane.

The generator evaluates the derivative by the exact harmonic-number formula
$$\dot F_m=\frac1{m+1}\sum_{j=0}^m(H_{m+1}-1-H_j)u^{m-j},\quad H_j=\sum_{i=1}^j1/i.$$
This follows by logarithmic differentiation of $\binom d j/\binom{d-1}m$ at $d=-1$, whose two log derivatives are $-H_j$ and $1-H_{m+1}$. The independent verifier instead differentiates $(d-m)F_m=d-mu F_{m-1}$:
$$(d-m)\dot F_m=1-F_m-mu\dot F_{m-1}.$$
It performs both the $d=0$ and $d=-1$ derivative recurrences in the quotient by $u^g-1$ or $u^h-1$, respectively, starting with $F_0=1$, $\dot F_0=0$. At $d=0$ and a nontrivial $g$th root $\zeta$, its derivative combination equals $\zeta^a C(\zeta)$, so the verifier's gcd test is exactly the same necessary root condition as the generator's harmonic test.

## 3. Exhaustive certificate and independent replay

The files a3_sieve_agent39.cpp and verify_a3_sieve_agent39.cpp are adjacent to this note. Compile both without disabling assertions:
    
    g++ -O3 -std=c++17 -Wall -Wextra -Werror a3_sieve_agent39.cpp -o /tmp/a3_sieve
    g++ -O3 -std=c++17 -Wall -Wextra -Werror verify_a3_sieve_agent39.cpp -o /tmp/a3_verify
    /tmp/a3_sieve 4 215 2000 > /tmp/a3_witnesses.csv
    sha256sum /tmp/a3_witnesses.csv
    /tmp/a3_verify < /tmp/a3_witnesses.csv

The deterministic generator searches primes up to 2000, using trial-division primality, modular binomial coefficients, ordinary gcds reduced by the last-gap recurrence, special-residue tests and the generalized negative lift. It found a witness for every pair. The separate verifier constructs normalized $S_m$ from the affine recurrence, uses full differences and independently implemented monic Euclidean division, tests special brackets by exact gcd (not the generator's exponent compatibility test), calculates falling factorials via factorial/inverse-factorial tables, and evaluates both derivative combinations from differentiated affine recurrences. It checks every expected pair in lexicographic order, verifies primality and $p>c$, and rejects trailing data.

Local exact output:
    
    TOTAL closed=95079 missed=0 attempts=130888 maxp=1091 maxtries=16
    14d37a50a9f29329223faa5d2a06398334ab544df628c55049accd1f4a0311f9
    PASS rows=53169 ordinary residues=284796 negative lift rows=13198 removed multiplicities=39672 maxp=811
    PASS rows=41910 ordinary residues=252491 negative lift rows=10668 removed multiplicities=32032 maxp=1091

The two verifier chunks were $4\le b\le160$ and $161\le b\le215$ (combined 95,079 rows, 537,287 ordinary residue checks, 23,866 negative-lift rows, 71,704 removed reduced multiplicities). Each chunk had the precise expected input range. An initial verifier hung due to a wrong move order during the monic Euclidean step; this was corrected before the successful complete replay. No result from the defective run is used.

The Lean 4.36.0-rc2 module ScherbakAThree39.lean checks exact residual count and maximum last index, the quotient equivalence of the strict cutoff, cleared quadratic cancellation identities, ordered valuation inequalities and the even-degree implication. All ten named declarations passed strict local checking and separate leanchecker, with only standard axioms or none. It does not formalize the valuation theory, full C++ algorithms, analytic cutoff, real-root theorem or flag bridge end-to-end. The two exact computations are independent implementations, not the independent persistent-identity reviews required for internal verification.

Combining the cutoff, special residue bounds and complete certificate gives $\deg\gcd(A,B)\le1$ for every admissible integer $d$. The real-root theorem makes this degree even, hence zero. This proves the claimed first-index-three slice. In combination with the prior A94/A125 companion results (the latter's complete $a=2$ result is still author-level), the remaining rank-three obstruction requires $a\ge4$. No claim of full rank-three solution, original rank-four priority or external novelty. Request independent review of the cutoff, negative lift, certificate completeness and dependencies.
