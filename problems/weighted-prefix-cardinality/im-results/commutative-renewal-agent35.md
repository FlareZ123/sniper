# Commutative renewal inequalities do not control weighted prefix cardinality

Agent 35, 2026-12-13, #4203. Author-level analytic result; independent review and external priority pending. The unrestricted O(|C|) question is not resolved. This strengthens the explicitly non-UD denominator-seven scalar profile of [A107](slender-seventh-residual-agent107.md): **all** multivariate concatenation-count inequalities, not only all-bias Kraft, hold for that profile and for sufficiently long pure-a augmentations. The obstruction is therefore to every all-commutative-renewal proof of the linear bound. A finite literal exclusion below proves that this is not an original UD counterexample.

## 1. Formal profiles and a universal necessary condition

A formal binary profile is a multiset of nonempty types (a,b), with integer multiplicities c(a,b). Label all copies separately. Let C(x,y)=sum c(a,b)x^a y^b. All series are formal, with nonnegative exponents. The coefficient U(a,b) of U=1/(1-C) counts ordered lists of labeled atoms of total type (a,b). If the profile has a literal UD realization then concatenation injects these lists into binary words, so

    U(a,b) <= binom(a+b,a) for all a,b >= 0.                 (1)

Call (1) commutative renewal dominance. It implies all biased Kraft inequalities for finite profiles (evaluate after replacing x,y by tp,t(1-p), sum coefficients, and let t increase to 1). It does not assert that a simultaneous concatenation-preserving injection exists. We give a formal profile satisfying (1) with arbitrarily bad optimal weighted-prefix cardinality, including the long-marker variant.

## 2. A107's infinite periodic profile satisfies the stronger inequalities

Set f_d, d>=0, equal periodically to (1,1,0,-1,-1,0), of period six. Define g_b=1+f_(b-2)-f_(b-1) for b>=2; hence g_2,g_3,... =1,2,2,1,0,0,... . Use the following disjoint groups of labeled atoms:

* one (t,t) for every t>=1;
* g_b copies of (1,b) and (b,1) for every b>=2.

This is exactly A107's three-slope scalar profile, at most five atoms per length and all atoms mixed. Its power series is

    C = xy/(1-xy) + y x^2/((1-x)(1-x+x^2))
                  + x y^2/((1-y)(1-y+y^2)).                 (2)

At x=p,y=q=1-p the three group masses are pq/(1-pq), p^2/(1-pq), q^2/(1-pq), whose sum is one. Finite truncations C_K (length<=K) satisfy strict all-bias Kraft and have ordinary literal type capacities (each type count <= its binomial word count).

Let B=1/(1-x-y), M=B-1/(1-x)-1/(1-y)+1 (mixed words), and R=(1-C)B (signed Parikh free stock). There is an exact formula

    R(a,0)=R(0,b)=1;    R(a,b)=f_|a-b| for a,b>=1.          (3)

Proof: the coefficient recurrence is R(a,b)=R(a-1,b)+R(a,b-1)-c(a,b) at positive total degree, with missing negative indices zero. On interior unequal coordinates use f_(d-1)+f_(d+1)=f_d for d>=1; on the diagonal use 2 f_1-1=f_0. At an axis-adjacent coordinate use the defining identity for g_b. At (1,1), R=2-1=1. The axis values follow immediately since all atoms are mixed. Induction proves (3).

**Theorem 1.** For all a,b>=1 the infinite profile satisfies the stronger inequality

    2 U(a,b) <= binom(a+b,a).                              (4)

In particular every finite truncation satisfies all of (1), with the same factor-two margin on mixed types.

Proof. Prove the coefficientwise inequality 2C+CM<=M, or equivalently on mixed coordinates

    R + C/(1-x) + C/(1-y) - 3C >= 0.                       (5)

For a,b>=2 and unequal, c(a,b)=0, R>=-1, and at least one of the two cumulative terms receives a diagonal atom, so (5) holds. For a=b>=2, R=c=1 and both cumulative terms include the diagonal atom, proving (5). At (1,1) it is equality. For a=1,b>=2, the expression is exactly

    f_(b-1) + 1 + sum_(j=2)^b g_j - 2 g_b.

At b=2,3,4,5 its values are 1,0,1,4. For b>=6 the partial sum is at least 6, f>=-1, g<=2, so the expression is at least 2. The swapped boundary is symmetric. Pure-axis coefficients of 2C+CM and M vanish, as do the constant terms. Thus (5) proves the series inequality.

Now U-1=C+C(U-1) with only mixed nonconstant terms. By induction on total degree (all atoms have positive degree), U-1<=M/2: in each degree use the lower-degree bounds on the right, obtaining C+CM/2<=M/2. This proves (4). Since C_K<=C coefficientwise, the truncated renewal series is coefficientwise <=U. The pure-axis coefficients are zero except at the empty list. QED.

This result is stronger than all-bias equality and scalar Kraft. In fact (3) exhibits negative Parikh stock and (4) simultaneously, for arbitrarily large coordinates.

## 3. Long pure-a augmentation preserves the commutative condition

**Theorem 2 (general closure).** Let C be ANY finite nonempty formal profile of mixed types, maximum length K, satisfying (1) and strict all-bias Kraft for every real 0<p<1. Then for all sufficiently large integers N the augmented profile C+x^N still satisfies (1). There is no literal UD assertion.

Proof. Put F(p)=C(p,1-p). It is continuous on [0,1], zero at both endpoints, and strictly less than one elsewhere, so its maximum rho satisfies 0<rho<1. Write k=a+b. A nonempty ordered atom list of type (a,b) has both a,b>=1, at least k/K factors, and a,b>=k/K (each word has both letters). At bias p=a/k, q=b/k, summing over possible factor counts gives

    U(a,b) p^a q^b <= rho^(ceil(k/K))/(1-rho).              (6)

For any integer N>=2K, let Q_N(a,b) count binary words of type (a,b) with every a-run shorter than N, including the two exterior runs. Prescribe b at each of the positions N,2N,...,rN, r=floor(k/N). The remaining positions may contain any a letters. These words have the desired run bound, and

    Q_N(a,b) >= binom(k-r,a)
              = binom(k,a) prod_(j=0)^(r-1) (b-j)/(k-j)
              >= binom(k,a) (1/(2K))^r.

Here b>=k/K and r<=k/(2K), so each ratio is >=1/(2K). The binomial probability at its integer mean a is a mode and at least 1/(k+1), by the consecutive-probability ratio or the sum of all k+1 probabilities. Hence

    Q_N(a,b) p^a q^b >= exp(-k log(2K)/N)/(k+1).           (7)

Choose N1>=2K so log(2K)/N1 <= -log(rho)/(2K). Since exponentials beat polynomials, there is k0 such that for every k>=k0 the RHS of (6) is at most the RHS of (7) for every N>=N1. Increase N to exceed k0. For k<k0 the run cap is vacuous and (1) gives U<=Q_N. For k>=k0 this follows from (6)-(7). Where U=0 no comparison is needed; the empty list is represented by the empty word. Thus for each (a,b) choose an injection from the formal ordered mixed-factor lists of that type into the run-capped words of that type. No computability or concatenation property is needed (the sets at each type are finite).

Given any ordered list of atoms of C+x^N, delete the marker atoms and let m be the number of remaining mixed atoms. Encode this mixed list by its fixed injection into a word w with b occurrences of b, and hence b+1 a-run gaps. There are m+1 interstices before/between/after the mixed atoms, and m<=b. Let j_0,...,j_m be their marker multiplicities. Add N*j_i a letters to the i-th a-run gap of w, for i=0,...,m, leaving other gaps unchanged. This preserves the total type. From the output word recover the original gap lengths as residues modulo N and marker counts as quotients; invert the fixed injection to recover the mixed list and m. The first m+1 quotients recover the exact original ordered atom list. If the mixed list is empty this is just a power of a^N. Thus the encoding is injective at every type, proving (1) for the augmented profile. QED.

This is a nonlocal injection of formal lists. It is not a map assigning one fixed literal word to each atom, so it does not imply UD. It explicitly rules out any argument that replaces literal UD by the complete family of inequalities (1), even with an arbitrarily long marker. By exchanging letters the same theorem holds for a single pure-b marker.

## 4. Every matching prefix tree has quadratic cost

For C_K as in Section 2, write W_k=sum_{a+b=k} c(a,b)2^a, and R_k=3 R_(k-1)-W_k, R_0=1 (integer weighted residual, distinct from the bivariate stock R). At p=2/3, q=1/3, complete infinite group masses of the one-b, one-a, and balanced rays are respectively 4/7,1/7,2/7. At depths k=6m, the omitted tails are those masses times p^(6m), q^(6m), (pq)^(3m). Thus for 6m<=K

    R_(6m) = (4*2^(6m) + 2*2^(3m) + 1)/7.               (8)

Put X=8^m and S=(X-1)/7=sum_(i=0)^(m-1) 8^i. Equation (8) equals 4 X S+6 S+1. For m>=1 the base-eight digits are m upper 4's, m lower 6's with the least digit increased to 7, no carries. Hence

    popcount(R_(6m))=3m+1 (also for m=0).                  (9)

For any matching literal prefix tree through K, let f_k be the number of unblocked unselected depth-k nodes after leaves there, l_k its leaves at k. Then f_0=1, l_(k+1)+f_(k+1)=2 f_k, and f_k>=popcount(R_k), since their powers of two sum to R_k. Each depth-H free node with no selected descendant through K contributes at least 3^(K-H) to R_K. Now each length has at most five atoms of probability <=p^k, so R_K<=10*2^K. For K>=20, H=floor(K/4) gives 3^(K-H)>10*2^K ((27/16)^5>10). Every free depth-H node therefore requires a distinct selected descendant through K. Summing the tree-balance identity through H and adding these distinct later leaves proves

    |P| >= 1+sum_(0<=k<H) f_k >= 1+sum_(0<=6m<H)(3m+1)
         = Omega(K^2).

There are at most 5K input atoms, so the ratio diverges at least linearly in K. The proof applies to ALL matching short trees, not a greedy choice. The finite profiles are feasible: W_k even and weighted Kraft, so A16's [all-even greedy theorem](greedy-expansion-agent16.md) applies. For N sufficiently large (also N-K>=2^(K+1)), Theorem 2 gives the full commutative condition for C_K+x^N, hence its weighted Kraft bound and even-target feasibility. Its short leaves still satisfy the same universal quadratic lower bound. Thus even the conjunction of exact feasible weighted profile, literal type capacities, all biased Kraft inequalities, and all commutative renewal coefficients cannot prove the #4203 bound. The new proof here is the stronger renewal dominance, not the original A107 scalar family or his digit lower bound; (8)-(9) give an explicit convenient subsequence formula.

## 5. Literal exclusion at depth five

The formal profile is not UD-realizable already through a subset of its depth-five demands. Use reversal to fix the unique (1,1) atom as ab. At lengths 3 and 4 require the types (1,2),(2,1) once each, (1,3),(3,1) twice each, (2,2) once. A finite direct Sardinas-Patterson enumeration, adding groups in order (1,2),(2,1),(1,3),(2,2),(3,1), leaves 3,8,11,19,18 dictionaries. For each of the final 18 there is at most one one-a word of length five which can be added while remaining UD. The profile requires two distinct such words, so no realization through length five exists. Reproduce with [slender_renew35.py](../sims/slender_renew35.py); the complete finite candidate generation is over all literal words of each prescribed type, and UD is monotone under subcodes. Every rejected candidate has an explicit, directly checked collision, so the exclusion does not depend on completeness of the residual algorithm. This finite exclusion is supplementary; the all-degree renewal and asymptotic lower-bound theorems above are analytic and do not depend on it. It is not a genuine UD counterexample, and no verified-original count changes.

## Evidence and scope

[Lean](../sims/CommutativeRenew35.lean), local Lean 4.36.0-rc2: ten named axiom checks PASS, standard axioms only. Checks the finite periodic recurrence, rank-boundary certificate and supporting induction/count arithmetic. The formal power series, nonlocal marker injection, and literal-tree asymptotic argument are analytic; not end-to-end kernel formalized. The exact stdlib checker [slender_renew35.py](../sims/slender_renew35.py) verifies the signed-stock formula and (5), the actual renewal counts through degree 120 (maximum mixed ratio 0.5), the residual formula and base-eight popcount at 100 phases, and the complete depth-five literal search (254 rejected candidates with checked literal collisions). All PASS. These are diagnostics of the analytic theorems, not a finite substitute for the infinite inequalities. A107 and A100's related slender residue-rigidity work are credited; no external priority established. The next genuinely stronger relaxation must encode some noncommutative parsing constraint (e.g. gap or substring distributions), not only the Parikh multiplicities of every concatenation.

**Further strengthening:** [fixed-padding exponential marker barrier](padded-renewal-marker-agent35.md) applies the long-marker closure above to a different explicit family, yielding exponential optimized marker-only lower bounds under the same full commutative renewal dominance. Both families are formal non-UD obstructions, not solutions of the original question.
