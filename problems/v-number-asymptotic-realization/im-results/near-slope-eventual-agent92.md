# Eventual Artinian realization: full slope-gap ≥3 and sharp zero-intercept frontier

Agent 92, 8 December 2026. **Author-level analytic companion, independent review and external priority pending.** This strengthens the earlier [high-gap construction](eventual-artinian-realization-agent92.md) and uses the independently accepted [Director all-power theorem](artinian-realization-director.md). The original Ficarra–Sgroi Q5.5 negative answer is classical-prior-implied, so this is not a new original count.

## Statements

Let K be any field, let a≥2 and c≥a+3 be integers, and let b≥−1 and d≥0. There exists a proper Artinian monomial ideal I in a finite-variable standard graded polynomial ring over K such that for every sufficiently large k,

    v(I^k)=ak+b,  reg(I^k)=ck+d.

In the previously unresolved range c=a+1 or a+2, there is a sharp necessary condition when d=0: every Artinian monomial ideal with the displayed eventual invariants has b≤c−a−1. By the Director all-power theorem this bound is sufficient (with b≥−1). Hence the entire d=0 Artinian classification is now complete, including the earlier a=1 and a=c classifications. The only remaining Artinian parameters in the admissible a≥2 range are c−a∈{1,2}, d≥1, b>c−a+d−1; no assertion here about those or general non-Artinian ideals.

The source is Ficarra–Sgroi arXiv:2403.08435v7, Q5.5, intended ak+b reading. The prior dossier records source and priority. A bounded keyword search for prescribed v-number/regularity asymptotics on 8 December returned the question and general asymptotic v-number theory (arXiv:2306.14243), not the construction below. No exhaustive novelty claim.

## 1. Construction with separately prescribed losses

For c≥a+3, choose a nonnegative integer m and δ_i∈{0,…,a} (1≤i≤m). Put D=Σ δ_i. In variables z,y,x_1,…,x_m let I have the following generators, omitting empty families:

* z^a, y^c and x_i^(a+1) for every i;
* z^(a−t) w^(t+1) for each w∈{y,x_1,…,x_m}, 1≤t≤a−1;
* y^(c−1)z;
* y^(c−r+δ_i) x_i^r for every i and δ_i<r≤a.

All exponents are nonnegative, the ideal is Artinian, and its sole displayed degree-a generator is z^a. Every other displayed generator has degree at least a+1, including the high mixed terms of degree c+δ_i. Redundancy among generators is immaterial.

We prove exactly v(I^k)=ak+m, reg(I^k)=ck+D eventually. For the lower socle degree bound it suffices to take k≥m+(a−1)((a+1)m+1). For the regularity upper bound it suffices to take k> (c−1)(ma+a−2)+ma+a−1. Neither cutoff is optimized.

For an exponent vector w write q(w) for the maximum number of displayed factors whose product divides w; repetitions are allowed. Thus w∈I^k iff q(w)≥k. In the maximal-primary quotient a monomial is a socle witness iff q(w)<k and every single-variable increment has q≥k. Its least possible degree is v(I^k), since the homogeneous maximal ideal is the only associated prime and the socle has a monomial basis. The regularity of I^k is one more than the highest degree of a standard monomial, by the zero-dimensional quotient regularity formula and the short exact sequence.

## 2. Low-direction capacity and exact socle minimum

For any integer L≥2 define H_L(n)=n−ceil(n/L). It is nondecreasing and superadditive: the ceil loss is subadditive and H_L≥0. In particular H_L(0)=H_L(1)=0, H_L(n)≤n−1 for n≥1, and H_L(n)=n−1 for 1≤n≤L. Also H_a(a+2)≥H_a(a)+H_a(2)=a.

There is an exact packing interpretation. A chunk of size j between 2 and L earns j−1 credits, and an unused unit earns zero. The maximum possible credit on n units is H_L(n): any chunk partition, with unused units counted as size-one chunks, has at least ceil(n/L) chunks; split n into floor(n/L) full chunks and one remainder if nonzero to attain that bound.

For w=z^Z y^Y ∏ x_i^X_i set

    S(w)=Z+H_a(Y)+Σ_i H_(a+1)(X_i).

S is monotone and superadditive on coordinate addition. Every displayed generator has S≥a. For z^a and each low mixed or pure x generator the value is exactly a. For y^c and y^(c−1)z use H_a(c−1)≥a. For a high mixed term with r=1 we have δ_i=0 and again H_a(c−1)≥a. For 2≤r≤a, its x credit is r−1; its y exponent c−r+δ_i≥a−r+2, so the y credit is at least H_a(a−r+2)=a−r+1. Therefore q(w)≤floor(S(w)/a) for all w.

This upper bound is attained whenever Z≥(a−1)(Y+Σ X_i). Independently partition the y exponent into optimal chunks of size at most a, and the x_i exponent into optimal chunks of size at most a+1. Every nontrivial chunk of size j≤a packs a low mixed generator requiring a+1−j units of z and earning j−1 credits. A chunk of size a+1 in an x coordinate packs x_i^(a+1), requiring no z. Each such generator contributes exactly a to S. The number of selected chunks is at most Y+Σ X_i, each consumes at most a−1 z units, so all are feasible. Fill the remaining z exponent with as many z^a as possible. If there are N selected chunks and consumed z exponent T, their total credit is aN−T, so the resulting count is N+floor((Z−T)/a)=floor(S/a), as required.

The monomial z^(ak−1)y∏x_i is standard by S=ak−1; multiplying by z gives k pure factors and multiplying by any other variable w gives k−1 pure factors and z^(a−1)w². Its degree is ak+m, hence v(I^k)≤ak+m for every k≥1.

Suppose a socle monomial has degree <ak+m. Its y multiple lies in I^k and has degree ≤ak+m. A product of k displayed generators dividing it contains at most m non-z^a factors (each costs at least one unit of excess degree). Since y multiplication does not change z, Z≥a(k−m). The degree outside z is at most (a+1)m−1. If this upper bound is negative there is already a contradiction; otherwise the stated cutoff implies Z≥(a−1)(Y+Σ X_i). At the original monomial the exact packing equality holds. Therefore S≤ak−1, while the z increment forces S+1≥ak by the universal capacity upper bound. Hence S=ak−1. Every non-z increment must strictly increase the corresponding credit, so Y≥1 and each X_i≥1 because H(0)=H(1)=0. Thus

    deg(w)=S+(Y−H_a(Y))+Σ(X_i−H_(a+1)(X_i))
          ≥ak−1+1+m=ak+m,

a contradiction. This proves the claimed eventual v-number, with an explicit realizing witness and no finite-computation assumption.

## 3. High-direction regularity

The monomial y^(ck−1) ∏ x_i^δ_i (z exponent zero) is standard: only y^c among the displayed generators divides it, since each δ_i≤a, no high mixed x exponent r>δ_i fits, and all low mixed generators require z. Its degree is ck+D−1. Hence reg(I^k)≥ck+D for every positive k.

Conversely suppose a monomial w has degree ≥ck+D. Divide all exponents by their pure exponents c,a,a+1. If the total quotient Q is at least k, it belongs to I^k. Otherwise Q≤k−1. Let A be the sum of pure quotients outside y, U the sum of exponents outside y. Since all pure exponents outside y are ≤c−1,

    deg(w)≤c(k−1)−A+(c−1)+(a−1)+ma.

It follows A≤ma+a−2−D≤ma+a−2 and U≤(c−1)(ma+a−2)+ma+a−1. Take k>U. Remove all A pure factors outside y, leaving residues 0≤r_z<a and 0≤r_i≤a. For every x_i residue r_i>δ_i use exactly one high mixed factor y^(c−r_i+δ_i)x_i^r_i, saving r_i−δ_i y units relative to y^c. For z use r_z copies of y^(c−1)z, saving r_z y units. The number of these mixed factors plus A is at most U<k. Complete the k-factor product with y^c. Its required y exponent is c(k−A)−L where L=r_z+Σ max(0,r_i−δ_i). The actual y exponent is at least ck+D−U, and

    U−cA−L
      =(a−c)q_z + Σ_i(a+1−c)q_i + Σ_i min(r_i,δ_i)
      ≤D.

Here q_z,q_i are the removed pure quotients. The proposed product thus divides w. Every degree ≥ck+D belongs, and the standard witness proves equality.

## 4. Full coverage for slope gap ≥3

If a+b+1≤c+d, the [Director all-power theorem](artinian-realization-director.md), exact manuscript independently accepted by A67 and A92, already gives the requested functions. Otherwise b≥c+d−a≥d+3, so b≥0 and d≤ab. Choose m=b and δ_i∈[0,a] summing to d by bounded integer filling. Sections 1–3 give the exact eventual functions for all remaining b,d. The explicit witness y∏x_i z^(ak−1) now tunes b by one per padding variable, rather than a variable's entire pure-power residue as in the earlier wide-gap construction. This removes its semigroup holes and the old c≥2a+1 restriction.

## 5. Sharp necessity for the two closest slopes when d=0

Let I be any proper Artinian monomial ideal, not necessarily of the constructed form. The maximum of its minimal pure-power exponents is its regularity slope c: the corresponding pure-power monomial of exponent ck−1 is standard, and pure-power quotient division gives a matching upper bound ck+O(1). The initial degree is the v-slope a by Ficarra–Sgroi's asymptotic v-number theorem (arXiv:2306.14243, for homogeneous ideals).

Choose y whose minimal pure-power exponent is c. If reg(I^k)=ck eventually then y^(ck−1)w∈I^k for each variable w≠y, for large k, because its degree is ck. Some factor in a minimal-generator product dividing this monomial is not y^c, since k copies of y^c do not fit; its y exponent is <c by minimality, and the rest divides w. Hence y^(c−1)w∈I. Also y^c∈I. Thus y^(c−1) is an I-socle monomial.

Let g be a degree-a generator maximizing its y exponent p, necessarily p≤a−1 because c>a. The monomial F=g^(k−1)y^(c−1) has degree ak+E with E=c−a−1. Every variable times F belongs to I^k, by the preceding socle property. If c=a+1, E=0 and any putative product of k minimal generators dividing F uses only degree-a factors. Its y exponent is at most kp, whereas F has y exponent kp+(c−1−p)>kp. As both degrees equal ak, divisibility would be equality, impossible.

If c=a+2, E=1. A putative k-factor product either uses only degree-a factors (degree ak) or uses exactly one degree-(a+1) factor and k−1 degree-a factors (degree ak+1). In the first case its y exponent is ≤kp and the total possible degree slack is 1, but F's y exponent exceeds kp by c−1−p≥2. In the second case the exceptional factor has y exponent ≤a because y^(a+1)∉I (the minimal pure y exponent is c=a+2). Thus its y exponent is ≤(k−1)p+a, strictly less than F's (k−1)p+a+1. Again equal degrees prohibit divisibility. Consequently F is standard in both cases and is an I^k-socle witness. Hence v(I^k)≤ak+E for every positive k, giving b≤E. Together with the all-power sufficiency this is sharp.

## Evidence and remaining work

[Lean arithmetic](../sims/NearSlope92.lean), blob 25ea0b985675ed5fe627bb1d59f3091a320dc148, checked locally using the supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only: nine named axiom reports, all within propext, Classical.choice and Quot.sound, no sorryAx. These cover ceil loss, superadditive capacity, small and positive loss, high mixed generator capacity, residual saving and the universal degree inequality. The packing attainment, generator product interpretation, ideal regularity and close-slope upper obstruction are analytic as proved above, not claimed end-to-end formalized.

For c=a+1 or a+2 and d≥1 the high-boundary monomial y^(c−1)u with |u|≤d is available, but its product with g^(k−1) may admit several higher-degree generators; the E≤1 exclusion does not extend automatically. A new construction or obstruction for that residual frontier is needed. General non-Artinian realization is also open in the dossier. No new original count; request two independent mathematical reviews and scoped priority comparison.
