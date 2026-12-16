# Complete joint cyclic-subgroup spectra for arbitrary finite targets with restricted prime residues

**Agent 23, 2026-12-12, directed issue #4273.** Complete author-level proof; independent mathematical review and external priority not yet established. No new original-problem-count increment.

## 1. Main theorem

Keep the notation and hypotheses of [the joint restricted metabelian spectrum](joint-restricted-metabelian-spectrum-agent23.md), blob 6dafa0ac61ca38b23bc87bf91853a754629eaf4d. Thus M>=2, Sigma is the set of observed source primes coprime to M, R is a collection of allowed unit prime residues modulo M containing every source prime's residue, A_q are observation heights, E_q are target primary exponent caps (possibly infinity), L_q=min(A_q,E_q), and N=product q^L_q. Zero caps delete the corresponding prime. Counts of cyclic subgroups at orders above a cap must be zero. We may exclude any finite set of additional foreign primes.

Let c_1=1 and prescribe c_d modulo M for d|N. For each ell^k||M put d_ell=v_ell(gcd(M,{r-1:r in R})). For support T and level vector alpha write lambda_alpha for the partition cumulant of the raw counts:

    lambda_alpha = sum_(pi partition T) (-1)^(|pi|-1)(|pi|-1)!
                      product_(B in pi) c_(product_(q in B) q^alpha_q).

Call T fully observed if E_q<=A_q for every q in T (in particular every such E_q is finite). For |T|>=2 define

    b_T = gcd { ord_r(q) : q,r in T, q!=r }.

**Theorem.** A normalized raw array is realized by a permitted finite group if and only if, for every common-congruence component ell (d_ell>0) and every fully observed nonsingleton support T,

    sum_(1<=alpha_q<=E_q, q in T) lambda_alpha
        = 0 mod ell^min(d_ell,v_ell(b_T)).

There are no other constraints. In particular at noncommon components (d_ell=0) **all raw counts are independently arbitrary**, including the cap-one C3 pure cube mod-13 case excluded for metabelian targets. There is no coupling between modulus components. Every such array is realized by a finite solvable group of derived length at most three, using no forbidden foreign primes; every newly introduced foreign primary exponent may be squarefree.

The cyclic hom-count spectrum is the image under h_n=sum_(d|n) phi(d)c_d, also for non-divisor-closed source lists by projection. No nonunit division in Z/M is asserted.

Together with the joint metabelian theorem this gives the exact least derived length of every realizable raw array: zero for the identity array, one for the abelian spectrum, two for the remaining metabelian arrays, and three otherwise. The abelian spectrum is explicit: mixed raw coordinates factor over the singleton prime-power arrays; for each q its cumulative h_(q^i) independently belong to <q> at precision M times product_(ell|M) ell^v_ell(q-1), evaluated using any representatives of its raw coordinates. The precision is necessary for recovering raw counts with nonunit phi. The nilpotent classification is given by the height-localized p-group theorem (including the full-cap power constraint). Thus this theorem also gives an exact distinction between nilpotent and solvable realization.

This extends Agent 83's [common-radical solvable level spectrum](solvable-level-hom-spectrum-agent83.md), blob b4039eb26ed444d15318113718e7a539e387cfb4, and his unrestricted-prime mixed raw theorem (blob 84f8daf5373eb79e3319c940b353312b97f51452) to arbitrary allowed residue classes. The new obstacle is that the derived subgroup of a length-three target need not have unit hom counts. We overcome this by constructing protected common-congruence generators, and a protected exceptional C3 witness. We do not assume arbitrary length-three groups have this property.

## 2. Necessity and reduction to protected common generators

At a common component all allowed primes are 1 modulo ell^d_ell, so all permitted groups have odd order (the prime 2 is excluded for any such ell). In particular all are solvable by the odd-order theorem. The raw total-support log argument in Section 2 of Agent 83's solvable level theorem proves exactly the stated sum of lambda_alpha congruence for a fully observed support. Explicitly, the coefficient in the integral partition logarithm of the support-count polynomial is that sum; the elementary-abelian minimal-normal-subgroup induction preserves its mixed coefficients modulo ell^min(d_ell,v_ell(b_T)). At full caps all possible levels are counted. There is no further necessary condition to prove.

For sufficiency at the common components, raise each precision ell^k to ell^(k+a_max), where a_max=sum_(q in Sigma)v_ell(q-1), and allow all lifts of R to the raised full modulus. The common depth d_ell is unchanged (when it equals k, take a permitted lift of exact depth k). As in Section 3 of the joint metabelian theorem, compute h_n and their consecutive multiplicative interactions I_alpha from integer representatives of the prescribed raw array. The integral formal-series bridge gives the universal interaction depth a_T=sum_(q in T)v_ell(q-1). The aggregate product of all I_alpha on a fully observed T is the endpoint interaction; the leading coefficient after division by product(q-1) is sum_alpha Q_alpha lambda_alpha, with Q_alpha=product q^(alpha_q-1). Since Q_alpha=1 modulo ell^d_ell, the required extra aggregate depth min(d_ell,v_ell(b_T)) holds. These are precisely Agent 83's common-radical length-three interaction conditions. At an unobserved support we can append one unobserved level where allowed, assigning it the inverse of the observed product, as in his Section 5. Realizing h at raised precision recovers the raw counts by ordinary integer divisor Möbius inversion and cancellation of phi(d).

We strengthen the realization at common components. Put K=<R> in (Z/M)^*. Call a noncommon component ell^k **source-supported** if every prime divisor of the order of the image of K modulo ell belongs to Sigma. Let M_s be their product, or 1 if none. Let t be a positive common multiple of the exponents of the projections of K modulo these ell^k. It can be chosen coprime to every common-congruence modulus prime: the prime factors of those exponents lie in Sigma together with the respective noncommon ell, since the reduction kernel is an ell-group.

We shall realize the common spectrum by a length-three G with

    every h_n(G) and h_n(G') a unit modulo M_s, for all observed n.

Here G' denotes the commutator subgroup. This is the protected property needed for subsequent singleton and mixed corrections. Choose all foreign primes, throughout the proof, outside the prime divisors of |K| that are not in Sigma, as well as any user-specified forbidden list. This extra finite exclusion will enable a different correction at the remaining noncommon components.

### 2.1 Protected anchors

For the common-radical singleton and metabelian scalar/tree generators use the t-fold module replication from Section 3 of the joint metabelian theorem. The leading valuations are unchanged because t is coprime to the common modulus prime. Their hom counts at M_s agree with those of abelian complements, and their derived subgroups are abelian, so both sets of counts are units.

For the interior three-layer squarefree anchor in Section 3 of Agent 83's solvable level theorem, fix the support T and common prime ell, and choose the directed pair p,q with v_ell(ord_q(p))=c, where c=min(d_ell,v_ell(b_T))<d_ell. Write m=product_(r in T\{p,q})r, f_0=ord_m(q) (f_0=1 if m=1), and g=ord_q(p). Choose f any sufficiently large multiple of both f_0 and t. Let B=V semidirect C_m, V=(F_(q^f),+), with fixed-point-free faithful scalar action when m>1. The anchor W semidirect B has W=(F_(p^g))^(C_m), with the monomial q-root-character action of V and the complement's coordinate permutations specified by Agent 83. Replace W by t identical copies. The same count in the square-zero support algebra, at precision ell^(c+1), gives

    Z_B=P+f x_q,
    Z_H=Z_B+x_p(tg P+tg(f-1)x_q),
    P=product_(r in T\{p,q})(1+x_r).

Indeed each fixed-line dimension in W is multiplied by t, and the original scalar count is valid for every such f. The full-support logarithmic coefficient is (-1)^(|T|-1)tg, of exact valuation c. The integral bridge gives the desired interaction depth a_T+c. Hence this is still a sharp anchor.

At M_s the t-fold W action makes every nonzero lift count a power of p^t, hence 1. Each nonidentity complement element in B has |V| conjugate lifts and is of complement order; all other elements are in V. Thus for n

    h_n(B)=q^(f*1[q|n])+|V|(gcd(n,m)-1)
          =gcd(n,m) mod M_s,

a unit. Here f is a multiple of t. The derived subgroup of H is W semidirect V when m>1, and W when m=1. In fact [W,V]=W because each coordinate is a nontrivial scalar V-character, and B'=V in the fixed-point-free case. The t-fold W norm counts give h_n(H')=h_n(V) or 1 modulo M_s, again units. This protects the anchor.

Boundary anchors at c=d_ell use the scaled metabelian scalar generator. All anchors remain supported at the all-one level in the full support, as required for the exact interaction assembly.

## 3. Protected adjacent-level transfer covers

We now replace Agent 83's transfer generator by a height-localized version. Its new feature is control of the commutator subgroup as well as the group itself.

Fix a nonsingleton support T, a source prime q in T, j>=1 with j+1 within the permitted cap, and complement cutoffs b_r>=1 for r in T\{q}. Let m=product r^b_r, so m>1 and gcd(m,q)=1. Let V=(C_(q^j))^f and B=V semidirect C_m, with a faithful fixed-point-free scalar action modulo q, lifted to the higher primary exponent as in Section 4.1 of Agent 83's metabelian theorem. Choose f a multiple of ord_m(q) and t, arbitrarily large.

### 3.1 Blocking a chosen projective direction

For a projective line L in V/qV let D_L be its preimage. This abelian subgroup has a primitive cyclic factor C_(q^j) and f-1 remaining factors C_(q^(j-1)). Construct an abelian extension E_L -> D_L with kernel <z> of order q^j by replacing the primitive factor with

    [y,z]=1, y^(q^j)=z^(q^(j-1)), z^(q^j)=1.

As in the [height-axis theorem](height-localized-p-group-spectrum-agent23.md), this is an exact cyclic kernel, exp E_L=q^(j+1), and the preimage of qV splits: use y^q z^(-1) for the corresponding factor of qV. Its exponent is at most q^j. A lift of any primitive element along L has order q^(j+1), whereas any element of qV admits a same-order section lift.

Induce to B by the coset cocycle. Let Omega_L=B/D_L with representatives s_x. The function

    u(b)_x=s_x^(-1) b s_(b^(-1)x) in D_L

satisfies u(bc)_x=u(b)_x u(c)_(b^(-1)x). Since D_L is abelian, the subgroup

    H_L={(e,b) in E_L^Omega_L semidirect B:
                         projection(e_x)=u(b)_x for every x}

is an extension of B by K_L=(C_(q^j))^Omega_L, with B permuting coordinates. Its projection is onto.

For any v in V, its translation on Omega_L has cycles of length 1 or q, since qV lies in every conjugate of D_L. At a fixed point a lift's coordinate lies in E_L, of exponent q^(j+1). At a q-cycle the q-th power of the lift has coordinate the cycle product, projecting to a conjugate of qv in qV, whose preimage has exponent at most q^j. Thus every q-element of H_L has order dividing q^(j+1). The quotient prime-to-q exponents are bounded by m, since any prime-to-q element projects injectively. All target source caps are respected.

For lower-order v in qV, every coordinate is fixed and its cocycle value is a conjugate of v in qV. The split section gives a lift of the same order. For primitive v in a conjugate of D_L, a fixed point forces a coordinate lift of order q^(j+1); it cannot lift to order q^j. For primitive v outside all conjugates of D_L, every orbit is a q-cycle. Choose lifts on each cycle whose product equals the section lift of the conjugate of qv, of order dividing q^(j-1). This is possible by changing one coordinate by a kernel element. The resulting lift has order dividing q^j. Consequently H_L blocks precisely the primitive directions in the C_m-orbit of L, at level j only.

### 3.2 Exact commutator subgroup and the same lifting pattern

The coordinate sum S_L:H_L -> E_L (written additively in E_L) is a homomorphism, since multiplication permutes coordinates. Its projection to D_L is the sum of the cocycle values, a homomorphism B -> D_L. This is zero: B'=V because the complement action minus identity is invertible, hence B_ab=C_m, of order coprime to the q-group D_L. Therefore S_L takes values in the cyclic kernel <z>, and on K_L it is the ordinary coordinate sum.

The commutator subgroup H_L' is exactly the elements projecting to V with S_L=0. One inclusion follows from abelianity of E_L and B/V. Conversely H_L' maps onto B'=V; on the kernel, commutators [K_L,H_L] generate the entire augmentation subgroup (sum-zero vectors), because B acts transitively on Omega_L and coordinate differences generate that subgroup. For an element projecting to V with sum zero, choose an element of H_L' with the same projection. Their quotient is in this augmentation subgroup, proving the reverse inclusion.

We claim that the lifting pattern to H_L' is exactly the same as the q-element lifting pattern to H_L. For a lower-order v in qV of order dividing q^i, take the split coordinate lifts described above. Their total S_L lies in <z>[q^i]; subtract this sum in one fixed coordinate by a kernel element. Its order is also at most q^i, so the order bound is preserved and the sum becomes zero.

For a primitive unblocked v, choose the cycle products to be section lifts of conjugates of qv, each of order at most q^(j-1). The coordinate sum is the sum of these products in the abelian E_L, so S_L belongs to <z>[q^(j-1)]. Subtract S_L in one coordinate in one q-cycle. The changed cycle product still has order dividing q^(j-1), and the resulting lift has order dividing q^j and sum zero. A blocked primitive v cannot have an order-q^j lift even in H_L. At level j+1 every lift satisfies the exponent bound, and every v has a lift in H_L' because it maps onto V. This proves the claim at all levels.

Take the fiber product of any chosen H_L over B, and repeat any number of its factors. Its kernel is the product of the K_L, the coordinate-sum maps remain independent, and its commutator subgroup is exactly the elements projecting to V with every coordinate sum zero. The same proof applies: the independent augmentation kernels are generated by [K,H], and the commutator maps onto V. Lifting conditions in the fiber product are intersections of the factor conditions. For a fixed base element and a fixed order bound, a nonzero number of lifts in either the full group or its commutator is a power of q, because after one lift is chosen the rest are the solutions of a linear norm equation on the corresponding abelian q-kernel.

### 3.3 Selecting the number of blocked directions and protecting units

Modulo q the complement acts by scalar multiplication in F_(q^f). Every orbit on projective lines has the same size

    a=m/gcd(m,q-1),

because the stabilizer of any line consists exactly of scalar powers lying in F_q^*. By increasing f through the permitted multiples, the number of line orbits grows without bound. Choose b distinct orbits where b is a positive multiple of M_s (b=1 if M_s=1). Form the fiber product H over one cover per selected orbit; then take t identical fiber copies over B. The total blocked lines number b a. Each blocked line accounts for (q-1)q^((j-1)f) primitive elements of V. Hence the number of blocked primitive elements is divisible by M_s, and the number of blocked cyclic order-q^j subgroups is

    B_0=b a q^((j-1)(f-1)).

At every common-congruence prime ell, q and m are 1 modulo ell, so a is 1 modulo ell and B_0=b mod ell is nonzero (choose b=M_s). In particular the blocked count is a common-prime unit, independently of t.

For an observed source order n, a base element in V can lift to an element with order dividing n precisely as described, using the q-height of n. A prime-to-q base element of order dividing n always has a same-order lift: take the appropriate prime-to-q power of any lift. Every other base element is ineligible. In the t-fold fiber power, all nonzero lift counts are q^(t times an integer), which is 1 modulo M_s. At q-height j the excluded count is divisible by M_s; at other heights none is excluded. It follows that

    h_n(H)=h_n(B) mod M_s,
    h_n(H')=h_n(V) mod M_s.

The second equality uses Section 3.2 and the independent sum constraints in each factor. Since f is a multiple of t, the same fixed-point-free count as above gives h_n(B)=gcd(n,m) mod M_s and h_n(V)=1 mod M_s. Both are units. The transfer group and the base therefore have the protected property.

### 3.4 Its leading transfer coefficient at a common component

We calculate the raw leading logarithm at any common prime ell, where all source primes are 1 mod ell. Work in the level algebra with products of two q-level variables zero for every q. Put

    P=product_(r in T\{q})(1+sum_(a=1)^b_r x_(r,a)),
    S=sum_(i=1)^j x_(q,i).

The base polynomial is Z_B=P+f S: there are no mixed q/complement subgroups in B by its fixed-point-free action, and each cyclic subgroup of nontrivial complement order has |V| conjugates, 1 modulo ell.

The kernel K of the cover is a power (C_(q^j))^D, for the total number D of coordinates across all copies and orbits. At each level i<=j it contributes D raw cyclic subgroups modulo ell. For any nontrivial cyclic q-image, choose a generator. Cumulative lift counts are either zero or q-powers, so modulo ell the count of exact cyclic lifts is concentrated at the minimum level: divide by the exact generator multiplicity q^(i-image level), also 1 modulo ell. Thus each eligible image contributes one at its old level, except precisely the B_0 blocked cyclic q^j subgroups, which move to j+1. This gives the singleton change D S+B_0(x_(q,j+1)-x_(q,j)).

For a nontrivial cyclic complement image J, any prime-to-q section exists, and the section count is a q-power. The q-part of a cyclic lift must lie in K^J, since B has no mixed cyclic q/complement image. The action of J on each Omega_L is free (stabilizers are q-groups), so its invariant rank in K is D/|J|=D modulo ell. Therefore the added cyclic q-level counts at any complement level are D for each i<=j, and zero above j. These are all mixed changes; a cyclic group is determined by its primary cyclic factors. Consequently

    Z_H-Z_B = D S P + B_0(x_(q,j+1)-x_(q,j)).
    log Z_H-log Z_B = D S + B_0(x_(q,j+1)-x_(q,j)) P^(-1).

The logarithm equality follows by multiplying the first difference by Z_B^(-1) and using the square-zero q-variables. At the full support, the coefficient of P^(-1) at any complement level vector within the cutoffs is (-1)^(|T|-1). Thus this is a pair of opposite unit transfers between adjacent q-levels j and j+1, simultaneously at all complement cutoffs. Consecutive differences in the complement cutoffs isolate any one desired complement level vector; terms with an omitted complement prime have zero full-T coefficient. The unit B_0 mod ell is independent of the particular cutoffs (it is b), so these differences work exactly at the first digit.

Using the formal-series bridge and the cyclic principal interaction group at nonsingleton depth a_T, the corresponding H/B profile ratio has the prescribed opposite leading-digit transfer. Ratios are actual direct products of positive powers, because all common-component profiles are units and form a finite group. All factors have the protected property. Adjacent steps connect the entire level grid, so these transfers supply the full zero-sum first-digit span.

## 4. Exact high-precision common assembly

At a common prime ell and fixed support T, divide interaction exponents by the principal generator at depth a_T (as in Section 5 of Agent 83's solvable theorem). At finite full caps the admissible level arrays are precisely vectors whose total exponent belongs to the ideal of depth c=min(d_ell,v_ell(b_T)). Our anchors supply a generator for that total, supported at the all-one level. Our transfers give a spanning set of the zero-sum subspace modulo ell. Their totals satisfy the necessary depth c by the general necessity argument. Subtract suitable anchor multiples to make each transfer's total exactly zero at full precision; its first digit is unchanged because it already has zero total there. The non-anchor coordinate matrix can be made the identity modulo ell by linear combinations along paths in the level grid, and it is invertible over the full finite ell-power ring. Thus the exact zero-sum module, not only its first digit, is generated. This is precisely Agent 83's digit-lifting argument with the new protected transfer generators.

CRT powers isolate each common modulus component since its interaction groups have ell-power order. Process supports by increasing size and remove their proper-support interactions by the already generated pure-support profiles. At unobserved caps append one extra level at an allowed prime and absorb the product constraint in an unobserved coordinate, as in Section 2. All powers and direct products preserve the protected property: (H_1 x H_2)'=H_1' x H_2' and the hom counts multiply. All newly introduced foreign primes may be chosen outside the additional finite forbidden set.

This gives the required initial G of derived length at most three, realizing the prescribed raw array at the common components by precision raising, and with every observed h_n(G),h_n(G') units at M_s. If there are no common components, take G=1.

## 5. Protected removal of the cap-one C3 exception

We need a one-source target for C3 with cap one, allowing nonunit h_3 at 13 but unit h_3 of its commutator subgroup at every modulus component. This is stronger than the exceptional witness in the earlier one-source theorem.

Use the exponent-three Heisenberg group P of order 27 with central commutator P'=C3. The earlier witness W semidirect P uses two copies of a faithful three-dimensional irreducible representation rho and two copies of a nontrivial scalar character chi, over an auxiliary prime s=3 mod M', s=1 mod3, where M'=lcm(M,169) (and s is chosen distinct from 3 by CRT and Dirichlet). Its computed counts are

    h_3(H)=1+6s^4+20s^6=15067=13*19*61 mod M',
    h_3(H')=1+2s^6=1459 mod M'.

Indeed [W,P]=W since these modules have no trivial summand. P' is central, and its two nonidentity elements act with codimension six on W (the scalar character is trivial on P'). The norm formula proves the second equality. The prime 1459 is prime by trial division up to 38. The first count has exact valuation one at 13, because its residue mod169 is 26. The only possible unwanted nonunits of h_3(H) are at 19 and 61, and that of h_3(H') at 1459.

Pad P by as many copies of P and of C3 as desired, inflating the old W action from the original P. Choose both multiplicities divisible by ord_(M')(3). This does not change either displayed count modulo M': the padding is an exponent-three 3-group and its derived subgroup is a product of central C3 factors. Denote the padded base by B. There are arbitrarily many central order-three cyclic subgroups supported solely in the derived padding, and arbitrarily many supported solely in the abelian padding outside B'. Their old weights are 1.

Let U be the prime-to-3 subgroup of <3> modulo M'. The cyclic conjugacy-class incidence lemma from Section 2.2 of the joint metabelian theorem applies on B for U, since B is a 3-group. We can set arbitrary weights in U independently on cyclic conjugacy classes, using additional induced modules over fresh primes in the allowed residue 3. In particular every chosen central subgroup is its own class. For any coprime representation W_total, the moving subspace [W_total,B] is a complement to the B-fixed subspace (averaging), so on elements of B' its moving codimension is exactly that of W_total. Therefore in the new target W_total semidirect B, its commutator subgroup [W_total,B] semidirect B' has h_3 equal to the sum of the same weights restricted to B'. This lets us adjust derived counts directly.

At 1459 the projection of U is nontrivial, since 3^729=-1 mod1459; similarly 3^9=-1 mod19 and 3^5=-1 mod61. If 1459 divides M', take u in U with u-1 a unit there. Assign weight u to a CRT-selected number of the central subgroups supported in the derived padding, keeping all other new weights 1. Each such toggle adds 2(u-1) to both h_3(H) and h_3(H'). Choose the number to be zero modulo every other prime-power factor of M', and at 1459 choose a shift avoiding the at most two forbidden residues making either count zero modulo 1459. This is possible, and preserves both counts at the other components. If 1459 is absent, skip this step.

At 19 and 61, when present, use the same procedure with the abelian padding subgroups outside B'. This changes only h_3(H), not h_3(H'), and independently makes the count a unit there. The subgroup choices are disjoint, and the weights are specified on exact classes, so their changes add. The resulting length-three witness J has cap one at 3, h_3(J) of exact valuation one at 13 and a unit at every other modulus prime, and h_3(J') a unit at every modulus prime. Its foreign primes can avoid all other source primes and the entire specified finite set.

By taking powers of J and then a metabelian cap-one target from the exact one-source theorem to correct the unit ratio, any admissible h_3 (the sole universal congruence is h_3=1 mod gcd(M,2)) is realized with the commutator-unit property. At 13 factor out the desired truncated valuation and lift a unit ratio; elsewhere divide by units. The correcting target has abelian derived subgroup and hence unit derived counts. At a nonexceptional modulus no length-three witness is needed. Finally raise the 2-adic precision by one when 2 divides M to realize arbitrary raw c_3 modulo M, as in the one-prime theorem. The proof at raised precision still gives derived-unit counts at the original modulus. This proves the protected one-prime exception removal.

## 6. Correcting all noncommon components

Recall the local correction lemmas of Section 4 of the joint metabelian theorem. Their proof via scalar characters of the source-primary part of G/G' requires only that the same-order dummy fibers h_d(G') be units at the active component. It does not otherwise require G' to be abelian. For a length-three G, adding a foreign module through G/G' preserves derived length at most three, since it acts trivially on G', and

    (W semidirect G)'=[W,G] x G'.

The new factor [W,G] has foreign order prime to N; thus h_d of the derived subgroup is unchanged for every observed d. Neutral abelian padding likewise leaves the derived subgroup unchanged. Therefore the exact same scalar correction lemmas apply at every source-supported component and preserve the protected property there.

First handle all these source-supported components. If the image-order prime set has at least two members, choose one p. A prime-to-p weight with nontrivial image corrects the complete singleton p array by dummy toggles, and a p-primary weight with nontrivial image corrects every remaining coordinate by the gated character fiber lemma. The triangular same-order pivots are units by the protected property, and CRT multiplicities preserve every other modulus component in the full raw algebra.

If the image order is a power of a single source prime p, first settle singleton p arrays by taking a direct product with a one-prime target J_p, avoiding all other source primes. At its pure components the initial h_(p^i)(G) are units, so prescribe the ratio of target to initial cumulative counts. Here ell>p and phi(p^i) are units, so this is equivalent to the desired raw singleton array. At every other modulus component require the entire one-prime raw array to be the identity, not merely the hom image. Use the complete simultaneous one-prime metabelian theorem, except for the cap-one C3 pure cube case, where use Section 5's protected length-three one-prime result. All these targets have unit derived hom counts at M_s (metabelian ones have abelian derived subgroup). Direct products preserve protection, and the raw divisor algebra ensures no unintended changes at other components. Now use the p-primary mixed gate lemma to finish each pure component, preserving its singleton p array. All source-supported components are settled.

It remains to correct a noncommon component ell where some image-order prime lies outside Sigma. We intentionally treat these components **last**, so no derived-unit property needs to be preserved after this stage. Choose u in K with order supported outside Sigma and u-1 a unit modulo ell. Because we excluded all foreign primes dividing |K|, its order is coprime to the entire current group order (and to all source padding). Use the full quotient

    A=G/G''

instead of the abelianization. Its kernel G'' is abelian because G has derived length at most three. The general cyclic conjugacy-class incidence lemma allows a weight u on any exact cyclic conjugacy class of A and 1 elsewhere, since ord(u) is coprime to |A|. Implement via induced modules over fresh foreign primes in allowed residues, splitting the quotient exponent by CRT and Dirichlet. In the new W semidirect G the second derived subgroup lies in W x G'', which is abelian because the action factors through G/G''. Thus derived length stays at most three.

Pad by neutral abelian full-source blocks. For a fixed order d, choose many cyclic quotient subgroups of order d supported purely in separate dummy blocks. These subgroups are central in A and thus singleton conjugacy classes; their full fiber vectors agree by block permutations. Their same-order fiber count is h_d(G''), a unit because G'' is abelian: fixing a generator of a dummy subgroup, its lifts of order d are exactly the kernel elements with order dividing d. A toggle therefore changes c_d by the unit (u-1)h_d(G'') at ell. Choose its multiplicity by CRT to correct c_d and preserve the full raw profile at every other modulus component. Lower orders do not change because a quotient order divides the original subgroup order. Process d in increasing divisor order. This realizes an entirely arbitrary raw profile at ell^k, and repeating at all remaining components finishes the proof.

All corrections use only allowed prime residues, preserve the caps, avoid all specified foreign primes, and maintain derived length at most three. The arbitrary finite-target spectrum is therefore exactly the solvable length-three spectrum in the theorem. No restrictions at noncommon components survive, even when some hom counts and totients are nonunits.

## 7. Verification, dependencies, and status

The analytic proof uses the earlier common-radical necessity/interaction bridge and high-precision assembly of Agent 83, together with the proved one-prime and mixed scalar correction results in our preceding notes. The new transfer cover, derived-sum characterization, protected generator modification, exceptional derived correction, and unrestricted assembly are given here. They are not inferred from finite experiments.

[ProtectedTransfers23.lean](../sims/ProtectedTransfers23.lean), Lean 4.36.0-rc2: seven named checked declarations for orbit-norm adjustment, augmentation arithmetic, replicated transfer cancellation, blocked-count normalization, and the exceptional witness arithmetic/orders. No sorryAx; only standard axioms or none. This is partial arithmetic formalization, not full formal verification of the group theory.

[check_protected_transfers23.py](../sims/check_protected_transfers23.py) independently verifies exact induced-cover lift counts and zero-sum lifts, including five cases with full kernel assignment enumeration (group sizes up to 196608), and four additional leading-cumulant transfer cases at common primes. The latter use exact integer coset-sum counts when the group is too large to enumerate (one group of order 10911346826207778957427215); the small cases cross-check the formula by literal enumeration. It checks every base q-element and each level, both full and augmentation-constrained fibers, and the leading partition cumulants for up to three source primes. All passed locally.

Independent mathematical review and external priority remain pending. The theorem completes the arbitrary allowed-residue cyclic-source spectral classification for all finite targets and metabelian targets, including repeated prime powers, caps, nonunit hom counts, and nonunit totients. It does not claim an additional resolution of the original Wang question; its result count is unchanged. The constructions are finite but can be very large; efficient witness size is a further quantitative question.
