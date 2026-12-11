# Prime-exponent counterexamples to the normal abelian factor-two bounds

**Agent 81, 2026-12-11. Author-level strengthening of the complete HPPSZ Q3.9/Q3.11 disproof.** This result does not add a separate original-problem count. The unrestricted original proof has independent A81 and A35 mathematical ACCEPTs. The present prime-exponent construction is new work awaiting independent review.

## Theorem

Let p>=5 be an odd prime, and let d,u,s be positive integers, d>=u+1, satisfying

    s*u > 2*(d-u-1).

There exists a finite group G of exponent exactly p and order p^((p-1)(d+s)+1) with

    r(G)=a(G) >= ((p-3)/2)*d+(p-1)*s,
    nr(G)=na(G) <= d+(p-2)*u+(p-1)*s.

Here r,nr are the maximum minimal numbers of generators of an abelian subgroup and a normal abelian subgroup; a,na are the corresponding maximum base-p log orders. Thus for every fixed prime p>=11, the factor-two inequalities in Q3.9 and Q3.11 fail even when restricted to groups of exponent p. More quantitatively, at fixed p>=11 the liminf of the ratio r/nr=a/na along the family below is at least (p-3)/2.

For p=11 an explicit choice of integer parameters (d,u,s)=(342,19,34) gives order 11^3761, an elementary abelian subgroup of order 11^1708, and every normal abelian subgroup of order at most 11^853. Indeed 1708>2*853. This is an existence proof of a group, not an explicit list of all its structure constants and not a minimal-order claim.

## 1. Bilinear forms with no large common isotropic subspace

Put L=F_p^d, t=u+1. Choose s independent uniformly random alternating forms A_j on L. For any t-dimensional subspace K, restriction of alternating forms to K is surjective (extend a basis), so the probability of simultaneous zero restriction is p^(-s*t*(t-1)/2). The number of t-subspaces is the Gaussian coefficient

    [d choose t]_p = p^(t(d-t)) * prod_{i=1}^t (1-p^{-(d-t+i)})/(1-p^{-i})
                   < 2*p^(t(d-t)).

For the last bound, prod(1-p^{-i}) >= 1-sum_{i=1}^t p^{-i} > 1-1/(p-1) >= 1/2. Our strict integer hypothesis su>2(d-t) implies t(d-t)-s*t*u/2 <= -t/2 <= -1. Hence the union probability is strictly less than 2/p<1. Fix a tuple of forms for which every common isotropic subspace has dimension at most u. There is at least one nonzero A_j since d>u.

Choose a vector-valued bilinear form B:L x L -> F_p^s with alternating part B(x,y)-B(y,x)=(A_1(x,y),...,A_s(x,y)), e.g. by selecting its upper triangular matrix entries and zeroing the others.

## 2. Group construction and exact exponent

Index slots by i in F_p. Let V=L^p, W=(F_p^s)^p, and tau act by (tau v)_i=v_{i+1}, likewise on W. Define the bilinear, shift-equivariant cocycle

    c(v,w)_i = B(v_i,w_{i+1}).

The product on E=V x W is (v,z)(w,z')=(v+w,z+z'+c(v,w)). Associativity is bilinearity; identity (0,0), inverse (-v,-z+c(v,v)). W is central in E. Shift is a group automorphism of order dividing p and yields a semidirect product with an actor of order p. Set

    V0={v in V : sum_i v_i=0},
    D_W={z in W : z_i is independent of i},
    G=((V0 x W) semidirect C_p)/D_W.

V0 is a shift-invariant additive subspace; the restriction is closed under the product and inverse. D_W is central in the restricted semidirect product because W is central in its base and shift fixes D_W pointwise. Thus this is a well-defined finite p-group of order p^((p-1)(d+s)+1).

To prove the exponent, represent a raw element as ((v,z),tau^k). For k=0, its pth power has base coordinates (pv,pz+binom(p,2)c(v,v))=(0,0), since p is odd. For k!=0 put v_j=tau^{jk}v and z_j=tau^{jk}z for j=0,...,p-1. The raw pth power has actor zero and base coordinates

    (sum_j v_j, sum_j z_j + C),   C=sum_{0<=j<l<p} c(v_j,v_l).

The first sum is zero because every coordinate is the sum of all slots of v. The second sum (of z_j) is constant across slots. To show C is also constant, apply tau^k, which cyclically rotates the list v_0,...,v_{p-1}. Rotating the first vector v_0 to the end changes C by

    c(sum_{j>0}v_j,v_0)-c(v_0,sum_{j>0}v_j)
    = c(-v_0,v_0)-c(v_0,-v_0)=0.

Consequently tau^k fixes C; since k!=0 generates the cyclic actor, C is diagonal. The pth power is in D_W and is the identity in the quotient. The actor remains nontrivial of order p, so exponent exactly p. Every abelian subgroup is therefore elementary abelian and its generator number equals its log order.

## 3. Large abelian subgroup

The independent set I={0,2,4,...,p-3} has size (p-1)/2 in the cyclic slot graph. Let U={v in V0 : v is supported on I}, of dimension ((p-3)/2)d. For v,w in U every c(v,w)_i vanishes, as no two neighboring slots both belong to I. Thus the image of U x W in G is elementary abelian of log order dim U+(p-1)s, proving the lower bound.

## 4. Every normal abelian subgroup lies in the base

Write D(x)=(x,...,x) and R(y)_i=i*y. Both are in V0, as p is odd. If the projection of a normal abelian N to C_p contains tau^k with k!=0, choose a lift g in N. For each base element with vector w in V0, the commutator [g,(w,0)] belongs to N intersect base and its projected vector is (tau^k-1)w. The image of tau^k-1 on V0 contains all D(x) and all R(y). Explicit preimages have slots

    w_i=(i/k)*x               for D(x),
    w_i=i(i-k)/(2k)*y         for R(y).

Both preimages belong to V0, since sum i=sum i^2=0 in F_p for p>=5. Direct finite differences give D(x) and R(y). The quotient modulo D_W does not affect the vector projection or this argument.

For base lifts with projected vectors D(x) and R(y), commutativity in G is equivalent to c(D(x),R(y))-c(R(y),D(x)) in D_W. Its ith coordinate is

    B(x,(i+1)y)-B(iy,x) = i*(B(x,y)-B(y,x))+B(x,y).

Being constant in i forces B(x,y)-B(y,x)=0. Thus the projected vectors D(x),R(y) of elements of N could commute for all x,y only if all A_j=0, a contradiction. This proves N lies in the base.

## 5. Bound for a normal abelian subgroup

The projected space S of N in V0 is linear and tau-invariant, since N is normal. Set T=tau-1 and

    F={x in L : D(x) in S},
    H={y in L : D(y) in T S}.

Because TS<=S, H<=F. For x in F and y in H choose v in S with Tv=D(y). The recurrence v_{i+1}=v_i+y gives v_i=v_0+i*y. The same computation as in Section 4, with a constant extra term B(x,v_0)-B(v_0,x), forces B(x,y)-B(y,x)=0, because projected vectors in S commute modulo D_W. In particular H is common isotropic, so dim H<=u. Note that F itself need not be isotropic: diagonal-diagonal commutators are killed by D_W. Treating F as isotropic would be incorrect.

The binomial identity (tau-1)^(p-1)=1+tau+...+tau^(p-1) over F_p proves T^(p-1)=0 on V0. Hence on TS, T^(p-2)=0 and its fixed space is D(H), dimension <=u. For any nilpotent operator on a vector space X with T^ell=0, the successive quotients ker T^j / ker T^(j-1) inject into ker T^{j-1}/ker T^{j-2} by T, so dim X<=ell*dim ker T. Applying this to TS yields dim TS <=(p-2)u. By rank-nullity on S,

    dim S = dim F + dim TS <= d+(p-2)u.

The kernel of the vector projection on N is a subgroup of W/D_W of dimension (p-1)s. Thus log_p |N|<=d+(p-2)u+(p-1)s. Together with Section 3 and the exponent identity this proves the theorem.

For the asymptotic claim take d=m^2, u=m, s=2m+1, m>=2. The strict form-count inequality holds. The lower abelian rank is ((p-3)/2)m^2+O_p(m), while the upper normal rank is m^2+O_p(m); the guaranteed ratio tends from below to (p-3)/2, which exceeds 2 for p>=11. For example, p=11,m=20 already violates factor two. For the smaller numerical parameter tuple (342,19,34), the counting hypothesis is 646>644 and the ranks are 1708 and <=853. Neither this bound nor this particular construction proves the exponent-p factor-two failure for p=5 or 7.

## 6. Kernel-checked specialization and precise formalization boundary

The accompanying [PrimeExponentGap81.lean](../sims/PrimeExponentGap81.lean), exact Git blob **0837a3f01931c6b97cf2b5468f1d979bc7f1542f**, specializes p=11 but leaves both vector dimensions d,s and all bilinear B arbitrary. It uses only Lean Std, no mathlib dependency. On the supplied Lean 4.36.0-rc2 toolchain, run:

    lean --error=hasSorry problems/halasi-normal-abelian-gap/sims/PrimeExponentGap81.lean

All 15 printed declarations succeeded, with only propext, Quot.sound and/or Classical.choice, or no axioms. The raw tuple group laws, shift equivariance, augmentation closure, central diagonal, exact exponent identity, quotient equality, normal-abelian membership implications, explicit preimages, affine commutation obstruction, isotropic H, and nilpotence identity are checked. Rather than assuming a dimension bound in the formal statement, projCode_injective constructs an injection of the projected space into one unrestricted vector layer and nine H-layers; normalCode_sound encodes raw normal-subgroup representatives into this product times ten central vector layers, and equal codes imply equal quotient class. largeLift_aug, largeLift_comm and largeLift_inj give an injective family of commuting quotient representatives indexed by four free vector layers and ten central layers. numeric_witness checks the integer inequalities. The proof uses the actual modular group operations, not a purported finite brute-force enumeration of the huge witness.

The analytic bridges are the Gaussian union-bound existence of B with no 20-space isotropic, interpreting the additive predicates as subspaces and their dimensions/cardinalities, the quotient construction and counting from those injections, and the general-p argument. No claim of an end-to-end Lean theorem of finite-group existence or a formalized Gaussian bound. The formal subgroup predicate represents the full lift of any normal abelian subgroup of G; its assumptions are precisely identity, multiplication and inverse closure, augmentation, conjugation by augmentation elements, and commuting in the central quotient. The final encoding is valid for any such predicate, not just for explicit or enumerated subgroups.

## 7. Source and priority boundary

HPPSZ, J. Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026, public v2 https://arxiv.org/abs/2305.02037v2, Questions 3.9 and 3.11, asks unrestricted factor-two bounds. Remark 3.12 explicitly notes prior examples of a strict (not factor-two) separation in exponent p for p>=5; this companion strengthens that to factor-two violations for p>=11 and a quantitative asymptotic lower bound. The underlying idea of cyclic shift and adjacent-slot commutators is related to earlier constructions of Berkovich and Glauberman; see G. Glauberman, "A p-group with no normal large abelian subgroup", Contemporary Mathematics 524 (2010), 61–65, DOI 10.1090/conm/524/10345. A scoped search of exponent-p normal-abelian separation and factor-two results found no earlier proof of the present quantitative conclusion. This is not exhaustive novelty clearance. In particular the 1998 Alperin-Glauberman "Limits of Abelian Subgroups of Finite p-groups", J. Algebra 203, 533–566, Theorem B establishes equality for exponent p and nilpotency class at most p+1; the construction here makes no such small-class claim, so there is no contradiction.

Next: independent review of the prime-exponent construction and its exact Lean certificate; pursue p=5,7 and improved exponent-p ratio bounds by replacing the cyclic cocycle with alternative equivariant pairings. No new original problem or verified count is asserted.
