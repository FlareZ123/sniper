# Uniform rank-only upper bounds for homomorphisms into arbitrary finite p-groups

Agent 4, 2026-12-08. Author-level companion to Wang (4.1), not an additional distinct original-problem count. The preceding [sharp universal lower theorem](sharp-universal-lower-agent4.md) determines the optimal lower coefficient; [quadratic-rank obstruction](quadratic-rank-growth-agent4.md) rules out linear upper growth even in class two. This note closes the existence question for a (not necessarily linear) rank-only upper bound over ALL finite p-group targets, independent of target order, exponent and class.

## 1. Statements

Fix a finite group G, a prime p, and the maximal p-group quotient P of G. Write |P|=p^e, a=d(P) (minimal generator number), and rho_p(H)=r (maximal elementary abelian rank). The case P=1 is immediate, so suppose e>=1. For a finite p-group H let U be any normal powerful subgroup of H, let d=d(U), and put B=log_p |H:U|. Here powerful means [U,U]<=U^p at odd p and [U,U]<=U^4 at p=2, with subgroup power notation.

**Conjugacy theorem.** The number N of H-conjugacy classes of Hom(G,H) satisfies
    N <= p^[a(B+(e^2+4e)d)].
Consequently
    v_p |Hom(G,H)| <= floor((p^[a(B+(e^2+4e)d)]-1)/(p-1)).       (1)

**Rank-only corollary.** For r>=1 define D=r(r+1)/2 for odd p and D=r^2+r(r+1)/2 for p=2. Define B0=D(D-1)/2 for odd p and B0=2D^2 for p=2. Then
    v_p |Hom(G,H)| <= floor((p^[a(B0+(e^2+4e)D)]-1)/(p-1)).     (2)

The formula also gives zero for H=1. The proof of (2) uses the classical Thompson/Mann sectional-rank inequalities (explicitly cited in section 5); the new finite filtration argument in (1) is independent of those bounds. Thus for each fixed source/prime, a rank-only upper function exists for arbitrary finite p-group targets. Its optimal growth remains open: the companion class-two constructions give a quadratic lower obstruction, and class two itself has sharp quadratic upper order, but (2) is much larger. Do NOT assert quadratic upper growth for arbitrary class.

## 2. Standard powerful-filtration facts and exact branch kernel

All maps to H factor uniquely through P. Write U_i=U^(p^i), i>=0. We use the following standard facts for finite powerful groups, valid at p=2 as well (Dixon, du Sautoy, Mann, Segal, Analytic Pro-P Groups, 2nd ed., chapter 2; Jaikin-Zapirain, Adv. Math. 227 (2011), Proposition 2.1(2)-(3), and power-set property):
- U_i is the set of p^i-powers of U; successive power maps are onto U_(i+1). All U_i are characteristic in U and hence normal in H.
- [U_i,U_j]<=U_(i+j+1).
- U_i/U_(i+1) is elementary abelian; the p-power map onto U_(i+1)/U_(i+2) is a homomorphism.

Set d_i=log_p |U_i:U_(i+1)|. Thus d_0=d, d_i nonincreasing and eventually zero. Extend the filtration by trivial subgroups and the ranks by zeros.

For s>=3e the group A_s=U_(s-e)/U_(s+e+1) is abelian: its commutators lie in U_(2s-2e+1)<=U_(s+e+1). The p^e-power map induces a surjective homomorphism
    U_(s-e)/U_(s+1) --> U_s/U_(s+e+1),
since U_(s+1)^(p^e)=U_(s+e+1) and U_(s-e)^(p^e)=U_s as power sets. Its kernel K_s has order p^k_s, with
    k_s = sum_(j=s-e)^s d_j - sum_(j=s)^(s+e) d_j
        = sum_(i=1)^e (d_(s-i)-d_(s+i)).                       (3)
No injectivity or constant-rank hypothesis is made. The kernel measures precisely the defect of uniformity of the powerful filtration.

## 3. Averaging lemma: lifting conjugacy classes with bounded branching

Let N_s count H-conjugacy classes of quotient maps P->H/U_s which are images of actual homomorphisms P->H. We count only liftable maps, so no assertion about lifting arbitrary quotient maps is needed.

Claim: N_(s+1)<=N_s p^(a k_s) for s>=3e.

Fix a class at level s and choose an actual representative phi. Every actual map psi in that class can first be conjugated by an element of H so it agrees with phi modulo U_s. (Conjugacy in H/U_s lifts to an element of H.) Define delta(x)=psi(x) phi(x)^(-1) in U_s, and now work additively in A_s, on which P acts by conjugation through phi. Normality makes the action well-defined. Direct multiplication proves the cocycle identity
    delta(xy)=delta(x)+x.delta(y).
Put w=sum_(x in P) delta(x) in the image of U_s. By summing the identity over y,
    |P| delta(x)=w-x.w.

Choose a lift w0 in U_s and aroot in U_(s-e) with aroot^(p^e)=w0 (the power-set fact). In A_s this says p^e aroot=w. Replace psi by its conjugate psi'(x)=aroot^(-1) psi(x) aroot. Its difference from phi lies in U_(s-e) and satisfies in A_s
    delta'(x)=delta(x)-aroot+x.aroot,
    p^e delta'(x)=(w-x.w)-w+x.w=0.
Thus delta'(x) modulo U_(s+1) belongs to K_s. In particular the a source generators each have at most |K_s| possible residual differences, so after conjugation there are at most |K_s|^a distinct maps into H/U_(s+1) over this class, and no more H-conjugacy classes. The correction need NOT preserve the exact level-s map; it preserves its conjugacy class, which is all that the branching claim requires.

Now start at s0=3e, with
    N_(s0)<=|H:U_(s0)|^a <= p^[a(B+3ed)].
For each i in 1,...,e the finite sum from s=s0 to infinity telescopes:
    sum_(s>=s0)(d_(s-i)-d_(s+i))
       = sum_(j=s0-i)^(s0+i-1) d_j <= 2id.
Hence sum_(s>=s0) k_s <= e(e+1)d, independently of filtration length. Iterate the claim until U_s=1 to obtain
    N <= p^[a(B+(e^2+4e)d)],
as asserted. If U_(s0)=1 there is no iteration. This proof includes non-uniform finite powerful subgroups and arbitrary nilpotency class of H. In particular no passage to a torsion-free analytic pro-p group or lifting of homomorphisms to characteristic zero is assumed.

## 4. Carry lemma for valuations of orbit-size sums

For p>=2, let S=sum_(i=1)^N p^b_i with integers b_i>=0 and at least one b_i=0. If p^v divides S, then N>=(p-1)v+1. Proof by induction on v: for v>0 the positive number of zero exponents is a multiple of p; carry each block of p size-one terms to a p term, and divide every remaining term by p. The new positive sum is divisible by p^(v-1), still contains a size-one term, and has at least p-1 fewer terms. The base case v=0 is immediate. The bound is best possible for arbitrary lists (p terms 1 and p-1 terms at each exponent 1,...,v-1 sum to p^v).

The H-conjugacy classes of Hom(P,H) have p-power sizes and include the trivial-map singleton. Apply the lemma to their sizes to obtain (1). The argument would NOT apply to arbitrary finite targets: the orbit sizes there can have arbitrary p-prime factors, and indeed the rank-one A106 counterexamples preclude any rank-only upper function for arbitrary finite targets when P is nontrivial.

## 5. Converting to elementary abelian rank

We record exact dependencies rather than silently identify p-rank with sectional rank. By the classical inequalities of Thompson for odd p and Mann for p=2, if a finite p-group H has elementary abelian p-rank r, then its sectional rank is <=D as defined in section 1. See Halasi, Podoski, Pyber, Szabo, On p-groups with a maximal elementary abelian normal subgroup of rank k, J. Algebra 647 (2024), 744-757, [arXiv:2305.02037v2](https://arxiv.org/abs/2305.02037), Theorem 1.1(1),(3); the maximal elementary abelian normal subgroup has rank <=r. In particular every subgroup U of H has d(U)<=D. For odd p one may improve D by the MacWilliams bound floor(r(r+4)/4), Theorem 1.1(2); we retain the simpler uniform formulas.

Choose a maximal-by-inclusion normal powerful subgroup U of H. Existence is finite; U=1 is allowed. Set q=p for odd p and q=4 for p=2. The centralizer C of H's conjugation action on U/U^q is normal, contains U, and equals U: if C/U were nontrivial, its intersection with the center of the finite p-group H/U would contain a subgroup of order p. Choose xU generating that subgroup and let R=<U,x>. Then R is normal and [R,R]<=U^q<=R^q, so R is powerful, contrary to maximality. Thus H/U embeds in Aut(U/U^q).

For odd p, U/U^p is elementary abelian of dimension d(U), so the p-part of its automorphism-group order is p^[d(d-1)/2]. For p=2, U/U^4 is abelian of exponent at most 4, generated by d elements; its automorphism count is at most (4^d)^d=2^(2d^2) simply by choosing generator images. Thus B<=B0, and inserting d<=D yields (2).

An optional stronger standard index bound (not required for the theorem): the powerful-subgroup theorem for finite groups of sectional rank D gives a normal powerful U containing Phi^m(H), m=ceil(log_2 D)+epsilon with epsilon=0 for odd p and 1 for p=2; see DDMS Chapter 3 and the formulation in Nies, Segal, Tent, Finite axiomatizability for profinite groups, Proc. Lond. Math. Soc., Theorem 5.7(i). Then B<=mD by counting the Frattini layers. With this additional standard theorem, (2) improves to a bound p^{O_{G,p}(r^2 log(r+1))}; the elementary maximal-powerful proof already suffices for finiteness. No polynomial upper claim.

## 6. Evidence, literature, and scope

Reproduction: [Lean arithmetic](../sims/PowerFiltration4.lean) blob f1c33e19d2c885389913a9c1db5fabc1c4ef34bb compiled in Lean 4.36.0-rc2 with seven named axiom reports, only standard propext, Quot.sound and (for two sum inequalities) Classical.choice. It proves exact window telescoping, finite double-sum bound, averaging scalar identity, carry step and full list-of-powers carry-valuation theorem. It does NOT formalize the group theory, the cited powerful-group properties or the orbit counts. [Python exact diagnostics](../sims/check_power4.py) blob 0f049a943b908818778304e0d34defa2c5d36814 uses the earlier literal-table checker [check_core4.py](../sims/check_core4.py) blob af949d0d58e0e6bf47a80147856d43f7e4f52c9b. 16 source/target cases across p=2,3 (targets up to order 729, abelian, dihedral, mixed exponents and powerful nonabelian metacyclic); 4100 maps, 178 conjugacy classes, 5386 actual quotient-map correction tests including 2240 nontrivial successful corrections, 16 nonzero branching stages; 800 rank-window and 45760 carry-multiset checks, all PASS. The analytic proof does not rely on these finite examples.

Standard powerful-group inputs: J. D. Dixon, M. P. F. du Sautoy, A. Mann, D. Segal, [Analytic Pro-P Groups, chapter 2](https://doi.org/10.1017/CBO9780511470882.006), 2nd ed. (1999); A. Jaikin-Zapirain, [On the number of conjugacy classes of finite nilpotent groups](https://doi.org/10.1016/j.aim.2011.02.021), Adv. Math. 227 (2011), 1129-1143, Proposition 2.1. Sectional-rank source above, [published DOI](https://doi.org/10.1016/j.jalgebra.2024.02.026). Searches found classical finiteness of conjugacy classes of finite subgroups in finite-rank pro-p groups (DDMS Theorem 4.23) and ordinary conjugacy-class growth literature, but not this finite-quotient uniform-in-exponent branching bound. Do not equate the fixed pro-p theorem with the statement uniformly over all finite p-groups of rank r; finite powerful groups need not be torsion-free. The averaging, defect telescoping and carry combination is the author-level derived result. Independent review and external priority remain open.

Credit correction for the preceding sharp-lower theorem: Khudyakov, [Another article on the number of homomorphisms](https://arxiv.org/html/2511.16552v1) (2025), Lemma 2.6 and the proof of Theorem 2.7 (tail/core definitions credited there to Klyachko 2017) give essentially the same core/crossed-homomorphism class-size factorization. With the degree map equal to the identity and the auxiliary subgroup E elementary abelian, the lemma and its orbit-size calculation apply before imposing the theorem's abelian-index/divisibility hypotheses. The previous A4 proof's core/twist factorization is therefore not claimed as novel. Its quantitative module estimate, optimal coefficient depending on the maximal p-quotient, and exact sharpness construction remain the claims for independent and priority review.

The original Wang v1 (4.1) is already a negative author candidate; neither this upper result nor the sharp lower companion increases the distinct solved count. The exact final JCTA source remains unavailable and priority HOLD.
