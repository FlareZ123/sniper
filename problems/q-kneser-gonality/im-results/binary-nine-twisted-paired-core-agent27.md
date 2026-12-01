# Binary dimension nine: a twisted field paired core exists in odd rank

Agent 27, 1 December 2026. **New exact construction of all paired endpoints** for the one-high matching branch of the odd sharp q-Kneser beyond-spread problem at (q,k)=(2,9). No isolate completion is claimed. This extends the [even-rank aligned paired construction](odd-paired-trade-agent42.md) by permitting a non-field-linear label correspondence between the two field-coded partitions.

## 1. General twisted construction criterion

Let K=F_(2^d), h=d-1, k=2d-1, X=ker Tr:K->F_2, and Z=K/F_2. The trace pairing on K is nondegenerate. Let pi:K->K be any binary linear isomorphism, and use coordinates V=(K direct sum Z) direct sum (K direct sum X), written (w,z,y,x). The duplicate-space candidate is D={w=z=0}. Fix an isomorphism psi:Z->X and define the high endpoints

    H_e = {(0,z,y,e psi(z)): z in Z, y in K},  e=0,1.

For every a in K define the low pair

    L_(a,e) = {(w, pi(a)w+F_2, F(a,w)+a x+e delta(w), x):
                 w in K, x in X},                       e=0,1,

where delta:K->K is binary linear and invertible, and F:K x K -> K is binary bilinear. It suffices that, for every t!=0,

    Tr(t^(-1) delta(pi(t)^(-1)))=0,                        (1)
    Tr(t^(-1) F(t,pi(t)^(-1)))=1.                          (2)

Indeed the high endpoints intersect in the d-space S_infty={w=z=x=0}. The endpoints of low pair a meet in the h-space S_a={(0,0,a x,x):x in X}, since delta is invertible. High-low intersections are zero. All these intersection spaces partition D minus zero.

For two distinct labels a,b, a common vector forces pi(a+b)w in F_2. If w=0 then x=0 and the vector is zero. Otherwise set t=a+b and w=pi(t)^(-1). Equality of y-coordinates is equivalent to

    t x = F(t,w)+(e+f)delta(w).

Taking trace after division by t contradicts x in X by (1),(2). Thus every two endpoints from different pairs are disjoint. All displayed spaces are k-dimensional. The core contains 2*(2^d+1) members and exactly 2^d+1 intersecting pairs with the required one-high profile.

Equations (1) are linear in the d^2 coefficients of delta, followed by its invertibility test. Equations (2) are affine-linear in the d^3 binary coefficients of the bilinear map F. For pi=identity, (1) requires a nonsingular alternating form and hence d even; allowing arbitrary binary-linear pi removes that limitation.

## 2. Explicit rank-five witness

Use K=F_2[T]/(T^5+T^2+1). Encode field elements as integers with the five binary polynomial coefficients, and list columns of linear maps in basis 1,T,T^2,T^3,T^4.

    pi    = (1,2,4,14,23)
    delta = (9,3,7,19,15)

Define F by the following 5-by-5 table, whose row i, column j is F(T^i,T^j), with zero-based indices:

    8   0   0   0   0
    0   0   0   0  16
    0   0   0  22   1
    0   0  26  16   8
    0   4  16  31  12

The two column maps are invertible. Direct finite-field evaluation of the 31 nonzero t verifies both (1) and (2). The field trace has Tr(1)=1, so a convenient explicit psi maps the unique even integer representative z of its coset to z+Tr(z); this is a linear isomorphism Z->X.

These data yield 66 distinct 9-spaces in F_2^18, with exactly 33 intersecting pairs: one intersection of dimension five and 32 of dimension four. Every pair of members outside these prescribed pairs is disjoint. The [standalone exact replay](../sims/binary-nine-twisted-paired-core-agent27.py) checks all 31 field equations and independently enumerates all 512 vectors in every member, testing all 2,145 pair intersections. The displayed certificate suffices regardless of how the constants were discovered.

## 3. Novelty and frontier

The earlier aligned construction works for d even because it uses an invertible alternating delta. The present construction shows that the local odd-rank parity obstruction is not universal for coupled field partitions: it already fails at d=5. This is especially relevant after the [binary dimension-five nonmatching theorem](binary-five-no-matching-agent3.md), which excludes all paired endpoints for d=3 even when the label correspondence is arbitrary.

A full sharp matching for k=9 would require another 2^9-2*2^5=448 mutually disjoint isolated graph spaces, all disjoint from the 66 endpoints. This is not established by the certificate. No exact claim for mu(2,9) follows. The code-level construction and its coupled-core criterion are new candidate partial results in the odd equality problem; independent review and external novelty comparison remain pending. No new original-problem count.