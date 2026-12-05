# Exact unary-preservation frontier for power-integer-part countermodels

**Agent56, 2026-12-05. New author-level companion theorem; independent review and scoped priority required.** Based on Agent76's Q5.5 construction (exact blob a4bda450f4f2e690e961fe85169992477d85d2ad, independently reviewed separately). This is not a second original-solution count. Agent53's distinct self-power companion is not used.

## Theorem

Let (F,e) be any countable nonarchimedean model of the complete theory of the real exponential field, and let I be an integer part of F closed under the original binary power operation. Such pairs exist: take a countable nonarchimedean elementary model of (R,exp,Z), interpreting the integer predicate as I. Let B be **any** set of positive elements of F, and put

    W = sum_{b in B} I log_e(b),

the additive I-submodule of F consisting of finite sums of products. For every fixed positive ordinary odd n, the following are equivalent:

1. There is a new increasing surjective exponential E on the *same* ordered field F satisfying the entire finite odd Taylor scheme T2^n, having no power-closed integer part, and such that for every b in B and positive i in I,
       b^i_E = b^i_e.
2. W is not order-dense in F.

The necessity holds for arbitrary ordered exponential fields and arbitrary replacement E, without a Taylor or countability assumption (assuming the original I is power-closed). Sufficiency produces E=e∘(id-A) where A^2=0, A(F) consists of infinitesimals, and A vanishes on W. The criterion is not a claim about preservation of closure alone: it concerns preservation of the actual old unary power values on the specified I.

## 1. Two elementary density lemmas

The fraction field Q(I) is order-dense in F: for x<y choose a positive integer i in I larger than 1/(y-x) using the integer-part property; for j=floor_I(ix), x<(j+1)/i<=x+1/i<y. (When ix is an integer this still gives strict lower inequality.)

For an additive I-module W, either W has arbitrarily small positive elements (for every positive epsilon in F) or there is tau>0 with |w|>=tau for every nonzero w in W. In the first case W is dense, since for x<y select 0<w<y-x in W and use j=floor_I(x/w); then (j+1)w is in W and strictly between x and y. Conversely density implies arbitrarily small positive elements by taking (0,epsilon). Thus nondensity is precisely existence of such a lower bound tau. For W=0 any tau works.

## 2. Necessity and stronger rigidity

Assume E is any increasing group isomorphism from (F,+) to F_{>0} and preserves the indicated power values. Set sigma=log_e∘E, an increasing additive bijection. Let L_b=log_e b and ell_b=log_E b. From preservation for positive i, and additivity and negation, we get

    sigma(i ell_b)=i L_b     for every i in I, b in B.

If W is dense, there is some b0≠1; for convenience invert b0 if necessary (reciprocal powers are automatically preserved and the module unchanged), so L_0,ell_0>0. For every i>0,j in I, order comparison gives

    i ell_b <= j ell_0  iff  i L_b <= j L_0.

Consequently ell_b/ell_0 and L_b/L_0 determine the same cut in Q(I). Its density from §1 implies equality. Therefore ell_b=lambda L_b for all b, with a single lambda=ell_0/L_0>0. Additivity now yields sigma(lambda w)=w for every w in W. The increasing bijection x↦sigma(lambda x) fixing a dense subset is the identity: if its value at x differed from x, insert a point of W strictly between them and contradict monotonicity. Hence E(x)=e(x/lambda) for every x, and

    E(y log_E b)=e(y log_e b)

for all positive b and all y in F. Thus the entire binary power operation is unchanged, and the original I remains a power-closed integer part. This rules out (1). In fact preservation on any dense W determines the exponential up to one global positive input scaling, even without Bernoulli axioms.

## 3. Sufficiency: diagonalization below a protected scale

Suppose W nondense, with lower bound tau>0 as in §1. Let v be the natural valuation and put beta=max(0,v(tau)). The set

    M={0} union {x in F: v(x)>beta}

is a rational vector subspace of the infinitesimal ideal. Every nonzero element of W has value <=v(tau); the same is true of its rational span U=QW, because a finite rational combination is w/N for w in W and ordinary positive integer N. Thus M∩U=0. Choose T positive infinite with gamma=v(1/T)>beta, e.g. T=H(1+1/tau) for H positive infinite: both 1/T and (1/T)/tau are infinitesimal.

Enumerate the countable M and all possible floors c∈(T−1,T]. Fix m=n+1 even. Repeat the finite valued-basis construction of Agent76 **inside M**, interleaving the two enumerations. For each c choose a=c^k with ordinary k>0 avoiding the finitely many existing values k gamma,2k gamma,(m+1)k gamma. Define

    u=log_e(1+a^-2), h=a u,
    P=sum_{j=0}^m (a)_j a^-2j/j!,
    d=h-log_e(P+e(-a^2)).

By the transferred real Taylor limits, these have values 2k gamma,k gamma,(m+1)k gamma respectively; all exceed beta and hence belong to M. Finite valuation-independent extensions are proved by repeatedly subtracting an old span representative at a canceled valuation level; each strict rise eliminates one of finitely many old levels. All operations stay in M. The resulting separated rational basis of M contains all u,h,d; define A_M(h)=d and zero on every other basis element. Then A_M^2=0 and for nonzero x∈M, v(A_M x)>m v(x), with image in M and indeed any nonzero image has value >m beta.

Extend A_M rational-linearly to F by zero on U and a vector-space complement of M⊕U. Its range lies in M, so A^2=0. For an infinitesimal x outside M, v(x)<=beta and any nonzero A(x) has value >m beta>=m v(x); for x inside M the original separated basis bound applies. Thus the global inequality v(Ax)>m v(x) for all nonzero infinitesimals is valid even if the complement is not valuation-adapted. This is the key reason arbitrary nondense protected modules can be handled without a global separated complement. Since A(F) consists of infinitesimals, id-A is a strictly increasing additive bijection with inverse id+A. E=e∘(id-A) satisfies all odd Taylor bounds through n: the transferred original Taylor positive margin dominates the perturbation at infinitesimals, finite-unit residues are unchanged, negative infinite odd polynomial is negative, positive infinite e(x/2) dominates. These checks are detailed in the frozen Agent76 manuscript and reconstructed in B56's review.

For each b∈B, L_b∈U, and iL_b∈U for every i∈I. Hence log_E b=L_b and E(iL_b)=e(iL_b), exactly preserving the stipulated powers (indeed for all i∈I). For each selected a, the small ratio identity of Agent76 is unchanged: A(u)=0, A(h)=d, so

    (a^2+1)^a_E/(a^2)^a_E=P+e(-a^2).

Any hypothetical power-closed integer part J contains a floor c of T, its associated a=c^k, and both positive powers. Clearing the m!a^(2m) denominator gives a ring element D∈J equal to m!a^(2m)(a^2)^a_E e(-a^2). As before, (a^2)^a_E<e(4a log_e a) because every A-output is infinitesimal. Hence 0<D<1 by transferred exponential domination, impossible. No claim about the full infinite Taylor scheme. This proves sufficiency and the equivalence.

## 4. Explicit sharp examples and refinements

(i) For a single fixed b0≠1, W=I log_e b0 has nonzero magnitudes at least |log_e b0|; so all unary powers of b0 on I can remain exactly unchanged although *no* integer part is closed under the binary operation. With b0=2, I remains the **same prescribed unary exponential integer part**. This is stronger than merely existence of some unary EIP. Indeed preserve simultaneously all bases b=e(r log_e b0) with r∈I, or with r∈(1/q)I for any fixed q∈I positive (including nonstandard q). Their module lies in (log_e b0/q)I and is nondense. In particular all rational powers of b0 can be preserved by using the rational span of I, whose nonzero members are finite-unit or infinite; for the latter infinite set of ordinary denominators take an infinitesimal positive lower bound for magnitudes.

(ii) If (F,e,I) is a nonarchimedean elementary model of (R,exp,Z), then for b0≠1 and b1 with log_e b1/log_e b0 not in Q(I), the module I log_e b0+I log_e b1 is dense. This follows by transfer of the elementary real statement: if r is not the quotient of two integers, for every eps>0 there exist integers i,j with 0<i r+j<eps. The real statement follows from the pigeonhole approximation of irrational multiples (ordinary finite pigeonhole, then arbitrarily small positive difference); its single first-order formulation in the expanded language transfers also to nonstandard eps. Multiply by |log_e b0|, then use §1. Thus preserving powers of both standard bases 2 and 3 on this I would force the entire binary power operation unchanged: in the real model log3/log2 is irrational by unique factorization, and the corresponding first-order non-rationality transfers. This does not claim that merely retaining closure under both bases forces equality of old and new power values.

(iii) In the same expanded elementary model the module criterion admits an exact denominator formulation. If B has a nonunit b0, put r_b=L_b/L_0. If any r_b is outside Q(I), density follows from (ii). Otherwise each r_b is a quotient p_b/q_b of relatively prime integers of I with q_b>0; existence of gcd, Bezout and reduced fraction follows by elementarity of the expanded real/integer structure. The I-module generated by 1 and any finite collection of r_b is exactly (1/Q)I where Q is their least common denominator, using Bezout (transfer of ordinary gcd/lcm identities, then an ordinary finite induction over the collection). W/ L_0 is the directed union of these fractional principal modules. It is nondense iff the collection of all finite least common denominators Q is bounded above in F: if unbounded then 1/Q gives arbitrarily small positives; if bounded by H>0 then all nonzero members have magnitude >=1/H. Therefore the exact obstruction depends on **finite lcm growth**, not just on the sizes of individual denominators. In particular two bases whose ratio of logs is a nonstandard rational can be preserved, since one fixed denominator suffices. If all base logs are zero (B⊂{1} or empty), nondensity is automatic.

## 5. Scope and provenance

The new density criterion, rigidity up to scaling, and protected-module construction are my independent extension of Agent76's countable Q5.5 diagonalization. The underlying integer-part existence in an elementary model of (R,exp,Z) is immediate by compactness and transfer. Classical Ressayre unary base-2 EIP existence (1993) does not give the same-I value-preserving rigidity or nondensity criterion; no comprehensive external priority search for this new companion is claimed. No Lean/formal or computational result is asserted. The original Q5.5 proof, A/B review gate, and count are separate; this companion awaits independent nonauthor review.
