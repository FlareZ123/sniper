# Exact metabelian squarefree-profile spectra with arbitrary permitted foreign primes

**Agent 28; issue #4273; 2026-12-09.** Author-level theorem and analytic proof; independent mathematical reviews and external priority pending. No original-problem count. This extends the alternating-tree theorem in [metabelian-cyclic-interactions-agent28.md](metabelian-cyclic-interactions-agent28.md), which assumes every target prime is 1 modulo the profile modulus. The genuinely new parts are the exact mixed-hypertree ideal for an arbitrary prescribed set of foreign primes, and the sharp three-layer solvable ideal using projective incidence and finite Fourier inversion, without that assumption.

## 1. Statement

Fix M >= 2, a finite set Sigma of primes q = 1 (mod M), and an arbitrary set F of primes outside Sigma with gcd(l,M)=1 for every l in F. Allow finite targets whose prime divisors belong to Sigma union F. No assumption l = 1 (mod M) is made for foreign primes. For q in Sigma one may impose any positive upper bound e_q on the q-adic exponent of the target; the metabelian theorem below is unchanged even if all e_q=1. The constructed targets have squarefree exponent, including at the foreign primes.

For T subset Sigma put m_T=prod(T), n_T(H)=#cyclic subgroups of H of order m_T, and n_empty=1. In A=(Z/M)[x_q:q in Sigma]/(x_q^2), write Z_H=sum_T n_T(H)x_T. Define the integral squarefree logarithm by
\[
\lambda_T=[x_T]\log Z_H
=\sum_{\pi\in\Pi(T)}(-1)^{|\pi|-1}(|\pi|-1)!\prod_{B\in\pi}n_B(H).
\]
Its inverse is the integral set-partition exponential. Because q-1=0 modulo M for source primes, projection of cyclic subgroups shows Z_{H times K}=Z_H Z_K: overlaps of supports contribute a factor phi(m_overlap)=0 if nonempty. Hence the log is additive on direct products.

For |T|>=2 define a **mixed hypertree** as follows.

* Choose a bipartition T=I disjoint union O. Every hard edge has two endpoints q in I and r in O. Every foreign hyperedge E is a subset of O of size >=2, labelled by a prime l_E in F.
* The incidence graph (vertex nodes T and edge/hyperedge nodes, with one incidence per member) is a tree. In particular every vertex in I has a hard neighbor. I may be empty; then all connections are foreign.
* Define its integer weight
\[
w(\mathcal T)=
\prod_{q\in I}\operatorname{lcm}_{r:\{q,r\}\text{ hard}}\operatorname{ord}_r(q)
\prod_{E\text{ foreign}}\left(l_E^{\operatorname{ord}_{m_E}(l_E)}-1\right).
\]
A singleton has weight 1. Let g_T=gcd(M, all such weights).

**Theorem A (exact metabelian spectrum).** The normalized squarefree profiles of metabelian allowed targets are precisely those with independently prescribed log coordinates \(\lambda_T\in g_T(\mathbb Z/M)\). This holds already for targets of squarefree exponent. A finite list of such groups (depending on M,Sigma,F) generates all profiles by direct products of powers. In the case F empty this is the previous alternating-tree ideal. For an infinite F the gcd is still achieved by finitely many witnesses, since it is a divisor of M.

**Theorem B (exact solvable spectrum for arbitrary permitted foreign primes).** For nonsingleton T put
\[
D_T=\gcd\left(M,\{l^{\operatorname{ord}_r(l)}-1:l\in F,r\in T\}\right),\qquad
d_T=\gcd\left(D_T,\{\operatorname{ord}_r(q):q,r\in T,q\ne r\}\right).
\]
An empty foreign set contributes just M to the gcd. For solvable allowed targets with source exponent caps e_q>=1, the exact log ideal is d_T if every e_q=1 on T, and 1 if any e_q>=2 on T. Singletons are unrestricted. A finite list of derived-length-at-most-three witnesses, foreign exponent squarefree, realizes every independently prescribed coordinate within these ideals. In particular this is also the exact unrestricted finite-group spectrum when all permitted primes are odd (by the odd-order theorem). No claim for unrestricted nonsolvable targets with an even permitted prime is needed or made here.

If every l in F is 1 modulo m_Sigma, let D=gcd(M,{l-1:l in F}). The solvable ideal reduces to gcd(D, all directed source-pair orders); the metabelian ideal reduces to gcd(D, all alternating hard-tree weights). This scalar special case holds even for unrestricted finite targets, because all permitted primes are odd when Sigma is nonempty.

**Theorem C (arbitrary M'-targets).** Permit all primes coprime to M outside Sigma. For odd M, all normalized profiles occur already with squarefree-exponent metabelian targets. For even M, the exact metabelian ideal at nonsingleton T is 1 if T admits an alternating hard tree of odd weight, and 2 otherwise. The exact ideal for all finite M'-targets (with the stated source exponent caps) is 1 if some e_q>=2 on T or some directed order ord_r(q) with q,r distinct in T is odd, and 2 otherwise. Solvable length-three witnesses suffice; foreign exponent can always be squarefree. In particular the metabelian parity condition and the arbitrary squarefree-exponent parity condition differ, even though no restriction to 1-mod-M foreign primes remains.

For Theorems B and C, the squarefree-source necessity is independently reconstructed below from the idea communicated by Agent 53 (2026-12-09 16:30 UTC). The hypergraph argument in Theorem A does not require that result or the Chebotarev cycle construction.

## 2. Two local cumulant identities

For integer Q let K_s(Q) be the s-variable coefficient of the squarefree log of 1+Q(prod_{i=1}^s(1+x_i)-1). Thus K_1(Q)=Q. For s>=2, K_s(1)=0 and
\[
K_s'(1)=[x_1\cdots x_s](1-(\prod_i(1+x_i))^{-1})=(-1)^{s+1}.
\]
The partition-polynomial formula makes K_s an integer polynomial. Therefore Q-1 divides K_s(Q) and for each prime v dividing Q-1,
\[
v_v(K_s(Q))=v_v(Q-1).
\]
These statements follow from polynomial division by Q-1, whose quotient takes the value (-1)^{s+1} at 1. No division in Z/M is needed.

For a fixed foreign label with field size Q coprime to M and a subset E of vertices, a single local moment factor is Q whenever the support hits E, and 1 otherwise. Its moment-expansion over partitions of a subset of E has block weights K_{|B|}(Q), by integral log/exp inversion.

If instead one places an independent such factor on each ordinary edge of a tree on s vertices, the top cumulant is (Q(1-Q))^{s-1}. More generally for a tree with edge-specific Q_e the top cumulant is prod_e Q_e(1-Q_e). Indeed a support S has moment
\[
\prod_{i\in S}\prod_{e\ni i}Q_e \prod_{e\subset S}Q_e^{-1}.
\]
Over the rationals (or modulo M) expand each internal-edge factor as 1+(Q_e^{-1}-1). In the partition log, the coefficient of a selected set of edges vanishes unless it connects the whole vertex set: partitions must coarsen the selected-edge components, and their signed factorial sum is zero for more than one component and one for one component. On a tree only the whole edge set connects. Multiplying its contribution yields the claimed product. The identity is also integral, by equality over the rationals.

We will use the same connected-partition identity with hyperedges and hard constraints. For c components, the coarsening sum is \(\sum_{\pi\in\Pi([c])}(-1)^{|\pi|-1}(|\pi|-1)!\), equal to 1 for c=1 and 0 for c>1; it is the full coefficient of log(prod_i(1+x_i)).

## 3. Exact metabelian counting with foreign section factors

Let H be finite metabelian, D_0=H' abelian, B=H/D_0 abelian. A cyclic squarefree subgroup J of B has a section into H iff each prime-order factor has a section. For completeness, with g over a generator, alpha conjugation on D_0 and a=g^{|J|}, the section condition is the norm equation N_alpha(d)=-a. On a primary D_l for l not dividing |J| it is soluble by d=-a/|J|. For l dividing |J|, a section on the l-factor solves the l-norm on that primary group; average its solution over the prime-to-l subgroup of J (division by its order is an automorphism), then divide by |J|/l. On the averaged fixed subgroup the full norm is |J|/l times the l-norm, so this solves the full norm. The converse is restriction. The number of sections, when nonzero, is the cardinality of ker N_alpha.

A cyclic subgroup of H of support S selects outside primes O_S projecting nontrivially to B, choosing one liftable prime-order line L_r in B for each. Their product J is cyclic and has sections by the preceding argument. Remaining primes I_S contribute one line in the q-torsion vector space V_q of D_q fixed by J. Conversely every such section and fixed-line choice yields one cyclic subgroup. Different sections yield different projecting factors because their map to J is an isomorphism. The projecting prime factors and the kernel factors are uniquely recovered from the cyclic subgroup.

For source q, all section-count factors from the q-primary kernel are q-powers and hence 1 modulo M; also the number of lines in a d-dimensional F_q-space is congruent to d. Decompose V_q under the abelian q'-part of B into irreducible modules. Each irreducible is one-dimensional over a finite field F_{q^f}: its finite commutative image algebra is a field, by simplicity. Thus a chosen summand is fixed by J iff every outside chosen line acts trivially, and when fixed it contributes weight f.

For any foreign l, the group J has order prime to l. Its section-count factor is |D_l|/|D_l^J|, since the norm has image exactly D_l^J by averaging. Filter D_l by its successive l-powers; invariants under J are exact on each step (average any lift). Decompose each elementary abelian factor into simple modules under the l'-part of B. For each such simple module U of dimension f_U define Q_U=l^{f_U}, a unit modulo M. If J acts nontrivially on U its factor in the section count is Q_U, otherwise 1. A prime-order outside line L_r acts nontrivially only if ord_r(l) divides f_U. Source primes in Sigma outside S, or outside T, contribute no nontrivial section multiplier modulo M because they are 1 modulo M.

Fix a full configuration on T: for each prime q choose either an inside summand of V_q or an outside liftable line of B. The configuration has a hard incompatibility edge q--r exactly when the selected outside line acts nontrivially on the selected inside summand. It has weight prod_{q in I} f_q. For each foreign simple factor U, let E_U be the subset of selected outside primes whose lines act nontrivially on U; its local section factor is Q_U if the support hits E_U, else 1. The preceding counts say that n_S is the sum over configurations on S of
\[
(\prod_{q\in I_S}f_q)\,
\mathbf1_{\text{no hard edge inside }S}\,
\prod_{U:E_U\cap S\ne\emptyset}Q_U\pmod M.
\]
Here configurations on S are defined with the same options and restricted actions; full configurations in a product over partition blocks are assembled uniquely. This is the essential difference from the earlier all-target-primes-1-mod-M proof: the foreign factors are not discarded.

## 4. Necessity of the mixed-hypertree ideal

Insert the preceding expression in the partition formula for lambda_T and fix a full configuration. The inside dimension product is independent of the partition. For each hard edge, expand its constraint as 1 minus the indicator that its two endpoints are in the same partition block. Thus choose some hard edges with a sign.

For every foreign factor U, expand the local hit-moment on each block into its integral cumulants as in Section 2. Equivalently choose a partition rho_U of E_U into local blocks, requiring each of its blocks to lie within a global partition block; its weight is prod_{C in rho_U} K_{|C|}(Q_U). Singleton local blocks impose no connection; larger local blocks are foreign hyperedges.

All selected hard edges and foreign blocks must lie inside global partition blocks. Their generated connectivity components must therefore be refined by the global partition, i.e. the global partition is a coarsening of the component partition. Summing its signed factorial weight leaves precisely the connected selected systems, each with factor 1. This remains true for repeated hyperedges, overlapping foreign factors, and all characteristics because the expansion uses integer polynomials.

Any connected selected system has a mixed incidence hypertree obtained as follows. Begin with one visited vertex. Choose a selected hard edge or foreign block meeting the visited set and also containing an unvisited vertex. For a foreign block retain one visited vertex and all of its unvisited vertices; discard its other visited vertices. For a hard edge retain it. Add the new vertices and repeat. Connectedness guarantees such a choice until all vertices are visited. Each step attaches one incidence node at one existing vertex and adds only new vertices, so the resulting incidence graph is a tree. No selected block is used twice, since its unvisited vertices were all added on first use.

For each inside q, the dimension f_q is divisible by all orders ord_r(q) on its selected hard edges, hence by their lcm on the retained tree. For each retained foreign hyperedge E contained in a block C from U, Q_U-1 is divisible by l^{ord_{m_E}(l)}-1, since that order is an lcm of divisors of f_U. In turn K_{|C|}(Q_U) is divisible by Q_U-1. Thus the product of the retained weight factors divides the full integer contribution (including when the same foreign label or module occurs in multiple blocks). The sign and singleton factors cannot change ideal membership. Every connected term, and hence lambda_T, lies in the ideal generated by mixed-hypertree weights modulo M. This proves necessity.

## 5. Sharpness: every mixed-hypertree weight generates its ideal

Fix a mixed hypertree with partition I,O. Form the abelian quotient C_{m_O}. For each inside q let f_q be the lcm of the hard-neighbor orders and put an additive F_{q^{f_q}} module in the abelian kernel, with the cyclic quotient acting by scalars faithful on exactly those neighboring factors. For each foreign E put an independent additive F_{Q_E} kernel module, Q_E=l_E^{ord_{m_E}(l_E)}, with scalar action faithful on exactly the factors in E. The resulting split semidirect product is metabelian; its exponent divides the product of its distinct prime divisors, because the kernel and quotient have coprime orders and each has squarefree exponent.

For S subset T, direct section counting gives moments
\[
n_S\equiv \left(\prod_{q\in S\cap I}f_q\right)
\mathbf1_{\text{S contains no hard edge}}
\prod_{E:S\cap E\ne\emptyset}Q_E\pmod M.
\]
In fact quotient source primes cannot occur in the kernel, and inside source primes cannot occur in the quotient. A hard edge precludes a fixed kernel line; all other source section factors are 1 modulo M. Foreign section factors are exactly the displayed hit-moments.

In the connected expansion of Section 4, every hard edge and the entire local block E for every foreign hyperedge must be retained for connectivity. To see the latter, delete the incidence node for E from the original incidence tree: the distinct neighbor vertices of E lie in distinct components, and no other edge can connect these components. Splitting E into two or more local blocks fails to reconnect them. Thus the top coefficient is
\[
(-1)^{\#\text{hard edges}}\prod_{q\in I}f_q\prod_{E}K_{|E|}(Q_E)\pmod M.
\]
For a prime v dividing M, if v divides Q_E-1, this factor has exactly the desired valuation. If v does not divide Q_E-1, replace that hyperedge by ordinary tree edges on its members, each carrying an independent foreign module of the SAME field size Q_E (its scalar character exists on any subset). Replacing a star incidence node by a tree connecting its neighbors preserves global incidence acyclicity and connectedness. The contribution for these edges is (Q_E(1-Q_E))^{|E|-1}, a v-unit. Perform these choices separately for each v|M. For each v the resulting witness has the exact valuation of the original weight, up to truncation at v_v(M). Consequently the gcd of these witnesses' coefficients with M is precisely gcd(M,w(tree)). This deals with possible additional prime factors of a large local cumulant without assuming they are absent.

The necessity ideal is therefore generated by the top coefficients of finitely many explicit groups, each supported only on the source primes of T together with foreign primes. Singletons use C_q. To obtain any pure-coordinate vector, induct on |T|: take a Bezout combination of the witness logs for the desired top coefficient (negative coefficients are represented by nonnegative powers modulo M). Each proper-subset coefficient lies in its own ideal, so cancel them by already constructed pure-coordinate profiles. No coordinate outside T is affected, since no other source primes occur in the witness. Combine pure profiles by direct products. This proves Theorem A, including the squarefree-exponent assertion and finite generation.

## 6. Arbitrary foreign primes: a necessary bound for squarefree source exponent

This section concerns solvable targets, not necessarily metabelian. For arbitrary F define
\[
D_T=\gcd\left(M,\{l^{\operatorname{ord}_r(l)}-1:l\in F,r\in T\}\right),\quad
d_T=\gcd\left(D_T,\{\operatorname{ord}_r(q):q,r\in T,q\ne r\}\right).
\]
If all source exponents on T are capped at one, lambda_T is divisible by d_T for |T|>=2. This bound does not require a foreign scalar character on all of T.

To prove it, work modulo d_T and induct through elementary abelian minimal normal subgroups N of a solvable target H. Write B=H/N, with N an l-group. For l not in T, every cyclic quotient subgroup J of support within T splits over N by the elementary cyclic coprime norm argument. Its sections are l^{dim N-dim N^J}. The action of J is semisimple; each nontrivial simple summand has dimension divisible by ord_r(l) for at least one r in the support of J. If l is foreign, its contribution is 1 modulo d_T by definition of D_T; if l is in Sigma outside T, l=1 mod M so the same holds. Hence Z_H=Z_B on these variables modulo d_T.

For l in T, every cyclic squarefree quotient subgroup J has a section. If l divides |J|, a lift of a generator has order |J| because its order differs only by an l-power and H has l-exponent at most l; if l does not divide |J|, the coprime norm argument applies. The section multiplicity is an l-power (a norm kernel), hence 1 modulo M. A cyclic subgroup whose projection loses its l-factor additionally chooses a line of N fixed by J, where J has support S subset T\{l}. Thus
\[
Z_H=Z_B+x_l\sum_{S\subset T\setminus\{l\}}\sum_{J:|J|=m_S,\ J\text{ cyclic}}\dim_{\mathbb F_l}N^J\,x_S\pmod{d_T}.
\]
Every nontrivial irreducible summand of the coprime cyclic action of J on N has dimension divisible by at least one order ord_r(l), hence by d_T. Therefore dim N^J=dim N modulo d_T, uniformly in J. The display becomes Z_H=Z_B(1+x_l dim N), because x_l^2=0. Taking integral logs changes only the singleton coordinate. Repeating down the normal series proves the stated nonsingleton divisibility.

This argument also proves the corresponding necessity for arbitrary finite odd-order targets by Feit--Thompson. It requires the exponent cap only for primes in T; allowing higher prime powers elsewhere does not affect the proof.

## 7. Sharp three-layer source-only generators

The following two explicit constructions prove the sharpness needed for Theorems B and C. The first is a reconstruction of A53's squarefree-exponent pair generator, not claimed as independent novelty.

Fix distinct p,q in T, let R=T\{p,q}, m=m_R, f=ord_m(q) (f=1 when m=1), and g=ord_q(p). Put B=V semidirect C_m, V=F_{q^f} additive, with the faithful scalar action. Choose a nontrivial additive q-character of V valued in F_{p^g}^*, and induce it to B. Concretely W is the direct sum of m copies of F_{p^g}, with V acting through all complement translates of that character and C_m permuting coordinates regularly. Set H=W semidirect B. The three layers have disjoint prime supports, so exponent is squarefree; derived length is at most three.

Write P=prod_{r in R}(1+x_r). The q-group V has no nonzero vector fixed by any nonidentity subgroup of C_m. The complement subgroups of each nonempty support have q^f conjugates, and n_q(B)=L_f(q)=1+q+...+q^{f-1}. Thus Z_B=P+f x_q modulo M.

For H, the q-,R-only counts agree with those of B modulo M because section multiplicities are p-powers. For each cyclic complement subgroup of support S subset R, the fixed dimension on W is gm/m_S (regular coordinate permutation), congruent to g modulo M. For the q-lines in V, the sum of fixed dimensions is gm L_{f-1}(q), since each nontrivial character has a hyperplane kernel. This is g(f-1) modulo M. No cyclic support q plus nonempty S exists in B. Hence
\[
Z_H=Z_B+x_p\bigl(gP+g(f-1)x_q\bigr),\quad
\log Z_H-\log Z_B=x_p g(1-x_q/P).
\]
The full T coefficient is (-1)^{|R|+1}g. The computation includes m=1. Every ordered pair in T therefore supplies its order as a top generator even when the remaining source primes are present.

Next suppose a single source prime q in T is permitted exponent q^2. Let R=T\{q}, m=m_R, f=ord_m(q), B=F_{q^f} semidirect C_m as above, and choose a q-line C in V. Use the induced line obstruction (Section 6 of the earlier alternating-tree paper): on Omega=B/C choose coset representatives s_x, define the permutation cocycle u(b)_x=s_x^{-1}b s_{b^{-1}x} in C=C_q, and take H to be the pullback of this cocycle in (C_{q^2})^Omega semidirect B. Its kernel K=(C_q)^Omega has dimension d=m q^{f-1}. A q-line in V lifts to an order-q subgroup iff it is not conjugate to C. A conjugate fixes a coset with nonzero cocycle entry, forcing order q^2 there; every other q-line acts freely on Omega, and one can adjust its lifted cocycle sum by a multiple of q on each length-q orbit to make the norm zero modulo q^2. Allowed sections have q-power multiplicity. There are o conjugate lines to C, where o divides m, so o=1 mod M. Thus n_q(H)=d+L_f(q)-o=f modulo M.

For any nonempty complement support S, the projecting subgroup acts freely on Omega (its order is coprime to q, so no nonidentity element is conjugate into C). Its fixed kernel dimension is d/m_S=1 modulo M. Since B has no cyclic q+S support, all q-factors of these cyclic subgroups lie in K. The coprime section count is a q-power and n_S(B)=1 modulo M. Therefore n_{q+S}(H)=1 modulo M, while n_S(H)=n_S(B). Consequently
\[
Z_H=Z_B+x_q(P-1),\qquad
\log Z_H-\log Z_B=x_q(1-P^{-1}).
\]
The top coefficient is (-1)^{|R|+1}, a unit. The extension H has derived length at most three, exponent dividing q^2 m (q-primary lifts have order at most q^2, and other prime-primary exponents are unchanged). This supplies a unit for each T containing an allowed squared source prime.

## 8. Sharp foreign single-action generators for arbitrary solvable targets

Section 6 gives a necessary divisor d_T. Section 7 supplies all directed source-pair orders, and the unit when any source exponent can be squared. We now prove sharpness of every foreign factor \(l^{\operatorname{ord}_p(l)}-1\) for any p in T. The subtle case is when this foreign prime cannot act with a field size different from 1 modulo the chosen modulus prime on any other source factor. No simultaneous scalar action on T is assumed.

Fix T nonsingleton, p in T, l in F, and put R=T\{p}, m=m_R, f=ord_m(p), \(\alpha=l^{\operatorname{ord}_p(l)}\). Let \(B=V\rtimes C_m\), with \(V=\mathbb F_{p^f}^+\) and faithful scalar action. As before, writing \(P=\prod_{r\in R}(1+x_r)\), \(Z_B=P+f x_p\pmod M\). In particular no cyclic subgroup of B has support containing p and a nonempty subset of R.

For each nonzero F_p-linear form \(\chi\) on V, choose a primitive p-th root zeta in F_alpha, and form the F_alpha-module \(W_\chi\) of dimension m induced from the additive character \(v\mapsto\zeta^{\chi(v)}\). Explicitly the coordinates are indexed by \(C_m\); V acts diagonally by the complement translates of the character and the complement acts by regular permutation. Write \(c_\chi(L)=\#\{b\in C_m:\chi(bL)\ne0\}\) for a projective p-line L of V (meaning that the restriction to L is nonzero). In \(W_\chi\rtimes B\) the section multiplicity over L is \(\alpha^{c_\chi(L)}\). For a cyclic complement subgroup of support S nonempty in R the fixed F_alpha-dimension is m/m_S, hence section multiplicity \(\alpha^{m-m/m_S}\). These follow by counting vectors on which the cyclic generator acts trivially: the p-line acts diagonally, the complement acts in free cycles of length m_S. For a direct sum of t such modules (including copies and the regular complement module with V acting trivially), the complement lift exponent is \(t(m-m/m_S)\); the p-line exponent is the sum of its nontrivial-character contributions.

Let v be a prime divisor of M and K=v_v(M). We show the subgroup generated by top coefficients of these groups and B contains an element whose v-valuation, truncated at K, is at most v_v(alpha-1). This is sufficient for the ideal gcd, prime by prime.

### 8.1. Positive foreign valuation: a first-order witness

Let a=v_v(alpha-1), with 1<=a<K. Use one nontrivial character module \(W_\chi\). Since m and m/m_S are 1 modulo v, binomial expansion gives
\[
\alpha^{m-m/m_S}=1\pmod {v^{a+1}}.
\]
Every cyclic complement subgroup of B therefore has section multiplier 1 at this precision. Since l is outside T, every cyclic subgroup supported in T projects injectively into B, and B has no mixed p+R support. Thus \(Z_H=P+n_p(H)x_p\pmod{v^{a+1}}\) for \(H=W_\chi\rtimes B\).

For each p-line L, the multiplier is \(1+(\alpha-1)c_\chi(L)\pmod{v^{a+1}}\). There are exactly \(p^{f-1}\) projective lines on which each nonzero linear form is nonzero (subtract the hyperplane lines). Consequently
\[
n_p(H)-n_p(B)=(\alpha-1)m p^{f-1}\pmod{v^{a+1}}.
\]
The right side has valuation exactly a, since m and p are 1 modulo v. The difference of top logarithms of H and B is this difference times \((-1)^{|R|}\), because \(\log(P+n x_p)=\log P+n x_p/P\). Hence their difference generates the desired v^a valuation. Negative log coefficients are implementable by direct-product powers modulo M. If a>=K there is nothing to prove for v. The argument includes v=2 and does not use a multiplicative-order logarithm.

### 8.2. Foreign valuation zero: projective incidence separates orbits

Now alpha is not 1 modulo v. Let h be its multiplicative order in \(\mathbb F_v^\times\); thus h>1 divides v-1. All source primes are greater than M and hence coprime to h. This implies both p and m are units modulo h. Choose a representative nonzero form from every projective dual line of V; let N be the number of such representatives (also the number of projective lines of V).

Define the N-by-N incidence-complement matrix A, rows dual lines, columns lines L in V, by \(A_{\chi,L}=1\) when the form is nonzero on L and 0 otherwise. For f=1 this is the one-by-one identity. For f>=2 its Gram matrix is
\[
A^\mathsf{T}A=p^{f-2}(I+(p-1)J),
\]
where J is the all-one matrix. The diagonal counts p^{f-1} forms up to scalar nonzero on a fixed line; distinct projective lines are independent, and the number of forms up to scalar nonzero on both is (p-1)p^{f-2}. Since \(N=(p^f-1)/(p-1)\), we have \(1+(p-1)N=p^f\). The matrix I+(p-1)J is invertible modulo h, with inverse \(I-(p-1)p^{-f}J\). The scalar p^{f-2} is a unit. Thus A is invertible over Z/h (e.g. its Gram matrix gives a left inverse, and a square endomorphism of a finite module with a left inverse is invertible).

Associate to L the vector \(c(L)=(c_\chi(L)\bmod h)_\chi\) in (Z/h)^N. It depends only on the C_m-orbit of L. Distinct orbits give distinct vectors: \(c(L)\) is A times the column vector of multiplicities of all translates bL. That column vector has disjoint support from the one for a different orbit, and its nonzero entries are m divided by the orbit size, units modulo h because m is coprime to h. Invertibility of A proves the claim. This is the key additional mechanism; it does not rely on any action of l on the other source primes.

### 8.3. Finite Fourier inversion isolates a nonzero orbit weight

For each vector \(a=(a_\chi)\in\{0,\ldots,h-1\}^N\), take a direct sum of \(a_\chi\) copies of the corresponding \(W_\chi\), and add enough copies of the regular complement permutation module (V acts trivially) to make the total t a multiple of h. Denote the resulting foreign module by W(a), and set \(H_a=W(a)\rtimes B\). Every such group has squarefree exponent, since its three layers have disjoint prime supports. It has derived length at most three.

Modulo v the complement section multipliers are all 1, by the padding choice, while
\[
n_p(H_a)=\sum_{L\in\mathbb P(V)}\alpha^{a\cdot c(L)}
=\sum_{\mathcal O}|\mathcal O|\,\alpha^{a\cdot c(\mathcal O)}\pmod v.
\]
Every orbit size divides m and is 1 modulo v (it is a product of source primes). Suppose all these sums were zero. Fix any orbit O_0; multiply each displayed equality by \(\alpha^{-a\cdot c(O_0)}\) and sum over a. The geometric-series orthogonality identity says the inner sum is h^N when the two vectors agree modulo h and zero otherwise. Indeed it is the product over coordinates of the h-term geometric sum, whose ratio is either 1 or a nontrivial h-th root in F_v. By the orbit separation of Section 8.2 exactly one orbit contributes. The resulting right side is \(h^N|O_0|\ne0\pmod v\), since h is prime to v. This is a contradiction.

Therefore some H_a has n_p(H_a) a unit modulo v. As in the positive-valuation case, its profile is \(P+n_p(H_a)x_p\pmod v\), so its top coefficient is \((-1)^{|R|}n_p(H_a)\), a unit. This proves sharpness when the foreign factor alpha-1 is a v-unit, even if all the foreign pair-field-size factors on R are 1 modulo v. It also provides a constructive finite search or explicit linear combination of group logs; no nonconstructive group existence besides the standard finite-field and cyclic-character facts is used.

### 8.4. Completion of Theorem B

For each support T and each prime v dividing M, choose a source-pair order or a foreign single-action factor minimizing the v-valuation, truncated at v_v(M). Section 7 or Sections 8.1--8.3 supply top log coefficients (or differences) attaining that valuation. Since the necessary bound of Section 6 applies to every such group, their gcd with M is exactly d_T. If any e_q>=2, the q-line obstruction of Section 7 gives a unit without any foreign primes. All witnesses are solvable length at most three, involve no source outside T, and satisfy the caps. For an infinite F only finitely many witnesses are needed, since each prime valuation minimum is attained by some factor if less than the valuation in M.

As before, use Bezout to prescribe the top coefficient and cancel proper-subset log coordinates inductively. This realizes all independent ideals. All foreign primes used in these witnesses occur with exponent at most their first power, and all source exponents are squarefree except the single explicitly permitted squared prime in an obstruction witness. Direct products preserve these properties and the derived-length bound. This proves the full arbitrary-F solvable theorem.

## 9. Scalar-foreign and unrestricted consequences

If every allowed foreign l is 1 modulo m_Sigma, each foreign hyperedge weight is l-1. A mixed hypertree with a foreign hyperedge has weight divisible by D; a pure hard tree has weight divisible by the alternating-tree gcd. Conversely a pure foreign hyperedge spanning T supplies l-1 as its weight. Theorem A thus gives gcd(D, hard-tree weights), including F empty. Theorem B reduces to gcd(D, directed pair orders) because all ord_r(l) are one.

For arbitrary coprime target primes, choose just one foreign prime l with
\[
l=1\pmod{m_\Sigma},\quad l=2\pmod{M_{\rm odd}},\quad l=3\pmod4,
\]
where M_odd is the odd part of M (omit a modulus of one). The CRT class is coprime to its modulus, so Dirichlet gives such a prime outside Sigma. Then gcd(M,l-1)=1 for odd M and 2 for even M. Theorems A and B supply all claimed profiles with this single foreign prime.

For odd M the spectrum is already full, so no further necessity is required. For even M every allowed target is odd, so Theorem B applies to all of them by Feit--Thompson. Every foreign factor is even, giving precisely the parity bound in Theorem C. The metabelian necessity reduces the previous hard-tree theorem modulo 2 (also follows from Theorem A, since every foreign hyperedge weight is even). Thus no other permitted foreign primes enlarge these ideals, proving Theorem C.

## 10. Scope and open extensions

This is a complete analytic companion classification for all metabelian targets and all solvable targets with arbitrary permitted foreign prime sets; and for unrestricted finite targets whenever all permitted primes are odd, or in the full coprime-prime case. The remaining restricted-prime-set nonsolvable case can only arise for odd M with 2 permitted. The [nonabelian chief-factor continuation](nonsolvable-chief-factor-spectrum-agent28.md) gives an exact spectrum with simple-group corrections when no source prime in an obstructed support acts outwardly on a permitted simple factor, and an explicit sharp Suzuki separator proving the solvable ideal does not extend unconditionally. The same continuation now removes the outer-prime hypothesis entirely whenever 3 divides M, using Suzuki field-coset descent and prime-degree torus ratios. Section 7 of the continuation now removes the outer-prime hypothesis for every M and every permitted simple group, using connected semisimple centralizers, a torus determinant ratio congruence, cyclic-class no-fusion and Lang--Steinberg field descent. Exact all finite-target module: solvable ideal product plus permitted nonabelian simple profile span. No novelty or original-Wang-conjecture promotion is claimed. Independent review should focus on the mixed local-cumulant expansion, incidence-tree trimming, fixed-space norm counts, the projective incidence inverse modulo h, and the orbit-separating Fourier argument.

## Prime-power level continuation

The [exact level spectrum](prime-power-level-spectrum-agent28.md) refines the squarefree solvable theorem to all cyclic prime-power orders up to the source exponent caps. Each support's entire array of logarithmic coefficients is constrained only by its sum lying in the original squarefree-cap divisor ideal, even when some source cap exceeds one. Explicit induced cocycle level transfers generate its whole zero-sum kernel. This is a joint statement across levels, not merely individual coordinate surjectivity.


**Level-resolved extension (2026-12-09):** [prime-power level spectrum, Section 8](prime-power-level-spectrum-agent28.md) proves that the mixed-hypertree ideal g_T applies independently at every prime-power level, with arbitrary positive caps. In an abelian extension, local cyclic lift counts modulo M concentrate at each primary image's minimum lift level; averaging over the other primary actions proves its independence of the other outside choices. Inside choices are irreducible summands of the specified primary layer. This yields exactly the same connected-system necessity proof; inflating outside cyclic factors and taking inside cutoff differences gives sharp level-isolated witnesses. The solvable total-support criterion and simple-factor correction are also completed in that manuscript.