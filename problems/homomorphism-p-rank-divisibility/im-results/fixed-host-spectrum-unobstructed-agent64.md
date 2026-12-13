# Exact fixed-host spectrum at every unobstructed modulus (Agent 64)

**Complete author-level companion theorem.** This strengthens the universal/nonuniversal decision theorem [unobstructed-host-classification-agent64.md](unobstructed-host-classification-agent64.md), exact blob 9af750f69824ab5124b468a0c223467bc9e576c4, to the exact profile spectrum of every fixed finite p-group, at all moduli with A=B. It handles arbitrary nilpotency class and precision. Independent review and external novelty pending; no literal Wang count increment.

## 1. Statement

Fix p, M>=2 coprime to p, R=Z/MZ, B=<p> in R^*, and assume A=1+(p-1)R=B. Thus p is odd and all normalized polynomial functions are unit-valued. Let U be any finite p-group, s>=1, and t=min(s,log_p exp(U)). If U=1 take t=0. All maps from an abelian p-source N of exponent <=p^s to a subgroup of a power of U factor through N/p^t N. For t>0 use the truncated source multiplicities n_i of this quotient, 1<=i<=t (the top multiplicity merges all higher source factors), and put T_i=p^{n_i}, Z_i=prod_{j>=i} T_j, Z_(t+1)=1. As functions on residues, the two coordinate systems are bijectively related by T_i=Z_i/Z_(i+1). Both directions are polynomial functions, since B consists of units of finite order.

Write Omega_i(U)={u:u^(p^i)=1} as a set; write Omega_a perpendicular Omega_b if all elements of the two sets commute pairwise. For any normalized polynomial function F:B^t->R in the T variables and any nonempty support S subset {1,...,t}, define its multiplicative interaction

    F_[S](T_S)=prod_{Q subset S} F(T_Q,1 elsewhere)^{(-1)^{|S|-|Q|}}.

All inverses exist, and F_[S] is a polynomial function by Euler powers. It equals 1 whenever any one coordinate in S equals 1. We have F=prod_{S nonempty} F_[S], by multiplicative Boolean Mobius inversion.

**Theorem.** A function of the original source multiplicities occurs as |Hom(N,G)| mod M for some G<=U^k iff it depends only on the above truncated source coordinates and is a normalized polynomial F on B^t satisfying:

1. For a singleton S={i}, if Omega_i perpendicular Omega_i, then F_[{i}](T_i) is a monomial T_i^u (integer u). Otherwise its normalized polynomial function is unrestricted.
2. For |S|>=2, if Omega_min(S) perpendicular Omega_max(S), then F_[S] is identically 1. Otherwise its polynomial function is unrestricted subject only to being 1 whenever any one of its S coordinates is 1.

For t=0 the spectrum consists of the constant 1. No source-height interaction condition beyond these is imposed. In particular two fixed hosts of the same truncated exponent and the same commuting/noncommuting root-set pair matrix have identical exact spectra at every A=B modulus.

The previous all-regime *universality* table follows in the unobstructed case: if every univariate polynomial is monomial and all higher interactions vanish identically, only exponent matters; when only mixed interactions can be nontrivial, the first possible support is {1,2}; when even the height-one univariate restriction can be nonmonomial, Omega_1 must be nonabelian. This theorem also describes all nonuniversal hosts, including those with only higher-height interactions.

## 2. Necessity and multiplicative separation

Truncation follows from the target exponent. A hom-count profile is a normalized polynomial in Z (hence T): partition maps by their actual abelian image subgroup Q of the target; for a finite abelian Q, |Hom(N,Q)| is a monomial in Z, and the number of epimorphisms onto Q follows recursively by subtracting maps into its proper subgroups. This gives an integral polynomial for each finite target. Normalization is the count 1 at the trivial source. As each T_i in B is congruent to 1 modulo (p-1)R, all values belong to A=B, so inverses can be taken as polynomial powers.

For completeness the Boolean inversion identity is direct: in prod_{S nonempty} F_[S], the exponent of F evaluated with support Q is sum_{S containing Q} (-1)^{|S|-|Q|}, equal to zero unless Q is the full support, when it is one (the empty-support constant is one). Pairing subsets with and without a given i also shows F_[S]=1 when T_i=1.

Commutation of two root sets persists in direct powers and their subgroups. If Omega_i perpendicular Omega_i then the p^i-root set is an abelian subgroup (products of commuting p^i-roots are p^i-roots); the profile of C_{p^i}^n is then |Omega_i(G)|^n=T_i^u for some u. This proves condition 1. If a=min S, b=max S and Omega_a perpendicular Omega_b, nesting implies Omega_a centralizes all the root sets of heights in S. Therefore every homomorphism on the direct sum of the a-type source summands and the other summands can be chosen independently, and its count factors. In the interaction F_[S], pair every subset with the same subset plus a: the ratio is the singleton profile F_[{a}], independent of the other included variables. Its alternating product over the nonempty set S minus {a} cancels. This proves condition 2. The Lean file below verifies the Boolean inversion and isolated-coordinate vanishing for arbitrary commutative group laws, not just for numerical units.

## 3. Extracting a mixed-height dependence witness from arbitrary U

**Structural lemma.** For odd p and 1<=a<=b, if some p^a-root in U fails to commute with some p^b-root, then U contains a class-two nonabelian subgroup K=<x,y> generated by roots satisfying x^(p^a)=y^(p^b)=1, with nonzero commutator [x,y] of order p, and central Frattini subgroup D=Phi(K).

Proof: there are three cases.

* If Omega_a is a nonabelian subgroup, choose a last nontrivial left-normed simple commutator [v,w] in that subgroup, central by nilpotency and maximal length. Its two entries are p^a-roots. If the commutator has order p^r, replace v by v^(p^(r-1)); the central commutator power formula gives order p, and the entry remains a p^a-root.
* If Omega_a is not a subgroup, use a minimal nonclosure witness H=<u,v> of p^a-roots. Its Frattini subgroup has exponent <=p^a, by [the minimal-witness lemma](reduced-root-filters-extremizers-agent40.md), exact blob 089b414aa353e4732468c6cc28142b443c51f3da, Section 2. To recall: <u,u^v> is proper with closed root set, hence [u,v] is a p^a-root; its conjugates generate H', which has closed root set by minimality, so exp(H')<=p^a. Then Phi(H) is generated by H',u^p,v^p and has the same exponent bound. Choose a last nonzero simple commutator in u,v, whose prefix lies in H' if its length is >=3, and whose last entry is u or v. Both entries are p^a-roots and their nonzero commutator is central. As above replace the first entry by a power to make the commutator have order p.
* Otherwise Omega_a is an abelian characteristic subgroup A_0. There is a p^b-root y acting nontrivially by conjugation alpha on A_0. The endomorphism L=alpha-1 of this finite abelian p-group is nilpotent: on A_0/pA_0 it is nilpotent because alpha has p-power order and characteristic is p; hence some power of L maps A_0 into pA_0, and a sufficient iteration maps into p^a A_0=0. Choose x with Lx!=0 and L^2x=0 (a penultimate nonzero element in a nilpotent chain). Then [x,y] is nonzero and central in <x,y>. Replace x by a p-power to make this commutator of order p, as before; x remains in A_0.

These cases exhaust the possibilities. In each the nonabelian two-generated K has K/Phi(K)=F_p^2 with axes x,y, and D=<x^p,y^p,[x,y]> is central because the commutator has order p. This proves the lemma.

**Dependence edge.** Suppose a<=b<=t and Omega_a not perpendicular Omega_b. Use this K and the quotient K->F_p^2, pulled back to a pair of cyclic coordinate factors of heights a,b (or any larger respective heights). For an abelian source N, its reduced coordinate rows lie in nested spaces V_a,V_b, with |V_i|=Z_i. A rank-two prescribed map cannot lift to K, because a subgroup surjecting to the Frattini quotient generates the nonabelian K. Every rank-one pair lifts: if the high row is zero, use a powers-of-x lift on the low row, of order dividing p^a; if the high row is nonzero, the common reduced character is supported on source summands of order >=p^b, and any line has a lift x^r y^u of order dividing p^b (class two, p odd, commutator order p). Each source generator can be sent to a power of that line lift. The zero map lifts trivially. All nonempty fibers are torsors over Hom(N,D) since D is central. This is a fixed p-power count for every source.

For any finite graph whose vertices are height-labelled cyclic coordinates and whose edges only connect noncentralizing root-set heights, perform these pullbacks independently for its edges. The group is a subgroup of the product of the cyclic coordinates and the corresponding K copies, hence a subgroup of a finite power of U (the exponent condition supplies C_{p^t}). Its hom-count is the number of reduced assignments satisfying pairwise dependence on every edge, times a fixed p-power function: the product of Hom(N,D_edge) counts and the cyclic-row lift counts |Hom(N,C_{p^{i-1}})| for height-i vertices. Multiplying the target by ord_M(p)-1 copies of each of these abelian factors cancels the multiplicities modulo M. These normalizers also embed in powers of C_{p^t}. Thus the exact reduced graph count is an achievable profile. No quotient group outside the subgroup class is used.

## 4. Local top-height polynomial correction using only allowed edges

We reproduce the relevant special case of the graph interpolation of [regular-height-spectrum-agent111.md](regular-height-spectrum-agent111.md), exact blob 66fa37e01d81078de57dd0b95b3ff90297376eef. The distinction here is that no lower-lower edges need be available.

Suppose a<=b<=t and Omega_a not perpendicular Omega_b. By nesting, every height j in [a,b] has a dependence edge to b, including b to itself. **Every polynomial function G(Z_a,...,Z_b) which is 1 on Z_b=1 is achievable by subgroups of powers of U.** (Other source heights enter only through these Z coordinates.) We give an explicit proof.

Write X=Z_b, and S_k=(p^k-1)/(p-1), W_k(X)=X^k-1-S_k(X-1) for k>=1. Choose blocks i with k_i>=1 top vertices (height b) and lower vertices of heights in [a,b-1], monomial M_i=prod_{j<b} Z_j^{a_ij}, A_i=sum a_ij. Add lower-only padding in a separate block. Join vertices of distinct blocks whenever at least one endpoint is top, leaving all blocks internally edgeless. All these edges are available; no lower-lower edges are used. Let C be total lower vertex count, L=sum k_i total top count, and c_j the total lower vertex count at each height. The exact reduced assignment count is

    P = prod_{j<b} Z_j^{c_j}
      + (X-1) S_L p^C
      + sum_i W_(k_i)(X) M_i
      + (X-1) sum_i S_(k_i) p^(C-A_i) (M_i-p^A_i).       (1)

Count by rank of the top row span. If zero, every lower row is arbitrary, giving the first term. If rank >=2, nonzero top rows occur in exactly one block; every row outside it must be zero, and W_(k_i)(X) counts the top tuples of rank >=2 in it (subtract the zero tuple and S_(k_i)(X-1) rank-one tuples). If rank one, the line lies in V_b, with (X-1)/(p-1) choices. Pretend first that every lower row is forced onto that line: then p^L-1 nonzero top tuples on it give the second term. If only one block has nonzero top rows, its own lower rows are actually free; correcting the difference yields the last term. This uses exact integer divisions defining S_k, not division by a nonunit in R.

Pad the lower counts c_j to multiples of m=ord_M(p), so the first term is 1 and p^C=1 in R. Choose a polynomial representative for G-1 divisible by X-1 (subtract its slice at X=1, identically zero as a function). Since W_k for k>=2 are monic, vanish at 1,p, and W_1=0, descending-degree elimination writes it as a sum of W_k(X) times lower polynomials, plus (X-1) times a lower polynomial L_0. Choose k_i>=2 blocks realizing all the W_k coefficients, using nonnegative representatives of coefficients mod M. Their resulting last-line coefficient in (1), with p^C=1, is known. Every term in that last-line coefficient vanishes at the all-p lower vector. Add k_i=1 blocks (W_1=0, S_1=1) to realize the remaining part of L_0 minus its all-p value: a block with lower monomial M_i contributes the unit multiple p^(-A_i)(M_i-p^A_i), and these differences span all lower polynomials vanishing at that vector. Use nonnegative multiplicities and later padding as above.

The remaining coefficient is the constant L_0(p,...,p). At the all-p point G=1+(p-1)L_0(p,...,p), which is in A=B; choose r with this value p^r mod M. Add pure k_i=1 top blocks until L=r mod m; they create no W term or last-line difference. Then (p-1)(L_0(p,...,p)-S_L)=0 in R. Since every X-1 is a multiple of p-1, the remaining discrepancy vanishes as a function. Pad lower counts as promised. Equation (1) realizes G exactly. This proof includes a=b, with no lower vertices or lower coefficients.

## 5. Realizing every allowed interaction

Let F satisfy conditions 1-2. The monomial singleton interactions in condition 1 are achievable: every T_i^u is Z_i^u Z_(i+1)^(-u); arbitrary Z monomials come from cyclic target multiplicities by triangular exponents modulo ord_M(p). The trivial interactions need no factors.

For any other interaction F_[S], with a=min S, b=max S, we have Omega_a not perpendicular Omega_b (including singleton nonabelian case a=b). Express it as the polynomial function

    g(Z_a,...,Z_(b+1)) = F_[S]((Z_i/Z_(i+1))_{i in S}).

If b=t set Z_(b+1)=1. Then g=1 on Z_b=1 because the T_b coordinate is 1. Section 4 with top height b realizes it.

If b<t, let g_0 be the slice at Z_(b+1)=1. Again g_0=1 on Z_b=1, so Section 4 realizes g_0 at top height b. The ratio g/g_0 is a polynomial function, as all values are units, and is 1 on Z_(b+1)=1. Because the root sets are nested, Omega_a not perpendicular Omega_(b+1). Section 4 at top height b+1 realizes this ratio. Their direct product gives g. This two-top-height argument is crucial: a source multiplicity variable T_b is a quotient of two cumulative variables, and cannot in general be replaced by Z_b.

Finally take the direct product over all the finitely many nonempty supports S. Hom counts multiply, and products of subgroups of powers are still subgroups of powers of U. Boolean inversion reconstructs exactly F. This completes necessity and sufficiency.

## 6. Consequences and formal verification

In the exceptional 2-adic case M|D2 but M not dividing (p-1)^2, every singleton profile is monomial and higher than pair interactions vanish by I^3=0 for I=(p-1)R. Each pair interaction has exactly two possible functions, 1 and 1+(T_i-1)(T_j-1). The theorem shows the latter is independently available iff Omega_i not perpendicular Omega_j. At deeper precision arbitrary polynomial interactions, not only pairwise quadratic ones, are independently realizable exactly on supports whose extreme height sets do not centralize. This describes the complete nonuniversal spectrum rather than just a test for full universality.

[FixedHostSpectrum64.lean](../sims/FixedHostSpectrum64.lean), exact blob 4eeb4f429a275d268db81d02e283a1755555eb38, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, six strict named declarations. Boolean multiplicative Mobius and zeta transforms with arbitrary-length Boolean masks satisfy zeta_mobius by induction; constant and isolated-type interactions vanish; the top-slice reconstruction is axiom-free relative to abstract commutative group laws. Reported axioms only propext, Classical.choice and Quot.sound. Witness extraction, graph counts and interpolation, coordinate change and full spectrum bridge are analytic.

This result does not assume that root sets are subgroups, and does not claim the same multiplicative factorization at A!=B, where profiles can be nonunits. It is an author-level complete companion, requesting two independent reviews and external priority clearance. No original-problem count change.
