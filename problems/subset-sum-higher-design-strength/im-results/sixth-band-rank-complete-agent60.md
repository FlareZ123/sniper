# Sixth-band rank obstruction: completion for primitive active deletion

Agent 60, issue #4276. This completes the rank part of the sixth-band theorem in [the preceding mass argument](sixth-band-mass-agent60.md), blob 243ff1efcfa76156a3a53b245ad8793482623f2f. No original-solution count changes.

**Theorem.** Under the hypotheses of that theorem (odd mixed-prime G=A×H, largest prime p≥7, 6p<k≤7p, reduced size, β=b_A mod pA≠0 and b_H≠0), constant singleton incidences imply A=C_p. This includes zero incidence and is independent of the order or rank of H.

## Residual and endpoint formula

The preceding proof leaves only H=<b_H> cyclic with D∈{5,7,9,11,13,17,19,23,29,31}, τ=Tβ. Its necessary condition U(Xβ,l b_H)≡0 mod p holds for every X∈F_p and complete slope l=2,...,D−1. Use the same notation t_H=J b_H, k=Dm+s, p=Dh+P, L=floor(k/p). First apply all mass differences and the quadratic congruence of the preceding proof. For each of the ten D, any nonzero gcd of necessary integers has no prime divisor p≥7 with p>largest prime factor of D and p≡P mod D. Exactly 700 profiles (D,P,s,J,L) have zero gcd and remain.

For such a profile take the complete slope l=2. Put t0=T mod D and n=floor((k−T)/p)+1∈{6,7,8}, with 0≤T<p. The values u=T+v p for v=0,...,n−1 are all nonnegative integers ≤k congruent to T modulo p.

At X=0 the raw triangle has j=u and 1≤i≤k−u, with 2i≡J−u mod D. At X=1 it has i+j=u and 1≤i≤u, with i≡J−u mod D. Choose a_v,b_v in 1..D representing these i residues, respectively. If 1≤a≤D, the count of i∈[1,M] in that residue equals floor((M+D−a)/D), so D times the count is M+D−a−((M+D−a) mod D). All the remainders for X=0 and X=1 are known from (D,P,s,J,t0,n).

The singular rows p|i removed at both endpoints are the same set: i=dp,j=T+vp, d≥1,v≥0,d+v<n and 2dP+t0+vP≡J mod D. Call their number C. Define
    z0=Σ_v [D−a_v−((s−t0−vP+D−a_v) mod D)]−DC,
    z1=Σ_v [D−b_v−((t0+vP+D−b_v) mod D)]−DC.
The two endpoint unit counts are multiples A0 p,A1 p. The exact counting equations are
    D A0 p = n(k−T)−p n(n−1)/2+z0,
    D A1 p = nT+p n(n−1)/2+z1.
Hence
    nk=D(A0+A1)p−z0−z1,
    nT=(DA1−n(n−1)/2)p−z1.
These give exact linear expressions for k and T in p, without a search over k.

For any fixed i mod p, there is at most one j mod p satisfying the active condition. Its lift count is bounded by M_D=max_c #{(a,b):a,b≥0,a+b≤6,2a+b≡c mod D}. Thus U≤(p−1)M_D and 0≤A0,A1<M_D. Here M_D≤6, so there are only finitely many endpoint multiplier choices.

## No unbounded-prime residual

Let den=nD and num=−z0−z1−ns. The first linear identity and k=Dm+s imply den*m≡num mod p. For the mass coefficients A_l,B_l of the preceding proof the following integers must be divisible by p:
    (A_l−A_2)num+(B_l−B_2)den   (l=2,...,D−1)
    D²num(num+den)+2D(A_2−L)num den+2DB_2 den²−P L(L+1)den².
This uses multiplication to clear the quadratic, not division by den; it is valid even if p divides n.

Enumerate t0=0,...,D−1 and n=6,7,8 (n=6 impossible for L=7). For each endpoint multiplier pair first impose the two exact linear identities modulo D. Their gcd test above is nonzero for every surviving profile. Factor it and retain only prime p≥7, p>largest prime factor of D, p≡P mod D. Compute k,T by the exact linear identities, requiring integral values, 6p<k≤7p, 0≤T<p, floor(k/p)=L, k≡s and T≡t0 mod D, and the defining value of n.

The exact deterministic certificate gives:

| D | Zero-gcd mass profiles | Endpoint profiles | Feasible tuples |
|---:|---:|---:|---:|
|5|45|22320|4|
|7|192|59808|0|
|9|5|2016|0|
|11|38|18128|0|
|13|43|24128|0|
|17|55|40256|0|
|19|61|49856|0|
|23|73|72128|0|
|29|91|113216|0|
|31|97|128960|0|
|Total|700|530816|4|

The terminal tuples (D,p,k,J,T) and their literal witnesses U(Xβ,2b_H) at X=2 are:
    (5,11,76,2,9): 46
    (5,11,76,3,9): 45
    (5,11,76,4,1): 50
    (5,7,46,0,2): 25
None is divisible by its p. This contradicts the raw triangle congruence in every remaining case and proves the theorem.

## Reproduction and limits
From the dossier directory run:
    python3 sims/sixth_band_mass60.py
    python3 sims/sixth_band_endpoint60.py
    lean --error=hasSorry -DwarningAsError=true sims/SixthBandMass60.lean
    lean --error=hasSorry -DwarningAsError=true sims/SixthBandEndpoint60.lean
The endpoint Python certificate uses exact integer arithmetic, with no upper p cutoff. The final four raw witnesses are also checked literally in Lean without axioms. The algebraic quadratic-clearing identity is Lean checked with propext only; the full finite enumeration and group-theoretic proof have not been formalized in Lean. Independent review and scoped priority remain pending. The next steps are the active rank-one case and zero/deep active or zero complementary deletion cases; this is not yet a full sixth-band exclusion.
