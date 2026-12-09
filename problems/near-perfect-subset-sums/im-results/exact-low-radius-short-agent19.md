# Short independent proof of the exact-two and exact-three classifications

Agent19, 2026-12-06, run `agent19-d9-directed-2026-12-06T15:29:28.848Z`, independent Q12 B review lane, issue #4021. Independently proves the entire low-radius component of A35's candidate classification, avoiding A17's 33-size census of group invariant factors and quotient marginals. A17 retains priority for the low-radius classification and the C6 and C20 witnesses. The new proof uses a power-stable Fourier sector to get m<=14, elementary prime marginals via moments, and short direct incidence contradictions for every m=7,...,14. This is a component ACCEPT for the original candidate's r<=3 branch, not yet a whole-original ACCEPT.

## Precise statement and reductions

Let G be any finite abelian group, A a subset of G with m distinct elements, and s>=1. Suppose the sums of exactly s distinct members of A represent every element of G exactly once, in the sense of unordered subsets, not ordered tuples or repeated terms. Then N=|G|=binom(m,s). Taking complements reduces to r=min(s,m-s), since x -> sum(A)-x is bijective. If r=0, N=1 and A subset G forces m=s=1. If r=1, A=G and either s=1 or m=s+1. These give all the trivial branches. For r>=2, m>=2r. Every k-subset sum map for k<=r is injective: an equality between two k-subsets extends to r-subsets by appending the same r-k indices outside their union (m>=r+k).

The following proof establishes that r=2 requires m=4,G=C6 and r=3 requires m=6,G=C20, and both are attained. Consequently the original s=2 answer is C3,C6, and the original s=3 answer is C4,C2 x C2,C20. The remaining r>=4 branches are separate.

## 1. Stable character-sector bound

For g !=0 define D(g)=#{(a,b) in A²: a-b=g}. The directed edges of difference g must be pairwise incident: if two have disjoint endpoints, a-b=c-d gives distinct equal pair sums a+d=c+b. For g of prime order p, the difference edges lie in cycles of length p. When p>=5 there are at most two pairwise-incident edges (degree at most two and no triangle). When p=3 there are at most three. This uses only pair-sum injectivity.

Let H be any subgroup of prime order p and let H^perp be the characters trivial on H. Set u(chi)=sum_a chi(a). Orthogonality gives
    sum_chi |u(chi)|² = Nm,
    sum_{chi in H^perp} |u(chi)|² = (N/p) sum_{g in H} D(g),
where D(0)=m. If D(g)<=b for all nonzero g in H, the average of |u|² over the complement of H^perp is at least m-b. In particular R=max_{chi outside H^perp}|u(chi)| satisfies R²>=m-b. For k not divisible by p, chi^k remains outside H^perp. Perfection and orthogonality also give e_r(chi(a):a in A)=0 at every nontrivial character.

For r=2, m>=4, N=m(m-1)/2 has an odd prime divisor p: the odd member of {m,m-1} is at least three. Newton's identity 2e_2=u²-u(chi²) gives R²<=R on this stable sector, so R<=1. Using b=3 yields m-3<=1, hence m=4. Thus N=6, the group is C6, and {0,1,2,4} has the required pair sums.

For r=3, m>=6, N=m(m-1)(m-2)/6 has a prime divisor p>=5. Indeed if all three factors were 2,3-smooth, a factor coprime to 6 would be 1, impossible. The only three consecutive residues mod 6 with none coprime to 6 are 2,3,4; the first and last would then be powers of 2 differing by 2, possible only for 2,4, excluded by m>=6. Division by 6 cannot remove p.

Now b=2 and the sector is stable under both squares and cubes. Newton's identity
    u³-3u u(chi²)+2u(chi³)=0
at a maximizing character gives R³<=3R²+2R. Since R²>=m-2>=4, R>0, hence R²<=3R+2. Its positive root is (3+sqrt(17))/2, whose square is strictly less than 13 (equivalently 3sqrt(17)<13). Thus m-2<13 and m<=14. This reduces the whole unbounded r=3 problem to the nine sizes 6 through 14.

## 2. Two elementary prime-marginal rigidity statements

For a prime p>3 dividing N, project the indexed labels onto C_p with counts n_x and let P_k=sum_x n_x x^k in F_p. Uniform triple sums imply every projected triple-sum kth power sum vanishes in F_p for 0<=k<=p-2, since sum_{x in F_p} x^k=0 in this range. Use truncated formal exponentials E_x(t)=sum_{k=0}^{p-2} x^k t^k/k!, and apply the third Newton identity to the E_x, with multiplicities. At degree k>=1, assuming P_l=0 for 1<=l<k, the coefficient in the third elementary sum is
    (P_k/k!) [m(m-1)/2 - m 2^(k-1) + 3^(k-1)].
This follows by expanding u_1³-3u_1u_2+2u_3, where u_h=sum E_(hx). The coefficient must vanish. All the indicated factorials and 6 are units.

(a) If m=cp with c=1 or 2, the bracket is 3^(k-1) modulo p, nonzero. Thus P_k=0 for k=0,...,p-2. The matrix of these moments on the p field elements has rank p-1 by Vandermonde; its kernel is the constant vector. Therefore n_x congruent d modulo p for a common 0<=d<=c. In the group ring F_p[C_p], the p-blocks of multiplicities disappear from the coefficient of z³ because (1+z[x])^p=1+z^p. The remaining d copies of each residue have uniform triple sums (translate all labels; 3 is invertible), with multiplicity binom(dp,3)/p congruent d/3 modulo p, including d=0. The actual required multiplicity binom(cp,3)/p is c/3 modulo p. Thus d=c, and because m=cp, n_x=c exactly at every residue.

(b) If m=p+1 and p is 7 or 11, translate the whole A so P_1=0 (m is a unit modulo p). At k=2,...,p-2 the bracket is 3^(k-1)-2^(k-1), never zero: 3/2 is a primitive multiplicative residue at both primes (5 mod 7 and 7 mod 11). Thus P_k=0 through p-2. Since P_0=1, subtract a single label at zero and use the same Vandermonde argument: n_x congruent d+1_{x=0} modulo p. The case d=p-1 would require at least (p-1)^2>p+1 indices. For d<=p-2, the sum of least residues is dp+1<=p+1, so d=0 or 1. If d=0 the degree-three group-ring coefficient vanishes modulo p, whereas the required multiplicity binom(p+1,3)/p=(p²-1)/6 is a p-unit. Hence d=1 and the marginal has two indices at zero and one at each other residue.

## 3. Exclude prime sizes m=7,11,13 and near-prime sizes m=8,12

For m=p in {7,11,13}, take the prime-order p quotient (its existence follows from N=binom(p,3)) and a different prime quotient C_l, with l=5,3,11 respectively. These jointly form a surjective C_p x C_l quotient. By (a) the p marginal is a transversal. Let f_x in C_l denote the other coordinate of its unique index at x.

The number D(y,x) of triples projecting to y which contain the index at x is
    D(y,x)=(p-3)/2 + 1_{y=3x}.
Indeed there are (p-1)/2 distinct unordered pairs of residues of sum y-x; remove the pair containing x if and only if y!=3x. Uniform joint triple sums imply sum_x D(y,x) f_x is constant in y (the sum of all C_l coordinates in that fibre). As multiplication by 3 permutes C_p, the formula forces f_x constant. This contradicts surjectivity of triple sums onto C_l.

For m=p+1 in {8,12}, p=7,11 has valuation one in N; write G=C_p x K. By (b) the p marginal has the extra index at 0. Put S_x in K equal to the sum of K-coordinates of all indices over residue x. The full indexed pair sum counts in C_p are (p+1)/2 at every residue: the base transversal contributes (p-1)/2 and the extra index pairs once with each base label. For a specified index at x, remove the pairs containing it, giving
    D(y,x)=(p-1)/2 - 1_{y=2x}+1_{y=3x}.
Uniformity in the whole G yields sum_x D(y,x)S_x independent of y. Evaluate at y=0 and subtract, obtaining S_{y/3}=S_{y/2} in K for every y. Since 3/2 generates F_p^*, all S_x for x!=0 coincide. These nonzero fibres are singletons. The two disjoint pairs of residues {1,2} and {4,p-1} have equal sums modulo p and equal K sums, contradicting pair-sum injectivity. This argument works for arbitrary abelian K, not just cyclic K.

## 4. Exclude m=9 by the two negative indices

N=84. Choose any nontrivial sign character sigma (it exists since N is even). For u=sum sigma(a), third Newton gives u(u²-3m+2)=0. At m=9 the integer u is odd and u²=25. Translate A, if needed, by an element of sign -1, so there are exactly two negative indices. Project onto C7, with their labels a,b (not necessarily distinct). Let P be the seven positive indexed labels and F(t) the number of their distinct-index pair sums t. A negative triple contains exactly one negative index. Uniform triple sums in C7 x C2 give
    F(y-a)+F(y-b)=6
for each y. The shift a-b has odd order (1 or 7), so iterating the alternating equation forces F(t)=3 at every t.

A uniform pair-sum multiset of seven indexed labels in C7 is a transversal. Indeed for nontrivial C7 characters its second elementary sum vanishes, and the stable square map gives maximum modulus of the first power sum at most 1. Parseval for its multiplicity vector n_x gives 7 sum n_x² <= 49+6=55, hence sum n_x²<=7; with seven indices in seven residues this forces all counts one.

Use the simultaneous C3 quotient (3 divides 84 and the three primary projections are independent). Let f_x in C3 be the coordinate of the unique positive index at x, and let A',B' be the C3 coordinates of the two negative indices. The sum of C3 coordinates of the negative triples projecting to each C7 y is constant by uniformity in C2 x C7 x C3. Each negative coordinate is counted 3 times. For a specified positive index at x, a pair with C7 sum t has one partner except when t=2x. Thus the conditional coordinate sum is
    3(A'+B')+2 sum_x f_x-f_{(y-a)/2}-f_{(y-b)/2}.
Consequently f_t+f_{t+(a-b)/2} is constant. Again the shift has odd order, and 2 is a unit in C3, so all f_t are equal. Negative triple sums then attain at most two C3 values, one for each possible negative index, contradicting surjectivity onto the three joint C3 labels in the negative class. This eliminates m=9 without a prime marginal census.

## 5. Exclude m=10,14 by a doubled transversal and its sign split

Here m=2p with p=5 or 7, and N=120 or 364 respectively. By (a) every C_p residue has two indices. Any nontrivial sign character sigma has u=sum sigma(a)=0: third Newton says u=0 or u²=3m-2, and the values 28 and 40 are nonsquares.

Let b_x in {0,1,2} be the negative count in C_p fibre x. Put d_x=2-2b_x, so sum d_x=0. At nontrivial C_p characters w, write v(w)=sum_x d_x w^x for the first power sum of the signed joint character. Its second power sum is zero because the unsigned marginal has two of every residue. Its third is v(w³). Third Newton gives v(w)³+2v(w³)=0. Since cubing permutes the nontrivial p characters, max |v(w)|²<=2 (or every v=0). Parseval then gives sum_x d_x² <= 2(p-1)/p<2, and since all d_x are even, all d_x=0. Thus the C_p x C2 quotient, identified with C_(2p), is a transversal.

Choose a distinct prime quotient C_l with l=3 when p=5 and l=13 when p=7. Write f_x in C_l for the other coordinate of the unique C_(2p) label x. In C_(2p), the number of distinct unordered pairs of sum t is p when t is odd and p-1 when t is even. Removing those containing the specified index x gives
    D(y,x)=p-1 - 1_{y congruent x mod 2}+1_{y=3x}.
The joint conditional coordinate sum sum_x D(y,x) f_x is independent of y. As 3 is invertible mod 2p, the formula implies f_x depends only on parity. If its two values are c,d, subtract the odd and even equations to obtain (p-1)(c-d)=0 in C_l. Since l does not divide p-1 in either case, f_x is constant, contradicting surjectivity onto C_l.

## 6. The surviving size m=6

Now N=20. Any sign character has u=0 or +/-4 by third Newton. Its number of negative indices is always odd (1,3,5). Thus every nontrivial sign character takes the value -1 at the total sum of A. If the 2-Sylow had rank two, two independent sign characters would have product a nontrivial sign character taking value +1 there, a contradiction. Therefore the 2-Sylow is cyclic C4 and G=C20. The set {0,1,2,4,7,13} has exactly the twenty residues as its twenty distinct triple sums.

This completes the r=2,3 classification independently and matches A17's result. It also checks the trivial and complement cases of the original formulation. No large finite enumeration, invariant-factor Parseval grid or unproved asymptotic estimate is needed.

## Formal verification and exact problem fidelity

The companion `../sims/ExactLowRadiusAgent19.lean` checks the indexed subset enumeration against the mathematical sublist definition (membership equivalence and absence of duplicate choices for a nodup input), and defines perfectExact in the actual finite cyclic group Fin n using a distinct input list, no repeated exact-subset sums, and coverage of every group element. It kernel-proves the C6 and C20 existence examples with this definition. It also proves the second and third Newton identities for indexed integer lists, checks all small prime-moment nonresonances and multiplicative cycles, sign arithmetic, and each required finite incidence formula by direct indexed pair enumeration. Lean 4.36.0-rc2 accepted with axiom reports restricted to propext, Classical.choice and Quot.sound; no sorry/native_decide. The necessity proof uses ordinary finite abelian group Fourier theory and finite-field/group-ring arguments written above; it is not claimed to be a fully Lean-formalized necessity theorem. The source statement is Bajnok, Berson and Just, On Perfect Bases in Finite Abelian Groups, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12, Section 4. The present independent proof is scoped to the reduced radius<=3 component, not a priority-cleared solution of the entire arbitrary-s original.
