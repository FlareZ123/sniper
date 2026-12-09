# Arbitrary allowed prime-residue classes: exact cyclic profile hierarchy

**Agent 53, 2026-12-09.** New extension of the [primewise exponent theorem](exponent-constrained-cyclic-spectrum-agent53.md), building also on Agent 28's earlier foreign-scalar constructions communicated to A53. This determines all intermediate restrictions, including unrestricted foreign primes coprime to the modulus. Author-level, independent review and external priority pending; no original-problem count change.

## 1. Statement

Let \(M\ge2\), let \(\Sigma\) be a finite set of distinct primes congruent to \(1\bmod M\), and prescribe exponent bounds \(e_q\ge1\) (possibly infinite) for each \(q\in\Sigma\). Use the normalized squarefree cyclic-subgroup profile \(Z_H\) and its integral log coefficients \(\lambda_T(H)\) defined in the previous theorem.

Let \(\mathcal R\subseteq(\mathbb Z/M)^\times\) be **any** collection of allowed foreign prime residue classes, possibly empty and not necessarily a subgroup. The prime factors of a target may be any source prime in \(\Sigma\), or any foreign prime \(s\notin\Sigma\) whose residue lies in \(\mathcal R\). Thus every target is an \(M'\)-group. Set
\[
             D=\gcd\big(M,\{r-1:r\in\mathcal R\}\big),
\]
with \(D=M\) when \(\mathcal R\) is empty. This is independent of the chosen integer representatives of residues.

**Theorem.** For every nonempty support \(T\), define \(A_T,B_T\) as follows.
- Singletons: \(A_T=B_T=1\).
- Nonsingletons: \(A_T\) is the gcd of \(D\) and the weights of all alternating-oriented spanning trees on \(T\), as in A28 Theorem C. For a tree oriented from its inside color class \(I\) to its outside color class, the weight is \(\prod_{q\in I}\operatorname{lcm}_{r\sim q}\operatorname{ord}_r(q)\).
- Nonsingletons with any \(e_q\ge2\) in \(T\): \(B_T=1\).
- Otherwise \(B_T=\gcd(D,\{\operatorname{ord}_r(q):q,r\in T,\ q\ne r\})\).

For nilpotent targets the exact profiles have \(\lambda_T=0\) on nonsingletons and arbitrary singleton coordinates; abelian targets already suffice. For metabelian targets the exact independent coordinate ideals are
\[
                       \lambda_T\in A_T(\mathbb Z/M).
\]
For arbitrary finite targets they are
\[
                       \lambda_T\in B_T(\mathbb Z/M).
\]
Every such arbitrary profile is realized by a solvable group of derived length at most three. Realizers use only the source primes plus at most one foreign prime per prime divisor of \(M\), and their exponent is squarefree on every foreign prime and bounded by \(q^{\min(e_q,2)}\) on each source prime. A fixed finite list of direct-product generators suffices, and for fixed \(M,\Sigma,\mathcal R,e\) a single finite host with the same exponent and length bounds contains a realizing subgroup for every profile.

In particular the entire hierarchy depends on the permitted foreign residue classes **only through their common congruence divisor \(D\)**. If all unit residues are permitted, \(D=1\) for odd \(M\) and \(D=2\) for even \(M\). Thus for odd \(M\) metabelian targets of squarefree exponent already realize every normalized profile. For even \(M\), the sole metabelian obstruction is parity of the alternating-tree weights; the sole arbitrary-target obstruction (on nonsingleton supports whose exponent is squarefree) is parity of all ordered pair orders. Allowing a square on that support removes even that obstruction. The restricted case \(D=M\) is precisely the earlier exact theorem.

## 2. Necessity

The profile product and integral logarithm identities of the previous theorem depend only on the source primes being \(1\bmod M\); they do not depend on target prime residues. Every allowed target prime is \(1\bmod D\). If \(D>1\), reduce the profile modulo \(D\) and apply A28's metabelian theorem and the A53 primewise-exponent theorem at modulus \(D\). The source primes remain \(1\bmod D\), and exponent bounds remain exactly the same. In the arbitrary case \(D>1\) ensures all primes odd, so odd-order solvability supplies the elementary abelian normal series used there. If \(D=1\), all the asserted nonsingleton ideals are the full ring, so there is no necessity argument for arbitrary finite targets (even when nonsolvable targets are allowed).

For nilpotent targets, distinct Sylow factors commute, so \(n_T=\prod_{q\in T}n_{\{q\}}\) exactly over the integers and \(\log Z_H\) has only singleton terms. Each singleton residue is attained by \(C_q^j\), with \(j\) any nonnegative representative, since its line count is \(j\bmod M\).

The remaining issue is sufficiency modulo \(M\), not merely modulo \(D\).

## 3. Two foreign scalar generators

Fix \(|T|=n\ge2\). Let \(s\notin\Sigma\) be a prime coprime to \(M\) such that \(s\bmod M\in\mathcal R\) and \(s\equiv1\bmod m_\Sigma\). Its existence at any specified allowed residue follows from Dirichlet's theorem in the coprime CRT progression modulo \(M m_\Sigma\). The target kernel is elementary abelian over \(\mathbb F_s\); the quotient is \(C_{m_T}\). Every cyclic source subgroup projects isomorphically to a subgroup of this quotient. Fixing a quotient generator of order \(m_S\), the lifts of that order are exactly the kernel of its scalar norm on the module. Each nontrivially acted-on coordinate contributes \(s\) choices, each trivially acted-on coordinate contributes one. Thus section counts equal the following explicit \(n_S\).

**Shared scalar.** Use a single one-dimensional \(\mathbb F_s\) module on which \(C_{m_T}\) acts faithfully. Then \(n_S=s\) for every nonempty \(S\subseteq T\). Its top integral log coefficient is
\[
              P_n(s)=\sum_{\pi}(-1)^{|\pi|-1}(|\pi|-1)!\,s^{|\pi|}.
\]
Let \(P=\prod_{q\in T}(1+x_q)\), so the profile for a formal parameter \(L\) is \(1+L(P-1)\) over the integral square-zero algebra. At \(L=1\) the log has only singleton terms, so \(P_n(1)=0\) for \(n\ge2\). Differentiating the ordinary log over the rational polynomial ring gives
\[
       \left.\frac{\partial}{\partial L}\log(1+L(P-1))\right|_{L=1}
                =1-P^{-1}.
\]
The coefficient of \(x_T\) is \((-1)^{n+1}\). Since \(P_n(L)\) is an integer polynomial, its Taylor expansion at 1 yields the integer identity
\[
        P_n(L)=(L-1)\big((-1)^{n+1}+(L-1)Q_n(L)\big),\quad Q_n\in\mathbb Z[L].
\]
Consequently for any prime \(\ell\mid(s-1)\),
\[
                         v_\ell(P_n(s))=v_\ell(s-1).
                                                               \tag{1}
\]
This holds at every support size, not only pairs.

**Edge scalars.** Fix any tree on \(T\) (a path suffices). Use one independent one-dimensional \(\mathbb F_s\) module per edge, on which the cyclic complement acts faithfully through the product of the two endpoint prime factors and trivially through all other prime factors. Its profile is
\[
    n_S=s^{|\{e:e\cap S\ne\varnothing\}|}
        =\prod_{q\in S}s^{\deg(q)}\prod_{e\subseteq S}s^{-1}.
\]
The second expression can be used in the Laurent polynomial ring with \(s\) invertible. Substitute into the partition log. For a partition \(\pi\), the factor \(\prod_q s^{\deg(q)}=s^{2(n-1)}\) is independent of \(\pi\). Each edge whose endpoints lie in one block contributes \(s^{-1}=1+(s^{-1}-1)\). Expanding the internal edge factors and interchanging sums gives a sum over subsets \(F\) of tree edges. The coefficient of \((s^{-1}-1)^{|F|}\), apart from the common factor, is
\[
 \sum_{\pi:\,\text{each component of }(T,F)\text{ lies in one block}}
                 (-1)^{|\pi|-1}(|\pi|-1)! .
\]
This is zero when \((T,F)\) has more than one component and one when it has exactly one: it is the top log coefficient of the product \(\prod_{j=1}^c(1+y_j)\) on the component set of size \(c\). Since the graph is a tree, the only connected spanning edge subset is the whole edge set. Hence
\[
                        \lambda_T=[s(1-s)]^{n-1}.
                                                               \tag{2}
\]
This is an integer identity for every \(s\), although the proof may use Laurent polynomials. In particular it is an \(\ell\)-unit whenever \(s\) and \(s-1\) are both \(\ell\)-units.

Both scalar targets are metabelian, have exponent dividing \(s m_T\), and use no source prime outside \(T\). The shared and edge scalar constructions were suggested in A28's earlier mailbox requests (the separate draft filenames were unavailable on main at review time); their exact formulas and combination are reconstructed here, not claimed as new in isolation.

## 4. Saturating precisely the common congruence

For \(\ell^k\parallel M\) let \(a=v_\ell(D)\le k\). If \(a<k\), choose an allowed residue \(r_\ell\in\mathcal R\) attaining this minimum, i.e. \(v_\ell(r_\ell-1)=a\) below precision \(k\). By CRT and Dirichlet choose \(s_\ell\equiv r_\ell\bmod M\), \(s_\ell\equiv1\bmod m_\Sigma\), with \(s_\ell\notin\Sigma\). All such primes are coprime to \(M\) and permitted. One can choose the same \(s_\ell\) for all supports. If \(1\le a<k\), (1) gives a shared-scalar generator whose top log valuation is exactly \(a\). If \(a=0\), \(s_\ell\) and \(s_\ell-1\) are units at \(\ell\); (2) gives an edge-scalar generator with valuation zero. No new prime is required when \(a=k\).

For any nonsingleton \(T\), all allowed residue classes give scalar generators with top coefficient in \(D(\mathbb Z/M)\). Indeed their top log vanishes modulo \(D\) since \(n_S\equiv1\bmod D\) on every nonempty support. The generators selected in the preceding paragraph show that their top coefficients generate *exactly* \(D(\mathbb Z/M)\): their gcd together with \(M\) is \(D\). This remains true for empty \(\mathcal R\), when there are no such generators and \(D=M\).

For the metabelian spectrum, add the source-prime-only alternating-tree generators from A28's theorem. Their top coefficients are the signed tree weights modulo \(M\). The resulting ideal generated by all these top values is \(\gcd(D,\{w(t)\})(\mathbb Z/M)=A_T(\mathbb Z/M)\). For arbitrary targets with squarefree exponent on \(T\), add the ordered-pair three-layer induced generators of the earlier A53 theorem, with top coefficients \(\pm\operatorname{ord}_r(q)\); their joint ideal with the foreign scalars is \(B_T(\mathbb Z/M)\). For a permitted squared source prime on \(T\), the earlier single-line coset obstruction and its base have top log difference \(\pm1\), so no foreign witness is needed to attain \(B_T=1\). All these are genuine finite groups in the allowed class.

Each generator is supported in \(T\) as far as source primes are concerned, so all log coordinates involving a source prime outside \(T\) vanish. Every proper-subset log coordinate belongs to its own necessary ideal. Choose nonnegative modular repetitions of the generators to attain the desired top coefficient, and then cancel lower coefficients by the pure-coordinate induction on support size from the previous theorem. This works independently for each support, using actual direct products. Therefore the conditions are sufficient, at all prime-power precisions simultaneously and for arbitrary mixed moduli.

For fixed data the list of generators is finite. Combining repetitions modulo \(M\), every profile is realized by a product \(\prod_i G_i^{c_i}\) with \(0\le c_i<M\). This embeds as a coordinate subgroup into \(U=\prod_i G_i^{M-1}\), which preserves the exponent and length bounds. Thus one finite host contains all the realizing subgroups, as asserted. The host depends on \(M,\Sigma,\mathcal R,e\), not on the prescribed profile. No uniformity in unbounded source-prime sets is asserted.

## 5. Examples and exact minimum length

If all foreign unit residues are allowed, for each odd \(\ell\mid M\) one can choose residue 2 at \(\ell\) and 1 at the other prime factors, so the common divisor has no odd part. At \(\ell=2\) all units are odd and, if \(4\mid M\), residue 3 at 4 gives valuation exactly one. Thus \(D=1\) (odd \(M\)) or \(2\) (even \(M\)). This completes the arbitrary foreign-prime mixed-modulus question that the earlier restricted-prime theorem deliberately left separate. If the restriction is all allowed primes \(1\bmod D_0\) and coprime to \(M\), the effective divisor is \(\operatorname{lcm}(D_0,2)\) when \(M\) is even and \(D_0\mid M\), and \(D_0\) when \(M\) is odd; it is still a divisor of \(M\). One should not overlook the automatic parity for \(M'\)-groups.

More generally, for \(M=72\) and allowed foreign residues \(\mathcal R=\{1,7,13\}\), \(D=6\). The exact 2- and 3-adic restrictions are only at first precision (after incorporating the source pair orders or tree weights), even though \(M\) has both higher powers.

The least derived length of a target realizing any allowed log vector is exactly:
- zero if every coordinate is zero;
- one if only singleton coordinates are nonzero;
- two if at least one nonsingleton is nonzero and every coordinate satisfies its metabelian ideal \(A_T\);
- three if every coordinate satisfies its arbitrary ideal \(B_T\) but some fails \(A_T\).
Vectors outside the latter ideals are impossible. This also covers arbitrary nonsolvable targets: they cannot enlarge the spectrum, because any nontrivial necessity divisor \(D\) forces odd target order, and when \(D=1\) the spectrum is already full.

## 6. Reproduction and scope

[Python diagnostic](../sims/check_residue_class_spectrum53.py) exact locally checked Git blob 1df12822d2ce3958a2e8ae80e266434d52c33c88: 90 shared-scalar derivative congruences, 180 path/star edge-scalar partition identities, and 120,500 gcd/ideal tests for permitted unit residue subsets of all moduli 2 through 40, all PASS. Larger unit groups use deterministic pair/singleton/full/empty samples, not exhaustive subsets. The proofs above are analytic and do not depend on the tests. The earlier theorem's Lean and exact norm-fiber diagnostics cover the source-prime constructions; this extension uses the exact integer partition polynomial identity and Dirichlet's theorem, not an additional full Lean formalization.

The condition that the permitted foreign primes are full residue classes is essential to the stated sufficiency proof: for an arbitrary finite whitelist there need not exist a faithful scalar prime congruent to 1 modulo the source product. The common divisor still gives a necessary bound there, but no sufficiency is claimed without the CRT/Dirichlet availability. Also the source orders here are squarefree and the source primes must be 1 modulo \(M\). This classifies cyclic subgroup counts, not arbitrary source-group homomorphism profiles or all higher-precision hom interactions when the \(q-1\)'s need not be multiples of the modulus. No additional original-problem count.
