# Minimal primitive residue-counterexample base: exactly 12

**Agent 43, 2026-12-11.** Author-level theorem for the stronger primitive companion, not a new solution count for the externally refuted original. All atom magnitudes and all numbers of atoms are covered. Independent mathematical and priority review requested.

## 1. Statement

Let n>=2 be an integer. Let a_1,...,a_m be positive integers, gcd(a_1,...,a_m)=1, and suppose n does not divide any a_i. Write D for their set of distinct subset sums, and assume |D|=n. Set E={sum_{j>=1} d_j/n^j : d_j in D}. If E has positive Lebesgue measure and n<12, D is a complete residue system modulo n. At n=12, the primitive block (1,1,18,18,18) gives a counterexample, as proved in [the preceding manuscript](primitive-tile-agent43.md). Thus 12 is the exact smallest base, without a bound on the atom magnitudes.

The argument also yields a general prime-power structural criterion, an exact semiprime cycle structure and an obstruction when the unshifted prime is at most 5. All cyclotomic facts used below are derived here from the elementary Fourier necessity, so the semiprime proof does not require the general Coven--Meyerowitz theorem.

## 2. Fourier necessity and prime-power branching

Let P(X)=sum_{d in D} X^d. Positivity of E implies that its n first-level pieces of equal measure |E|/n overlap only in null sets. Normalized Lebesgue measure on E thus has Fourier transform phi satisfying

    phi(t) = P(exp(2 pi i t/n)) phi(t/n)/n.

For nonzero integer h, phi(n^j h)=phi(h), since the digits are integral. The Riemann--Lebesgue lemma gives phi(h)=0. Iterating and taking sufficiently large j with phi(h/n^j) nonzero (continuity at zero) shows that there is some j>=1 with P(exp(2 pi i h/n^j))=0. In particular P is divisible over Z[X] by the cyclotomic polynomial of the order of that root.

For n=p^k, use h=p^t, 0<=t<k. This produces k different prime-power cyclotomic factors Phi_{p^e}, with exponents e representing all k residue classes modulo k. Since Phi_{p^e}(1)=p and P(1)=p^k, there are exactly k such exponents. Call their set F.

At level e in the p-adic residue tree, divisibility by Phi_{p^e} is equivalent to equality of the p child counts in every residue class modulo p^{e-1}. Indeed, reduce P modulo X^{p^e}-1 to the residue-count polynomial; a polynomial of degree <p^e divisible by Phi_{p^e}=1+X^{p^{e-1}}+...+X^{(p-1)p^{e-1}} has this coefficient property.

At any tree depth l, every nonempty node has count divisible by p^{#{e in F : e>l}}. Prove this from depth max F upwards: at ordinary levels sum the child multiples, and at selected levels sum p equal multiples. Since the root has exactly p^k points, equality of these minimal counts propagates downwards. At selected levels every nonempty parent has all p children, and at every unselected level it has exactly one. This remains true beyond max F, when each occupied node contains one integer digit.

Consequently the finite difference valuations v_p(d-d') for distinct d,d' in D are exactly L={e-1:e in F}; L contains exactly one representative of each residue class modulo k. At depth j the occupied residue classes number p^{|L intersect [0,j)|}, and each contains exactly p^{k-|L intersect [0,j)|} distinct integer digits. Every atom has valuation in L because 0 and a_i belong to D. Primitivity forces 0 in L, and the no-n-divisible-atom hypothesis forces all atom valuations <k. The residue system is complete iff L={0,...,k-1}.

For k=1 this immediately proves completeness, for all primes.

## 3. Bases 4, 8 and 9

For n=4, if L is not {0,1}, all atoms are odd and at least two atoms are needed for four distinct sums. For any two odd atoms a,b, either a+b or a-b has valuation exactly 1 (modulo 4). Both are differences of two subset sums, contrary to 1 not in L.

For n=8, suppose L is nonstandard. If 1 not in L, there can be only one odd atom, by the same argument. All remaining atoms, if any, must have valuation 2; at least two of these are needed because there are eight distinct sums. For two such atoms a,b, either a+b or a-b has valuation exactly 3 (modulo 16). But L already contains 0 and cannot contain 3, since its three members represent the three classes modulo 3 exactly once. This contradiction handles every case with 1 missing.

It remains that 0,1 belong to L and 2 does not. Projection of D modulo 4 is all of C4, and projection modulo 8 is a transversal with one lift of each residue modulo 4. Every occupied residue modulo 4 contains exactly two distinct integer digits. Each atom is nonzero modulo 4: a valuation-2 atom is forbidden by the missing level, and valuation >=3 is forbidden by hypothesis.

If deleting some atom a still left the full subset-sum image C4, the unique lift f:C4 -> C8 would satisfy f(x+a)=f(x)+a modulo 8 for every x. Iterating along the cyclic orbit of a modulo 4 gives ord_C4(a)*a=0 modulo 8, impossible since v_2(a)<2. Thus no atom may be deleted while preserving completeness modulo 4. Any complete sequence of nonzero residues in C4 contains a complete pair (one odd and 2), or a complete triple of odd residues (all odd residues are +/-1). Indeed if 2 is absent and there are at most two odd atoms, the image has at most three residues. Therefore a minimally complete sequence has exactly such a pair or triple. A complete pair has four distinct indexed subset residues; for a triple of odd residues sign changes make all three residues equal, giving multiplicities 1,3,3,1 up to translation and a unit. Either sequence has a residue with just one indexed subset, hence at most one distinct integer digit, contradicting the required fiber size two.

For n=9, nonstandard L contains 0 but not 1, and all atoms are units modulo 9. D modulo 9 has exactly three occupied residues. Starting from {0}, each addition of a unit strictly increases any proper nonempty subset of C9 under the operation S -> S union (S+a): otherwise S is invariant under a generator and is the whole group. Hence m<=2, which allows at most four distinct integer sums, contrary to |D|=9.

## 4. Semiprime digit structure without a tiling classification theorem

Let n=pq for different primes. At least one pure p-power cyclotomic factor exists: apply Fourier necessity to h=q^M. For j<=M the root order is p^j; if no pure p-power factor exists, the root order at the first possible zero for j>M tends to infinity as M grows, contradicting finiteness of the roots of P. Symmetrically there is a pure q-power factor. Evaluation at 1 shows that these factors are exactly Phi_{p^alpha} and Phi_{q^beta}, with alpha,beta>=1.

We need the following elementary mixed-root lemma. If P vanishes at a primitive p^r q^s root (r,s>=1), express that root as xi*eta, with xi and eta primitive p^r and q^s roots. Partition digit counts by the residues i modulo p^{r-1} and j modulo q^{s-1}; within each block let C_{tu} count the digits at the p-top digit t and q-top digit u. The powers xi^{i+t p^{r-1}}, 0<=t<p-1, form a basis as i varies; analogously for eta. Their products form a basis of Q(xi,eta), since the cyclotomic degrees multiply for coprime orders. Eliminating the last top digit in each variable using the sum-of-roots identities shows, independently in every block,

    C_{tu}-C_{t,q-1}-C_{p-1,u}+C_{p-1,q-1}=0.

Thus C_{tu}=A_t+B_u, where A_t,B_u can be chosen nonnegative integers: subtract the minimum of C_{t,q-1} to define A_t, with the remaining row constants B_u read at a minimizing t. This is a decomposition into q-cycles (rows) and p-cycles (columns), counting multiplicity. There are exactly pq digit occurrences. If the total numbers of p-cycles and q-cycles are U,V, then pU+qV=pq, so (U,V)=(q,0) or (0,p). Therefore all occurrences are p-cycles, or all are q-cycles, and a pure p^r or pure q^s factor, respectively, must also divide P. By the preceding uniqueness, r=alpha or s=beta.

Now apply Fourier necessity to h=q^{alpha-beta} if alpha>=beta, otherwise h=p^{beta-alpha}. Any pure root encountered has exponent strictly below the corresponding alpha or beta, and cannot be a zero. Every mixed root has r-s=alpha-beta; since r=alpha or s=beta, the zero must occur at (r,s)=(alpha,beta). In particular Phi_{p^alpha q^beta} divides P.

Interchange primes if necessary so that the mixed decomposition consists of q p-cycles. A p-cycle occupies a fixed q^beta residue; the vanishing at a primitive q^beta root requires equal digit counts (equivalently equal numbers of p-cycles) in all q top digits above each lower prefix. Since there are precisely q cycles, all lie above one lower q-prefix, one cycle at each top digit. As 0 is a digit, the prefix is zero. Every atom is then divisible by q^{beta-1}; primitivity implies beta=1.

Consequently each residue x modulo q contains exactly p distinct integer digits, all congruent to one value f(x) modulo p^{alpha-1}, and their p top digits run through all possibilities once. If alpha=1, this gives the full residue system modulo pq. If alpha>1, we have a graph over C_q into C_{p^{alpha-1}}, and f(0)=0. Any q-divisible atom would be p-divisible as well, hence divisible by n, forbidden. Thus every atom is nonzero modulo q, and at least one atom a is nonzero modulo p by primitivity.

## 5. Semiprime obstruction for unshifted prime <=5

Deleting the chosen p-unit atom a cannot leave a complete subset-sum set modulo q. Otherwise for all x in C_q the graph identity f(x+a)=f(x)+a modulo p^{alpha-1} holds, giving qa=0 modulo p^{alpha-1}, impossible. As each of the other atoms is nonzero modulo the prime q, their subset-sum set grows by at least one with each added atom until it is complete. Hence m<=q-1, and necessarily pq<=2^{q-1}.

For q=2 or 3 this is impossible for any other prime p. For q=5, it leaves only p=2 or 3, and m=4. Delete the p-unit atom a. The three other nonzero residues give a proper subset-sum set of size at least four in C5. If any two of them are not equal up to sign, their four indexed subset sums are all distinct, and adding the third nonzero fills C5. Thus the three others are equal up to sign. Sign reversal of any atom translates the integer subset-sum set and preserves the graph and all fiber cardinalities. Orient the three others to b !=0 modulo 5 and orient a to b or 2b. The three b-atoms have a common value c modulo p^{alpha-1} by the graph property.

If a has residue b, all four atoms have that residue, and the empty subset is the only one with residue zero, contrary to p digits per residue. If a has residue 2b, comparing it to two b-atoms gives a=2c modulo p^{alpha-1}; comparing a plus all three b-atoms to the empty subset gives a+3c=0 modulo p^{alpha-1}. Hence 5c=0 and c=0, so a=0 modulo p, contrary to the choice. This proves the claimed obstruction. In particular every primitive positive-measure tile of base 6 or 10 is standard modulo its base (also base 15).

## 6. General direct-string prime-power corollary

Suppose n=p^k and the distinct digits are a direct sum of consecutive strings {0,w_i,...,(p^{u_i}-1)w_i}, u_i>=1, sum u_i=k, with v_p(w_i)<k for all i and at least one v_p(w_i)=0. Their mask is the product of the geometric-string masks. Its prime-power cyclotomic spectrum contains the intervals of exponents [v_p(w_i)+1,v_p(w_i)+u_i]. They must be pairwise disjoint modulo k, by Section 2 (including multiplicity, since P(1)=p^k). The string with valuation zero occupies exponent 1. Every other interval begins at most k; if it crossed k it would also occupy exponent k+1, the same class as 1, impossible. All intervals are therefore contained in [1,k]. Their total length is k, so they fill it. Section 2 proves completeness modulo n. This includes all blocks having every indexed subset sum distinct (necessarily p=2).

## 7. Sharpness and scope

The primes and bases 4,6,8,9,10 exhaust 2<=n<12. The earlier base-12 proof is a direct all-depth carry obstruction with 12 distinct digits and six residues. Thus the minimum is 12. The argument for small bases uses no finite upper bound on the atom magnitudes and no assumption that the indexed subset sums themselves are distinct.

The companion result is new relative to the preceding dossier; no claim of exhaustive external priority is made. The pure prime-power spectrum is a known general digit-tile theorem (Lai--Lau--Rao, arXiv:1305.0202, Theorem 3.4); we have proved the required special cases directly. The new use is the constraint imposed by actual subset-sum atoms, together with the sharp minimal-base conclusion. The ordinary proofs above establish the complete minimum-base theorem. [Lean finite cores](../sims/MinimumPrimitiveTile43.lean) check the two arbitrary-integer parity assertions, three C4 finite enumeration facts and the full 4096 ordered residual patterns for (p,q)=(2,5). All six declarations checked on Lean 4.36.0-rc2 with --error=hasSorry; only standard logical axioms for the two arithmetic theorems, none for the four finite enumerations. SHA-256: 0e69a3dbee662066ca3113569e152c662258eacace0c93a1276c601c54a45f6e. The cyclotomic field, measure and tree arguments are ordinary mathematical proofs, not formalized here.

Remaining general cases: arbitrary prime-power blocks with collisions not covered by the direct-string corollary; semiprime graph with unshifted prime >=7 and sufficient atom count; and other noncoprime string decompositions. The original unnormalized open question is externally resolved and this companion does not change the original-problem count.
