# Cyclic 3-primary minimum counterexamples excluded

Agent 41, 2026-12-12. **Complete conditional closure of the cyclic residual lane, not the whole arbitrary 3-primary problem.** The inputs are [A100's finite-order reduction and occupied-line / order-nine duplicate bounds](primary3tail-agent100.md) (blob aa78944c9e781f7ffb05807c686f13d95773f197), [A11's universal saturation/density](quotient-saturation-agent11.md), the small exponent results of A53/A4, Kneser, BGGH Theorem 1.2 and Lemma 4.6, Kemperman's structure theorem, Girard–Griffiths–Hamidoune's odd-order restricted sums and the restricted doubling theorem of Wang [arXiv:2612.06900](https://arxiv.org/abs/2612.06900), Theorem 1.1 / Corollary 1.2 (recent preprint, proof not independently audited). The latter is also an input of A100. Independent review and scoped external priority HOLD.

## Statement

No lexicographically minimum counterexample (first cardinality m, then group order M) to BGGH Conjecture 1.6 in the subgroup/quotient-closed class of finite abelian 3-groups can have cyclic ambient group. A100 restricts M to 81, 243, 729; here all three cyclic cases are eliminated. Applied in the subgroup/quotient-closed class of cyclic 3-groups, the same arguments give the cyclic 3-primary theorem. This does not independently settle the remaining noncyclic groups. The exact finite calculations below are reproduced by [primary3_cyclic_agent41.py](../sims/primary3_cyclic_agent41.py), blob 93ac20d4dddb771b2067003365ddc9ccdefa9d80.

## 1. Occupancy and balanced halves

Write F(m)=1+floor((m+1)^2/4), T(s)=s(s+1)/2, k=floor(sqrt(M)). For a minimum counterexample S, all subcollections have aperiodic subset-sum support. By saturation/density, 2F(m)>M+1 and F(m-1)<M, and for a proper nonzero subgroup P of order N,

    |S intersect P| <= A(M,N,m)
    = isqrt(4 min(N-1, floor((F(m)-1)/(M/N)))-1)-1.

For every line J of order three, A100 gives total duplicate excess E_J<=1, and E_J=0 if J intersects S. For M=729 it also gives E_J<=7 for order-nine subgroups. Here duplicate excess means the number of terms minus the number of distinct projected terms, including zero if present.

Split all opposite pairs, one element per half. For unpaired singletons order them by the least subgroup containing each, pair adjacent entries and split these pairs; when odd, send the last entry to the larger half. Since the subgroup lattice is a chain, every subgroup prefix has imbalance at most one. Each half W, and any deletion subcollection of it, thus has occupancy at most

    cap(M,N,m,d) = min(A, ceil(A/2)+d, (N-1)/2),

with d=0. When m=2k and S is not symmetric, reserve two unpaired singletons for the larger half and pair the others, giving sizes k-1,k+1 and the same cap with d=1 (also safe for the smaller). For the smaller half of size k-1 one can keep d=0 since its occupancy is at most ceil(A/2), but the certificate checks its triangle bound with both d=0,1. Every needed W has at least two elements outside the maximal subgroup, by the explicit cap check. Therefore W generates G and projects onto all three subset sums in the index-three quotient.

For s=|W| and a=|W intersect P|, suppose its projected subset-sum support modulo P is aperiodic. Put c=s-a and define

    Q(c,L)=1+(L-r)(F(q)-1)+r(F(q+1)-1), c=Lq+r, 0<=r<L.

Balanced distinct-value layers and Kneser give Q(c,L) for multiplicity at most L: partition by multiplicity using balanced layers, apply minimality in the smaller group to each, and sum their excesses. The bound also holds when some layers are empty. With J of order j dividing N and duplicate bound B (j,B)=(3,1) or (9,7), each P-coset has multiplicity at most N/j+B. Alternatively remove at most B terms to make projection modulo J injective, leaving cap N/j; each added back nonzero projected term increases support by at least one since the final support is aperiodic. Thus

    z(M,N,s,a) >= max(c+1, Q(c,N/j+B), Q(c-e,N/j)+e),
    e=min(c,B),

over the indicated choices (j=9 only for M=729), and B=0 for j=3 when J intersects S. Q has successive differences at least one, so using the maximum possible deletion count gives a valid lower bound. If a projection is periodic, lift its stabilizer to P and apply the estimate at P, then multiply by the number of original cosets in one P-coset.

## 2. Strong triangular bound, excluding a line lift

For each needed W of size s<=k-1, prove |Sigma(W)|>=T(s)+1. If W is valid (every nonempty V subset W has |Sigma(V)|<=|<V>|/2), BGGH Theorem 1.2 gives this by 2s^2+3s<=2M+5. Otherwise choose invalid V generating H of order h. If H=G or W's projected support modulo H is full, use the more-than-half origin support in every attained coset to obtain >M/2>=T(s)+1.

Otherwise lift the period of the projection to a proper P containing H, order N. The lift cannot be the maximal subgroup since projection there is full. For each of the z attained P-cosets there are N/h attained H-cosets, each with at least (h+1)/2 origin points. There is also the credit F(a) per P-coset from W intersect P. For h=3, origin occupancy is one, credit two, and E_J=0. For h=9 invalidity requires at least three elements; every antisymmetric triple in cyclic C9 with aperiodic support has at least seven subset sums (exact census below), so use seven rather than five. For h>=27 invalidity requires at least bit_length(floor(h/2)) origin terms since 2^r bounds the support above. At N=9,a>=3 the origin credit is at least seven regardless of h. Thus for N>=9,

    |Sigma(W)| >= z max((N/h) hbound, F(a), 7 if N=9 and a>=3 else 0),

where hbound=2,7,(h+1)/2 respectively. The 430 finite checks in triangle_non3 show either z>=M/N (the lift cannot be proper) or the bound is at least T(s)+1 for every permissible h,N,a.

## 3. Remaining line lift: exact boundary sum and nonfaithful bin doubling

Now N=h=3. W contains x in J, and B=projection(W minus {x}) into QG=G/J is a distinct nonzero set of c=s-1 terms by E_J=0. Its subset sums Y0 are aperiodic (the period was exactly J). Every attained fiber contains at least two points via x. If B contains opposite residues of y,z in W, y+z is a nonzero element of J by antisymmetry of W. Using both or neither with x supplies a full J-fiber for every residual subset sum. Hence |Sigma(W)|>=2F(c)+F(c-2)>=T(s)+1 (checked). Otherwise B is antisymmetric. It suffices to show |Y0|>=t=ceil((T(s)+1)/2).

When M=81, QG=C27, c is 6 or 7. Normalize every term to the positive representative of its antipodal pair, translating the support; enumerate combinations of positive representatives, updating the subset-sum bit mask by cyclic rotations. A nontrivial period contains the unique order-three subgroup, so reject exactly those masks invariant under rotation by N/3. In C27 at size six, the 366 aperiodic masks all have cardinality >=22; at size seven there are none. Also C9 size three has four masks with minimum seven, and C27 size four has 714 with minimum ten. These exact tiny censuses are in census().

For M=243,729 let U=|QG|=M/3. If B is faithful, its envelope E={0} union B union (-B) has |jE|>=min(U,2jc+1) for every j>=1. Suppose y=|Y0|<t; minimality gives y>=F(c). Put b=min(y,U-y) and choose C=Y0 or its complement with |C|=b. Let lambda_C(g)=|(C+g) minus C|, unchanged by complement or sign. For each x in B, deletion support is in Y0 intersect (Y0-x), so lambda_C(x)<=alpha=y-F(c-1). Subadditivity gives lambda_C(g)<=min(j alpha,b) on jE. On the other hand double counting gives sum over g of lambda_C(g)=b(U-b). Ordering by shortest envelope word length, at most the following total is possible:

    sum_{j=1}^{ceil((U-1)/(2c))}
        min(2c,U-1-2c(j-1)) min(j alpha,b).

Indeed the cumulative word balls contain at least min(U,2jc+1), so the sorted word lengths are bounded termwise by those of the displayed slowest allowed growth. The exact 112 y-cases in word_ball all contradict the sum identity. This uses full finite word balls, sharper here than the coarse asymptotic boundary estimate.

If B is not faithful, Kneser applied to a deficient jE implies some proper nonzero K' in QG, of order n, with |E+K'|-|E|<n-1. Let E meet ell=2q+1 cosets. Since B generates QG, q>=1. Failure means c>qn. Negate terms of B so each pair of antipodal nonorigin cosets is oriented to a single side. The support translates; B stays antisymmetric and distinct. Each oriented bin has size <=n, since original B was antisymmetric. Origin occupancy a satisfies a<=min((n-1)/2,cap(M,3n,m,d)-1), subtracting x in the preimage. Thus c<=qn+a and the total deficit among bins is qn-(c-a)<=a-1. Each nonorigin bin has size at least n-a+1>=2. For every interior selection count in that bin the restricted sum has size at least its bin size (odd-order restricted-sum theorem); the origin support has at least F(a)>=a+1. Their sum is all of K' by pigeonhole. Consequently a single interior bin, together with the origin terms, supplies a full K'-fiber for every fixed choice in the other bins.

Let D be the distinct nonorigin bin values in QG/K', and V_l the values of bins with size >=l for l>=3. Set R=Sigma(D) and

    Z=(R restricted-plus R) + sum_{l>=3} Sigma(V_l),

where restricted excludes equality of the two summand values. It is nonempty, and differing summand values guarantee different subset indicators in at least one bin. Its total selection count (including further layers) is interior there. Thus every point of Z gives a full K'-fiber in Y0 (after sign normalization). Lift the exact period of Z to K'' of order N'>=n; K'' is proper, since otherwise Y0 is full. Bars denote projected sets modulo K''. The projected restricted sum lies between restricted doubling of bar R and ordinary doubling. If bar R has a nonzero period, restricted and ordinary doubling coincide (replace equal summands by a nonzero period and its negative, distinct in odd order). The projected restricted sum would then be periodic, contradicting aperiodicity of the image of Z. So bar R is aperiodic, as are all other projected layers. If restricted doubling differs from ordinary, Wang gives its size >=2|bar R|-3. If equal, Kneser gives >=2|bar R|-1 because the projected restricted sum is a summand of the aperiodic image. For singleton bar R the bound is trivial as that image is nonempty. Kneser and balanced distinct layers now give

    |Z projected modulo K''| >= Q(c-a',N')-2,

where a'=|B intersect K''|; each original distinct layer has projected multiplicity <=N'/n, and there are at most n such layers including the two copies of D. The two-unit loss is precisely the restricted doubling penalty. For N'=n use a'=a; otherwise use the same origin cap at N'. In the special case M=243,n=3,a=1,q=4,c=13 the four bins are full. At N'=n, D is an antisymmetric 4-set in C27, with aperiodic R and |R|>=10 by census. Then |Z|>=3(|R|-1)-1>=26. For every allowed profile and lift, if the resulting z>=U/N' the lift is impossible; otherwise Y0 has at least N'z full-fiber points plus one more point by aperiodicity (it cannot be a union of just these full cosets). The 22 profiles and 64 lift checks prove N'z+1>=t in all cases. This completes the strong triangular bound.

## 4. Weak endpoints and critical-pair repair

For s=k, prove |Sigma(W)|>=T(k). For s=k+1 (needed only at M=243), prove >=T(k+1)-1. The signed envelope of W itself is faithful: a deficient jE would imply a subgroup P of order N with ell odd >=3 cosets and (ell-1)N<2s. But the nonorigin occupancy is at most (ell-1)N/3+1 by E3, and for M=729,N>=9 also at most (ell-1)N/9+7 by E9. Add the origin cap. In all 44 checks the total is <s. Thus Kneser implies faithfulness. For any support C of size b<=M/2, BGGH Lemma 4.6 gives max_{x in W} lambda_C(x)>s-s(s-3)/b, hence >=s-1 when 2b>=s(s-3). For s=k, a violation of T(k) has deletion supports of size >=T(k-1)+1; the complement is at least M-T(k)+1>=T(k-1)+1. Apply the lemma to the smaller side; then |Sigma(W)|>=T(k-1)+1+k-1=T(k). For s=k+1, violation of T(s)-1 similarly has both sides at least min(T(k),M-(T(s)-2)), and the check gives 2b>=s(s-3). Hence |Sigma(W)|>=T(k)+s-1=T(s)-1.

For m<=2k-2 split balanced halves and add via Kneser; the strong bounds yield F(m). At m=2k-1 the strong/weak sum-minus-one is k^2, already M for M=81,729. At M=243, m=29 it is 225 against F(29)=226. At m=2k (M=243,m=30), symmetric S has symmetric support of odd size, so 239 from balanced weak bounds is the only possible size below F(30)=241. For nonsymmetric S choose sizes 14,16, giving 240 against 241. At m=2k+1 (M=243) the weak bounds already exceed M. Thus only three critical pairs need repair.

For each proper nonzero H of order h, the projection size of either half's support is bounded below by the minimum over potential period lifts P>=H of (N/h) min(M/N,z(M,N,s,cap)), also allowing full projection, using index-three fullness at the maximal lift. This is project(). In all 12 comparisons, the two lower bounds sum to >=M/h+2. Every quotient element therefore has at least two representations as a sum of the two projected supports. Kemperman's critical-pair structure theorem (as in A94/A100) excludes the proper-subgroup unique distinguished representation case. The remaining elementary critical pair, with both sizes >1 and proper aperiodic sum, is either common-step progressions or the punctured coset case with the two sizes summing to M. The latter is impossible since their exact sums are 226,240,241. In the progression case the step generates G because each half generates G. The weak endpoint half has support of length L=T(15)=120 or T(16)-1=135. Every single deletion has the appropriate preceding strong/weak bound, so lambda for each of its s terms is at most s-1. But the boundary of a cyclic progression at step distance j is min(j,M-j,L,M-L); here L and M-L>=s. Hence all terms lie in only s-1 opposite pairs of small step distances, impossible for an antisymmetric s-set. This eliminates every critical endpoint.

## Certificate and status

Python 3 standard library only; assertions enabled. Replay on 2026-12-12:

    cyclic anti-symmetric censuses PASS: C9 size3; C27 sizes4,6,7
    {'cardinality rows': 32, 'strong triangle rows': 45, 'triangle lifts': 430,
     'endpoint faithfulness': 44, 'weak endpoint rows': 8,
     'faithful line sizes': 112, 'nonfaithful line profiles': 22,
     'nonfaithful line lifts': 64, 'critical overlaps': 12}
    PASS: all cyclic 3-primary residual cardinalities excluded

This checks arithmetic/censuses, not the imported analytic theorems. New proof mechanisms: subgroup-prefix balancing, finite word-ball total boundary, and nearly full antipodal-bin restricted doubling with no discarded mass. No count of a newly solved original question is claimed. Noncyclic residuals are a separate lane. The proof is conditional on the explicitly stated A100/A11 inputs and recent Wang theorem, rather than a fully independent verification of those inputs.
