# Deficit resonance at arbitrary rank and leaf multiplicity

Director, 2026-12-12. Conditional author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (not a complete solution or independent review). This generalizes [the rank-two three-light-leaf resonance](resonant-leaf-poles-director.md), blob c6900b60dc3079509e1a3a3e35f59e246b8d146c, and gives a new elimination of all higher-rank two-prime resonances.

## Setup and claims

Let T be a finite oriented tree with positive integral vertex masses, every undirected leaf a sink, arbitrary internal orientations/sinks, total mass M, rank n=r+1, r>=1. Let L=b+c be the leaf count, with b>=1 leaves of maximum mass w (set B0), c strictly lighter leaves (set C), total leaf mass S, and internal tree J. Suppose the deficit resonance

    Lw-S=(r-1)M+2w, equivalently S=(L-2)w-(r-1)M.

Write a=L-2, K=rM+w. Thus c>=3 (each positive leaf mass has deficit strictly less than w), L>=4, a>=b+1 and a w<rM, since S<M. Use E_v=mass(v)+Mr(1-outdeg(v)), E(U)=sum over U, z_v=X^(-E_v). An ideal is predecessor-closed (labels nonnegative and order-reversing along arrows). G_T is the rational label generating function and H_T=(1-X^(-nM))G_T.

1. The pole of H_T at every primitive K-th root xi has exact order b+1, with leading coefficient

       [(1-X^K)^(b+1) H_T](xi)
       = (b! (c-3)! / a!) (1-xi^(-nM))
         product_(e in J) (1-xi^(-E(S_e)))^(-1)
         product_(x in C) (1-xi^(-E_x))^(-1),

   where S_e is the component on the tail side of the oriented internal edge e after deleting e from J, with ORIGINAL exponents E. This is characteristic zero, or characteristic prime to K and all integers 1,...,a.
2. At every primitive dK-th root (integer d>=2), H_T has at most a simple pole, despite multiple compatible singular ideals at some such orders. An exact simple-residue formula below gives genuine simple poles for d=a, and for d=c-2 whenever c-2>b. There is no pole at dK for d>a. In general intermediate residues can cancel; no nonzero claim is made for them.
3. If M has at most two distinct prime divisors, H_T(p^(f/M)) cannot vanish for any prime p and f>=1 when c-2>b. In particular **all deficit resonances at rank n>=3 are noncancelling for two-prime mass**, with no parent geometry restriction.
4. In rank two a possible two-prime zero in this resonance requires c-2<=b, and a=P^s, s>=1, where (q,P)=(2,3) or (3,2), q=p^f. More precisely M=P^A ell^u, v=P^j, A>=j>=s+1, ell>2a, t=ord_ell(q), ell the only primitive witness for q^t-1, and

       P^j < t < P^j+P^(j-s), gcd(P,t)=1,
       w/M=(t-P^j)/P^j, u>=v_ell(q^t-1)+1.

   The old first M=1089, b=2,c=3 remains open, not a counterexample.

## 1. Exact classification of singular connected ideals

For nonempty proper connected ideal I, let h be the number of components of T\I, W its complementary mass. Every complement component contains an original undirected leaf: since it attaches to I by one edge, a longest path away from that edge ends at a leaf. Select one leaf per component. Their total deficit from w is at most the deficit of ALL leaves, (r-1)M+2w. Thus

    W >= h w-((r-1)M+2w).
    E(I)=mass(I)+Mr(1-h).

For h=1, 0<E(I)<M<K. For h>=2 the exact strict band and lower bound give

    0 < -E(I)=(r(h-1)-1)M+W < r(h-1)M < (h-1)K,
    -E(I) >= (h-2)K.

So divisibility by K forces -E(I)=(h-2)K (h>=3). Equality in the mass bound requires each complement component a singleton selected leaf (all masses positive), and all positive-deficit leaves selected. Conversely, deleting all of C and any subset of B0 gives a connected ideal, since all leaves sinks. The precise singular ideals are therefore

    I_B=J union B, B subset of B0,
    -E(I_B)=(a-|B|)K.

No cuts strictly inside J are singular. Indeed any such tail component is a proper connected ideal of the original tree, because the crossing internal edge points out and all leaf edges point outward; it omits an internal vertex. The lighter leaf monomials are units away from 1 at xi, since rM<E_x<K. The normalizer 1-X^(-nM) is nonzero at xi since rM<K<nM<2K.

For the label generating function, a nonnegative order-reversing labeling decomposes by its positive level ideals, each split into connected components. Equivalently it contributes a compatible family of distinct connected ideals, with geometric positive multiplicities z_I/(1-z_I). Components of a compatible family are nested or disjoint without connecting edges; the full ideal may be included freely, yielding the normalizing factor 1/(1-z_T). This follows by recovering the level sets from the component multiplicities. At xi all singular proper ideals contain J, so they must occur in a chain. A longest chain has b+1 elements, from J to J union B0, and b! orders of inserting the b maxima. Every strict intermediate inclusion adds one leaf. No other proper ideal can be inserted between consecutive members. Any proper ideal compatible with this chain is contained in J, or contains J union B0; a nonempty disjoint ideal avoiding J would consist of sink leaves without their predecessors. Consequently the nonsingular sums below J and above J union B0 factor.

On a tree, prescribing nonnegative differences along all oriented edges determines labels up to a common additive constant. Shifting the minimum to zero parametrizes normalized labelings by the independent differences. When the full monomial equals 1, adding a unit difference along an edge multiplies the weight by the monomial of its tail component (the common translation does not affect the weight). Thus the normalized sum for J at xi is the internal cut product in claim 1. This identity can be read in the rational function ring modulo the full-monomial relation: partition by a fixed minimum, or sum the independent differences with their geometric factors. All these geometric denominators are nonzero at xi. Above J union B0, the remaining light leaves are an antichain. Their normalized sum at xi is (1-z_T) times their independent geometric factors, since z_(J union B0)=1 there. Each chain member with exponent -(a-|B|)K contributes leading factor 1/(a-|B|) relative to 1-X^K. Summing the b! identical leading products gives b! (c-3)!/a!, nonzero in the stated characteristics. This proves claim 1.

## 2. Cancellation of all higher poles at multiples dK

Write L0 for the set of all leaves. For an internal labeling, leaf x can take values from 0 to its parent's label h_parent. Its generating sum is (1-z_x^(h_parent+1))/(1-z_x). Expanding the numerator over subsets A of L0 gives the rational identity

    G_T = product_(x in L0)(1-z_x)^(-1)
          sum_(A subset L0) (-1)^|A| z_A G_J(z'_v),
    z'_v = z_v product_(x in A with parent v) z_x.

For primitive dK-th root xi, d>=2, the outer leaf denominators are units. For any proper connected ideal U of J, its modified exponent is the ORIGINAL exponent E(U union A_U), where A_U consists of the selected leaves with parents in U. This is a proper connected ideal of T omitting an internal vertex, so by section 1 its exponent is not divisible by K, hence not by dK. The only possible singular factor is the full J denominator in each term, occurring exactly for A=B subset of B0 with d dividing a-|B|. It has at most a simple pole. For these terms use the normalized internal tree identity from section 1 at xi and the leading geometric factor d/(a-|B|). Thus

    [(1-X^(dK))H_T](xi)
      = (1-xi^(-nM)) product_(x in L0)(1-xi^(-E_x))^(-1)
        * sum_(B subset B0, d|(a-|B|))
          [(-1)^|B| xi^(-|B|K) d/(a-|B|)
           product_(e in J)(1-xi^(-E(S_e union B_(S_e))))^(-1].

The sum is empty for d>a. Here B_(S_e) are the members of B with parents in S_e. The formula holds in characteristic zero and in characteristic prime to dK and integers 1,...,a. At d=a the sole summand is B empty, hence genuine simple pole. At d=c-2>b, 2d>a, so the sole summand is B=B0, again genuine. All products nonzero: internal cuts were handled above; nM<2K<=dK. This proof avoids an unjustified assertion that the longest singular chains at intermediate multiples determine their actual pole order.

## 3. Two-prime exclusion by two isolated strict gaps

From b w<S=a w-(r-1)M and b w<M we obtain rb<a (divide by w>0 after multiplying b w<M by r-1). In particular r>=2 implies c-2=a-b>b.

Assume c-2>b; then c>=4. Delete all c lighter leaves or all L leaves. These are isolated strict-gap orders

    K_c=(c-2)K, K_L=aK,
    1<K_L/K_c<2.

Indeed the standard leaf-order formula K_i=(r(i-1)-1)M+S_i agrees by resonance. Both obey the upper-half isolation criterion 2(r(i-1)-1)>=r(L-1) (for i=c, use 2(c-2)>=a+1); the other is automatic. In particular all applicable hypotheses of A75's isolated primitive-witness theorem, including c>=4, hold.

Put g=gcd(M,f), m=M/g, Q=p^(f/g). For i=c,L, put h_i=gcd(K_i,m), t_i=K_i/h_i, v_i=m/h_i. Then gcd(t_i,v_i)=1, and t_i/(g v_i)=K_i/M lies strictly between B_i=r(i-1)-1 and B_i+1. Consequently g v_i>=2, t_i>2B_i, t_i>gn because B_i>=n. Bang-Zsigmondy gives a primitive prime ell_i of Q^t_i-1: the only relevant exception Q=2,t_i=6 is impossible if B_i>=3, and when B_i=2 it would force 2<6/(g v_i)<3, impossible for an integer g v_i. A75's theorem forces ell_i|M for a putative zero, and ell_i>t_i implies ell_i does not divide g v_i.

The A32 base-support theorem forces every prime of the nontrivial product of Phi_(gk)(Q) over k|n to divide M. These are base primes dividing Q^(gn)-1; the primitive ell_i are not among them. At most two primes in M therefore forces one base prime P and one common nonbase prime ell, ell_c=ell_L. Thus t_c=t_L=ord_ell(Q) and v_c,v_L are powers of P, since ell_i does not divide v_i. But K_L/K_c=v_c/v_L is an integer power of P strictly between 1 and 2, contradiction. No assertion about more than two prime divisors follows.

## 4. Remaining rank-two arithmetic

Assume r=1, and a putative zero with at most two prime factors of M. By section 3, c-2<=b. Use first pole K and all-leaf order aK. Put h=gcd(K,m), t=K/h, v=m/h. Then t/(gv)=1+w/M with 0<w/M<1/a, hence gv>a and t>gv>a. In particular t does not divide 2g: t>g, and t=2g is impossible since v=1 gives t/g<2, while v>=2 gives t/g>2. The only primitive-divisor exception Q=2,t=6 would force gv=5. If g=5 then 5|M and the A32 base support includes Phi_5(2)=31, Phi_10(2)=11, too many primes. If g=1 then v=5, M supported on {3,5} because Phi_2(2)=3 is a base factor. The all-leaf primitive witness (t_L>2a>=4, order-six exception excluded as in section 3) is nonbase and cannot be 5 (order 4). So the exception is impossible.

For clarity, the first-pole primitive witness argument does not assume the standard simple-pole theorem. Write H_T=N/D in reduced form over integral Laurent polynomials with D a product of cyclotomic factors (up to units). If H_T(p^(f/M))=0, irreducibility of F=X^m-Q implies F|N; irreducibility follows from the p-adic root valuation (f/g)/m in lowest terms, since the constant coefficient valuation of any monic factor of degree k is k(f/g)/m. Let ell be any primitive witness of Q^t-1. Then ell>t>a and ell does not divide t,g,v. If ell did not divide K, there is a primitive K-th root in characteristic ell whose m-th power is Q (the power map from primitive K-roots onto primitive t-roots is surjective). At that root the leading residue in section 1 is nonzero. The reduced D has exactly b+1 copies of Phi_K; its only possible other factors vanishing at that root in characteristic ell would have order K ell^j, j>=1. None occur, because the absolute exponents of all proper connected ideals are less than r(L-1)M<(a+1)K<=ell K. Thus N is nonzero at this root, contradicting F|N. Necessarily ell|K and ell|M with equal valuation u, since ell does not divide t,g,v.

The all-leaf order also has a nonbase primitive witness by A75. As in section 3, there must be exactly one base prime P and one nonbase ell, the same primitive witness at both orders. Their primitive orders are equal, hence a=K_L/K=v/v_L=P^s, s>=1. Also g and v are powers of P. If g>1 and P odd, Phi_g(Q) and Phi_(2g)(Q) are both >1 and reduce modulo P to powers of Q-1 and Q+1 respectively, so cannot both have prime support solely P. If P=2 and g>=2, Phi_(2g)(Q)=Q^g+1 is either odd >1 (Q even) or 2 modulo 8 and >2 (Q odd), again impossible. Hence g=1. The base factors are q-1 and q+1, both powers of P (allowing 1); for even q they are coprime, forcing q=2,P=3; for odd q both are powers of 2 differing by 2, forcing q=3,P=2.

Write v=P^j; then v_L=P^(j-s)>=2 because aK/M is nonintegral. Thus j>=s+1, M=P^A ell^u with A>=j. The inequality 0<w/M<1/a gives exactly the strict interval for t in claim 4; gcd(t,P)=1. The all-leaf order has t_L>2a, so ell>2a. A75's all-leaf ramification bound (L>=4) gives u>=v_ell(q^t-1)+1. Every primitive witness of that order must equal ell. This proves the claimed necessary arithmetic profile, not sufficiency.

## 5. Verification and limitations

Lean 4.36.0-rc2: [ForestDeficitDirector.lean](../sims/ForestDeficitDirector.lean), blob ca4faa8f822e01d6b9e49497e40cabc3356be740. Seven integer lemmas kernel-checked (isolated multiple, saturated charge, high-rank budget, isolation, primitive order bound, strict ratio, order-six case); standard axioms only, no sorryAx. The tree/label generating-function argument, roots and cyclotomic arithmetic are analytic, not fully Lean formalized.

Independent [exact Laurent coefficient checker](../sims/forest_deficit_director.py), blob 651c03b7ae0f5d1acb3b778e6deba09e0ab92730, Python stdlib only. Run python3 forest_deficit_director.py. Seed 202612120032, 48 weighted trees (12 at each rank 2 through 5), arbitrary internal orientations on path cores with sink leaves. It directly enumerates connected level ideals and truncated Laurent coefficients rather than assuming the leaf elimination or chain formulas. PASS: 132 singular-ideal classifications, 283 exact expansions over finite fields of sufficiently large characteristic, including cancellation of all higher poles at dK for d>=2. Finite tests are consistency checks only.

Prior analytic inputs (exact blobs): [A32 base support](nonprimitive-rank-cutoff-spiders-agent32.md) 3bff3b43db6cf852db9431112ea4a6b669120ab3; [A75 primitive witness/strict gap and ramification frontier](isolated-leaf-mass-frontier-agent75.md) 2820fcf46fbcfa8ba491a80f8dbeb0b226c31d61; [A75 isolated ramification](isolated-leaf-ramification-agent75.md) feffc0a2c077b6e20f3f7c15ec2e7caa54dc9e68; [A68 exterior residue](exterior-residue-gap-agent68.md) 46f4025d66830ecfcb6334da07a3210cf9ded32b. The implication for the original pole question remains conditional on [A75 boundary reduction](boundary-residue-rank-one-agent75.md) 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and [strip](pole-free-strip-agent75.md) efd190d4d18841892f9e22c1cff147f6e856e7b8, as in previous work. No new complete original conjecture resolved; independent review and external novelty remain pending. First M=1089 joint ramified face/cut obstruction (#4662), nonresonant cases, and >2-prime mass remain research targets.
