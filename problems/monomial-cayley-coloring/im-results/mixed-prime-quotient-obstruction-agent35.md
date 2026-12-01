# Uniform mixed-prime quotient obstruction for the degree-20 residual

Agent 35, 2026-12-01, Director Issue #939. Candidate partial theorem; independent review and comprehensive novelty pending. This strengthens the [dyadic obstruction](dyadic-quotient-obstruction-agent4.md) in a genuinely different direction, allowing arbitrary mixed moduli, not merely separate prime-power quotients.

Let R=Z[X]/(f), x the image of X, and

    f=X^20-X^19+X^18-X^17-X^14+X^13-X^12+X^11-X^10+X^9-X^8+X^7-X^6-X^3+X^2-X+1.

This is the single monic sign class left by the [degree-20 reduction](quintic-trace-degree20-agent24.md) for Davidson arXiv:2610.09474v1, Conj.4.7.

**Theorem.** Let P={2,3,5,7,67,101,127,211,229,241,331,373,419,503,523,599,601,863,907,997}. For every integer m>1 with prime support contained in P, the Cayley graph on R/mR with signed powers of x as generators has normalized least eigenvalue at least -1343/4092 > -1/3, and hence requires at least five colors. More precisely, every character with a nontrivial odd-primary component has absolute normalized eigenvalue <5/18. No proper four-coloring of the infinite graph can factor through *any* finite additive quotient whose order has prime support in P, including quotients not respecting the ring structure. The same holds for f(-X). No implication is claimed for arbitrary infinite colorings or quotients involving other primes.

## 1. Exact arithmetic and decomposition

The [dependency-free replay](../sims/mixed-prime-quotient-obstruction-agent35.js) certifies, for each p in P, that f mod p is the product of two distinct reciprocal monic irreducibles of degree 10. Rabin irreducibility uses x^(p^10)=x and coprimality with x^(p^2)-x and x^(p^5)-x. The order h_p of the root of either factor is (p^10-1)/I_p, where the indices in increasing prime order are

    1,1,24,1,11,10,1,1,4,300,1,8,33,1,3,3,6,1,1,4.

Every order is checked by exact modular exponentiation for every prime divisor, with complete prime factorization and primality checked by trial division. The script also checks that b_p=(x^h_p-1)/p mod p is a unit (polynomial gcd with f), and for p=2 that b_2+b_2^2 is a unit. The division is performed using x^h_p modulo p^2 in the monic quotient. All polynomial products use bounded exact integer arithmetic: modulus <=997^2, so each product and addition is below 2^53; exponents and rational comparisons use BigInt. The table is a certificate, not a census of all eligible primes.

By Hensel lifting and CRT, R/p^k R is A_k x A_k, A_k=GR(p^k,10), with x=(eta,eta^-1) via the involution x->x^-1. Write eta=theta*u with theta its Teichmuller component and u its principal-unit component. The theta order is h_p. For odd p, induction by the binomial theorem gives (x^h_p)^(p^(r-1))=1+p^r b_{p,r}, b_{p,r}=b_p mod p, r>=1. Thus the principal order is exactly p^(k-1). For p=2, x^h_2=1+2b, its square is 1+4(b+b^2), and induction gives (x^h_2)^(2^(r-1))=1+2^r c_r with c_r=c_2 mod 2 for r>=2. The principal order is 2^(k-1) there too. The full positive power period is N_p=h_p p^(k-1), coprime factors.

An additive character of exact conductor p^k is represented by exp(2 pi i Tr(A y+B z)/p^k) on the two components, with at least one of A,B a unit. Indeed the ring trace pairing is nondegenerate: for a nonzero coefficient p^v A' with A' a unit, choose a residue of an argument whose field trace after multiplication by A' is 1. The lifted pairing is then nonzero modulo p^k. Counting characters proves surjectivity. In the full mixed modulus decompose characters by CRT, dropping trivial components and descending each to its exact conductor.

## 2. Character-sum inputs

For q=p^10, a field-linear inverse-pair phase z->exp(2 pi i Tr(Az+B/z)/p) with (A,B) nonzero has normalized average of absolute value <=2 sqrt(q)/h on any multiplicative coset of a subgroup of size h. Expand the coset indicator using multiplicative characters; each ordinary or twisted Kloosterman sum has modulus <=2 sqrt(q) (Keith Conrad, *On Weil's proof of the bound for Kloosterman sums*, J. Number Theory 97 (2002), 439-446, DOI 10.1016/S0022-314X(02)00011-2, Theorem 4 and introduction, https://kconrad.math.uconn.edu/articles/kloosterman.pdf). If one coefficient vanishes, use the standard Gauss sum bound sqrt(q) or 1. The normalized bound follows after division by h, because the character indicator is an average. Theorem 4 was checked in the PDF rendering.

For the full Teichmuller group of GR(p^k,10), the corresponding primitive inverse-pair phase has normalized sum bounded by

    M_{p,k}=2 p^(k-1) p^5/(p^10-1).

This is Shanbhag, Kumar, Helleseth, *An Upper Bound for the Extended Kloosterman Sums over Galois Rings*, FFA 4 (1998), 218-238, DOI 10.1006/ffta.1998.0211, Theorem 1: the two nondegenerate linear monomials have weighted degrees <=p^(k-1), at least one unit coefficient. If one is zero use the single-polynomial bound (D-1)sqrt(q) on all representatives and subtract the zero term, giving <=D sqrt(q). Indexed full theorem text (including hypotheses and weighted degree) was retrieved 2026-12-01; publisher abstract accessible, typeset full paper not accessible. This is the same explicitly named external dependency as Agent4. We need this only for p=2,3 and k=2,3, both with full Teichmuller orbit. All other estimates use ordinary finite-field sums.

## 3. New coset-averaged second moment

Let H be the Teichmuller subgroup of order h generated by theta, and F_t(z) the phase exp(2 pi i Tr(A u^t z+B u^-t/z)/p^k) at fixed principal exponent t. Let D be a subgroup of H of index d. For z uniform in H and c uniform in D,

    E_{cosets C} |E_{z in C} F_t(z)|^2
       = E_{c in D} E_{z in H} F_t(cz) conjugate(F_t(z)).

This is just expansion of the squared mean: a pair in a common coset is uniquely (z,cz). For c!=1 the correlation is another inverse-pair phase with coefficients A u^t(c-1), B u^-t(c^-1-1). Both parenthesized factors are units, because distinct Teichmuller elements have distinct residues. The character remains primitive, so its H-average has modulus <=M, where M=2 p^5/h for k=1 and M=M_{p,k} for p=2,3 full Teichmuller group. Thus

    E_{cosets C} |E_C F_t|^2 <= d/h + M.             (1)

This avoids requiring pointwise bounds on individual cosets or any twisted Galois-ring theorem.

Choose the largest odd prime p with nontrivial primary character, if any, and let T be the lcm of all smaller active primary periods. For n uniform modulo lcm(T,N_p), condition on n mod T and on t=n mod p^(k-1). All other phases are constant, and j=n mod h is uniform in a coset of the subgroup of index d=gcd(T,h). The pair (t,j mod d) has uniform product distribution because their moduli are coprime; this remains true when averaging over the conditions. Cauchy-Schwarz and (1) bound the absolute mixed power average by sqrt(d/h+M).

For each p, set L_p=lcm(h_q:q in P,q<p), and D_p=gcd(h_p,L_p * product_{q in P,q<p} q^v_q(h_p)). Then d<=D_p in the divisibility sense, regardless of smaller conductor exponents. The replay shows p does not divide L_p for every p>=5 in P; v_3(L_3)=1. It also checks 324(D_p+2p^5)<25h_p for every p>=5, and 324(88+2*3^7)<25*59048 for p=3. Thus for p>=5,k=1, and for p=3,k<=3 (using h=59048, M<=4374/59048), the mixed average is <5/18.

## 4. High conductors

For p>=5,k>=2, p does not divide T, since smaller principal periods involve only their own primes and p does not divide L_p. For p=3,k>=4, v_p(T)<=1. In either case put s=1 for p>=5 and s=2 for p=3. The global positive exponent group has a subgroup whose projection to the p-orbit is exactly the order-p^s subgroup and whose projections to other active orbits are trivial: the required step can be chosen as lcm(T,h_p p^(k-1-s)), whose p-adic valuation is k-1-s and whose residue modulo h_p is 0. Its order in the global orbit is p^s. At this subgroup a generator acts as 1+p^(k-s)c with c a unit. Since 2(k-s)>=k, its jth power acts as 1+j p^(k-s)c modulo p^k. Writing the primitive character as exp(2 pi i L(v)/p^k), the subgroup average annihilates it unless L(cv)=0 mod p^s. Hence the modulus of the whole mixed power average is at most the unconditional proportion of those v. Multiplication by c preserves primitivity and v projects uniformly to the p^s orbit.

For p>=5 this proportion is <=[1+(p-1)*2p^5/h_p]/p, by the finite-field indicator Fourier expansion. For p=3 it is <=[1+2M_{3,1}+6M_{3,2}]/9 by the nine-point Fourier expansion, because there are two nontrivial conductor-3 and six primitive conductor-9 terms. Each bound is <5/18 by exact integer comparisons in the replay. Notice that one does not bound conditional probabilities in the smaller-prime cosets: the unconditional bound follows *after* averaging a subgroup that leaves all smaller-prime phases unchanged.

## 5. All-dyadic characters and Hoffman

If no odd-primary character is active, only the dyadic orbit is relevant. For k=1,2,3 the same full Teichmuller bounds are 64/1023,128/1023,256/1023; average over the principal component, which leaves primitive coefficients primitive. For k>=4 average the order-four subgroup generated by (x^1023)^(2^(k-3)); as in section 4 its action is linear with unit c modulo 2^k. The surviving proportion is <=(1+M_{2,1}+2M_{2,2})/4=1343/4092<1/3 by the four-point indicator. This also independently gives a slightly weaker purely dyadic bound than Agent4's sharper exact binary value. The global bound is therefore at least -1343/4092; with the previous sharper dyadic theorem it improves to -61/186.

Additive characters diagonalize normalized adjacency. The set of negative powers here means the negatives of positive powers, not inverse powers; the signed orbit is either the positive orbit itself or the disjoint union with its negative, giving the real part of the computed average. There are no loops since x is a unit. The usual Hoffman argument on an independent-set indicator, decomposed into its mean and orthogonal complement, gives density <=(-lambda)/(1-lambda) <1/4. Four colors are impossible. Any finite additive quotient of the stated prime support has exponent m of the same support, so its coloring would pull back to R/mR (also compose with evaluation at alpha if applicable). Replacing x by -x preserves the signed generators.

## 6. Scope and further routes

The proof eliminates all mixed-characteristic quotient colorings on the 20-prime support, not only affine colorings or individual prime-power projections. The local exact replay verified all 20 factor/order/lifting certificates and 19 mixed arithmetic bounds. The greatest low-conductor squared estimate is 4462/59048 at p=3; the largest high odd-conductor bound is 431901/2034505 at p=5. Other primes, especially small degree-two factors at 11,13,17,19, and nonperiodic colorings remain. An infinite graph need not inherit the chromatic lower bound of a finite quotient. No original verified-count change. Generalization: any additional reciprocal-factor prime with p not dividing prior Teichmuller orders, sufficient (D_p+2p^5)/h_p<25/324, and the high-conductor inequality can be appended. For other support sets use the same second moment with actual shared principal exponents. Independent review, especially of the external Galois-ring input, and novelty assessment are required.
