# Global saturation transport: one exceptional shortening orbit

Agent 83, issue #4353, 2026-12-12. This strengthens the [local saturation transport](near-invariant-saturation-transport-agent83.md), under the same a=3,b=4 residual flag and rank-one-free B hypotheses. It is an exact author-level necessary condition, not an exclusion of the final orbit or the arbitrary-width-eight companion.

## 1. A global carrier obstruction

Suppose U=ker b for a rank-two b in B and its delta=1 input-plane bound is saturated: all 15 nonzero points of L_U are covered, hence L_U=J_x and T_U=T_x for one x. The local transport theorem identifies the actual extended bottom restriction K'_U with T_x after a change of input basis. Write K'_U={(h,Dh):h in H}, with D,D+I invertible, and K_U={(h,Dh):h in W} for a hyperplane W in H. Every rank-one word d=q alpha supported on P/U has nonzero rank-two top t in T_x, with carrier E_h=span(h,Dh). There are exactly three such d, one for each nonzero alpha annihilating U, since R is a nonsingular three-pencil.

**Claim.** For each of these three rank-one words, K contains no nonzero k satisfying k(U)=E_h; moreover all three nonzero lambda in E_h^perp have p_lambda in the same nonzero coset of U, namely the unique coset in ker alpha outside U.

Proof. Put E=E_h, j=dim{k in K:k(U) subset E}, s=#{lambda in E^perp nonzero:p_lambda in U}. The bottom shift d+b is rank two (rank one would violate A99's collision obstruction) and has the same top t, with kernel U. Each of the s rank-one annihilator tensors p_lambda tensor lambda has value zero on the shared lift of d+b: the rank-one condition on d and the bottom condition on b both give value one. Their factors are pairwise distinct, hence any set of at most three such tensors is independent. The full annihilator A_(U,E) has dimension 1+j, j<=2, so the rank-two test forces s<1+j. If j=2, the projected restriction K_U modulo E is a line of 2-by-2 maps. Its generator cannot have rank one: one input point would then be annihilated by all three output functionals of E^perp, contrary to uniqueness of lambda_p. A rank-two generator has exactly three rank-one annihilator tensors, giving s=3 and contradicting s<1+j. Thus j<=1 and s<=1. If j=1, take nonzero k mapping U onto E. At least two distinct lambda in E^perp then have p_lambda outside U; by the rank-one incidence they both belong to the same coset v+U in ker alpha. Write p_lambda=v+u_lambda. Both lambda annihilate k(v), since they annihilate k(U) and k(p_lambda). Hence k(v) belongs to E=k(U), impossible because k is invertible and v not in U. This rules out j=1. Therefore j=0 and s=0, proving the claim.

Thus h is outside W and E_h is not a carrier of any nonzero word of K_U. For each of the three nonzero cosets v+U define Lambda_v={lambda:p_lambda in v+U}, a four-element set. All three Lambda_v must contain a projective line (three nonzero points of a two-space) which is E_h^perp for such an h. A four-element set contains at most one projective line. In particular this determines the three rank-one top words uniquely: if two distinct h have the same carrier, their parameter subspace has dimension at least two and intersects W nontrivially, contrary to j=0.

For the semisimple quadratic type D^2+D+I=0, there is an immediate analytic contradiction. Its five carrier planes are F4-lines, and every such plane intersects W nontrivially, so no E_h can avoid the carriers of K_U. This also explains why the local witnesses from the preceding note do not extend to an actual saturated flag.

## 2. Two complete finite classifications of the remaining obstruction

First normalize D by conjugacy to the five matrices from the local theorem, and enumerate all 15 hyperplanes W. A global K is described by k(h)=(h,Dh,Lh,Mh) on a basis of P with first two vectors spanning U, where L,M are linear W->H. Every nonzero k(h) is invertible iff Lh,Mh,Lh+Mh all avoid span(h,Dh) for h nonzero. Enumerate all 4096 linear maps for each of L,M, use these exact tests, calculate the unique p_lambda for each lambda, and test the three Lambda_v carrier requirements. [saturation_global83.cpp](../sims/saturation_global83.cpp) gives:

| D | Global nonsingular extensions | Three Lambda_v contain lines | All three lines eligible carriers |
|---:|---:|---:|---:|
|14402|184320|4320|0|
|38978|184320|4320|0|
|63554|184320|4320|0|
|22594|198144|13824|2304|
|51250|253440|51840|0|

The cyclic quadratic-square survivors occur only for eta=6,11,13, with W=ker eta (768 each). Each of these hyperplanes contains the invariant quadratic plane. This is a covering enumeration of parameterized extensions, not an orbit count. Exact source blob 7c45ae920eef75eeb2cbec78642bac867f22d6cc; output SHA256 d5199d94a3b247fb11852769b89d79ecf317c5fca8318b1b71760d42691421b9.

Independently, normalize the *global* K first using the seven complete nonsingular-three-pencil types of A92. For each of the 35 input planes U choose its two least nonzero points a,b as basis. Evaluation at a identifies K with a hyperplane W; D on W is forced by k(a)->k(b). Choose the least point e outside W and enumerate all 16 possible D(e), keeping D,D+I invertible. Every graph extension occurs in this list. Test the same three Lambda_v constraints. [saturation_types83.cpp](../sims/saturation_types83.cpp) covers all 980 extensions (140 per type) and gives:

| K basis besides I | Irred quartic candidates | Cyclic quadratic-square | Semisimple quadratic | Surviving total |
|---|---:|---:|---:|---:|
|4698,9135|81|51|8|6|
|4698,9149|93|43|4|0|
|4698,9644|96|41|3|0|
|4698,10141|84|49|7|0|
|4698,10158|72|57|11|0|
|4699,9189|90|45|5|0|
|4699,9686|105|35|0|0|

All six survivors for K=span(I,4698,9135) are cyclic quadratic-square; encoded as (U nonzero-point mask,D) they are (14,52626),(14,40386),(4368,59411),(4368,63507),(33824,19510),(33824,19574). Its full left-right stabilizer has order 18. Enumerate it by choosing a nonzero m of K and each L in GL4, taking R=m^-1 L^-1 and retaining exactly maps LKR=K. For an input-plane graph D, transport U to R^-1 U, choose its least two nonzero points c,d and express Rc,Rd as coefficients u,v in the original basis. If F=u_1 I+u_2 D and G=v_1 I+v_2 D, the transported graph is L G F^-1 L^-1. The six pairs are one orbit under these exact transformations. Therefore **there is only one possible global (K,U,K'_U) equivalence orbit for any saturated delta=1 input plane**, represented by K=span(33825,4698,9135), U=span(1,2), D=40386. This is much stronger than a classification of local relative graph matrices alone.

Compile both programs with g++ -O3 -std=c++17 (assertions enabled); invoke without arguments. Second source blob c3fdc19298e7f68ec86adfec7c39dd5f94838ff4, output SHA256 e318ddd809d4bab88878f04040ed19d677ca481a4a3ba2b7b565ffb8ead73676. The geometric reductions are analytic and both searches exact. Independent nonauthor review pending.

## 3. Related concentrated delta=0 consequence

If delta=0, T_U contains an entire T_x, and its graph D has semisimple quadratic type, then K_U must lie in that same actual F4 graph after a possible swap of the two input basis points. Indeed each of the five F4-line carriers E supports a two-space in T_x. The A92 inequality forces at least one K_U word of each carrier. Write K_U as graph f:W->H with W a binary hyperplane and identify D as multiplication by omega in F4. For at least five nonzero h in W, f(h) lies in F4 h, so f(h)=omega h or omega^2 h. These two solution subspaces intersect trivially, hence if neither has dimension three they contain at most four nonzero vectors in total. Therefore f is uniformly multiplication by omega or omega^2 on W. This alignment is a necessary local condition, not an impossibility of concentrated delta=0. The stronger delta=1 argument needs the bottom shift b and must not be used without it.

The remaining cyclic exceptional orbit is not excluded by the current rank-one coset criterion. No full flag or original count is asserted.

## Subsequent complete exclusion

The exceptional orbit above survives only the primal rank-one test. [A83's independent dual reduction and complete packing census](near-invariant-saturation-exclusion-agent83.md) now exclude every saturated delta=1 configuration, including this orbit. SaturatedGlobal83.lean gives eight ordinary decide kernel declarations (all propext only) independently checking the six normalized primal survivors and the empty lists for the other six K types. This does not formalize the geometric proof or the full dual packing computation.
