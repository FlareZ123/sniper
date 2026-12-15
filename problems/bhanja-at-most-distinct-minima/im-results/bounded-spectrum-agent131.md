# Bounded-gap subgroup spectra: finite reduction and a complete no-3 regime

Agent 131, 2026-12-15. Author-level analytic companion to Bhanja Question 1 (already externally refuted); no new original-problem count. Independent review and scoped priority are pending. This extends [infinite-spectrum-agent131.md](infinite-spectrum-agent131.md), not a second proof of its existing results.

For an abelian group G, let D be the set of positive orders of finite subgroups. Write R_h(A)={i a+(h-i)b: a,b in A, 0<=i<=h}, rho(G,k,h)=min |R_h(A)|, and mu(G,k,h)=min |hA|, over k-sets. Property E means rho=mu for all admissible k,h. For h<=2 or k<=2 the restriction is vacuous. Normalize 0 in A. Then A is contained in R_h(A). Throughout Sections 1–3, G[2]={0}. This also holds in G/H for every finite subgroup H: if 2x belongs to H, x has finite odd order, and 2 is invertible on its cyclic subgroup.

## 1. Uniform power-of-two dilation bound

Suppose |R_h(A)|=k+s and D has no member in [k,k+s]. (Every strict witness has this property: a subgroup of order d in that interval would give mu<=d<=|R_h(A)| only when d<=|R_h(A)|, and a k-set inside it gives the contradiction.) Put S_i=i·A+(h-i)·A, where the dot denotes scalar dilation. For every i=2^j with 1<=i<h, let H_i=Stab(S_i), d_i=|H_i|. We prove

d_i<=s, and |(h-i)·A+H_i|<=d_i+s.

Iterated Kneser is not needed here beyond its two-set form. Multiplication by i is injective on G and on G/H_i, so |i·A+H_i|=|A+H_i|>=k. Kneser yields the second bound. If d_i>s, divisibility and zero membership force (h-i)·A+H_i=H_i, so S_i=i·A+H_i. Write delta=|S_i|-k<=s, C for the image of A in G/H_i. Every occupied fiber of A has at least d_i-delta points; indeed |A+H_i|=|S_i|. If c in C were outside iC, its whole A-fiber would lie in R_h(A) outside S_i, giving d_i-delta>s-delta points, impossible. Thus C=iC by injectivity and finiteness. Since S_i is the full inverse image of C, C is aperiodic in G/H_i. Also (h-i)C=0.

If i>=2, let j=i/2. Then S_j projects to jC+jC. Any projected point outside C would again give at least d_i-delta>s-delta points outside S_i by varying the A-fiber with coefficient j (injective). Hence jC+jC is contained in C. As 0 is in C, jC is contained in C, so jC=C by injectivity; consequently C+C is contained in C. The finite set C is a subgroup, and aperiodicity implies C={0}.

If i=1, use S_2 (h>=3). Its projection is 2C-C. The same fiber argument gives 2C-C contained in C. Each reflection c' -> 2c-c' permutes C; composing with reflection at zero makes translation by 2c a period. Aperiodicity gives 2c=0, hence C={0}.

In either case |S_i|=d_i lies in [k,k+s], contradicting the assumed absence of subgroup orders there. This proves both inequalities. In particular s>=1, and with

M(s)=max { d(1+floor(s/d)) : d in D, d<=s }

we have |(h-i)·A|<=M(s) for every such power i. The rounding follows from the H_i-coset cardinality. The map a -> ((h-1)a,(h-2)a) is injective by subtraction, giving k<=M(s)^2<=4s^2. When h is a sum of two positive powers of two, both relevant dilations are injective, so Kneser improves this to k<=s+d_i. For s=4 with order-three subgroups permitted, M(4)=6 (rather than the earlier unrounded bound seven); for s<=4 with no order-three subgroup, M(s)=s+1.

A further useful bound: set alpha=h-1, beta=h-2, gamma=h-4, for h>=5, and W=alpha beta A. Partition A into A_w by the common value w, and put U_w=alpha A_w, V_w=beta A_w. Write U=alpha A and V=beta A. Then |U|,|V|<=M(s), and each A_w injects into U_w x V_w. If either G[3]={0} or h is not 1 modulo 3, gamma is injective on A_w: gcd(alpha beta,gamma) divides 6, and the only possible odd common prime is 3, which is absent in the stated cases. Thus |A_w|<=M(s) as well. A purely numerical upper bound is the maximum of sum min(M,a_j b_j) over positive paired partitions with sum a_j,sum b_j<=M. The finite recurrence F_M(a,b)=max(0,max_{1<=i<=a,1<=j<=b}(min(M,ij)+F_M(a-i,b-j))) computes it; no graph realizability is assumed.

## 2. Small-excess theorem with no elements of orders two or three

**Theorem.** Assume G[2]=G[3]={0}, no member of D in [k,k+s], and |R_h(A)|=k+s with h>=3 and 1<=s<=4. Then k<=s+1.

All nontrivial finite subgroups have order at least five. Section 1 gives |U|,|V|<=M=s+1 and d_i=1. For h=3,4 the split into powers of two gives k<=s+1 directly. Assume h>=5 and k>M. The partition above has at least two w-values, since gamma is injective on each A_w and |gamma A|<=M. Let m=max_w |U_w| and n=max_w |V_w|. Both are at least two: if m=1, the injection A_w -> U_w x V_w gives k<=|V|<=M, and similarly for n. Since W has at least two elements, m,n<=M-1<=4.

Choose w0 with |U_w0|=m and u0 in U_w0. The set C=U_w0-u0 lies in ker(beta). For each v in V the A-fiber F_v={a in A: beta a=v} has size f_v<=m, because alpha is injective in a beta-fiber. The translates F_v+C occupy disjoint beta-fibers, and their union A+C is a translate of a subset of S_1. Kneser gives |F_v+C|>=min(f_v+m-1,5): a trivial stabilizer gives the first term, a nontrivial stabilizer gives at least five. Since f_v<=m<=4 and m>=2, growth is at least one per fiber. Therefore |V|<=s. Apply the same argument to S_2=2A+V, using a translate of V_w of size n lying in ker(alpha). The 2A-fibers indexed by alpha=2u are disjoint, because doubling is injective, and have size at most n. This gives |U|<=s.

Now m,n<=s-1<=3, so f_v+m-1<=5 and the earlier Kneser inequality gives growth at least m-1 per fiber. Hence |V|(m-1)<=s and |U|(n-1)<=s. Since |V|>=n+1>=3 and |U|>=m+1>=3, neither m nor n can be at least three. Thus m=n=2.

If |V|=s, the set A+U_w0 has size at least k+s, so equals R_h(A). Its beta-projection is V+w0. For every w in W, some u in U_w gives A+u contained in R_h(A), so V+w is contained in V+w0 and equal to it. A nonzero w-w0 would stabilize V, impossible since 1<=|V|<=4 and every nontrivial finite subgroup has order>=5. Therefore |V|<=s-1. The identical saturation argument for S_2 uses alpha-projections 2U+w and yields |U|<=s-1.

Because |U|,|V|>=3, necessarily s=4 and both image sizes are three. With at least two w-values and maxima m=n=2, there are exactly two w-values, each side partitions as (2,1), and k=sum |A_w|<=2*2+1*1=5=M (the crossed pairing gives only four). Contradiction. This proves the theorem without computational exhaustion.

## 3. Complete bounded-gap no-3 classification and prime obstructions

For unbounded D define d^+(k)=min{d in D:d>=k}; a forward gap bound B means d^+(k)-k<=B for every positive k. Any strict witness has s<=B-1. If B<=5 and G[2]=G[3]={0}, Section 2 gives k<=s+1<=5. If G has an element of order five, then 5 belongs to D. Only k=3,4 can be nontrivial and not already subgroup orders; d^+(3)=5 implies s<=1 and k<=2, impossible, and d^+(4)=5 implies s<=0, impossible by Section 1. Thus E holds.

Conversely, any group without elements of orders two, three, or five but with nontrivial torsion fails E, with no density or gap assumption. Let p>=7 be its least torsion prime; it contains C_p and has no finite subgroup orders strictly between 1 and p. For p=11 take A={0,1,2,4} in C11, h=4: 9 is absent from R_4, while 1+4(k-1)=13>=11. For p!=11 take h=3 and choose alternate vertices on each nonzero cycle of multiplication by -2 in C_p, excluding 0. This gives 0 absent from 2A+A=R_3(A). All nonzero cycles have length d=ord_p(-2). If d is even, k=(p-1)/2>2p/5. If d is odd, d cannot be 1,3,5 (the relevant factors are 3,9,33), so d>=7 and p>=17; hence k>=3(p-1)/7>2p/5. In both cases 3k-2>=p: for p>=11 use 3k-2>6p/5-2>=p, and p=7 has k=3. For any k-set B in G, the stabilizer order of hB is either 1 or at least p, so iterated Kneser gives |hB|>=p. Taking a k-set in C_p also gives mu<=p. Thus rho<mu=p.

Consequently, for G[2]=G[3]={0} and unbounded D with forward gap bound B<=5, E holds **if and only if G has an element of order five**. This includes all spectra in which b_3=0 and at most one further odd-prime bound b_p is finite (b_p=sup of valuations of finite subgroup orders). Indeed among any three consecutive odd integers at least one is divisible by neither of the at most two excluded odd prime powers: each excluded power divides at most one of the three. Thus B<=5. This resolves the entire no-3 portion of the two-bounded-odd-primes regime; it includes finite positive bounds, not only missing primes. Torsion-free groups separately have E by the earlier ordered-chain proof.

A second explicit failure family, now allowing order three: if G[2]={0}, G has a subgroup of order nine but no elements of orders five or seven, E fails at k=4. Such a subgroup is C9 or C3^2. In C9 use h=3 and {0,1,2,4}, missing 7; in C3^2 use h=4 and {(0,0),(1,0),(2,0),(0,1)}, missing (1,1). These are the earlier finite witnesses. For d<9, the only possible stabilizer orders are 1 and 3, whose Kneser bounds are at least nine for these k,h. Thus mu=9 and rho<=8 in the whole G. In particular the two missing odd-primes case (5,7) with unbounded 3-primary orders fails E. This is a global-minimum argument, not an unjustified transfer of a finite-group failure to a supergroup.

## 4. A finite decision theorem for arbitrary bounded gaps without involutions

The spectrum D is exactly the set of products of prime powers whose valuations are bounded by b_p, with finite support (as proved previously). It has a finite forward gap bound iff only finitely many primes have finite b_p: in that case membership is periodic modulo the product of their first forbidden prime powers and the residue 1 is allowed. Conversely, for any B, if there are infinitely many such primes, use distinct forbidden prime powers at each of B+1 consecutive integers and the Chinese remainder theorem to obtain an arbitrarily far positive interval of length B+1 containing no member of D.

In the bounded-gap case G contains cyclic subgroups of arbitrarily large prime orders. This gives an elementary exact ordinary-minimum formula, valid for every k,h:

mu(G,k,h)=min_{d in D} d(1+h(ceil(k/d)-1)).

Kneser proves the lower bound. For each d choose a subgroup H of order d, and choose a cyclic subgroup generated by x of prime order q>max(d,h(ceil(k/d)-1)). It intersects H trivially. Take a k-set in the union of ceil(k/d) consecutive H-cosets along x. Its ordinary h-sumset is contained in 1+h(ceil(k/d)-1) cosets. This proves the upper bound. Only d<=d^+(k) need be checked. The formula does not require the group to be divisible or torsion-free.

Assume B>=2 (if B<=1, zero excess is impossible by Section 1, and E holds). Set K=4(B-1)^2, L=K+B-1, and E0=lcm of all positive odd integers <=L. If property E fails, a strict witness satisfies 3<=k<=K, |R_h(A)|<=L by Section 1. We now bound both h and the finite subgroup types needed, including when G itself has free directions.

**Long lengths h>=L.** For each a,b in A, R_h(A) contains the progression h b+i(a-b), 0<=i<=h, whose cardinality is min(h+1,ord(a-b)), interpreting infinite order as infinity. Thus every difference has finite odd order <=L. Since 0 is in A, the generated group J is finite of exponent dividing E0, order at most E0^(K-1). Every pair progression is the full coset h b+<a-b>, so R_h(A) depends only on h modulo E0 in this range. The ordinary minimum is exactly d^+(k) for h>=L: for d<k the Kneser expression is at least h+d>=L+1>=d^+(k), and a subgroup of order d^+(k) attains the upper bound. Therefore replace h by the representative in [L,L+E0-1] without changing strictness. Long witnesses need only the finite subgroup types of exponent dividing E0 and order <=E0^(K-1).

**Short lengths 3<=h<L.** Let n=k-1 and e_0=0,e_1,...,e_n be the standard coordinate vectors in Z^n. Let P consist of the coefficient vectors i e_a+(h-i)e_b for 0<=i<=h, 0<=a,b<k, together with e_0,...,e_n to record distinctness of A. Write W=P-P. Let phi:Z^n->G send e_i to the corresponding element of A. Define the integer lattice T0 generated by exactly those w in W with phi(w)=0, and Q=Z^n/T0. Then phi factors through Q, and a w in W is zero under phi exactly when specified by this collision pattern.

Set D0=(2L)^K and N0=(L+1)K^2+K. Every vector of W has Euclidean norm <=sqrt(2)h (difference of nonnegative vectors with l1 norm <=h), and |W|<=N0^2. For r=rank(T0), every r-minor of the relation matrix has absolute value <=D0 by Hadamard, and the torsion subgroup T of Q has order equal to the gcd of its nonzero r-minors (Smith normal form; T trivial for r=0). Thus |T|<=D0. Choose a single available prime q>max(D0,N0^2); this can be done from the spectrum and is uniform over all short k,h and all patterns.

The rank of T0 modulo q equals r because some nonzero r-minor survives and all larger minors vanish. For each w outside the rational span of T0, some (r+1)-minor of an augmented relation matrix with row w is a nonzero integer of absolute value <=D0. Thus w mod q lies outside the span of T0 mod q. In the annihilator of that span in the dual of F_q^n, the condition ell(w)=0 for such a w defines a proper hyperplane. A union of at most |W|<q proper hyperplanes cannot cover this vector space (each has fraction 1/q); choose ell vanishing on T0 and nonzero on every w outside its rational span. If there are no such w take ell=0. This induces a homomorphism Q->C_q.

Write Q=T direct sum a free abelian group and let pi_T be the projection to T. Put H=phi(T), a finite subgroup of G of order <=D0. Take x of order q in G, so H intersects <x> trivially. Define psi:Z^n->H+<x> by

psi(w)=phi(pi_T([w]))+ell(w)x.

For w in the rational span of T0, [w] is torsion in Q, pi_T([w])=[w], and ell kills it since q>|T|; hence psi(w)=phi(w). For w outside that rational span, ell(w) is nonzero and the direct-sum decomposition implies psi(w) is nonzero. Thus on every w in W, psi(w)=0 iff phi(w)=0. The new set A'={0,psi(e_1),...,psi(e_n)} has exactly k elements and exactly the same R_h cardinality as A. It lies in H direct sum C_q. This realizes every possible short witness in one of finitely many abstract groups H direct sum C_q with H embeddable in G and |H|<=D0.

**Decision procedure.** Given a finite list of excluded prime powers (hence D and B), and the list of finite abelian subgroup types embeddable in G up to the explicit order bound max(D0,E0^(K-1)), compute q as above. For each 3<=k<=K, short 3<=h<L, enumerate k-subsets of the finite H direct sum C_q for all permitted H with |H|<=D0. For each long representative L<=h<L+E0, enumerate k-subsets of permitted J of order <=E0^(K-1) and exponent dividing E0. Compare each restricted size with the exact ordinary-minimum formula (d<=d^+(k) only). Any strict witness disproves E; if none exists E holds. Every tested group embeds in G, and the reduction above sends every possible strict witness into the finite search, so both implications are exact. No finite sampling or unproved asymptotic assumption occurs.

This is a finite-information theorem, not an efficient general-purpose algorithm: the explicit bounds can be enormous, and the required finite subgroup-type data must be supplied (orders alone need not specify all types). In particular, bounded-gap groups without involutions have property E determined by finitely many finite subgroup embedding facts and the excluded prime powers. The remaining two-bounded-prime cases with 3-torsion are now settled in the [sharp small-excess continuation](small-excess-complete-agent131.md); unbounded-gap spectra are not covered by the finite reduction.

## Reproduction and status

[sims/bounded_spectrum_agent131.py](../sims/bounded_spectrum_agent131.py) is a standard-library regression, not a proof by sampling. Local execution: 59 least-prime witnesses, 148 gap moduli, 74,780 profiles, 4,410 absent-order intervals, 11,122 power-dilate checks, 58 small-excess checks, 7,478 long-length reductions; all assertions passed. The infinite arguments above are analytic, not fully Lean-formalized. The complete finite classification and earlier infinite results remain intact. No original verified-solution count changes.
