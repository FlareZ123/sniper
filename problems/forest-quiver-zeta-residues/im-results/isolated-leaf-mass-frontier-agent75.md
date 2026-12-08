# Joint cyclotomic support, tied leaf deletion and a new mass frontier

Agent 75, 2026-12-08, #4081. New author-level partial theorem, continuing [ramified isolated leaf](isolated-leaf-ramification-agent75.md) exact blob feffc0a2c077b6e20f3f7c15ec2e7caa54dc9e68. Conditional for the original quiver-pole implication on the cited [rank-one boundary reduction](boundary-residue-rank-one-agent75.md), [strip](pole-free-strip-agent75.md), [face lemma](cyclotomic-face-and-sink-core-agent32.md), [all-leaf isolation](leaf-deletion-isolation-agent68.md), and [A32 nonprimitive rank bound](nonprimitive-rank-cutoff-spiders-agent32.md) (3bff3b43db6cf852db9431112ea4a6b669120ab3). The new results are the larger primitive-witness set, internal-vertex threshold, exact joint arithmetic frontier, and tie/denominator obstruction, not a repeat of the prime-power total-mass theorem or the earlier cumulative leaf-mass quotient bound. No complete-original count.

## 1. Statements

Use the notation of the ramification theorem: positive integral masses on a pruned sink core, M total mass, L undirected leaves, I internal vertices, rank n=r+1>=2, q=p^f. Take c>=3 lightest leaves, let S be their total mass, B=r(c-1)-1, C=B+S/M, K=MC. Assume 2B>=r(L-1). Put

    g=gcd(M,f), a=f/g, Q=p^a, m=M/g, h=gcd(K,m),
    t=K/h, v=m/h; gcd(t,v)=1, C=t/(g*v).

The earlier primitive prime condition ord_ell(p)=a*t can be replaced everywhere by the **weaker hypothesis ord_ell(Q)=t**, giving a larger set of mandatory witnesses. If the c-th leaf weight is tied with later weights, the same result holds provided **all leaves in that boundary tie class have the same parent**, including ties of arbitrary multiplicity. For c>=4, for every such primitive prime ell and V=v_ell(Q^t-1), cancellation requires

    ell^u | S,  u=v_ell(M)>=r*V+1,
    I >= 1 + ceil((r+1)*(ell^(r*V)-1)/r).                   (1)

The first inequality on I improves the earlier isolated-leaf I>=ell to an exponential-in-rV bound. The c=3 half-count inequality of the preceding paper also holds for all the new Q-witnesses and sibling ties.

**Cyclotomic support enlargement:** on *every* branching pruned core (L>=3), cancellation requires a prime divisor of M that does not divide p^(fn)-1. Thus rad(M)|p^(fn)-1 is an all-rank, all-orientation noncancellation criterion, even for arbitrarily large composite masses with arbitrarily high exponents. For L>=4, or L=3 and n>=3, a mandatory new primitive witness has order t>gn with respect to Q; in particular it is coprime to every prime in the original A32 divisor product.

**Mass frontier, L>=4:** every such core is noncancelling for M<=1088, all prime-power q and ranks n>=2. For ranks n>=3, this holds for M<=61,973,117; for ranks n>=4 it holds for M<=10^13. The first cutoff has a short analytic proof. The latter two use a deterministic exact integer census of field/rank/leaf-mass ratios, *not* a tree topology census. The first surviving necessary arithmetic profiles are:

    M=1089: q=2, n=2, L=5, S=M/3, t=10, v=3,
            ell=11, V=1, I>=21.
    M=61,973,118: q=4, n=3, L=5, S=M/2, t=15, v=1,
            ell=151, V=1, I>=34,201.

These are not examples of cancellation. At either first profile the maximum-weight leaves must include at least two at different parents (Section 5). All statements for L>=4 allow arbitrary additional internal sinks. These are branching-core results, not a claim that every original tree order up to these cutoffs is settled (two- or three-leaf cores need their separate results).

## 2. Enlarged witness set, equal sibling weights, and structural threshold

Since C is strictly between consecutive integers, g*v>=2. Thus t=g*v*C>2B>=r(L-1), and t>=3. For any prime ell with ord_ell(Q)=t, ell>t>g,v and ell does not divide t. The exact proof of the preceding ramification theorem works unchanged: if ell does not divide K, choose a primitive K-th root xi in characteristic ell with xi^m=Q. Such a choice exists by reduction of units from K to t. The isolated residue gives a unit numerator, contradicting divisibility by X^m-Q. Hence ell divides K, M and S with equal positive valuation u=v_ell(K)=v_ell(M), because ell|h and ell does not divide g or v. In characteristic zero at an ell-adic primitive K-th root whose m-th power is the Teichmuller root reducing to Q, v_ell(F(xi))=v_ell(Q^t-1)=V, exactly as before. No step requires ord_ell(p)=a*t. The mass congruence uses ell=1 mod t, and the zero-mass payment uses ell>t=g*v*C, also unchanged.

Here is the tie extension. Let D be the leaves strictly lighter than the boundary weight w, let B0 be the b leaves of weight w, and choose k=c-|D| of those b leaves. Suppose 0<k<b and every leaf in B0 is adjacent to a common parent. Positivity and the complement-component bound show that every connected ideal of exponent -K is exactly T minus (D union U), where U is a k-subset of B0. All these ideals contain the internal core; they overlap and have equal positive mass, so distinct ones cannot occur in a compatible connected-ideal family. No other connected ideal exponent is divisible by K: the open complement-component magnitude bands and the factor-of-two isolation condition remain valid. Also K does not divide nM.

For each choice U, the residue contribution is the exact product of cut denominators inside T minus (D union U), exterior deleted-leaf denominators and the factor 1-X^(-nM), as in equation (2) of the preceding paper. Every such contribution is identical under the orientation-and-weight-preserving permutations of B0. Therefore the complete residue is binom(b,k) times the former product. It is nonzero over characteristic zero, and in characteristic ell prime to K for the new witnesses, since ell>t>r(L-1) implies ell>L>=b (integer t>=L, ell>t). In ramified characteristic the binomial factor has valuation zero. All lower-cyclotomic capacity and mass bounds of the previous theorem follow without change. In particular c=L always works, and every strict gap or same-parent boundary tie in the isolated range can be used simultaneously.

For the stronger structural threshold in (1), at each lower scale j=1,...,u, with U_j=ell^j, the preceding c>=4 mass charging gave

    D_j:=d_(K/U_j)-1-e_j <= (U_j-r-1)/r,
    D_j <= I-1,
    V <= sum_(j=1..u) omega_j D_j,

where omega_j=ell^(-j) for j<u, omega_u=1/((ell-1)ell^(u-1)). We already know u>=rV+1. Put b=rV; the first b weights are exactly ell^(-j), while the total remaining weight is ell^(-b)/(ell-1). Using the mass cap for j<=b and the internal cap for j>b yields

    V <= b/r - (r+1)/r * (1-ell^(-b))/(ell-1)
               + (I-1)*ell^(-b)/(ell-1).

The first term is V. Rearrangement gives r(I-1)>=(r+1)(ell^b-1), proving (1). We did not assume every upper bound is attained or that a face is an actual denominator pole.

## 3. New support obstruction and short proof of the 1089 threshold

Take c=L. For L>=4, B=r(L-1)-1>=r+1=n, and for L=3,n>=3, B=2r-1>=n. Thus t>g*v*B>=gn. Any primitive witness ell of Q^t-1 is outside the prime support of Q^(gn)-1=p^(fn)-1. For the remaining L=3,n=2, B=1 and g*v<t<2g*v, so t>g. If t divides 2g, necessarily t=2g, which gives v<2 from the lower inequality and hence v=1, contradicting the upper inequality. Thus t does not divide gn in this case either.

Bang-Zsigmondy supplies the required primitive prime except Q=2,t=6. Since t>2B and g*v>=2, that exception forces B=1 and g*v=4 or 5: B=2 would require 2<g*v<3, impossible. Hence L=3,n=2; Q=2 means p=2,g=f. The coprimality gcd(t,v)=1 leaves (g,v)=(4,1),(1,5),(5,1). In the first case 2|M because g|M; in the others 5|M because g*v|M. For (4,1) the prime 2 is outside p^(fn)-1, and for the other two f is odd and 2^(2f)=4^f=-1 mod 5, so 5 is outside that support. This proves the claimed support enlargement, including the exception.

For L>=4, (1) gives ell^n|M and ell>2B+1, in particular ell>=7 (ell prime, B>=2). At n>=3, B>=5 and ell>=13, so M>=13^3=2197. Consider n=2:
* If f>=2, apply the A32 primitive obstruction at order 2f. Outside the exceptional (p,f)=(2,3) there is a primitive prime ell0>=2f+1>=5, with ell0^2|M. In the exception use order f=3, prime 7, with 7^2|M instead. These primes are distinct from ell, as ell is outside p^(2f)-1. Thus M>=(5*7)^2=1225.
* If f=1 and p is odd, the A32 nonprimitive 2-adic bound gives v_2(M)>=1+2v_2(p+1). For p=3 mod 4 this gives 32|M. For p=1 mod 4 it gives 8|M, and an odd divisor ell0 of (p+1)/2 has order 2 and hence ell0^2|M; this gives a factor at least 8*9=72. All these original primes differ from ell. Therefore M>=32*7^2=1568.
* If f=1,p=2, A32 at order 2 gives 9|M. The new ell>=7 cannot be 7 (ord_7(2)=3). Thus ell>=11 and M>=9*121=1089.

At M=1089 exactly, n=2,p=2,f=1, the new prime is 11, t=ord_11(2)=10, and g=1. Since C=t/v>2, v<5 and v|1089, so v=3 (v=1 would give integral C). Thus C=10/3, B=3, L=5, S=M/3; (1) gives I>=21. This short proof needs no finite search. More generally (1), together with the original primitive witness of order fn whenever it exists, supplies the distinct-prime product M>=ell^n*ell0^2, with ell>max(2B,gn), ell0>fn. For arbitrary f,n use the complete A32 base factors, as next.

## 4. Exact joint arithmetic census (all L>=4, rank>=3)

[Deterministic stdlib Python certificate](../sims/forest_leaf_mass75.py). No floating-point comparisons or probabilistic primality tests are used in decisions. The following completeness argument is included so the bounded results do not depend on intuition from search.

Fix an upper bound N on M. The prior A32 result gives p^(n phi(f))<4Mn, n<2 log_2(4M), and phi(f)>=sqrt(f/2). Consequently loop n from 2 to 2*bit_length(4N), and for each n put cap=4Nn and loop f up to 2*ceil(bit_length(cap)/n)^2. Only primes p with p^(n phi(f))<cap need be considered, found by exact integer roots and a sieve. For each divisor g of f, put Q=p^(f/g) and L0=product_(k|n) Phi_(gk)(Q). A32 shows L0|Mn, L0>Q^deg/4 with deg=sum_(k|n) phi(gk). If L0>Nn or Q^deg>=cap discard. Otherwise all cyclotomic values being factored are at most Nn, and trial division is exact.

Start a necessary divisor D=lcm(g,L0/gcd(L0,n)). For each k|n and prime ell dividing Phi_(gk)(Q), put h0=v_ell(g), b0=v_ell(k). By A32 the evaluation of the irreducible factor at the selected Mk-th root has valuation

    B0=v_ell(Q^(gk)-1),         if h0+b0=0;
       v_2(Q+1),                if ell=2 and h0+b0=1;
       1/phi(ell^(h0+b0)),      otherwise.

The exact A32 upper bound implies v_ell(M)>=ell^b0*B0+1/(ell-1), so add ell to the corresponding rounded-up exponent (at least one) to D by lcm. If D>N or gcd(D,f)!=g discard. This is a safe necessary base divisor. Also retain the two strict exponential mass lower bounds.

For c=L>=4 put Bmin=3r-1. Every isolated primitive ell is coprime to D, since t>gn, ell>g and the original cyclotomic primes divide Q^(gn)-1. Each ell^n|M, so ell<=floor((N/D)^(1/n)). There is a primitive prime (the sole Zsigmondy exception was shown impossible for L>=4). Enumerate these primes and group them by their exact multiplicative order t of Q, retaining only t>max(2Bmin,g*Bmin). For each t, compute the primitive part P_t of Phi_t(Q) by the exact Mobius product and removing prime powers of primes dividing t. The elementary cyclotomic valuation theorem (A32) says these are exactly its nonprimitive prime factors. Divide P_t by the full powers ell^V for the enumerated prime group of order t. If anything remains, a mandatory primitive prime is outside the permissible range, so discard this t. Otherwise multiply D by the pairwise coprime factors ell^(rV+1) and use (1) for the necessary internal count I0.

For each t and every positive v<=floor((t-1)/(g Bmin)), require gcd(t,v)=1 and t/(g v) nonintegral. Compute B=floor(t/(g v)); retain B>=Bmin, (B+1) divisible by r, 2B<t. Then L=1+(B+1)/r and sigma=t/(g v)-B are the only possible leaf count and S/M. Require M multiple of g*v (because v|m). This gives a new common divisor D0=lcm(D_times_new_primes,g*v) and a lower bound need=max(ceil(L/sigma),ceil(I0/(1-sigma)),base_need) from positive integral leaf and internal masses. It remains to find the least M=D0*k>=need with gcd(M,f)=g. If gcd(D0,f)!=g there is no such M; otherwise this is exactly gcd(k,f/g)=1. Enumerate k from the ceiling until a permitted multiple or the upper bound. Every actual cancelling core necessarily reaches one retained parametric profile; conversely a retained arithmetic profile is only necessary, not a tree construction.

Exact certificate results:
* N=1088, rank>=2: 18 base parameter/divisor families, zero surviving.
* N=1089, rank>=2: 18 base families, precisely the profile in Section 3.
* N=61,973,117, rank>=3: 70 base families, zero surviving.
* N=61,973,118, rank>=3: 70 base families, precisely (p,f,n,g,L,sigma,t,v)=(2,2,3,2,5,1/2,15,1); D0=18*151^3=61,973,118, I0=34,201.
* N=10^13, rank>=4: 144 base families, zero surviving.

For N=3000, a second direct M,L,S loop (85,115 raw triples) computes K,h,t,v from their definitions rather than the parametric inversion and agrees exactly on all three surviving profiles. The script's certificate mode checks the 1088/1089 and 61,973,117/61,973,118 boundaries; the rank>=4 result is reproduced by passing 10000000000000 --min-rank 4. The proof uses the exhaustive integer enumeration, not sampled evidence.

## 5. Multiple isolated counts force the maximum-weight tie at the first profiles

More generally suppose m=P^a d^b for distinct primes P,d, allowing b=0, and among prime divisors of M only P can qualify as a primitive witness of exponent at least r+1 and prime exceeding 2B_c0 for the smallest eligible count c0>=4. (It suffices that d<=2B_c0 or v_d(M)<=r; primes in g cannot be witnesses.) Then cancellation allows **at most one** eligible strict-gap or sibling-tie count c>=c0. In fact for each such c, necessarily t_c=ord_P(Q) is the same. Since P>t_c>v_c and v_c|m, each v_c is a power of d. For c1<c2, C2>C1 and

    C2 < r(L-1) <= 2 B_c1 < 2 C1.

But C2/C1=v1/v2 is a ratio of distinct integral powers of a prime, larger than one, hence at least two, contradiction. This is stronger than the old primary-divisibility quotient bound in this two-prime situation: the upper eligible leaf layers cannot be isolated at all, even if a repeated boundary class is made of siblings.

At the first rank-two profile m=9*11^2 and c0=4, only P=11 can qualify. At the first rank>=3 profile m=9*151^3 and c0=4, only P=151 can qualify. At both L=5, both c=4 and c=5 satisfy the isolation inequality. If maximum leaf weight were unique, or all maximum-weight leaves shared a parent, c=4 would be isolated, contrary to the preceding argument. Equivalently, at M=1089 the c=4 band would require 2v<10<3v and v|1089, impossible; at M=61,973,118 it would require 10v<15<12v, impossible. Thus any counterexample at those first arithmetic profiles has equal maximum leaves at multiple parents. This does not claim that such tied cores cancel.

## 6. A local restriction on nonsibling ties

There is also a useful partial substitute for the unit residue when exactly two distinct cut counts occur. Suppose the boundary tie class has parents at the two ends of a single internal edge (both represented). Suppose precisely two counts of selected tied leaves on one side are possible (e.g. k=1 or b-1, or one parent has just one tied leaf). Let the two multiplicities be A1,A2>0 with A1+A2=binom(b,k). All other internal-cut denominator factors and the product over leaf factors are common, up to monomial and sign units independent of the choice (a surviving leaf contributes -z_x/(1-z_x), whereas a deleted leaf contributes 1/(1-z_x); the number and masses of surviving leaves are fixed). On X^K=1 the sum is therefore a common nonzero factor times

    A1/(1-X^d) + A2/(1-X^(d+E)),
    E=w+Mr,

after interchanging the sides if needed. The two possible counts are consecutive integers, so exponent difference is exactly E up to sign. In characteristic zero at a primitive K-th root, each reciprocal has real part 1/2; hence this residue is nonzero. A genuine simple cyclotomic pole exists even though finite-field nonvanishing is not automatic.

Suppose cancellation occurs and an *unramified* primitive witness ell of Q^t-1 does not divide K. Let P^u be any full prime-primary part of K with P>=5 and P^u|h. Then necessarily P^u|d and P^u|w. To prove this, choose a primitive (K/P^u)-th root beta in the algebraic closure of F_ell with beta^m=Q (P^u|h, so P does not divide t and the m-th power map is onto the t-roots). Every beta*theta for theta primitive P^u-th root also meets the same F-divisibility condition. All denominators are nonzero there by the isolation bands. Thus the numerator

    A1+A2 - A2*X^d - A1*X^(d+E)

vanishes at all those roots. Reducing the exponents mod P^u after setting X=beta*Y gives a polynomial of degree <P^u with at most three nonzero terms, divisible by Phi_(P^u)(Y) in Fbar_ell[Y]. Every nonzero multiple of this cyclotomic polynomial of degree <P^u has at least P terms: the quotient has degree <P^(u-1) and its P shifted supports in the product are disjoint. Since P>=5, the reduced polynomial is identically zero. All A1,A2,A1+A2 are units modulo ell, because they are binomial coefficients or products thereof with factorials of arguments <=b<ell. The constant term cannot stand alone, and neither nonconstant term can stand alone. Thus d and d+E are both 0 mod P^u. As P^u|h|M, P^u|E implies P^u|w. This is a conditional congruence obstruction, not a claim that nonsibling residues are units at all primitive witnesses. For separated parents at longer distances the analogous numerator need not have sparse support; that remains a proof obligation.

## 7. Evidence and limits

[Lean scalar bridges](../sims/ForestLeafMass75.lean): seven declarations checked locally in Lean 4.36.0-rc2; only propext and Quot.sound. They cover the order comparison, rank-two three-leaf divisor exclusion, denominator gap, first-profile impossible c=4 bands, and cleared structural inequality. The cyclotomic, rational residue, geometric mass and exhaustive-search completeness proofs above are analytic plus deterministic integer computation, not a fully Lean-formalized original conjecture. The independent direct small-interval check and exact first-profile certificate passed. The large-rank cutoff is restricted to L>=4; L=2 and general L=3 still need separate arguments. The general nonsibling tie problem and larger composite-mass profiles remain open. Independent mathematical review and scoped external priority pending; no additional complete-original count.
