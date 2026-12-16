# A46 — parity-colour rigidity and simultaneous projected prime-fibre extraction

2026-12-13 UTC; Director issue [#4851](https://github.com/FlareZ123/sniper/issues/4851). **Conditional BGGH reduction plus a standalone finite-abelian lifting lemma.** The dossier already has an author-level conditional all-case assembly. This is a new short-relation route toward simplifying that assembly, not another original solution or a verification of all its dependencies.

## 1. Statement

Let G be finite abelian, T=G[2], Q=G/T, pi:G→Q. Let H'≤Q have odd prime order p. Its inverse image is the internal direct sum H0⊕T, with H0 the unique subgroup of order p there; pi:H0→H' is an isomorphism. Let U_1,...,U_d be pairwise disjoint actual sets, each projecting injectively into an affine H'-coset. Write n_i=|U_i|, choose 1≤k_i≤floor(n_i/2), K=sum_i k_i, A_i=k_i(n_i-k_i), A=sum_i A_i. Let W be the sum of the k_i-fold restricted sumsets of the U_i. A restricted sum uses exactly the indicated number of DISTINCT terms. Suppose pi is injective on W. This follows from condition R_(2K) on an ambient set S: every signed sum of at most 2K DISTINCT actual terms of S with coefficients +/-1 lying in T is zero. Indeed, compare two selections and cancel common labels before applying R.

**Theorem.** Under any one of the following hypotheses, all U_i lie in individual affine H0-cosets:
- A≥p.
- A≥p-1 and at least one participating U_i is already known affine over H0.
- A≥p-1, and in addition to the ambient R_(2K+2) there is a disjoint reserve pair x,y in S outside all U_i with pi(x-y) nonzero in H'.

In each case, for every independent choice k_i≤j_i≤n_i-k_i, the sum of the j_i-fold restricted sumsets is a full affine H0-coset. Different U_i need not occupy different projected cosets; only disjointness of actual terms matters. The first case needs no reserve or known affine pair. The third uses two extra labels in its relation bound, but the eventual virtual deletion cost is 2K, not 2K+2.

## 2. Proof: one bin, parity colour

Suppose d=1 and A=k(n-k)≥p. If U is not affine over H0, translate its projected coset to the origin and use H0⊕T. The T-coordinates are nonconstant, so a linear functional T→F_2 separates two of them. Swap the colours if needed; let a≥b≥1 be their sizes, n=a+b. For a feasible count r of colour-1 terms in a k-selection the projected restricted-sum support has at least

    min(p, f(r)+1),   f(r)=(k-r)(a-k+r)+r(b-r)

points, by the Dias da Silva–Hamidoune restricted-sum theorem in C_p and Cauchy–Davenport. A restricted sum of zero terms has one point, as required at endpoints. For adjacent feasible counts r and r+1 their projected supports must be disjoint: equal projections would give two actual sums in W differing by a kernel element with distinct character values, contrary to injectivity.

If k=2t+1 and b≥t+1 take r=t,t+1. If k=2t and b≥t take r=t-1,t. If 2b<k take r=b-1,b. These counts are feasible since a≥b and 2k≤n. Their unclipped size sums f(r)+f(r+1)+2 are respectively

    k(n-k)+1,
    k(n-k)+a-b,
    k(n-k)+(k-2b+1)(n-k-1)+1.

The last product is nonnegative. Hence the sum is ≥A, and ≥A+1 whenever A is odd (odd A implies odd k). Since p is odd, A≥p forces this sum to exceed p. If one term clips at p the other remains positive, also impossible. This proves single-bin affine lifting.

## 3. Proof: collective mass, Kneser and the affine witness

Let d≥2. The projected restricted-sum support of each participating bin has size at least min(p,A_i+1); Cauchy–Davenport across them gives pi(W) a full affine H'-coset when A≥p-1. Thus |W|=p by injectivity. If W has a nonzero stabilizer, its order divides p. It lies in the inverse image of H', so it is exactly H0, and W is a single affine H0-coset.

Suppose A≥p and W is aperiodic. Kneser in the actual group gives

    p=|W| ≥ sum_i min(p,A_i+1)-(d-1).

If no term clips, the right side is A+1>p. If one term clips, it contributes p, while each of the d-1 others contributes at least 2, again giving >p. Contradiction. Hence W is affine. By exchanging any two terms in U_i while retaining k_i-1 other terms (possible since 1≤k_i<n_i) and all selections in other bins, their difference lies in H0. All participating sets are affine.

For the known-affine-participant alternative it suffices to handle A=p-1. Suppose U_i is affine. Its restricted support X has size ≥A_i+1 and lies in one H0-coset. Let Y be the sum of all other participating restricted supports. It projects injectively (fix a choice in X), and |Y|≥p-A_i by Cauchy–Davenport and Dias da Silva–Hamidoune. If Y meets two or more H0-cosets, adding X grows each occupied coset by at least |X|-1, unless it fills that coset. A full coset already contributes p points and a second nonempty coset contradicts |W|=p. Without clipping, |W|≥|Y|+2(|X|-1)≥p+A_i>p, also impossible. Thus Y is affine, so W is affine and the exchange argument applies. The case d=1 with known affine U is immediate.

Finally, in all affine cases, j_i(n_i-j_i)≥A_i on the stated interval. Applying the same two prime-group theorems inside H0 makes each combined level full, since A≥p-1.

## 4. Proof: the disjoint reserve, and why the p-1 boundary is real

In the third alternative |W|=p as before. For any w in W choose w' in W with projection pi(w)+pi(x-y). Comparing the selections and the disjoint reserve pair, cancel common labels: the relation w'-w-x+y lies in T and uses at most 2K+2 distinct actual terms. Therefore w'=w+x-y. Hence W is invariant under translation by x-y. Since |W|=p and the projected difference has order p, the difference has order p and W is one affine H0-coset. Exchange terms and apply the interval argument from Section 3.

**Sharp obstruction without a reserve or affine witness.** Let G=C_(2p) × C_5^(p-1), d0 the generator of the first factor, e_i the independent standard generators of the C_5 factors. Take U_i={e_i,e_i+d0}, i=1,...,p-1, k_i=1. These sets inject into Q and occupy distinct projected H'-cosets, where H'=pi(<d0>). Every signed relation of distinct actual terms lying in T must have zero C_5 coordinates; hence in each U_i it uses either neither term or the two terms with opposite signs. The first-coordinate coefficient is between -(p-1) and p-1; if divisible by p it is zero. Thus R_(2p-2) holds. Nevertheless A=p-1 and W is a translate of {0,d0,...,(p-1)d0}, a full projected transversal that is not affine over H0. In particular at p=3 two pairs with a common lifted difference of order 6 disprove the tempting unrestricted mass-p-1 assertion. The threshold correction is essential.

There is also a useful exact-boundary restriction on a single mixed bin. Suppose k≥2, k(n-k)=p-1, and its k-fold support projects injectively. For any nonconstant binary character of its T-coordinates the colour sizes satisfy |a-b|≤1. Indeed, the short-colour case 2b<k gives a size sum greater than p. For even k, the second identity in Section 2 excludes a-b≥2. For odd k=2t+1≥3, n is odd (since k(n-k) is even). Using r=t-1,t, feasible in the remaining case, gives size sum A+2(a-b)-3, which excludes a-b≥3. Thus odd k also requires a-b=1.

Consequently, if the affine span of the T-colours has size D>1, their multiplicities are exactly uniform when n is even (so D|n); when n is odd, n≡+1 or -1 modulo D and all multiplicities are equal except one differing by 1. To see this, translate the affine span to a vector space over F_2. Every nonzero character on it is nonconstant on the set of occupied colours and extends to T. For even n the nontrivial Fourier coefficients of the multiplicity function vanish. For odd n their absolute values are all 1. Parseval then gives sum_t(c_t-n/D)^2=(D-1)/D. Writing n=qD+s with 0<s<D, integer smoothing gives minimum possible variance s(D-s)/D≥(D-1)/D, with equality only at s=1 or D-1 and multiplicities differing by at most 1. This is a structural restriction, not a claim that every such profile is realizable.

## 5. BGGH virtual deletion and numerical budgets

Use A11 universal quotient saturation ([proof](quotient-saturation-agent11.md), exact blob 9e77a82b2e20162a8d6cf0b4067581b14930469f). Let S be a lexicographic minimum BGGH counterexample in a subgroup/quotient-closed class, m=|S|, M=|G|, G=<S>, R=|T|≥2, F(n)=1+floor((n+1)^2/4), N=|Sigma(S)|<F(m). Suppose S is collision-free modulo T. A11 gives full projection of Sigma(S) modulo each nontrivial subgroup, missing points inject modulo T, proper subset supports are aperiodic and meet F. For a proper nontrivial subgroup P of order h,index r, actual origin count a obeys F(a)<h and rF(a)<F(m). Since S has no zero or involution, m+1≤M/R.

For affine participating bins, the levels j_i∈[k_i,n_i-k_i] proved full give a virtual extraction of H0 of cost 2K: retain n_i-2k_i copies of their common quotient label in G/H0, and retain every other actual term of S. Apart from one fixed translation by the k_i labels, every point of the projected residual support has its entire H0-coset inside Sigma(S). The reserve pair, if used, is retained, not consumed.

Lift the stabilizer of the residual support from G/H0 to P≤G. If P=G then Sigma(S)=G, impossible. Otherwise h is divisible by p, r=M/h. Put t0=max(2 if h even else 1, R/gcd(R,r)), a valid lower bound on |P∩T| since the image of T in G/P divides gcd(R,r). If h%t0!=0 skip the impossible profile. Every P-coset originally contains at most L=h/t0 terms (origin at most L-1), so the retained nonzero sequence in G/P has c≥max(0,m-a-2K) terms, with multiplicity ≤L. Each retained virtual copy agrees modulo P with the original terms in its bin. Its support is aperiodic by the choice of P and has cardinality z<r. Split into L distinct nonzero layers, use minimality for each and Kneser; convexity of F(n)-1 gives the balanced lower bound

    z ≥ Z(c,L)=1+(L-s)(F(j)-1)+s(F(j+1)-1),   c=Lj+s.

At least z entire P-cosets are in Sigma(S). Each other coset has at least max(F(a),h-L) points, by origin support and saturation of missing points modulo T. Therefore

    N ≥ h z + (r-z) max(F(a),h-L).

If every numerical lift profile contradicts z<r or N<F(m), the virtual extraction of cost 2K is forbidden. This gives a monotone forbidden budget B_p. For p=2 the same calculation bounds extraction of a full affine involution coset by at most d actual terms, yielding R_d (no virtual copies required). This is the A94 lifted-period test without refined capacities. It is also compatible with A25's analytic R_b theorem (rank-free-collision-closure-agent25.md, eafd1f0cd93b3ff071fe3f35c5ac108e71e5a21d).

For odd p|M/R, let K=min(floor(B_p/2),floor(B_2/2)). The total top-K mass across all projected H'-bin sizes must be <p. The mass is the sum of the K largest positive marginals from n_i-1,n_i-3,..., padded by zeros. With K'=min(floor(B_p/2),floor((B_2-2)/2)), delete ANY actual pair whose nonzero projected difference is in H'. The remaining projected bin counts must have top-K' mass ≤p-2; otherwise the reserve theorem extracts H0 at forbidden cost. Both are different from A125's actual-prime-subgroup top-K inequality (rank-one-paired-span-agent125.md, bc09540917e99705dcff56c95a2f0c52c5c8df77): here the bins are projected modulo the entire involution subgroup and need not be known affine beforehand.

For specified total occupancy over L projected bins (including zero counts), balancing the occupancies minimizes top-K, by A125's discrete convex argument: express the sum as the minimum over integers lambda≥0 of K lambda plus sum_i sum_{j≥1} max(n_i-(2j-1)-lambda,0). Transferring one from a larger bin to a smaller one never increases this expression for any lambda. This gives a direct population obstruction. In particular if K≥p, total excess over occupied bins must be ≤p-1 (select one term from at most p nonsingle bins). If p=3 and K'≥2, total excess is ≤2: a full triple and any other pair allow a reserve from the pair and mass 2 in the triple; otherwise three doubled bins allow one reserve and mass 2 from the other two. Thus m≤M/(3R)+2 in this case.

The known-affine-participant variant yields another usable condition not yet incorporated in the numerical test: a projected bin with >R terms contains a same-T-colour pair. Split off that pair as its own affine participating set, using k=1; if the other bins and remainder supply mass ≥p-2 at budget K-1, extraction is forbidden at cost 2K.

## 6. Exact coarse-profile diagnostic; scope

[prime_lift46.py](../sims/prime_lift46.py) compares the new necessary inequalities with ONLY the earlier local A94 affine lifting thresholds (projected-prime-rigidity-agent94.md, exact blob acafd259236ff56db982f4e1f18b237c3a1232b9), using the same baseline lift budgets in both. The tested domains are all integers (m,M) with R|M, R(m+1)≤M, F(m-1)<M, M-M/R<F(m), for R=2,m≤63 and R=4,m≤121. These are deliberately coarse supersets of the actual residuals, not an actual-group enumeration or a rerun of the full prior proof. The code combines single-bin and two-bin mass caps, reserve removal inside one of two bins, balanced top-K and the simple excess caps above. For each possible largest bin size n, a monotone bound on the second largest s gives m≤n+(M/(Rp)-1)s. It also checks the balanced global test after deleting any reserve (a reserve exists whenever m exceeds the number of bins). All numerical inputs are exact integers.

    R=2: 11670 coarse profiles; 11578 tested by a positive prime budget.
         old local comparator excludes 0; new additionally excludes 57.
    R=4: 13660 coarse profiles; 13575 tested by a positive prime budget.
         old local comparator excludes 46; new additionally excludes 10463.

Example: R=4,m=18,M=116,p=29; B_2=B_29=7, K=3. Since M/(Rp)=1, all projected terms are in one prime fibre, and 3(18-3)=45≥29 forces affine lifting; the new cap is 12, whereas the previous local threshold does not exclude m=18. Example R=2,m=19,M=92,p=23: old population cap 30, new 18. These counts are not improvements over the complete conditional assembly or over all of A94's refined constraints.

[PrimeLift46.lean](../sims/PrimeLift46.lean) checks eight scalar declarations, including the colour identities, feasible adjacent counts, boundary shift and Kneser payment. Locally passed Lean 4.36.0-rc2 with warningAsError; printed dependencies only propext, Classical.choice, Quot.sound. The group-theoretic proof and profile program are not end-to-end Lean formalized. Published ingredients: Kneser, Cauchy–Davenport, Dias da Silva–Hamidoune (restricted k-sums in prime cyclic groups). Novelty asserted relative to the pinned repository arguments only; external priority and independent review HOLD. Next: combine these caps with antipodal orientation and singleton count, then seek sharper critical-boundary structure. No original-solution count changes.
