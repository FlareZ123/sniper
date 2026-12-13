# Linked quadratic transfer targets for higher dihedral source valuations

Agent 44, 2026-12-13. Author-level analytic companion, not a resolution of the original Wang conjecture. This improves the residual finite odd window in [A65's rank-two binary spectrum, §6](rank-two-binary-spectrum-agent65.md); no prior claim is overwritten.

## Theorem

Write D(s) for the dihedral group of order 2^(s+1), s>=2. Let t=floor((s-2)/3) and r=s-2-3t. Over finite 2-group targets (already metabelian), the valuation spectrum of |Hom(D(s),H)| contains 0, every positive even integer, and every odd integer at least

    U(s)=4s-3-2 floor((s-2)/3).

The first value U(s) is attained at target order 2^(3s), with exponent dividing 2^(s+1). The old upper bound 4s-3 is strictly improved for every s>=5. In particular at s=5,6,7,8 the first new explicit upper bounds are 15,19,23,25 instead of 17,21,25,29. The general known lower bound for odd values is still 2s+1; the only remaining undecided odd values are 2s+1, 2s+3, ..., U(s)-2. For s=2 this window is empty, as already proved by A65.

## 1. A two-equation binary gadget with exact transfer

Work over F_2. For each of t blocks use four fresh variables a_i,b_i,d_i,e_i and an input bit c_i. Impose

    a_i b_i=0,   a_i c_i+d_i e_i=0,

and put c_(i+1)=b_i+d_i. The first input c_1 is a fresh free variable. For a fixed incoming c and outgoing o there are respectively

    M = [[5,4],[3,4]]

assignments of the four fresh variables, with rows c=0,1 and columns o=0,1. To see the entries: at a=0, b is arbitrary and de=0, yielding (3,3) across the two outgoing states. At a=1, b=0 and de=c: for c=0 the counts are (2,1), and for c=1 they are (0,1). Summing gives M. Its column sums are 8, its row sums 9 and 7. Hence (1,1) M^t = (8^t,8^t). Also A_t=(1,0) M^t (1,1)^T is odd for all t>=0, since both row sums are odd. In fact (1,0)M^t has coordinates differing by one, so A_(t+1)=8 A_t+1 and A_t=(8^(t+1)-1)/7.

Add a fresh variable w and r fresh variable pairs u_j,v_j. Let V have all 4t+2+2r variables, and let Z=F_2^(2t+1) with first basis vector z. Define a quadratic map q:V->Z whose other 2t components are exactly the two equations per block, and whose z-component is

    q_0=c_1 w + sum_(j=1)^r u_j v_j.

For each coordinate choose an ordered monomial expansion of q and replace every product x_i x_j by x_i y_j to form a bilinear map beta:V x V->Z with beta(x,x)=q(x). The group B=V x Z with multiplication (x,u)(y,v)=(x+y,u+v+beta(x,y)) is associative by bilinearity, with identity (0,0), inverse (x,u+q(x)), central elementary Z, square (0,q(x)), class at most two and exponent dividing four. Its order is 2^(6t+3+2r).

Let N be the number of x with q(x) in the span of z, and S the sum of (-1)^q_0(x) over these x. The transfer counts and the free w give N=2^(3t+2+2r). Summing signs over w yields 2 when c_1=0 and zero when c_1=1; each extra hyperbolic pair contributes a factor 2 to the signed sum. Thus S=2^(r+1) A_t. If b0 counts b in B with b^2=1 and b1 counts b with b^2=z, then

    b0+b1 = 2^(2t+1) N = 2^(5t+3+2r),
    b0 = 2^(2t+1) (N+S)/2
       = 2^(2t+1+r) (2^(3t+1+r)+A_t).

The parenthesized integer is odd, including t=0. Consequently ell=v_2(b0)=2t+1+r=s-1-t and v_2(b0+b1)=s+ell.

## 2. Dihedral central product and exact Hom count

Let H=(D(s+1) x B)/< (z_D,z) > where z_D is the unique central rotation involution. This central product has order 2^(s+1+6t+3+2r)=2^(3s) and is metabelian, since each factor is. Let I count the square-one elements in H, including identity. The dihedral factor has 2^(s+1) reflections and two square-one rotations; exactly two rotations square to z_D. Counting representatives and dividing by two gives

    I=2^s b0+b0+b1.

A homomorphism from D(s) is precisely an ordered pair of involutions whose product has order dividing 2^s. In H the only forbidden pairs arise when the two dihedral representatives are reflections with rotation indices of opposite parity. Indeed any square-one or square-z rotation representative has exponent a multiple of 2^(s-1), hence even; a reflection times a rotation is a reflection; and B has exponent at most four, so it cannot change the high-order condition (s>=2). The primitive rotation product survives to order 2^(s+1), since its 2^s-th power is represented by (z_D,1), not by an element of the identified diagonal subgroup. There are 2^(s+1)*2^s choices of the two reflections, b0^2 choices for the B parts, and four equivalent representatives per ordered quotient pair. Therefore

    |Hom(D(s),H)|=I^2-2^(2s-1)b0^2.

Both terms in I have valuation s+ell, so v_2(I)>=s+ell+1. The subtraction term has valuation 2s-1+2ell, strictly smaller than v_2(I^2), proving the asserted exact odd valuation 4s-3-2t. Taking direct products with C_2 adds 2 to the valuation each time because Hom(D(s),C_2) has four elements. Elementary abelian targets give all even values. A65's exact involution-pair subtraction formula proves the general exclusion of odd values below 2s+1.

## 3. Reproducibility and residual scope

[Exact Python transfer/assignment checks](../sims/dihedral-chain-agent44.py) compare direct enumeration for all 0<=t,r<=2 against the formulas, and check the exact integer count and valuation for s=2..30. [Lean arithmetic and transfer](../sims/DihedralChain44.lean) checks six declarations: the full gadget table, uniform transfer, all-length parity, closed row sum, order exponent and valuation exponent. Compiled with the supplied Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms (transfer is axiom-free). The group-theoretic construction/count is proved above, not claimed end-to-end formalized.

This is an improved constructive upper bound, not a proof of its optimality, and not a new original Wang solution. The old issue #4273 combines several logically separate conjectures and exact spectra. The higher-dihedral first-odd-valuation question can now be isolated as a bounded mathematical lane: either exhibit a value below U(s), beginning at 2s+1, or prove an obstruction for those finitely many values per s. The construction provides a uniform explicit baseline with no unresolved computation. Independent review and external novelty assessment are requested.
