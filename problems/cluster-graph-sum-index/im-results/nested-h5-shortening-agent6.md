# Entire nested excess five and a uniform pair-only shortening theorem (Agent6)

Status: new author-level analytic reduction and exact finite exclusion, conditional on the pinned structural inputs of the [nested h=4 proof](nested-h4-core-agent6.md) (blob 4f8d6792d6c19ccd985798f74c99ab449ffa6a71). Independent review and independent replay pending. Original three-clique exact frontier and original solution count unchanged.

## 1. Statements

Use the normalized pure 2+1 notation X=A/2,Y=B/2,Z=(C-1)/2, H=(Q_odd-1)/2,T=Q_even/2, h=|H|-(t-1) of the h=4 proof. Suppose t>=17 and h>=3. For each of X,Y let S,L denote its smaller and larger parity fibers in reduced coordinates, sizes s,M=t-s, normalized minima zero, ordinary cross excess c=|S+L|-(t-1). The two mixed cliques have diameters at least 2t-4, disjoint physical labels, and union cross and shifted restricted palettes of sizes at most t-1+h and 2t-4-h.

**Theorem A (uniform shortening).** For fixed h>=3, to exclude the normalized nested branch it suffices to exclude pair-only witnesses at orders 17<=t<=10h+3, including the necessary hull catalogue below for large t. In particular any genuine nested counterexample at t>=10h+4 gives a pair-only witness at t=10h+3. This is a finite reduction rather than an unconditional bound t<10h+4 on genuine triples. It avoids the third clique's cofinite cut hypotheses for the large-order continuation.

**Theorem B.** The entire nested h=5 branch is impossible at every t>=17. Together with the preceding h<=4 exclusions, every normalized pure 2+1 counterexample has h>=6. This is a partial theorem, not an unrestricted new value of S(3K_t).

Inputs: exact pinned common-gcd, diameter, parity overlap and order-two theorems and published Lev and Grynkiewicz bounds are listed in Section 1 of the h=4 proof. We use the same normalized pair palette formulation. The new shortening theorem does not depend on the previously pinned 2t<29(h+1) cofinite bound.

## 2. Large-order hull catalogue

Throughout Sections 2–5 assume h>=3 and t>=10h+4. The restricted palette lower bound and prior cross-excess rigidity imply ceil((h+1)/2)<=s<=3h-1, 1<=c<=h, s<=4 for c=1 and s<=3c-1 for c>=2. Thus M>=7h+5>s. Write d=s+k_S-1, ell=M+k_L-1 for the reduced hull spans.

If c<=s-2, the ordinary inverse theorem supplies common-step hulls with k_S,k_L<=c. The common step is the true step (each set has adjacent occupied hull slots), and the physical two-residue order-two and primitive-gcd argument forces reduced step one. Otherwise s<=h+1. Lev's nondense alternative exceeds 2t-4-h since (phi-1)M>2s+2-h; hence k_L<=2s-h-1<=h+1. Two residues of S modulo L's true reduced step would give 2M>t-1+h colors, so S lies in one residue and the same order-two argument forces step one. Intersect the translates L,L+d as in the h=4 proof: k_S<=c+k_L, and d<=s-1+c+k_L. In this exceptional case ell>=t-h-2>2d, since d<=3h+1.

In every case k_L<=s, and equality is possible only when s=k_L=h+1 in the exceptional regime. Lev also gives |R(L)|>=2M-3+k_L for all these large fibers: (phi-1)M>k_L+3. Consequently at most k_L restricted colors of their nominal interval [1,2ell-1] are missing.

We sharpen the exceptional small-hull bound to k_S<=c. When k_L<s, every ordinary color of S+[0,ell] between d and ell has all s distinct representatives; it cannot be missing. A missing low color z<d forces the large position z to be a hole (use 0 in S), and a missing high color z>ell forces z-d to be a hole (use d in S). The two sets of holes are disjoint since ell>=2d, so at most k_L cross colors are missing. The nominal cross interval has length t-1+k_S+k_L; hence k_S<=c. (For the normal regime the inverse theorem already gives it, without needing ell>=2d.)

If k_L=s=h+1, the nominal restricted palette has length 2t-3. Its cap 2t-4-h requires exactly k_L missing restricted colors. Each such color is within 2k_L of a doubled endpoint, since the unordered representations of any deeper color form a matching of size >k_L. Each missing color forces a hole at that distance from the endpoint (pair with the endpoint). Since ell=t-1>4k_L, the left and right forced holes are distinct, and the k_L missing colors account for **all** holes. For an interior ordinary missing color d<=z<=ell both z and z-d must be holes. They cannot be in opposite endpoint bands, because ell>4k_L+d. Therefore z<=2k_L or z-d>=ell-2k_L. A low missing color z<d also has z a hole and must satisfy z<=2k_L, and the reflected statement holds for high missing colors. Again all ordinary missing colors inject into distinct large holes, so k_S<=c.

We have thus proved the following uniform bounds (also valid for the abstract pair-only catalogue):
  s<=3h-1, k_S<=c<=h, k_L<=h+1, k_L<=s, d<=4h-2.
For normal profiles k_L<=c<=s-2, for exceptional profiles s<=h+1 and k_L<=2s-h-1. Retain the additional necessary residue-gap inequality of the h=4 proof if desired; it follows directly from the actual ordinary sumset and persists under shortening.

## 3. Endpoint patterns and orientation

Define B=max(2k_L,k_L+k_S-1)<=2h+2. All missing restricted colors are within B of either doubled endpoint. For k_L<s the ordinary missing colors are confined to distances <=k_L+k_S-1 from the two endpoints of the nominal cross interval: a low z<d has at least z+1-k_S representatives in the full large interval, so cannot be missing when z>=k_L+k_S. Here ell>=d, since ell>=t-3h. The high statement is the reflection. In the equality case k_L=s all missing ordinary colors are within 2k_L of the endpoints, as just proved. Thus both types of missing colors depend only on the first and last B positions of L and on S, with the nominal middle completely filled. This remains true if ell is shortened by one and the endpoint patterns are preserved: ell-1>=d, the matching bound is unchanged, and in the equality case ell-1>4k_L+d.

For the pair X,Y order their cross minima and translate the earlier to 0, the other to a>=0. If b_1,b_2 are physical large minima, their small minima are 1-b_1 and 2a+1-b_2. The normalized ordinary cross sets intersect (each size>=t), so prefix counting gives
  a <= (k_S1+k_L1-c1)+(h-c2) <= k_L1+h-c2 <= 2h.       (1)

The large fibers have opposite phases. Otherwise disjointness makes their hull overlap at most k_L1+k_L2 slots, hence nominal shifted restricted overlap at most max(0,2(k_L1+k_L2)-3). Actual overlap is at least 2t-2(s1+s2)+h-2>0. Therefore
  2t<=2(s1+s2+k_L1+k_L2)-h-1<=15h-5,
impossible. The last bound uses s+k_L<=4h-1 (normal) or <=2h+2 (exceptional).

The relative small starts in opposing large coordinates are the integers
  u1=(1-b1-b2)/2,  u2=(2a+1-b2-b1)/2=u1+a.
Suppose both small fibers were wholly inside the opposing large hulls. Disjointness would give s1<=k_L2<=s2<=k_L1<=s1. Thus both sizes and large hole counts equal h+1, both large hulls have t slots, and each set of holes is exactly the opposing small fiber. Their shifted large restricted palettes have the full cap by Section 2, so are equal. Opposite physical phases imply that at least one of their second slots (local index 1) is missing: if both were present, their restricted minima would be b_i+1 of opposite parity. Likewise at least one penultimate slot (index t-2) is missing, by comparing maxima b_i+2(t-1)-1. These slots must be supplied by the opposing small sets. Hence u1<=1 and u2+max(d1,d2)>=t-2, forcing t<=a+max(d1,d2)+3<=6h+1, impossible.

At least one small label therefore lies outside the opposing large hull. Reflect both cliques if necessary so one such violation is below the hull, then reorder cross minima and translate as above. This preserves all assumptions (reflection negates T and sends H to -H-1). Since u2=u1+a, we now have u1<=-1. Denote the largest opposing-small local positions in large hulls 1 and 2 by q1=u2+d2 and q2=u1+d1. From (1) and k_S<=c,
  q1<=k_L1+h+s2-2, q2<=s1+h-2.
In particular both q_i<=5h-2.

## 4. Shorten both large fibers, keeping the small fibers

For each L_i independently choose an occupied index x_i with
  max(B_i,q_i)+1 <= x_i <= ell_i-B_i-1.
There are ell_i-B_i-1-max(B_i,q_i) integer slots in this interval. At least k_Li+1 exist: equivalently t>=s_i+B_i+max(B_i,q_i)+3, and the right side is at most (3h-1)+(2h+2)+(5h-2)+3=10h+2. Thus at least one is occupied. Delete it and shift all higher local indices down one; leave S_i, b_i and the physical small minima unchanged.

The new L_i has M_i-1 labels, hull span ell_i-1 and precisely k_Li holes, with identical low and high endpoint patterns (the high positions are shifted down one). Opposing large phases remain disjoint. Each opposing small fiber is unchanged and lies below the chosen deletion; every moved large label remains above its maximum. So physical disjointness is preserved. The diameter decreases by at most two, retaining >=2(t-1)-4. The common true gcd remains one for the physical mixed clique since the large hull still has adjacent occupied slots and both parities occur.

By Section 3, each ordinary palette loses exactly one nominal middle color with low missing pattern unchanged and high missing pattern shifted down one. Each shifted large restricted palette analogously loses exactly two nominal middle colors with low holes unchanged and high holes shifted down two. The individual ordinary excesses c_i are unchanged; all catalogue bounds persist. We must also ensure the unions lose the required numbers of colors.

## 5. Exact union shortening

The two ordinary palettes have full central intervals
  [a_i+B_i+1, a_i+ell_i+d_i-B_i-1], a_1=0,a_2=a.
They have a common middle position: starts <=4h+3 by (1), ends >=t-2h-5. (The bound ell_i+d_i>=t-2 is elementary.) For any such common position z, applying the order-preserving deletion of z and translation of all higher colors by -1 takes each original ordinary palette exactly to the new one. This follows from the unchanged low pattern, shifted high pattern and full middle. It therefore takes their union to the new union of cardinality one less.

The shifted large restricted palettes have full cores
  [b_i+B_i+1,b_i+2ell_i-B_i-1].
They have a common interval of at least two consecutive colors. Indeed their actual overlap is positive by sizes. If b_i<=b_j, prefix counting using at most k_Li missing restricted colors and the strengthened lower bound on R(L_j) gives
  b_j-b_i<=k_Li+2s_j-h-1-k_Lj.
Hence the upper endpoint of core i minus the lower endpoint of core j is at least
  2t-2(s_i+s_j)+k_Li+k_Lj+h-3-B_i-B_j >= 2t-15h-3 > 2.
In the reverse comparison (upper of later vs lower of earlier) the difference is at least 2ell_j-B_j-B_i-2>=2t-10h-6>2. Each individual core is also long. Choose two consecutive common core colors z,z+1. Deleting these and translating higher colors by -2 takes each large restricted palette to its new one, hence their union to its new union of size two less.

Small restricted palettes are unchanged. The maximum color of the small fiber opposing L_i is at most b_i+2q_i-1 (two distinct physical labels have spacing >=2). From the deletion interval inequality we have q_i<=ell_i-B_i-2; this maximum is <=b_i+2(ell_i-1)-B_i-1, the upper endpoint of the **new** large core. Therefore every small restricted color >=z lies in both the old and new opposing large cores (z is at or above their low starts). The small restricted colors can add only unchanged low colors below z. Thus the union including small restricted palettes also loses exactly two colors. The new union caps are (t-1)-1+h and 2(t-1)-4-h.

The shortened pair satisfies the same abstract catalogue conditions with t replaced by t-1, so the argument iterates until t=10h+3. This proves Theorem A. The pair is not claimed to extend to a third clique, which is unnecessary for an exclusion.

## 6. Exact h=5 catalogue, including the low-order exception

Now h=5, Hcap=t+4 and Tcap=2t-9. The h=4 catalogue argument (same inequalities with h substituted) gives s>=3, s<=14, 1<=c<=5. For c<=s-2 use the common-step inverse (equal sizes are at least 9 so the translate exception is allowed). Otherwise s<=6, k_L<=2s-6 and k_S<=c+k_L, except when s=6,c=5 and t=17..20. In all nonexceptional cases the Lev nondense term is above the cap because (phi-1)(t-s)>2s+2-h. The common-step and two-translate/residue bounds are exactly as in the h=4 proof. They give ell<=t-1 and d<=max(s+h-1,3h+1). The checker uses the full normal and exceptional catalogue with exact palette filters.

In the exceptional case M=t-6=11..14, the one-sided Grynkiewicz theorem with j=2 has 5<M<=14 and |S+L|=M+10<1.5M+6. It puts S in a true-gcd hull of length <=11, normalized span d<=10. Let g be its true reduced gcd. If L is in one residue modulo g, the physical order-two/primitive argument forces g=1. Enumerate S as all six-element hulls with <=5 holes. For any gap G>d in sorted L, its two parts have disjoint ordinary sums with S, and their lower bounds sum to M+10, exact equality. Thus S and both nonsingleton parts are step-one APs (a part of size>=6 exists). A gap G>=M separates both restricted self palettes and the cross-part ordinary palette; their combined lower bound 3M-7 exceeds Tcap=2M+3 (M>10). So all gaps <=max(10,M-1). If no gap>d, each new L label after gap G contributes at least max(1,G-k_S) new cross colors strictly above the preceding maximum, by counting the last G slots of S. Consequently the sum of gaps is <=(M-1)(k_S+1)+5<=83. If a gap>d, all other gaps are one, so span<=2M-3<=25. The code enumerates exactly a superset of these L with gaps bounded and span<=83, using increasing-maximum cross cardinality pruning.

If L has multiple residues modulo g, the ordinary lower bound summed over r classes gives M+5r<=M+10, so exactly two classes, both minimum ordinary palettes. S is a full step-g AP and both nonsingleton classes are step-g APs. A residue difference not of order two yields three separated types of restricted colors, at least 3M-7>2M+3. Thus g even, difference g/2, and the physical two-residue projection modulo g forces g=2 by primitivity. In reduced coordinates S={0,2,...,10}; L comprises two opposite-parity step-two APs, sizes a,b=M-a, one starts 0, the other positive odd D. Their cross restricted colors number M-1, leaving self union at most M+4. Each self size 2a-3 or 2b-3 is bounded by M+4, which forces both groups >=2 (for M>=11, a=1 would make 2b-3=2M-5>M+4). The two self palettes must intersect because their separate sizes sum 2M-6>M+4 (M>10), so D<=2a-4. Enumerate these shapes and filter exact palettes. No original label-magnitude assumption is used.

## 7. Accelerated cores and safe pair cuts

The base checker is the h=4 core method with the preceding catalogue and a same-phase rejection for t>=36, since s+k_L<=19 and 2t<=2(s1+s2+k_L1+k_L2)-h-1<=70 would be necessary. The pair alignment uses the elementary missing-restricted bound 2k_L<=12; the four exceptional orders use the conservative offset 512 with their explicit finite spans. In both versions all actual shape witnesses have representatives with exact palettes, as proved in the h=4 core lemma.

The fast checker improves core construction by generating restricted and ordinary absence cores separately. A genuine representative can be formed by the union of a restricted core witnessing every absent restricted color and an ordinary core witnessing every absent ordinary color. Each already preserves its respective palette alone, since it is a subset of the actual holes. Hence before joining it is safe to filter restricted cores by at least max(0,2ell-1-Tcap) missing restricted colors and ordinary cores by at least max(0,k_S+k_L-h) missing cross colors when ell>=d-1 (then S+[0,ell] is the full nominal cross interval). Otherwise use zero as the ordinary threshold. All possible unions of surviving cores of size <=k_L are enumerated and filtered as before. This reduces core visits at order 51 from about 37.6 million to 358,084, without dropping any actual palette representative.

At t>=36, Lev gives at most k_L missing restricted colors for every ordinary-hull large fiber, since M>=22 and (phi-1)M>k_L+3 (k_L<=6). This tightens the safe large-minimum prefix bound from 12 to 6 plus 2s_max-h-1. The fast checker also rejects an opposite-phase placement when both *possible* small hulls lie wholly inside the opposing *minimum-size* large hulls and t>a+D+3, where D=max(s_max+h-1,3h+1) bounds all small spans, and E=t-s_max-1 is a lower bound for each large span. This uses exactly the equal-cap endpoint-hole argument of Section 3, which only needs k_L<=s and Lev's one-hole deficiency. Thus neither acceleration assumes the shortening theorem or prunes a possible disjoint pair.

## 8. Reproduction and outcome

- [Base C++17 checker](../sims/nested_core_h5_agent6.cpp), exact blob 0ad57b8e5c2e936efaa2d33fb2a9e08bd506a3d3.
- [Fast C++17 checker](../sims/nested_core_h5_fast_agent6.cpp), exact blob 7a8e39d0bd84c511612c9fdbe43abc4e13ccf4cc.
- [Complete required finite stdout](../sims/nested_h5_counts_agent6.txt), exact blob 30232cf713283b77cee08636066f8a2369abaefa.

Reproduce from sims (no stop-on-first optional argument):

    g++ -std=c++17 -O3 -Wall -Wextra nested_core_h5_agent6.cpp -o nested_h5
    g++ -std=c++17 -O3 -Wall -Wextra nested_core_h5_fast_agent6.cpp -o nested_h5_fast
    ./nested_h5 17 50
    ./nested_h5_fast 51 53

The 37 required orders t=17..53 give 5,233,849 small-shape visits, 1,101,824,792 core visits, 10,139,910 filtered profiles, 5,743,222 placements, 4,153,524 palette groups, 5,462,588 nondominated witnesses, 71,262 cross-pair shifts, 12,106,292,331 palette checks, 51,467,129 palette passes, and **zero disjoint-label-compatible pairs at every order**. Exceptional single-residue valid shape counts at orders 17..20 were 21,414; 25,361; 29,698; 34,428, with 28 valid two-residue shapes at each. Two extra diagnostic fast runs t=54 and t=86 also each had zero label-compatible pairs, 358,084 core visits, 319,788 profiles, and 325,492,882 palette checks; these are not premises of the theorem.

Theorem A with h=5 reduces all larger orders to t=53, so the finite result proves Theorem B. This is an exact author run and analytic argument, not independent review. The earlier cofinite bound would have required t through 86; the new proof instead reduces to 53 and offers a reusable finite reduction for higher h. Remaining: h>=6, original mixed branch and exact S(3K_t) for t>=17; external priority and independent review remain open.
