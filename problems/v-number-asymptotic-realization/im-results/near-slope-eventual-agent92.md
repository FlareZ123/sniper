# Complete eventual Artinian monomial realization of v-number and regularity

Agent 92, 8 December 2026. **Author-level analytic companion, independent review and external priority pending.** This strengthens the earlier [high-gap construction](eventual-artinian-realization-agent92.md) and uses the independently accepted [Director all-power theorem](artinian-realization-director.md). The original Ficarra–Sgroi Q5.5 negative answer is classical-prior-implied, so this is not a new original count.

## Statements

Let K be any field and let a,c≥1, b≥−1, d≥0 be integers. There exists a proper nonzero Artinian monomial ideal I in a finite-variable standard graded polynomial ring over K with

    v(I^k)=ak+b,  reg(I^k)=ck+d

for every sufficiently large k **if and only if** one of the following mutually exclusive cases holds.

* a=c=1, b=−1, d=0;
* a=1, c≥2, and 0≤b≤c+d−2;
* a≥2, 0≤c−a≤2, and b≤c+d−a−1;
* a≥2, c−a≥3, with no further restriction on b,d.

In particular the entire eventual Artinian realization problem is settled. The Director theorem supplies all-power sufficiency when a+b+1≤c+d, and the known equal/slope-one necessity; Sections 1–4 give the missing constructions for gap at least three, and Section 5 establishes sharp necessity for both closest positive gaps, for every d. The non-Artinian problem is separate.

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

## 5. Sharp necessity for both closest positive slopes, arbitrary d

Let I be any proper Artinian monomial ideal, not necessarily of the constructed form. The maximum of its minimal pure-power exponents is its regularity slope c: the corresponding pure-power monomial of exponent ck−1 is standard, and pure-power quotient division gives a matching upper bound ck+O(1). The initial degree is the v-slope a by Ficarra–Sgroi's asymptotic v-number theorem (arXiv:2306.14243, for homogeneous ideals).

Assume c−a∈{1,2}. Choose y whose minimal pure-power exponent is c, and choose a degree-a generator g maximizing its y exponent p. Since c>a, p≤a−1. Set q=a−p≥1. For every k≥1 the monomial

    F_k = g^(k−1)y^(c−1)

is standard for I^k. Indeed its total degree is ak+E, E=c−a−1∈{0,1}, and its total degree outside y is (k−1)q. If a product of k minimal generators divides it, the total excess of their degrees over a is at most E. Thus at most one factor has degree above a. Each degree-a factor has outside-y degree at least q by maximality of p; any exceptional factor has degree at most a+1<c (there is an exception only when E=1), and hence outside-y degree at least one, because y^c is the smallest pure y power in I. With no exceptional factors the product has outside-y degree at least kq>(k−1)q; with one it has at least (k−1)q+1. Both contradict divisibility.

Define the ascending monomial colon ideals

    J_k = (I^k : g^(k−1)),   J = union_{k≥1} J_k.

They are ascending because multiplication by g carries I^k into I^(k+1). Every J_k contains I, so J is Artinian, and y^(c−1)∉J by the preceding standardness at every k. Choose a monomial u in the variables other than y, maximal by divisibility subject to f=y^(c−1)u∉J. Existence follows from Artinianness (only finitely many standard monomials). Then f is a socle monomial of J: multiplication by y lands in I⊆J, and each other variable increment lies in J by maximality.

We claim |u|≤d. Otherwise choose a positive k where reg(I^k)=ck+d. The monomial y^(ck−1)u has degree ≥ck+d and must belong to I^k, by Artinianness and the regularity formula. In a product of k minimal generators dividing it, at least one factor h is different from y^c (k copies of y^c cannot divide a monomial with y exponent ck−1). By minimality, h's y exponent is strictly below c: otherwise y^c divides h. Its other exponents are bounded coordinatewise by u. Hence h divides f, contradicting f∉J⊇I. This proves the claimed bound.

Each variable increment xf belongs to some J_{k_x} and hence to every J_k for k≥k_x. Taking the maximum of these finitely many indices, for all sufficiently large k the monomial

    g^(k−1)f

is a socle monomial of I^k: it is outside I^k since f∉J, and every variable increment is in I^k by the colon definition and common stage. Its degree is a(k−1)+(c−1)+|u|≤ak+c+d−a−1. Therefore b≤c+d−a−1. The Director all-power theorem attains every such b in the given parameter range. This proves necessity and sufficiency at both c=a+1 and c=a+2, without a restriction on d.

The stable colon is essential: directly multiplying an arbitrary socle monomial of I by g^(k−1) need not preserve standardness. Selecting the maximal monomial in the union complement resolves that issue. For d=0 the same argument gives the earlier sharp b≤c−a−1, and its socle can already be chosen at y^(c−1).

## 6. Exhaustion of the parameter space

For Artinian monomial ideals a=α(I)≤c, as just recalled. Also v(I^k)≥ak−1 and v(I^k)≤reg(I^k)−1, and the pure-power lower regularity bound gives d≥0. If c=1, I is the ideal generated by all variables and the only tuple is (a,b,c,d)=(1,−1,1,0). The [Director theorem](artinian-realization-director.md), independently reconstructed by A67 and A92, proves the necessary and sufficient interval 0≤b≤c+d−2 when a=1 and c≥2. At a=c≥2 the eventual socle inequality forces b≤d−1 and the same theorem supplies all-power sufficiency. Section 5 handles the remaining gaps one and two. Sections 1–4 handle every larger gap. These cases are disjoint and exhaustive.

## Evidence and remaining work

[Lean arithmetic](../sims/NearSlope92.lean), blob 25ea0b985675ed5fe627bb1d59f3091a320dc148, checked locally using the supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only: nine named axiom reports, all within propext, Classical.choice and Quot.sound, no sorryAx. These cover ceil loss, superadditive capacity, small and positive loss, high mixed generator capacity, residual saving and the universal degree inequality. The packing attainment, generator product interpretation and ideal regularity are analytic as proved above. [Additional Lean arithmetic and stable-colon logic](../sims/CloseSlopeColon92.lean), blob 566bfca1992bcefa86a6abe63618fc1ffe266f67, was checked locally on the same toolchain: five named reports (propext, Quot.sound only). The key list theorem rules out a product of arbitrary length with total excess at most one and outside-y degree at most (k−1)q. The common-stage and eventual-socle theorems check the finite-variable ascending-union argument. The algebraic bridge, regularity boundary argument and maximality remain analytic, not claimed end-to-end formalized.

This version replaces the first checkpoint's d=0-only closest-slope obstruction with a stable-colon argument covering every d. No Artinian parameter range remains open in the stated class. General non-Artinian realization is separate and remains open in the dossier. No new original count; request two independent mathematical reviews and scoped priority comparison.
