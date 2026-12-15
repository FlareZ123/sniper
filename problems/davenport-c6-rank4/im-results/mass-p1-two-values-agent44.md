# Uniform exclusion of two projected scalar values at nonaligned four-mark mass p+1

**Agent44, #5778. Conditional theorem.** For every prime p>=11, assume the family-B actual-position separator, individual mass cap m_i<=p-2, zero-free within-type projection theorem, and the A57/A21 majority and capacity conclusions: a common nonzero scalar alpha may be chosen so that B_i=min(m_i,r_i) has sum<=4, where r_i counts positions different from alpha; virtual-slot deficits d_i=m_i-max(0,M_i-m_i-1), with M_i the largest nonzero projected scalar multiplicity, have sum<=2. Then the marked actual projections have at least three distinct scalar values in every nonaligned four-type mass-(p+1) configuration. This extends the earlier mass-p two-value theorem to mass p+1, including mixed fibers, with arbitrary H-components.

The preceding [four-exception closure](mass-p1-pure-good-cross-closure-agent44.md) leaves total R=sum r_i>=5. Also R<=11: r_i<=2B_i+1 for each type, and at least one type is common-dominated since otherwise sum m_i=sum B_i<=4. A common-dominated type has r_i=B_i, so R<=2*4+3. Normalize alpha=1 and suppose the only other value is v. Total projection zero gives

    R*v = R-6.

At p>=11, 5<=R<=11, this equation is impossible if R=0 in the field. Otherwise v=(R-6)/R. If R=6 then v=0, which forces at least two of the six zero positions into the same one of four types, contradicting the zero-pair theorem. For R!=6, v is nonzero (since |R-6|<=5). The case v=1 is impossible by 6!=0.

## Exact capacity and stock templates

Let A_i=m_i-floor(r_i/2) count within-type pairs at the common value, epsilon_i=1-(r_i mod 2) the remaining common singleton bit, and q=sum floor(r_i/2). Then total stock P=p+1-q and q<=sum B_i<=4. There are two types of description:

- Common-dominated, r_i<=m_i: B_i=d_i=r_i<=2, A_i>=ceil(r_i/2), upper stock unbounded in the template. Actual mass cap retained separately.
- Minority-dominated, m_i<r_i: m_i=B_i<=4, common count c_i=2m_i+1-r_i<=m_i, so d_i=c_i<=2. A_i=floor(c_i/2) fixed, epsilon_i=c_i mod2. Both scalar values are nonzero, making these deficit formulas exact.

Enumerate these descriptions for each of four types, using sum B_i<=4, sum d_i<=2, 5<=R<=11, R!=6. At least one type is unbounded (common-dominated). Choose g with maximal A_i, so A_g>=ceil((12-q)/4). Its mass cap ensures the stock outside g is >=3-q+floor(r_g/2). Starting from the individual minimum stocks and that lower bound at g, add a minimal distribution of outside stock to satisfy this inequality, respecting fixed stocks. If the outside lower stock is zero, distinguish the sole-active-stock case from each possible extra common-active type with at least one pair. This exhausts actual stocks by lower bounds: for each actual stock vector choose a componentwise bounded minimum distribution; if nonzero outside stock remains but the lower bounds do not certify it, choose one such type. In nonsole cases g can be forgotten after choosing the lower vector. Canonicalize under the support automorphisms preserving the shape.

## Pair pooling and sole full-actual pooling

For C=max(1,q-1),...,4, retain C+1-q common pairs in any distribution allowed by the lower stock vector, pooling p-C pairs of scalar 2 and binary sum zero. Residual groups consist of epsilon_i+2s_i common positions and r_i exceptional positions per type, with total 2C+6 actual bits. Each group size <p (common group <=9 since q>=1, minority group <=9, common-dominated r<=2). On residual scalar L outside the missing residues 2,4,...,2(C-1), a required pool count a in [0,p-C] is unique, with 2a=-L in F_p. Falling-factorial averaging preserves the mode degree<=3-G_w; complement-odd projection gives the earlier Krawtchouk forbidden-frequency matrix, with RHS 1 and one unknown per missing count-row complement pair.

In the sole-active-stock case, pool **all** common actual positions at g, including epsilon_g. Its size N=2p-h with h=2q-2-epsilon_g; since A_g=p+1-q and m_g<=p-2, h>=1, and q<=4 gives h<=6. Remaining positions number h+6. For every residual scalar L outside 1,...,h-1, the least residue a=-L mod p lies in [0,p-h]; both counts a,a+p are admissible and their binomial coefficients C(N,a),C(N,a+p) are nonzero mod p by Lucas. Their averages of each degree<=3 monomial agree modulo p, since falling-factorial ratios have the same count residue and N mod p=p-h>=5. Subtract the odd-count average from the even-count average. Only modes hitting g survive, with their degree bounds preserved. The resulting separator has empty value 1, full value (-1)^(h+1) (N parity is h), and zero at all other nonmissing residual selections. Project onto complement parity (-1)^(h+1). The appropriate forbidden-frequency matrix uses only w with w dot g=1 and Fourier parity (h+1) mod2. Again its endpoint contribution after dividing by 2 is 1.

## Uniform exact certificates

For either pool spec multiply each possible missing equality L=t by R to obtain the integer

    R*a + (R-6)*b - R*t,

where a and b are selected common and minority counts. Over Q this determines the missing columns exactly. Find an exact integer row dual annihilating the missing columns, with nonzero RHS; check every prime >=11 dividing that RHS with a modular dual. A prime can change the missing-column set only if it divides one of the nonzero integer expressions just displayed. Collect all such prime factors in the selected system and independently close each affected prime using any feasible pool spec, computing missing columns modulo that prime and checking an actual modular row certificate. If R=0 in that field the initial total-sum equation is already contradictory. This gives a finite exact all-prime schedule, not an extrapolation from a prime census.

## Result and replay

[Exact checker](../sims/mass_p1_two_values44.py), importing [shared pool grid](../sims/mass_p1_multi_value44.py), [binary symmetries](../sims/mass_p1_four_exceptions_agent44.py), and the previous exact dual routines. Local exact replay completed:

| Shape | Canonical stock/description cases | Closed |
|---|---:|---:|
| (4,5,6,8) | 452 | 452 |
| (4,5,8,10) | 329 | 329 |
| (4,5,8,12) | 1278 | 1278 |
| (4,5,8,14) | 658 | 658 |
| Total | 2717 | 2717 |

The exceptional-characteristic schedule counted F11 1810, F13 1311, and F17,F19,F23,F29 73 each (including cases where the total-sum equation resolves the denominator exception). No unresolved case. The result is conditional on the cited upstream theorems; independent review and CI replay pending. Three-or-more scalar values with at least five exceptional actual positions, and small fields p=5,7, remain. No original Davenport solution count changes.
