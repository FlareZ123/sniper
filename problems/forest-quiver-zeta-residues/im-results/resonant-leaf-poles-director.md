# Higher-order resonant leaf-deletion poles and two-prime obstruction

Director, 2026-12-12 UTC. New author-level partial theorem towards Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). This generalizes A10's exact triple-pole computation, [tied primitive fiber §7](tied-primitive-fiber-agent10.md), blob 92af4cd82455190d5728b42044f88f60c803d6f6. It is not a new complete original solution. The original quiver-pole implication is conditional on A75's rank-one boundary reduction and strip theorem; the arithmetic uses [A32's base support](nonprimitive-rank-cutoff-spiders-agent32.md) (3bff3b43db6cf852db9431112ea4a6b669120ab3), [A75's isolated all-leaf ramification](isolated-leaf-ramification-agent75.md) (feffc0a2c077b6e20f3f7c15ec2e7caa54dc9e68), and [A68's primitive maximal-component spectrum](exterior-residue-gap-agent68.md) (46f4025d66830ecfcb6334da07a3210cf9ded32b). Independent review and external priority remain pending.

## 1. Statement

Let T be a weighted pruned sink core: a finite oriented tree with positive integral vertex masses, all undirected leaves sinks, but arbitrary internal sinks and edge orientations. Let M be its total mass. Set rank n=2, r=1, q=p^f, g=gcd(M,f), m=M/g, Q=p^(f/g). Write E_v=w_v+M(1-outdeg(v)), z_v=X^(-E_v), and H=(1-X^(-2M))G_T, where G_T is the rational generating function of nonnegative order-reversing integral labels.

Suppose there are b>=1 maximum-mass leaves of equal mass w, and **exactly three other leaves, of positive masses summing to w**, each strictly smaller than w. Thus L=b+3, S=(b+1)w<M. Set K=M+w, and let J_* be the tree induced by the internal vertices (delete all L leaves).

**Theorem A (exact higher-order pole):** At every primitive K-th root of unity xi, H has a pole of order exactly b+1. The regularized leading residue is

    ((1-X^K)^(b+1) H)(xi)
      = (1/(b+1)) (1-xi^(-2M))
          prod_(internal edges e in J_*) (1-xi^(-E(S_e)))^(-1)
          prod_(three light leaves x) (1-xi^(-E_x))^(-1).       (1)

Here S_e is the tail component of J_* after deleting e, with original E values. Formula (1) holds over characteristic zero and in every characteristic prime to K in which the integers 1,...,b+1 are units. In particular no restriction on the positions, number of parents, distances or orbit symmetries of the maximum leaves is needed. The A10 case b=2,w=121,M=1089 is precisely (1), and the triple-pole obstruction holds for **all** maximum-parent geometries at that mass profile, not only the two-parent distance-two scalar census.

**Theorem B (two-prime resonance restriction):** If M has at most two distinct prime factors and H(p^(f/M))=0, then necessarily g=1 and one of the following holds:

* q=2, M=3^a ell^u, b+1=3^s with a>=j>=s+1, s>=1;
* q=3, M=2^a ell^u, b+1=2^s with a>=j>=s+1, s>=1.

In both cases put P=3 or 2 respectively, and t=ord_ell(q). Necessarily

    P^j < t < P^j+P^(j-s),   gcd(P,t)=1,
    w = M*(t-P^j)/P^j,      ell>t>2(b+1),
    u >= v_ell(q^t-1)+1,    every primitive prime of q^t-1 is ell.       (2)

The j is a positive integer determined by gcd(K,m). This is only a necessary profile, not an actual cancellation. Thus all rank-two resonances with two-prime mass and other q, other numbers of tied maxima, or parameters failing (2) are noncancelling. For q=2,b=2,j=2 only t=10 is possible (t=11 has two distinct primitive primes 23,89), giving w=M/9 and ell=11. This includes, but does not close, the known first necessary M=1089 profile.

**Theorem C (ramified higher-pole identity):** Put h=gcd(K,m), t=K/h, v=m/h. For any primitive prime ell of Q^t-1, a putative zero requires ell|K and ell|M with equal valuation u, and let V=v_ell(Q^t-1), R_i=K/ell^i, omega_i=ell^(-i) for i<u, omega_u=1/((ell-1)ell^(u-1)). Let d_R be the multiplicity of Phi_R in the reduced denominator of H and e_R count divisible exponents in the cut and light-leaf factors of (1). Then

    V <= sum_(i=1..u) omega_i*(d_(R_i)-(b+1)-e_(R_i)).          (3)

This strengthens the available lower-scale valuation test throughout this resonant family: the exact multiplicity b+1, not a single pole, must be subtracted. For M=1089,b=2,w=121 it gives A10's 110<=10(d_110-3-e_110)+(d_10-3-e_10), now at arbitrary max-parent geometry. The inequality is not itself a contradiction for all these cores.

## 2. Classification of singular connected ideals and residue

For every nonempty proper connected ideal J, let c(J) count components of its complement. Since each complement component contains an original undirected leaf, c(J)<=L. The exponent is E_J=w(J)+M(1-c(J)). When c=1 its magnitude lies in (0,M); for c>=2, -E_J lies strictly in ((c-2)M,(c-1)M). For c>=3, the complement mass is at least the sum of the c lightest undirected leaves: every complement component contains a distinct original leaf. In our resonance this least possible mass is (c-2)w (three lighter leaves plus c-3 maximum leaves). Hence

    -E_J >= (c-2)M+(c-2)w=(c-2)K.

A multiple jK with j<c-2 is smaller than this lower bound, while (c-1)K>(c-1)M is larger than the upper bound. Equality at j=c-2 requires precisely the three light leaves and c-3 selected maximum leaves deleted, with no internal vertices omitted (all masses positive). Conversely every such deletion leaves a nonempty connected ideal, since all deleted leaves are sinks. Thus the complete list of proper connected ideals with K-divisible exponent is

    J_A = T minus (the three light leaves union A),  A subset of the b maximum leaves,
    E_(J_A)=-(|A|+1)K.                                      (4)

All J_A intersect in J_*, so compatible families among them are chains under containment. The longest chains have b+1 members, with one choice for each cardinality 0,...,b, and there are exactly b! such chains. The normalized rational function H admits the standard connected-superlevel-ideal expansion, each compatible family of proper connected ideals contributing the product z_J/(1-z_J). The full factor has been removed. No term has more than b+1 factors singular at xi, by (4). In every maximal singular chain, the extremal ideals are J_empty (all max leaves retained) and J_* (all leaves deleted). All intervening ideals differ by exactly one leaf and no disjoint connected ideal can occur outside J_* (every leaf has a predecessor in J_*). Other factors in such a compatible family therefore lie strictly inside J_* or strictly above J_empty.

For the inside sum use the independent edge-difference parameterization on J_* at z_(J_*)=1; this is exactly the product of inverse geometric tail-cut factors in (1). Indeed on a tree the nonnegative oriented edge differences plus a common label shift determine all order-reversing labels, and when the full monomial equals 1, normalization removes the shift and each edge difference supplies its independent geometric factor. Above J_empty the three remaining light leaves are independent, their proper-subset chains have normalized generating factor (1-z_T) prod_x (1-z_x)^(-1) on z_(J_empty)=1. Every cut and light-leaf exponent in these products is nonzero modulo K: the cuts are proper connected ideals strictly inside J_*, hence not in (4), and E_x=M+w_x lies strictly between M and K. The full numerator is nonzero since M<K<2M and K does not divide 2M. The singular factor with E_J=-jK satisfies

    lim_(X^K -> 1) (1-X^K) z_J/(1-z_J) = 1/j.

Each maximal chain has the same product 1/(b+1)!, times the same inside and outside contributions, independent of the order of deletions. The b! chains give exactly the factor 1/(b+1). All remaining terms vanish upon regularization by (1-X^K)^(b+1). This proves (1), with the stated characteristic condition, and in characteristic zero the nonzero factors establish exact multiplicity.

## 3. Primitive witnesses and ramified inequality

Clear the Laurent denominators and reduce H=N/D, with integer N and D monic up to sign, D a product of cyclotomic polynomials. If H(p^(f/M))=0, then F=X^m-Q divides N over Z, by irreducibility (all p-adic roots have valuation (f/g)/m in lowest terms, so every rational factor degree is divisible by m).

Write K/M=t/(gv)=1+w/M. Because 0<w/M<1/(b+1),

    (b+1)(t-gv)<gv,   t>gv>b+1,   gcd(t,v)=1.

Thus every primitive prime ell of Q^t-1 has ell>t>b+1. It is prime to t,g,v. If ell did not divide K, there is a primitive K-th root in characteristic ell whose m-th power is Q, by surjectivity of the power map on primitive roots. Equation (1) is nonzero there, all singular factors are isolated as in (4), and the leading regularized numerator is a unit. This contradicts F|N. More explicitly D has exactly b+1 copies of Phi_K; after regularization, every remaining cyclotomic factor at that root is a unit except orders K*ell^j, j>=1. None can occur because absolute proper connected-ideal exponents are <(b+2)M<ell*K (ell>=b+2 and K>M). Thus the reduced numerator also evaluates to a unit. Therefore ell|K; since ell is prime to t,g,v and h=m/v, v_ell(K)=v_ell(M)=u>0.

At an ell-adic primitive K-th root xi with xi^m the Teichmuller root reducing to Q, v_ell(F(xi))=V by factoring the t-th power. The only other cyclotomic denominator factors with positive valuation at xi have orders R_i=K/ell^i, valuations omega_i as in A75's ramification proof (higher ell multiples cannot occur by the same exponent bound). The full factor 1-xi^(-2M) has valuation zero since ell^u|M, K does not divide 2M, and the prime-to-ell part of K therefore cannot divide 2M. Also b+1 is an ell-adic unit. Substitute (1) into

    N(xi) = (D/Phi_K^(b+1))(xi)
            * ((1-X^K)^(b+1) H)(xi)
            / (((1-X^K)/Phi_K)^(b+1))(xi).

This gives equality in the right-hand valuation of (3), and F|N gives its lower bound V. No claim is made that the face upper bounds for the two scales are simultaneously attained.

## 4. Two-prime argument, including the Zsigmondy exception

The all-leaf deletion order is K_L=(b+1)K=(L-2)M+S. It is isolated and simple, by the A75/A68 maximal-component theorem (B=L-2=b+1>=2). Its primitive order t_L=K_L/gcd(K_L,m) is >2(b+1), never divides 2g, and has a primitive prime witness. The same nonbase property holds for t at K: if t divides 2g, t/g>1 forces t=2g, which is impossible since v=1 gives t/g=1+w/M nonintegral and v>=2 gives t/g>2. The A32 base-support theorem forces all primes of Phi_g(Q)Phi_(2g)(Q) to divide M. This product is nonempty in prime support, and none of these primes is a primitive witness of an order not dividing 2g.

By Bang–Zsigmondy, at K the only possible lack of a primitive witness is Q=2,t=6 (t>gv>b+1>=2). Then 1<t/(gv)<1+1/(b+1)<=3/2 forces gv=5. Since Q=2 implies f=g, either g=5 or g=1. In the first case 5|M and the base factors Phi_5(2)=31, Phi_10(2)=11 force three primes, impossible. In the second case v=5 and the base prime 3 forces M supported exactly on {3,5}. But the all-leaf primitive order t_L>2(b+1)>=4 cannot have witness 5, whose order is 4, nor the base prime 3. Thus the exception cannot occur in a two-prime cancellation.

Consequently both K and K_L have primitive nonbase witnesses, all of which divide M. As M has at most two primes, it has exactly two: one base prime P and one nonbase witness ell. The orders of both primitive witnesses coincide, t=t_L=ord_ell(Q). Both g and v= m/gcd(K,m) are supported only on P (ell>t>gv), as is v_L=m/gcd(K_L,m). Taking ratios,

    b+1=K_L/K=v/v_L=P^s.

For g=P^a0>1 with P odd, Phi_g(Q) and Phi_(2g)(Q)=Phi_g(-Q) are both >1. Their reductions modulo P are respectively (Q-1)^phi(g) and (Q+1)^phi(g), so P cannot divide both. This contradicts their support on P. If P=2 and g is an even power of 2, Phi_(2g)(Q)=Q^g+1 is odd >1 for Q even, or congruent to 2 mod 8 and >2 for Q odd, again impossible. Thus g=1, Q=q. Then q-1 and q+1 both have prime support contained in {P}. For even q their gcd is 1, so q-1=1, q=2,P=3. For odd q both are powers of 2 differing by 2, hence q=3,P=2. This also covers a pure-prime M by contradiction to the necessary distinct base and nonbase primes.

Now v=P^j, v_L=P^(j-s)>=2 because K_L/M is nonintegral. So j>=s+1 and P^j|M. The strict bounds on w/M give exactly (2); all-leaf ramification for L>=4 supplies u>=V+1 (A75), which we do not claim new. At q=2,b=2,j=2, t is 10 or 11; 2^11-1=23*89 has both primes of order 11, hence t=10. The sole primitive prime at order 10 is 11, and w=M/9. This recovers the first arithmetic profile without a max-parent assumption.

## 5. Reproduction, scope and next question

[Independent connected-level-ideal DP diagnostic](../sims/forest_resonance_director.py) tests (4) and computes the leading coefficient directly from the normalized level-ideal recursion, not from the maximal-chain argument. It retains the formal maximal singular count and sums the coefficients of all decompositions attaining it, allowing intermediate coefficient cancellation. In 120 seeded weighted oriented trees (including internal sinks, arbitrary max-parent placement, b=1,...,5), 1,488 singular-ideal classifications and all leading coefficient comparisons PASS in finite fields with primitive K-th roots. The proof is algebraic; these tests are diagnostics and not premises. No Lean formalization of the full rational-function argument or independent review is claimed.

Next: prove a joint lower-scale face/cut bound contradicting (3) and the all-leaf/base valuations at the first M=1089 profile (all geometries), or isolate a genuinely realizable boundary zero. Independently audit the 64 nonresonant inward-heavy-center rows of A10 separately. Higher resonances need only be explored on the sparse two-prime profiles (2) when restricting to two-prime M. The general Conjecture 5.3 remains open, and no new original-problem count is recorded.
