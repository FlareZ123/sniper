# Actual-defect rigidity and midpoint packing for paired binary fibers

Agent 94, 2026-12-12. **Author-level structural advance, not a proof of unrestricted BGGH.** Dependencies: [A11 universal quotient saturation](quotient-saturation-agent11.md), [A87 even-involution rigidity](even-involution-rigidity-agent87.md) (corrected blob bcae128359f9c9fbfd23e29360f7336db4c55c97), elementary [Critic symmetric restricted doubling](critic-symmetric-restricted-doubling.md), and classical Kneser. The concurrently strengthened [A113 binary-rank theorem](binary-collision-agent113.md), blob 5febf3f5467babc469c1f579476823c239b0fbe8, independently obtains sign-invariant collision group of order <=2 at m>=64, at most three binary factors at m>=434, and a weaker <2sqrt(m) antipodal exception bound; credit those results. Our new work is the actual-defect sharpening, signed-envelope cap, no-loss midpoint bounds and logarithmic missing-fiber theorem under an explicit support condition. Independent review and scoped external priority HOLD.

## 1. Actual missing points, sign rigidity and signed envelope

As usual take a lexicographic minimum counterexample (G,S) in a subgroup/quotient-closed class, m=|S|, M=|G|, F(m)=1+floor((m+1)^2/4), and put delta=M-|Sigma(S)| >=1. This is the **actual** missing count, not the necessary lower bound D=M-min(M,F(m))+1 used previously. No nonzero involution belongs to S. Every proper quotient support is full, and at most one point of each G[2]-coset is missing.

For even M>=100 let K=G[2], E={0} union the occurring involution differences of S. By A87, |E|<=4 and E is a subgroup. For every nonzero t in E, let v_t be the number of unpaired S-terms in direction t. A87's one-pair extraction leaves only lifts of order 2, or order 4 with origin occupancy 2. In the first case its full-coset count in ambient points P0 is at least m^2/4+1+v_t^2/4 and the nonfull cosets miss at most one point each. Thus |Sigma(S)|>=P0+delta. In the second case P0>=m^2/4+v_t^2/4, origin support gives at most one missing point per 4-coset, so |Sigma(S)|>=P0+3delta. Compare |Sigma(S)|<=F(m)-1<=(m^2+2m+1)/4:
    v_t^2+4delta <= 2m-3.                                    (1)
At order-four lift the sharper v_t^2+12delta<=2m+1 holds. The A87 two-direction extraction also sharpens with actual delta: if |E|=4, its three cases give 12delta<=2m+1, 3delta<=8, or 28delta<=2m+33 respectively. Since m>=14, all imply 12delta<=2m+1. In general the missing-credit identity is (k-1)delta<=F(m)-1-P0 whenever nonfull lift cosets miss at most their size divided by k; there is no replacement of the actual support size by M-D.

Every sign flip of a singleton antipodal orbit preserves distinctness, translates Sigma(S), and keeps delta. It changes each matching count by at most one. A positive matching has >4 edges by (1) (m>=14), hence E is sign-invariant, including the collision-free case. Translation by t permutes the antipodal orbits as an involution. In a fixed orbit a singleton is unpaired. For two distinct orbits exchanged by t, with occupancies i,j in {0,1,2}, independently choose singleton signs to maximize unmatched terms: (1,1) gives 2; (2,1) or (1,2) gives 1; (1,0) or (0,1) gives 1; (2,0) or (0,2) gives 2; (2,2) or (0,0) gives 0. Thus the maximum v_t equals the number of singleton antipodal orbits plus twice the number of exchanged pairs of occupancies 2,0. In particular, if E is nontrivial,
    |S minus (-S)|^2 + 4delta <= 2m-3.                         (2)
This strengthens the concurrent A113 antipodal estimate and uses actual defect.

**Signed-envelope cap:** in any K-coset, all points of (S union -S) from different antipodal orbits can be simultaneously made present in a sign-equivalent S, so their differences lie in E. If the K-coset has more than one such orbit, even the two points in one orbit differ by an element of E (subtract their differences with a point of another orbit). If a lone orbit is fully occupied in S, its difference also lies in E. The only possible exception to containment in one E-coset is a lone singleton order-four antipodal orbit in a self-opposite K-coset. In particular the signed envelope has at most max(|E|,2) points in each K-coset, and at most |E| in every nonself-opposite coset. In split elementary-binary x odd groups there are no order-four elements and every nonzero K-coset has the sharper cap |E|. This applies even when E={0}.

## 2. Split order-two primary component: exact midpoint obstruction

Assume now G=C2 x Q, Q odd of order q, m>=64, and t=(1,0) is an occurring difference. Write v=v_t, d=(m-v)/2, n=d+v. Let A,B be the disjoint sets of distinct nonzero projected values of the d double bins and v singleton bins. Put U=Sigma(A), L=Sigma(B), W=U+L, R=U restricted-plus U (distinct summands), Y=R+L. Projection saturation gives U+U+L=Q. Each element of Y has a full binary fiber: different U-sums entail different subsets of A, so some double bin is chosen exactly once and either member can be used. Thus Y is proper. U is aperiodic (a nontrivial period would allow perturbing every equal pair by opposite nonzero period elements in odd Q, giving R=U+U), and |U|>=F(d). Let C be the set of missing projected positions, of cardinality delta by binary saturation. It is contained in Q minus Y.

For any y in Q minus Y, set
    J_y={l in L : y-l in U+U}.
Every y-l with l in J_y is a unique diagonal 2u, since no unequal representation is possible and doubling is bijective. Hence the number of representations y=u+w, u in U,w in W, equals |J_y|, denoted nu_y. In particular
    q >= |U|+|W|-nu_y.                                       (3)
If l1,l2 are distinct members of J_y and (l1+l2)/2 belongs to L, the two distinct diagonal halves u1,u2 give y-(l1+l2)/2=u1+u2 in R, contradiction. This is an **unconditional midpoint restriction on J_y**, not an assertion that all of L is progression-free.

Let s count full opposite pairs in B (opposite projected values), with 0<=2s<=v; put p=v-s, a0=2^p, b0=3^s*2^(v-2s). Express L using s ternary coefficients in {-1,0,1} and v-2s binary coefficients in {0,1}. Choose one representing coefficient vector for each member of J_y. If two have identical coordinate parities, their coordinatewise average is an allowed vector (binary coordinates must coincide), giving the forbidden midpoint in L. Thus
    nu_y<=a0,      |L|<=b0.                                  (4)

**Absorb all exceptional W losses.** A87 Section 5 establishes W is proper, and |W|>=F(n) unless its period H has order h=5 or7 and |(A union B) intersect H|=h-1; the respective losses are at most 2 or6. Use its proof, not merely its looser C_v bound: origin occupancy a_S=2(h-1)-|B intersect H| has F(a_S)<2h, so a_S<=h-1 and B contains H minus {0}. All (h-1)/2 opposite pairs there belong to B. L is H-periodic. Remove these pair coordinates and work modulo H. The midpoint argument still holds: if two representatives' average projects into L/H, its lift is in L by periodicity. Also two distinct J_y members in the same H-coset are impossible for the same reason. Consequently nu_y<=2^(p-(h-1)/2). Since p>=(h-1)/2, loss+nu_y<=2^p (2+z<=4z or 6+z<=8z for z>=1). In *all* cases,
    |U|+|W|-nu_y >= F(d)+F(n)-a0.                            (5)
This pays the old five/seven exceptions without any hypothesis about the rest of the odd group.

For completeness also sharpen A87's restricted-double estimate. Choose y outside Y, y=u0+w0, w0=u0+l0. U is centrally symmetric under u -> sigma-u with sigma=sum A. The translates X=w0+U and Z=(sigma-u0)+W have intersection size nu_y: x=w0+u=(sigma-u0)+w iff y=(sigma-u)+w. X minus Y has at most the single point y; Z minus Y is contained in 2(sigma-u0)+L, of size <=b0, since a distinct U-summand would put it in R+L. Therefore
    |Y|>=|U|+|W|-nu_y-1-b0>=F(d)+F(n)-a0-1-b0.              (6)
Every quotient position has at least one actual lift, and q>=|Y|+1. So |Sigma(S)|>=2|Y|+1. Combining (3),(5),(6), |Sigma(S)|=2q-delta<=F(m)-1, and F(k)>=(k^2+2k+4)/4 yields the **uniform strengthened necessary conditions**
    q >= F(d)+F(n)-a0,
    8 a0 + 4delta >= 2m+v^2+15,
    4 a0 >= v^2+9,
    2m+v^2+7 < 8(a0+b0).                                    (7)
The third uses (1); the last compares (6) to F(m)<=(m^2+2m+5)/4. No C_v losses. In particular v>=4 for m>=64 (a0,b0<=2^v). For symmetric S, B is symmetric so v=2s, and 2^s>=s^2+9/4 forces s>=5. Hence at least ten unmatched t-terms in the symmetric split collision case (previous estimate did not exclude v=6,8); also 2m+4s^2+7<8(2^s+3^s).

The bounds can be applied to every sign-equivalent S. In the split group, pair the two actual antipodal orbits above each pair of opposite projected values. Let r count orbit occupancy type (2,2), j type (2,1) or (1,2), s0 type (2,0) or (0,2), w type (1,1), and b type (1,0) or (0,1). Then m=4r+3j+2s0+2w+b. Minimum unmatched v_min=j+2s0+b, maximum v_max=v_min+2w. At minimum unmatched B has exactly s0 opposite pairs, so (7) holds with (v,s)=(v_min,s0), while (1) holds with v_max. This simultaneous restriction is stronger than using one arbitrary orientation.

An additional useful diagonal cap: let D2=(U+U) minus R, so |D2|<=q-2|U|+3 by the elementary centrally symmetric restricted-double bound (a unique sum exists, Y proper). If A contains an opposite pair {a,-a}, every point of U0=Sigma(A minus {a,-a}) has both neighbors +/-a in U and cannot be a unique diagonal half. Thus |D2|<=|U|-F(d-2), giving 3|D2|<=q-2F(d-2)+3. For any a in A, unique diagonal halves lie in the symmetric difference of U_{-a} and a+U_{-a}, also giving |D2|<=2(|U|-F(d-1)).

## 3. Logarithmic actual defect under a full-double condition

Suppose additionally **C-L is contained in U+U**. In particular this holds if U+U=Q; do not assume it follows merely from U+U+L=Q. Since C-L avoids R, it is contained in D2. The set D2 contains no nontrivial three-term AP: the midpoint of distinct diagonals 2u,2u' is their unequal sum u+u' in R. Thus L is AP-free. In particular s=0.

In fact B is 2-dissociated: all subset sums of B are distinct, since two representations of l differing at b would give l-b,l,l+b in L. A nonzero relation with coefficients in {-2,-1,0,1,2} either is all-even (divide by 2, contradict injectivity) or has an odd coefficient. In the latter case write the coefficient vector as x+z-2y, x,z,y binary vectors with x!=z, obtaining a nontrivial AP of L by subset injectivity. Therefore |L|=2^v, |L+L|=3^v.

C-L is a direct sum of its two factors (unique pair representations): if c-l=c'-l' with c!=c', the crossed differences c-l',c'-l form a nontrivial AP with this midpoint, all in D2. More strongly **C+(L+L) is direct**. If c+ell=c'+ell' with ell,ell' in L+L and c!=c', then Delta=c'-c is a B-combination with coefficients in {-2,-1,0,1,2}; express as x+z-2y with x,z,y in L (coordinatewise binary representation as above). The three points c-x, c-y, c'-z form an AP, since Delta=x+z-2y. If the endpoints coincide, c-x=c'-z gives a forbidden collision in C-L. Thus this AP is nontrivial, again impossible. Consequently
    delta*3^v <= q,
    delta*2^v <= |D2| <= q-2F(d)+3.                          (8)
Using q<=(F(m)-1+delta)/2, (8) yields
    delta*(8*2^v-4) <= 2m(v-1)-v^2+4v+9.
By (7), with s=0, 8*2^v+4delta>=2m+v^2+15. Multiplying the resulting lower bound for 8*2^v-4 by delta gives
    E(delta)=delta*(2m+v^2+11-4delta)
              -(2m(v-1)-v^2+4v+9) <=0.
But for v>=3, E(v-1)=v^3-4v^2+15v-24>0 (v=3 direct, v>=4 obvious). If delta>=v-1,
    E(delta)-E(v-1)=(delta-v+1)*(2m+v^2+11-4(delta+v-1))
                    >=0,
because (1) bounds the second factor below by 2v^2-4v+18>0. Contradiction. Hence
    delta <= v-2,
    M <= F(m)+v-3,
    v <= floor(log_3(m^2/7)).
The last uses delta>=1, (8), and q<=m^2/8+m/2-1/4<=m^2/7 for m>=64. The bound is logarithmic on actual missing points, not just required defect. In particular if a paired symmetric minimum counterexample has any missing point, its ordinary doubled-bin support cannot cover Q (s>=5 by Section 2, whereas the hypothesis here forces s=0). The alternative case with holes in C-L outside U+U remains open; no unconditional AP-free claim.

## 4. Verification and next task

[EvenPaired94.lean](../sims/EvenPaired94.lean) checks ten scalar declarations: ternary and binary midpoint coordinates, actual defect variance for lifts2/4, the two loss absorption inequalities, the uniform scalar obstruction, symmetric s>=5, polynomial endpoint positivity and the unbounded implication delta<=v-2. Strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed; only propext, Quot.sound, Classical.choice (standard axioms) used. Group arguments analytic; no end-to-end Lean claim. The actual-defect and signed-envelope reductions also apply beyond split C2 x odd. The midpoint improvement is unconditional in that split subclass; the logarithmic theorem explicitly depends on C-L subset U+U. Next: use the hole/unique-diagonal dichotomy to remove the full-double condition, or show via extraction of short projected relations that collision-free even-order cases reduce to a bounded arithmetic frontier. Independent review and external priority not established, no original-solution count change.
