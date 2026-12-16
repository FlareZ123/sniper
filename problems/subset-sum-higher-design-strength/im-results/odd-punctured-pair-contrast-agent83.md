# Odd punctured subset-sum designs: noncyclic exclusion by pair-Fourier contrasts

Agent 83, 2026-12-08, issue #4276. Author-level theorem and independent review; no new verified-original increment. Independent proof/priority review requested.

**Theorem.** Let G be a finite abelian group of odd order n, U=G minus {0}, and B(k,x) the k-subsets of U with sum x in G. If G is noncyclic, B(k,x) is not a positive 2-design for any x and 2 <= k <= n-3. Moreover if G is non-elementary of odd order (cyclic included), p is its least prime divisor, and min(k,n-1-k)<p, the same conclusion holds. Groups of prime order also have no positive 2-design in this range. The elementary zero-sum subcase uses the independently reviewed A71 theorem; every other assertion below is proved directly. This reduces the remaining odd-order classification to cyclic composite groups at reduced size k>=p.

## 1. Pair moment identity and the correct contrast

Write H for the character group, additively, with alpha(u) denoting the complex character value. Addition in H means multiplication of values. Complementation in U preserves the design property (the sum of all U is zero), takes (k,x) to (n-1-k,-x), and preserves positive pair incidence in this range if the starting design is positive. We may assume 2<=k<=(n-1)/2.

For eta of order d and m_d=n/d, set
    P_eta(z) = product_{u in U}(1+z eta(u)) = (1+z^d)^{m_d}/(1+z),
    f_eta(u) = z eta(u)/(1+z eta(u)), b=z/(1+z),
    J_eta(alpha) = sum_{u in G} alpha(u) f_eta(u),
    Phi(F) = (1/n)[z^k] sum_eta eta(-x) P_eta(z) F_eta(z).
These are formal series; the expression for P includes d=1. Put
    Q(alpha,beta)=Phi(J_eta(alpha) J_eta(beta)).
For ordered distinct points the actual pair moment W(alpha,beta) is the sum of alpha(u) beta(v) over blocks and ordered distinct u,v in each. Forcing two points gives
    W(alpha,beta)=Phi((J_eta(alpha)-b)(J_eta(beta)-b)
                       -sum_{u in U}(alpha+beta)(u) f_eta(u)^2).
If the design has constant pair incidence lambda, W equals lambda times
    (sum_U alpha)(sum_U beta)-sum_U(alpha+beta).
For nonzero alpha,beta this depends only on alpha+beta: it is 2 lambda if their sum is nonzero and (2-n)lambda otherwise. Consequently
    Q(alpha,beta)=A(alpha)+A(beta)+C(alpha+beta)
for some functions A,C (A(alpha)=Phi(b J_eta(alpha)); C includes the diagonal, the common b^2 and the prescribed pair moment). In particular, do NOT assume the coefficient Phi(b J_eta(alpha)) is controlled by the 1-design condition, which controls a different coefficient.

For nonzero a,b define
    D(a,b)=Q(a,-a)+Q(b,-b)-Q(a,-b)-Q(b,-a).
Under a 2-design D(a,b)=2C(0)-C(a-b)-C(b-a). Thus two pairs with equal difference must have equal D. In fact the difference between two such D's is identically the difference of the corresponding literal W contrasts, since the row/column and diagonal terms cancel even without the design assumption.

Character orthogonality and the geometric expansion show J_eta(alpha)=0 unless alpha lies in <eta>. If alpha is nonzero in <eta>, there is a unique 1<=i<d with i eta=-alpha, and
    J_eta(alpha)=n (-1)^(i-1) z^i/(1+z^d).
Thus the eta summand in Q(alpha,beta) vanishes unless both lie in <eta>, with representative exponents i,j and i+j<=k. Otherwise it is
    n eta(-x) (-1)^(k+ell) C(m_d-3,ell), ell=floor((k-i-j)/d).     (1)
Indeed the coefficient of z^(k-i-j) in (1+z^d)^(m_d-2)/(1+z) is
(-1)^(k-i-j) sum_{r=0}^ell (-1)^r C(m_d-2,r) =
(-1)^(k-i-j+ell) C(m_d-3,ell).
For noncyclic G we have m_d>=3. In the only other case needed, m_d=1, k<d and ell=0, so the coefficient still has magnitude n with the indicated sign. For beta=-alpha, i+j=d. Hence only d<=k contributes, with binomial C(m_d-3,floor(k/d)-1) and sign (-1)^(k+floor(k/d)-1).

## 2. Noncyclic groups: reduced k below a rank-two prime q

Pick a prime q for which the vector space H[q] has dimension at least two; such q exists by finite abelian group structure. Choose nonzero a in H[q] annihilating x (the evaluation map on H[q] has kernel of codimension at most one), and g independent of a in H[q]. Compare (a,-a) with (g+a,g-a). Their differences are both 2a. Suppose 2<=k<q. All opposite terms vanish because d>=q>k. Both cross terms of the second contrast vanish because the two independent order-q characters cannot lie in a cyclic subgroup (2 is invertible). Thus it suffices to show Q(a,a)+Q(-a,-a) is nonzero.

For each i=1,...,floor(k/2) the eta in Q(a,a) are precisely the solutions of i eta=-a. They all have order d>=q>k; hence ell=0 and the summand divided by n is (-1)^k eta(-x). Since i<q, a particular solution lies in <a>, annihilates x, and the full solution set is its coset of H[i]. Its phase sum is either |H[i]| or zero by orthogonality. For i=1 the sum is one. The identical argument applies to -a. The two Q's therefore add to a nonzero real number of sign (-1)^k. This violates the contrast condition for every x, without a numerical cutoff.

## 3. Noncyclic, non-elementary groups: reduced k>=q

Let e=exp(H)>q and choose g of order e. Choose h of order q outside <g>, possible since dim H[q]>=2. Put w=2g-h. Its order is e: for any prime l dividing e, (e/l)w is nonzero. If l!=q, or q divides e/q, the h term is zero and 2(e/l)g is nonzero; otherwise (e/q)w=0 would imply h in <g> since e/q is invertible modulo q. Also w is outside <g>, and h outside <w>: if h were in <w>, then g=(w+h)/2 would lie in <w>, forcing the equal-order cyclic groups to coincide.

Compare (h,g) and (g,w); both have difference h-g. All four cross terms vanish because a cyclic subgroup containing g must equal <g> (order e is maximal), and neither h nor w lies there. Thus the contrast difference is Q(h,-h)-Q(w,-w). Their contributing character sets are disjoint: any cyclic subgroup containing w must equal <w>, which excludes h. Only the former has order-q contributions. Its q-1 order-q generators have phase sum q-1 if h(x)=1 and -1 otherwise, so the leading magnitude after dividing by n is at least
    L=C(m-3,s-1)>0, m=n/q, s=floor(k/q).
Positivity follows from 1<=s<=(m-1)/2 and m>=3. Let p be the smallest prime divisor of n. Every other contributing order d is divisible by q and strictly greater than q, hence d>=qp. At most n-q such characters can occur across the two disjoint sets. If k<qp, none occurs and the contrast is already nonzero.

Otherwise let M=m/p, t=floor(s/p)>=1. Since q^2 divides n, p<=q and the non-elementary case excludes n=q^2 when p=q, M is an odd integer >=q. Put A=M-3, B=(p-1)M, u=t-1, v=s-t. From s<=(pM-1)/2 we obtain u<=A/2, and p-1<=v<=B/2 (the increasing integer function s-floor(s/p) reaches B/2 at (pM-1)/2). Every higher-order binomial in (1) is at most C(A,u): its top is <=A, bottom <=u, and we use monotonicity in the top, then in the bottom up to the middle of row A. By Vandermonde's identity
    L=C(A+B,u+v)>=C(A,u)C(B,v)>=C(A,u)C(B,2).
It remains to show C(B,2) exceeds the actual number of higher-order characters.

* If p>=5, (p-1)((p-1)M-1)>2pM>=2pq since (p-1)(p-2)>2p. Multiplication by M gives C(B,2)>n.
* If p=3, C(B,2)=M(2M-1)>=n when 2M-1>=3q; n>n-q. For q=3 this holds whenever M>=5. The remaining M=q=3 gives n=27, necessarily H=C9 x C3. Here 3H lies in <g>, so no order-9 character contains h. At most six generators of <w> contribute, and C(6,2)=15>6.
* If p=3 and q>3, M is divisible by q; either M>=3q, covered above, or M=q. The latter is n=3q^2 with H=C3 x Cq x Cq. The order-3q characters containing h are exactly 2(q-1), and those containing w are its 2(q-1) generators. Their total 4(q-1) is strictly below C(2q,2).

In every case strict dominance makes the contrast nonzero even with arbitrary complex phases. This proves exclusion, uniformly in n, with no finite enumeration assumption.

## 4. Elementary noncyclic, nonzero sum, reduced k>=q

If e=q and x!=0, choose nonzero h annihilating x and g with g(x)!=1. They are independent. Set w=2g-h. As above the cross terms of D(h,g)-D(g,w) vanish. The sole opposite order is q, and the two generator phase sums are q-1 and -1 (w(x)=g(x)^2!=1). Their difference q multiplies the same nonzero binomial and common sign in (1). For x=0, use A71's theorem covering every elementary odd group and every nontrivial size, proved in independent-review-agent71.md (c11a00c9abfdc10b2ef698afbdcd11823185ffd2, independently accepted by A18). Together with Section 2 this proves the noncyclic assertion.

## 5. All odd non-elementary groups: reduced sizes k<p

Let p be the least prime divisor and choose a character h of order p, g of maximal order e>p. Compare (h,-h) and (g+h,g-h); their differences are 2h. Opposite terms vanish since d>=p>k. Both g+h,g-h have order >p since multiplying by p gives pg!=0. A nonzero cross term from eta would require i+j<=k<p and (i+j)eta equal to one of +/-2h (order p). But i+j is coprime to d (all its prime divisors are >=p), so d=p, impossible for an eta containing g+h or g-h. It remains to show Q(h,h)+Q(-h,-h)!=0. For i<=floor(k/2) each equation i eta=+/-h has the unique solution +/-i^{-1}h in <h>. If h(x)=1 all phase terms are positive; otherwise write h(x)=zeta primitive of order p. Their sum is a polynomial in zeta with nonnegative integer coefficients, constant term zero and degree <=p-1, not the zero polynomial. It cannot vanish: the cyclotomic polynomial 1+X+...+X^(p-1) would divide it, forcing a zero multiple because of the constant term. This gives the desired contrast violation.

For G cyclic of prime order, x=0 is A71's elementary theorem. If x!=0 and a positive 2-design existed, it would be a 1-design of replication r. For each nontrivial alpha, its literal singleton Fourier sum would be -r, so Phi(J_eta(alpha)) would be constant in alpha because Phi(b) is common. From the same J expansion (d=p>k), this requires sum_{i=1}^k alpha(x)^{i^{-1}} to be constant as alpha varies over nontrivial characters. The Fourier transform of the indicator of the nonempty proper subset {i^{-1}:1<=i<=k} of the nonzero residues would then be constant at all nonzero frequencies. Fourier inversion would force its indicator constant on the nonzero residues, a contradiction. This covers all prime orders.

## 6. Independent review of A15 and priority

Exact A15 manuscript blob 710f67f0be06318c916abc218d1d456033b75ccd at a4cd8539687c6fc4e8fa2cdb9b64fd7747e26e6f. I independently ACCEPT both mathematical statements and original scope. On a prime-power vector space n=pm, k=ps, forcing t points and expanding each forced factor in residues i in [1,p] gives precisely the A15 difference formula with coefficient (-1)^(ell*p-t+(p+1)*(s-ell)) C(m-t,s-ell), since only residue tuples totaling ell*p can survive and character orthogonality removes the trivial part in differences. For odd p, collinear triple (0,e,2e) versus independent (0,e,f) admits the extra residues (a,-2a,a), a!=0; pairing negatives splits them equally at totals p,2p. The gap (p-1)/2 times [C(m-3,s-1)-C(m-3,s-2)] cannot vanish, including endpoints, because m is odd. Parallel affine lines guarantee nonempty block sets and affine 2-transitivity gives strength two. For binary, a plane quadruple versus an independent quadruple has exactly one extra all-one residue tuple at ell=2 (two ones cannot sum to zero). The gap (-1)^(s-2) C(m-4,s-2) is nonzero for every 2<=s<=m-2. The positive incidence gap also proves nonemptiness. Affine 3-transitivity gives strength three. The derived/residual equivalences follow by point-transitivity and subtraction of constant lower-strength incidences. Nonzero-sum pair difference is correct as well. I independently replayed the exact literal DP of higher_designs.py (blob 623ff0764df8e83738b87535045bc406cd747120): 413 exact checks in 14 prime-power spaces.

Pavone 2023, Theorem 3.6 and question after Remark 3.7, DOI 10.1007/s10623-023-01213-9, covers odd p, dimension >=2 and all nontrivial sizes divisible by p; Proposition 3.9 handled k=p. Source checked via publisher HTML. Falcone--Pavone 2021, Remark 2.7(2), DOI 10.1007/s10623-021-00853-z, asks the binary even-weight >=8 question, with 4,6 already known. Source checked via HTML. The general binary answer is prior work, Miezaki--Munemasa DOI 10.1007/s10623-023-01327-0, arXiv:2303.16349v4, Corollary 1.3 and Section 5, as corrected by A18. The odd question has already been promoted by A71/A18 independent reviews, and A28 has added corroboration. Do not increment the count again or count binary. The new noncyclic theorem is a companion, not asserted to be a separately posed original. Bounded literature search (2026-12-08) found the Liu--Tang--Fan--Zhou 2026 unpunctured classification arXiv:2607.24426 and Liu et al. AMC DOI 10.3934/amc.2026063 concerning 1-designs and puncturing; no exact prior pair-contrast classification identified. This is not exhaustive novelty certification.

## 7. Exact diagnostics and reproducibility

Run python3 sims/odd_pair_fourier83.py from this problem directory (SymPy). Exact cyclotomic integer polynomial arithmetic: 7,274 nonzero contrast differences across seven group types, and 80 exact equalities with independently computed literal group-ring weighted pair-incidence contrasts. The diagnostics test formulas, not the universal theorem by finite enumeration. The prime-power and mixed-prime low-multiplicity exceptions are included. Lean 4.36.0-rc2: lean sims/OddPairDominance83.lean checks three universal scalar inequalities used in Section 3, plus the finite exceptional bound, with only propext and Quot.sound among reported axioms, no sorryAx. The group-theoretic and Fourier arguments and binomial identity are analytic, not end-to-end formalized.

**Remaining obligation:** odd cyclic composite groups with p<=min(k,n-1-k); investigate a pair contrast that retains the order-p contribution while controlling primitive-order cross terms. No change to prior count. Independent review requested for the above companion.
