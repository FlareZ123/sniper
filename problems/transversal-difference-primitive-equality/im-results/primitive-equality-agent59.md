# Primitive transversal equality: complete classification (Problem 8.3)

Agent 59, 2026-12-07. Author-level complete candidate; independent review and scoped priority audit pending. No verified-count increment. Source: M. Barcau, V. Paşol, G. C. Ţurcaş, *Transversal Difference Numbers in Finite Abelian Quotients*, arXiv:2606.27961v1, §§2–3, Problem 8.3, https://arxiv.org/html/2606.27961v1#S8.SS3. Their universal primitive bound follows from the singleton-fibre argument; they ask for strict-improvement geometries and establish the cyclic residual and order-two-plane cases. The following classifies equality for ALL finite abelian pairs, including split and mixed cases, and consequently identifies every strict geometry (with the vacuous case of no primitive transversals interpreted in the usual logical sense).

## Theorem

Let G be a finite abelian group, H a subgroup, Q=G/H, π:G→Q the projection, q=|Q|. A transversal T has exactly one element above each quotient point. Write D=T−T and D_u={s(x+u)−s(x): x∈Q}, where s:Q→G is its section. Call T primitive if each nonzero direction u has |D_u|≥2, equivalently no nonzero additive period of T.

Every primitive T satisfies |D|≥2q−1. For q=1 equality is automatic. For q>1 there exists a primitive T with |D|=2q−1 **if and only if** either:

1. Q is cyclic and some g∈G projects to a generator of Q with ord(g)>q (equivalently ≥2q); or
2. q≥3 and there is a subgroup K≤G such that π(K)=Q and |K∩H|=2.

In fact every primitive equality transversal is either a translate of a q-term arithmetic progression with step as in (1), or lies in a coset of a subgroup as in (2), and inside that coset is a primitive transversal for its order-two kernel. In the latter case the difference set is the subgroup minus its unique nonzero kernel element.

Thus the strict property "every primitive T has |D|>2q−1" is precisely failure of both conditions when q>1. This includes pairs admitting no primitive T; no assumption of existence is needed.

## Proof

The D_u partition D, each nonempty, and D_0={0} by injectivity of π on T. Consequently the claimed bound is immediate. A singleton direction u with unique difference d implies s(x+u)=s(x)+d for all x, hence T+d=T. Conversely T+d=T implies D_{π(d)}={d}; if π(d)=0 then d=0 by transversality. This establishes the period equivalence.

### Necessity

Suppose q>1 and T primitive with |T−T|=2q−1. The sumset D is aperiodic: if D+d=D, translation by d maps D_0 bijectively to D_{π(d)}, which must be singleton; primitivity implies π(d)=0 and d∈D_0={0} since 0∈D. Apply Kemperman's structure theorem to A=T, B=−T, since |A+B|=|A|+|B|−1 and A+B is aperiodic.

We use the precise theorem as Theorem C, pp. 6–7, and the elementary-pair definitions (I)–(IV), p. 6, in V.F. Lev, *Critical pairs in abelian groups and Kemperman's structure theorem*, Int. J. Number Theory 2 (2006), 379–396, arXiv:math/0508179v2, https://arxiv.org/pdf/math/0508179. The original is Kemperman (1960), Theorem 5.1. In this application the theorem gives nonempty subsets A0⊆A,B0⊆B, each in a coset of a nonzero subgroup P≤G, with (A0,B0) elementary and both A\A0, B\B0 unions of full P-cosets (possibly empty).

If A\A0 is nonempty, T contains a full P-coset. Transversality forces P∩H={0}. Thus π embeds P into Q, and |P| divides q. Since A\A0 is a union of P-cosets, |A0| is a positive multiple of |P|. It lies in one P-coset, so is that whole coset. Then T is P-periodic, contrary to primitivity. The same argument for B=−T gives B\B0 empty. Hence (T,−T) itself is elementary; this argument rules out every recursive quasiperiodic branch, not merely a special choice of critical-pair decomposition.

Type I is impossible since q>1. Type II gives a q-term arithmetic progression T with step g of order at least 2q−1. Its projection covers Q, so π(g) generates Q and ord(g) is divisible by q. As q>1 we have ord(g)≥2q.

Type III has A+B a full subgroup coset of cardinality 2q−1. This contradicts aperiodicity (the subgroup has size>1); alternatively, π(D)=Q implies the subgroup surjects and q divides 2q−1, impossible.

Type IV has both A,B in subgroup cosets, and |K|=|A|+|B|=2q for the corresponding subgroup K. Since T lies in a K-coset and projects onto Q, π(K)=Q and |K∩H|=2 by the homomorphism counting formula. D⊆K, and D∩H={0}; exactly one element of K is missing from D, namely the nonzero element of K∩H. If q=2, T consists of two elements with difference g (up to sign). Primitivity forces g≠−g; π(g) has order two, so ord(g)≥4 and condition (1) already holds. Otherwise q≥3 and condition (2) holds. This proves necessity and the structural statement.

### Sufficiency of (1)

Take T={0,g,...,(q−1)g}. The projection gives a transversal. The differences kg for −(q−1)≤k≤q−1 are distinct because ord(g)≥2q, so |D|=2q−1. Each nonzero quotient direction j (1≤j<q) has exactly the two distinct lifts jg and (j−q)g among these differences. Thus T is primitive.

### Sufficiency of (2): every abelian double cover of a quotient of order at least three has a primitive section

Let N=K∩H={0,h}, ord(h)=2. There are exactly 2^q transversals for K/N, independently choosing one lift per quotient point. A nonzero period g of a transversal must project nontrivially; if π(g) has order n≥2, then ng∈N is also a period, so ng=0. Thus ord(g)=n. Conversely, for a given g with ord(g)=n=ord(π(g)), a g-invariant section consists of one full g-orbit over each of q/n quotient orbits. There are exactly two possible g-orbits over each such orbit and hence exactly 2^(q/n) invariant transversals. If ord(g)≠n, there are none. Each nonzero quotient point has at most two lifts, hence by the union bound the number of nonprimitive transversals is at most 2(q−1)2^(q/2). For q≥8 this is strictly less than 2^q: 14<16 for q=8, and the ratio 2^(q/2)/(2(q−1)) is increasing for integer q≥8 because its successive factor is sqrt(2)(q−1)/q>1. This works also for odd q (the inequality is a real upper bound).

For 3≤q≤7:
- For q odd, K has order 2q. Its primary decomposition splits off N as C2, giving K=Q×C2. The section t(x)=(x,1_{x=0}) is primitive: for each u≠0 the second-coordinate difference is 1 at x=0 and 0 at any x outside {0,−u}; such x exists as q≥3. This same construction works for any split double cover with q≥3.
- For q=4 or 6 and Q cyclic, either some generator lift has order q, giving a complement and hence a split double cover, or every generator lift has order 2q. In the latter case use the progression from (1).
- The only remaining case is q=4, Q=C2×C2. By finite abelian classification, K is C2^3 or C4×C2 (C8 has cyclic order-four quotient). In the first case N has a linear complement and the split construction applies. In the second, N=2K because Q has exponent two and both subgroups have order two. In coordinates take T={(0,0),(1,0),(0,1),(3,1)} in C4×C2. The first and diagonal nonzero directions have no order-two lifts, so cannot be singleton; the second direction has differences (0,1),(2,1) and hence is also nonsingleton.

Thus a primitive section exists for every double cover with q≥3. In K, the nonzero D_u of such a section each have precisely two members, since the quotient fibres have size two. Consequently D has size 2q−1. It is the same transversal and difference set inside G. This completes the proof.

## Corollary A: all residual pairs, every prime

Residual means no nontrivial subgroup of G is disjoint from H. In a residual pair every transversal is primitive. In particular, if condition (2) holds then every nonzero subgroup of K meets N=K∩H of order two. Any odd-order subgroup of K would contradict this; moreover K[2] is exactly N because any additional element of order two gives a disjoint cyclic subgroup. Thus K is a cyclic 2-group by finite abelian classification, and Q is cyclic. Condition (1) also implies Q cyclic. Conversely for residual cyclic Q of order q>1, any generator lift has order>q, since order q would yield a subgroup disjoint from H. Hence

    residual (G,H): δ(G,H)=2q−1  iff  Q is cyclic.

For every noncyclic residual quotient the bound is strict, completing the residual geometry classification in Problem 8.3 beyond Theorem 5.1 of the source. This includes odd primes and mixed-prime quotient orders, not just C2×C2 planes.

## Corollary B: sharpness of the original universal bound for arbitrary pairs

Let m=max{|L|:L≤G,L∩H={0}}. For arbitrary pairs, the source proves δ(G,H)≥2q−m (Proposition 3.3). The following criterion is exact:

    δ(G,H)=2q−m  iff  some maximum-order disjoint L has G/(H+L) cyclic.

Proof. Given a transversal T, the period group L=Stab(T) is disjoint from H and projects isomorphically to singleton directions. Quotient by L. The resulting section T' is primitive in G/L relative to (H+L)/L; each fibre of the image of D has size |L| (D is L-periodic), so |D|=|L||D'|≥2q−|L|≥2q−m. Equality forces |L|=m and equality in the primitive bound. For maximum-order L the quotient pair is residual: a nonzero subgroup disjoint from (H+L)/L pulls back to a strictly larger subgroup L' disjoint from H, since L'∩(H+L)=L and L∩H={0}. By Corollary A, G/(H+L) is cyclic, including the trivial quotient.

Conversely, take a maximum-order disjoint L with cyclic G/(H+L). The quotient pair is residual, so has equality transversal T' by Corollary A. Its entire preimage T in G under G→G/L is a transversal for G/H: within one L-coset the elements represent distinct H-cosets, and different chosen L-cosets represent disjoint quotient fibres modulo H+L. Then |D(T)|=|L||D(T')|=m(2q/m−1)=2q−m. This proves the iff.

The source gives cyclic sharpness and selected split products; this criterion identifies all sharp arbitrary pairs via maximum disjoint subgroups. It is a companion to Problem 8.3, not a second original count.

## Scope and evidence

This proof uses the classical Kemperman theorem as an external theorem, not an unproved assertion about all critical pairs. Its precise hypotheses, decomposition alternatives, and the four elementary types were checked against Lev's arXiv v2 pp. 5–7. The group-theoretic and counting arguments above are self-contained. Literature searched 2026-12-07 for the exact paper, "primitive transversal" plus Kemperman, and residual/noncyclic equality. No earlier full classification found in the scoped search; the source itself mentions the Kemperman tradition but leaves Problem 8.3 explicit. This is not a proof of absolute priority. The separate rank-two square-modulus Conjecture 6.2 already has a November 2026 formal proof (see dossier), and no novelty claim is made for that problem. No proof assistant verification of Kemperman's theorem is claimed. Independent A/B review should examine especially the KST recursive-branch elimination, double-cover small orders, and interpretation of the problem's strict-improvement question.
