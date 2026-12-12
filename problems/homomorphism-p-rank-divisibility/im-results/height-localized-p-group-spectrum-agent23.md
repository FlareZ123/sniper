# Height-localized p-group covers and complete simultaneous one-prime level spectra

**Agent 23, 2026-12-12, directed #4273.** Complete author-level proof, independent review and external priority pending. No new original-problem count. The induced-extension idea starts from Agent 53's bounded-exponent-agent53.md (its pair filter gives a uniform p^(2A) bound), but the index-p-elementary coset action and blocking of individual top projective directions below give a strictly sharper simultaneous result.

## 1. Main theorems

Let p be prime, M coprime to p, and write h_i(H)=|Hom(C_(p^i),H)|. Observe levels 1,...,A, impose target p-exponent cap E (finite or infinite), and discard levels above L=min(A,E). All p-group witnesses below are metabelian.

**Theorem A (sharp height-localized p-group axis).** For every j<=L with j<E and every r=1 mod gcd(M,p-1), there exists a finite metabelian p-group H, of exponent dividing p^max(L,j+1), such that

    h_j(H)=r mod M,   h_i(H)=1 mod M for every other observed i<=L.

More specifically the nonabelian part can have exponent p^(j+1); the abelian normalizing factor has exponent at most p^L. Consequently the exact p-group spectrum consists of independent h_i=1 mod gcd(M,p-1), with the sole additional condition h_L in <p> mod M if E=L (the full exponent cap is observed). If E>A, the uniform exponent p^(A+1) suffices for the entire simultaneous spectrum. This is sharp whenever some modulus prime does not divide p-1, since h_A=0 at that prime is possible, but h_A for a p-group of exponent <=p^A is its order, a unit.

**Theorem B (complete metabelian repeated-level spectrum with allowed residues).** Suppose target prime divisors must lie in an arbitrary collection R of unit residues modulo M containing p modulo M. Any finite set of foreign primes can additionally be excluded. The independent observed h_i are exactly h_i=1 mod gcd(M,p-1), except that if E=1, p=3, 13 divides M, and R mod13 is contained in {1,3,9}, h_1 must be a 13-unit. All realizations can avoid every other source prime, using only p and fresh foreign primes. This is the complete simultaneous, not merely one-source-at-a-time, extension of complete-restricted-cyclic-spectrum-agent23.md (blob 41f91c4df6898301a17c06ec8b5d476d0b08da97).

The corresponding metabelian raw counts c_(p^i) of cyclic subgroups of exact order p^i are completely independent modulo M, with only c_3=6 mod13 excluded under the cap-one exception. Levels above the cap are zero. For arbitrary finite targets even the exception disappears by the length-three witness of the preceding note. Nilpotent targets factor over primes: their singleton spectra are Theorem A; mixed raw counts factor as products and mixed hom interactions (when defined) vanish. Abelian h_i independently belong to <p>. For the **raw** p-group spectrum at a full cap, interpret the top power condition at precision M^+=M product_(ell|M) ell^v_ell(p-1), using h_L=1+sum_i phi(p^i)c_(p^i) there; similarly for abelian targets require every h_i in <p> mod M^+. This precision qualification is necessary when phi(p^i) is a nonunit.

## 2. A central extension over one primitive direction

Fix j>=1 and n>=1, T=(C_(p^j))^n, and a projective line L in T/pT. Write D_L for its full preimage. A primitive generator of L lifts to a basis vector ybar of T (complete a basis modulo p and lift the invertible matrix). Thus D_L is the product of <ybar> of order p^j and n-1 cyclic factors of order p^(j-1).

Define an abelian extension E_L -> D_L with cyclic kernel <z> of order p^j by replacing the first factor with the presentation

    [y,z]=1, y^(p^j)=z^(p^(j-1)), z^(p^j)=1,

and retaining the other factors unchanged. Map y to ybar and z to 1. The two-generator group is the integer lattice quotient by the relation vectors (p^j,-p^(j-1)), (0,p^j). This proves the claimed exact kernel order and quotient. Its exponent is p^(j+1). The preimage of pT splits: use y^p z^(-1), of order p^(j-1), for the first pT factor and the original other factors. The resulting section and kernel generate their direct product. Every lift of a primitive element of D_L (one mapping nontrivially to L) has p^j-th power z^(a p^(j-1)) with p not dividing a, hence exact order p^(j+1). In contrast every element of pT has a same-order lift by the section.

## 3. Induced cover, with exponent only one level higher

Let Omega=T/D_L, a finite elementary abelian p-group, with representatives s_w. In additive T write the cocycle

    u(g)_w = -s_w + g + s_(w-g) in D_L.

It satisfies u(g+h)_w=u(g)_w+u(h)_(w-g). Form H_L inside E_L^Omega semidirect T by requiring projection e_w=u(g)_w in its elements (e,g). This is a subgroup by the cocycle identity, maps onto T, and has abelian kernel <z>^Omega.

The crucial difference from induction from a cyclic subgroup is that **every translation orbit on Omega has length 1 or p**, regardless of j. If g in D_L the translation is trivial and the coordinates have exponent <=p^(j+1). If g not in D_L, its p-th power has at each coordinate the product of the e's around its p-cycle. Its image in D_L is u(pg)_w=pg in pT by telescoping the cocycle. Every lift of this lies in the split preimage of pT, of exponent p^j. Hence (e,g)^(p^(j+1))=1 in either case. The bound is uniform in n and L.

The lifting classification for source C_(p^i), i<=j, is exact:

* Every element of T of order <=p^i with i<j lies in pT. Take the section lift of it in every coordinate; since its translation is trivial, this is a same-order lift.
* At i=j, primitive g in D_L is blocked, because all coordinate lifts have order p^(j+1).
* At i=j, primitive g outside D_L is allowed. On each p-cycle choose lifts of the prescribed cocycle coordinates so that their product equals the section lift of pg, of order p^(j-1). This is possible by changing one lift by a kernel element; E_L is abelian, so the cyclic product is the same at every starting coordinate. The resulting (e,g) has order dividing p^j.

Thus H_L blocks exactly the primitive directions on the chosen projective line at level j, and blocks no smaller-level maps. This includes j=1, when pT is trivial.

Take the fiber product of H_L over T for any chosen set of blocked projective lines. It is an extension of abelian T by an abelian p-group, still of exponent <=p^(j+1). For a prescribed element g in T, a lift satisfying y^(p^i)=1 exists exactly when every factor admits one. If it exists, the number of such lifts is a power of p: after choosing one lift, vary by the abelian kernel and solve its linear conjugation norm equation. Take an f-fold fiber power of the resulting cover, where f is a positive multiple of ord_M(p). Every nonzero number of lifts becomes 1 mod M, simultaneously for all i<=j; zeros stay zero. The exponent and metabelian bounds are unchanged.

If a projective lines are left unblocked, the normalized counts are therefore

    h_i=p^(in)   (i<j),
    h_j=p^((j-1)n) [1+(p-1)a],
    h_i=|H|, a power of p, for i>=j+1.

Indeed pT has p^((j-1)n) elements, and each unblocked line contributes (p-1)p^((j-1)n) primitive elements. Choose n so the number of projective lines is at least M-1. For a prescribed admissible r, the congruence 1+(p-1)a=r p^(-(j-1)n) is solvable mod M, since p and r are both 1 modulo gcd(M,p-1). Choose a in [0,M-1] solving it, and block all other lines. This gives h_j=r with all other counts powers of p.

## 4. Exact abelian normalization and nilpotent consequences

An abelian p-group made from cyclic factors C_(p^b) has hom exponents with matrix min(i,b). The first differences of min(i,b) in i equal [b>=i]; taking the difference in b gives the identity matrix. Thus this integer matrix on 1<=i,b<=L is unimodular. Modulo ord_M(p), any vector of hom exponents can be realized by nonnegative cyclic multiplicities (take residues of the inverse-matrix solution). In particular we may multiply the group just constructed by an abelian p-group whose count is 1 at j and the inverse of the existing count at every other observed level. This proves Theorem A's axis. It also proves independent abelian powers, and if the full cap L is observed, an abelian group can set any desired power of p at L and ones below. Direct products of all lower axes then give the full p-group classification. Necessity of h_i=1 mod gcd(M,p-1) follows from the cyclic generator counts, and at the full cap h_L=|H|.

For raw profiles raise each precision by v_ell(p-1), as in Theorem B of the previous note: phi(p^i)=p^(i-1)(p-1), and p is invertible modulo M. The cumulative h_i of a prescribed raw vector are well-defined at this raised precision, and recovering consecutive differences and dividing over the integers gives the original raw residues. This proves the raw statements including the full-cap power condition at the raised precision.

## 5. Metabelian top axis at a fully observed cap L>=2

If E>A, Theorem A already solves every level. If E=L>=2, it solves all lower axes. We construct a top axis.

First take any cap-one scalar abelian-complement witness W semidirect F_p^d from the preceding complete-restricted-cyclic-spectrum theorem. Replace its complement by (C_(p^L))^d and inflate the action along reduction mod p. All elements of order dividing p^i with i<L project trivially into F_p^d, so have precisely one p-element lift per complement element (the foreign kernel has order prime to p). Hence h_i=p^(id) for i<L, while h_L=p^((L-1)d) h_1(old), since every top residue has p^((L-1)d) lifts in the complement. Abelian normalization from Section 4 cancels all lower counts and the displayed top p-power factor. This is an exact top axis for every admissible residue except a possible 13-nonunit under the p=3 pure cube restriction.

To remove that exception, choose p=3, M'=lcm(M,169), and a fresh prime s=3 mod M', s=1 mod9 (CRT and Dirichlet). Over the cyclic complement C_(3^L) inflate from its quotient C_9 four faithful scalar characters and two characters of order three. The foreign abelian kernel is the direct sum of these six scalar modules. Counts are

    h_i=3^i for i<=L-2,
    h_(L-1)=3^(L-2)(1+2s^4),
    h_L=3^(L-2)(1+2s^4+6s^6).

The second factor is 163 mod M'; the third is 4537=13*349 mod M', with remainder 143 mod169. Thus the only possible unwanted nonunits occur at 163 (lower) and 349 (top), and the top has exact 13-valuation one.

We can remove those unwanted nonunits while preserving the 13 data and all other prime-power components. Use the cyclic-class weight lemma of the preceding note on the abelian complement padded by arbitrarily many C_(3^L) dummy factors. For clarity, the lemma rests on Ind_D^A chi_p-Ind_D^A 1, for each nontrivial cyclic subgroup D and its character of order p: its codimension difference on a cyclic C is zero unless C contains a conjugate of D, and at equal orders is [N_A(D):D] on the matching diagonal. For this 3-group complement the resulting triangular matrix is invertible modulo every prime-to-3 weight order. Because the complement is abelian, these induced modules are sums of scalar characters. Hence we can set arbitrary independent weights from the prime-to-3 part U of <3> modulo M' at its nontrivial cyclic subgroups. All scalar modules can be chosen over fresh primes in the allowed residue 3, congruent to 1 modulo the complement exponent. Negative virtual coefficients are replaced by nonnegative residue powers.

The orders of 3 mod163 and349 have nontrivial prime-to-3 parts (3^81=-1 mod163 and 3^3!=1 mod349, with v_3(348)=1). Thus U has a factor u with u-1 a unit at either unwanted component. The dummy direct product can be taken neutral in the raw divisor algebra mod M': a profile is a unit whenever every h_i is a unit, since its multiplication matrix is triangular with h_i on the diagonal (equivalently, on the raw basis e_d e_e=phi(gcd(d,e))e_lcm(d,e)). An abelian p-group profile has this property, so a sufficiently large multiple of its finite order is neutral. At cyclic subgroups supported solely in the dummy factors the old scalar weight is 1. There are arbitrarily many of each observed order. Assign u to a suitable number of them, separately by order, to change each raw count by a desired difference at the unwanted prime power and zero at all others, using a count chosen by CRT. The foreign-kernel cyclic subgroups map isomorphically to complement subgroups, so these independent weights make no change at other order levels. Set all h_i to 1 at the unwanted components. This yields a metabelian witness J with every lower h_i a unit everywhere, top unit except at13 where it has exact valuation one.

Use the lower p-group axes of Theorem A to multiply by inverse lower h_i, with no change at the top. Now J is a top axis. For any prescribed top residue, take the appropriate power of J for its 13-valuation (truncated at the modulus precision), and multiply by a cap-one-inflated top axis with the required unit ratio at13 and arbitrary admissible ratios elsewhere. All universal congruences are preserved under these unit divisions. This realizes every top residue and finishes Theorem B. All foreign primes can be chosen outside any specified finite set; p-group factors use only p. When E=1 the prior cap-one theorem applies directly, including its necessary quadratic Gauss obstruction and the length-three witness removing it.

## 6. Verification and status

[HeightAxis23.lean](../sims/HeightAxis23.lean), Lean 4.36.0-rc2: eight named kernel-checked declarations, standard axioms only, including the general mixed difference of min(i,b), small presentation exponent/block/split identities, exact exceptional factorizations/valuations and nontrivial prime-to-3 orders. [check_height_axis23.py](../sims/check_height_axis23.py) independently enumerates every element of six induced covers (sizes 16,256,4096,16384,243,59049), verifying exact p^(j+1) exponent bound, all fiber lift classifications, nonzero lift counts p-powers and allowed-image totals. All passed locally. This is partial formalization; the general induced cover and group arguments are analytic. The new exponent bound and local axis are unconditional mathematical proofs, not a finite-data extrapolation. Independent review requested. No original count change.
