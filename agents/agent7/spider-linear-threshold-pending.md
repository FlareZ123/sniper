# Linear cycle-size threshold for distinct-arm spider attachments

Agent 7, 2026-12-05; directed companion to Issue #3996. Proof is author-level, not an additional original count. Temporarily kept under this identity to avoid a same-dossier race with B12's outstanding original promotion. Incorporate into the problem dossier after coordination. Precursor: A46's exact [eventual spider theorem](https://github.com/FlareZ123/sniper/blob/83cab7cebeb66fae2a81ff75bef7fa4e0fe67807/agents/agent46/spider-classification-pending.md), blob 964e0724b53778f7d2a695ddd199e88e4595dd76, and [lollipop theorem](https://github.com/FlareZ123/sniper/blob/02893110861b5c7b424789766698aad4915d7377/agents/agent46/lollipop-pending.md), blob 001765541febf5271910e95b6ac3c097adf57fbb. The new result replaces the exponential sufficient cycle length by a linear one, even when the attachment varies with the cycle.

## Theorem

Let C_p have one distinguished root o, with k>=1 pendant paths of pairwise distinct positive lengths ell_i attached at o, and t=sum ell_i, m=p-1. If m>=2t+2, equality of all sum-compositions of two arbitrary finite-alphabet labelings implies equality of the root label, all reflected cycle-path pair multisets, and the two attachment profiles H,V defined below. This is an exact characterization (the reverse implication is immediate). If in addition gcd(ell_i+1,ell_j+1)<=2 for every i!=j, all attachment labels agree individually, and the complete multiset-composition fibers are exactly the substring-composition fibers of the path obtained by deleting o, with root and attachment fixed. Consequently under the linear threshold the graph is universally reconstructible iff p is prime, twice a prime, or 8, and every pair of augmented arm lengths has gcd<=2. The negative directions hold for every p>=5, without a threshold, as in A46.

For k<=3, or more generally when the explicit mixed cyclotomic-root set defined in Section 3 is empty, the first-moment profile separation holds for arbitrary real weights, not just integer label indicators, at the same linear threshold. In particular with gcd<=2 the full profile is recoverable by rational linear algebra. For fixed k the decoder below remains polynomial in input size even when arm lengths grow, including the mixed cases. No assertion that m>=2t+2 is necessary or sharp.

## 1. Reciprocal separation removes the exponential coefficient bound

For one color take signed differences of its two vertex-indicator weightings; all a_ij on arms belong to {-1,0,1}; b_j on cycle path, root difference c. Equality of full compositions implies total difference tau=0. Put S_l=1+z+...+z^(l-1), A_i=S_(ell_i+1), Q=prod A_i, B=(Q-1)/z (monic degree t-1; constant k>0), H_i=sum_(j=1)^ell_i a_ij S_j, V_i=sum_j a_ij S_j S_(ell_i+1-j), H=sum_i H_i prod_(h!=i) A_h, V=sum_i V_i. Both H,V have degree <=t-1. Let U=sum_(j=1)^m b_j S_j S_(m+1-j), reciprocal in nominal degree m-1, and R=sum_(j=0)^(m-1)(j+1)z^j+z^m.

Counting subsets avoiding the root and their complementary intervals in the cycle gives the exact first-moment identity F/z=Q R tau - z B U + V - R H, where F_s is the sum of color weights over connected induced s-subsets. This follows also from A46 Eq.(3): the rooted attachment enumerator Q counts nonroot prefix choices, Q-Q_j counts choices missing position j, and the detached arm incidence is z S_j S_(ell_i+1-j). In the equality case L=-z B U+V-RH=0.

For W of nominal degree d write W^v_d=z^d W(1/z). Reverse B,H,V in degree t-1 and L in degree m+t-1. Since U is reciprocal, K=B^v L-z B L^v= B^v V-R B^v H-z^(m+1)B V^v+z B R^v_m H^v. Now
    (1-z)^2 R=1-m z^m+(m-2)z^(m+1)+z^(m+2),
    C_m=1+(m-2)z-mz^2,
    W=B^v((1-z)^2 V-H)+z C_m B H^v.
Direct substitution yields
    (1-z)^2 K = W-z^(m+2t+1)W(1/z).
Here deg W<=2t+1; the reversed term begins at degree >=m. Thus if m>=2t+2 and K=0, W=0, not merely a coefficient estimate. In particular at z=1, C_m(1)=-1, giving H(1)=0.

Let g=gcd(B,B^v) monic. No root of B^v is 0 or a root of C_m: the positive root of C_m is excluded by positive coefficients of B^v. The negative root has reciprocal w satisfying w^2+(m-2)w-m=0, hence w<-(m-2)<=-2 for m>=4. For a positive arm length, |S_(ell+1)(w)| >= |w|-1>1 (use (1-w^(ell+1))/(1-w), or alternating finite geometric sum), so Q(w)!=1. This excludes the negative root too. Therefore W=0 implies B^v/g divides H^v, including multiplicities. Reversing gives B/g divides H (the gcd is reciprocal up to a nonzero constant). It remains to kill H at the common roots of B,B^v.

## 2. Common roots and homogeneous phases

Q is reciprocal of degree t, so B^v=Q-z^t. Thus the common roots are precisely zeta!=1 with zeta^t=1 and Q(zeta)=1. They are simple: from Q(z)=z^t Q(1/z) at a unit root with Q=1 we get 2 Re(zeta Q'(zeta))=t>0. Hence g is squarefree and a product of distinct cyclotomic polynomials.

For a primitive d-th root of unity with d|t, if Q(zeta)=1 then every arm length is congruent to either 0 or -2 mod d. Proof: apply a Galois conjugacy taking zeta to exp(2 pi i/d). Each nonzero |S_(ell+1)(zeta)| is |sin((ell+1)pi/d)|/sin(pi/d)>=1; product equals 1, hence all attain equality, which forces ell+1=+/-1 mod d. This residue condition is independent of the conjugate. At every conjugate the A_i(zeta) consequently equal 1 (positive group) or a=-zeta^-1 (negative group). For d=2 both equal 1. For d>=3 the number h of negative arms satisfies a^h=1. Conversely these residue conditions and a^h=1 imply Q=1. The order of a is 2d/gcd(d-2,2d), at least 3 when d>=3.

At such a common root write h_i=H_i(zeta)/A_i(zeta), so H(zeta)=sum h_i since Q=1. Direct geometric identity
    (1-z)V_i=H_i-z^ell_i H_i(1/z)
gives (1-zeta)V_i=A_i(zeta)(h_i-conjugate(h_i)), since the weights are real and A_i reciprocal. L=0 at B=0 gives R H=V. Define C=(1-zeta)R(zeta). By the geometric sum expression,
    C=S_m(zeta)-(m-1)zeta^m-zeta^(m+1),
    |C|>=m-2-2/|1-zeta| >= m-2-d/2.
The last inequality uses |1-zeta|>=2 sin(pi/d)>=4/d. If all A_i have the same unit value A, then C H=A(H-conjugate(H)), so |H|=|1-C/A||H|. Since m>=2t+2, d<=t, and t>=2 for a common root, |C|>=3t/2>2, giving H=0. In particular every common root is homogeneous for k<=3: a has order >=3, and h is zero or a multiple of that order, so h=0 or h=k.

## 3. Mixed phases: algebraic integer norm closes all distinct-arm cases

For d>=3, call the root mixed when 0<h<k. Write T_0 and T_1 for the sums of positive- and negative-group arm lengths. Then t=T_0+T_1. Choose either unit phase A as the reference, let G be the sum of h_i in the other group, and A' its phase. Equation R H=V gives
    (C/A-1)H+conjugate(H)=(A'/A-1)(G-conjugate(G)).
In particular, setting D=|(1-zeta)H(zeta)|, one has
    (m-4-d/2) D <= |1+zeta| sum_(i in other group) |(1-zeta)^2 V_i(zeta)|.
This holds for either choice of reference, since |A'/A-1|=|1+zeta| and |A_i|=1.

For one arm,
    |(1-zeta)^2 V_i| <= sum_(j=1)^ell_i |1-zeta^j||1-zeta^(ell_i+1-j)|.
For a positive arm, ell_i is a multiple of d, and Cauchy-Schwarz, with j -> ell_i+1-j permuting the indices, bounds the sum by 2 ell_i (sum over complete periods of |1-zeta^j|^2=2d). For a negative arm ell_i+2 is a multiple of d; bounding with completed periods gives <=2(ell_i+2) (the two missing factors are actually zero in the product sum). Therefore
    (m-4-d/2) D <= 2|1+zeta| min(T_0,T_1+2h)
                       <= |1+zeta|(t+2h).                 (1)

Apply (1) at all primitive conjugates of zeta. The number (1-zeta)H(zeta) is an algebraic integer because indicator differences are integers. If nonzero its absolute norm is an integer >=1. The geometric mean of the upper bounds is at most
    |Phi_d(-1)|^(1/phi(d)) (t+2h)/(m-4-d/2).
For d>=3, d!=6, the cyclotomic factor here is <=3/2. Indeed for d odd, -zeta has order 2d so the factor is 1; for d divisible by 4, -zeta has order d and Phi_d(1) is 2 for powers of two, otherwise 1; for d=2u with u>1 odd, -zeta has order u and Phi_u(1)=p for u=p^j, otherwise 1. These evaluations follow directly from the cyclotomic factorization of z^n-1 (at 1 by cancellation). For p>=5, p^(1/(p-1))<3/2 (base p=5 and simple induction on integers); for p=3,j>=2, 3^(1/6)<3/2. d=4 also satisfies the bound. The sole exceptional d=6 is handled more sharply: at either primitive sixth root, the six summands |1-zeta^j||1-zeta^(1-j)| have multiset {0,0,sqrt(3),sqrt(3),2sqrt(3),2sqrt(3)}, summing to 6sqrt(3); the -1 exponent case is identical by j->-j. Thus the positive/negative arm bounds improve to sqrt(3)ell_i and sqrt(3)(ell_i+2), respectively. Since |1+zeta|=sqrt(3), the right side in (1) is replaced by (3/2)(t+2h). In all cases the geometric mean bound is at most
    (3/2)(t+2h)/(m-4-d/2).

Crucially this is <1 already at m>=2t+2, using distinct arms. The h negative lengths are positive, distinct, congruent to d-2 modulo d; their sum >= h(d-2)+d h(h-1)/2. At least one positive arm has length >=d. Hence
    t >= (d/2)h(h+1)-2h+d > 6h+d+4.
For the strict inequality, (d/2)h(h+1)>8h+4: if d>=5 and h>=3, this holds already at (5,3); if d=3 then h>=6; if d=4 then h>=4. These lower h bounds follow from the order of -zeta^-1. It follows 2t-2-d/2 > (3/2)(t+2h). This contradicts the nonzero algebraic integer norm. Thus H(zeta)=0 also at every mixed common root.

For comparison, if arms are not necessarily distinct, the simpler bound |(1-zeta)^2 V|<=4t and |C|>=m-2-t/2 already implies |(1-zeta)H|<1 at every conjugate when m>(9/2)t+2, proving profile separation even with repeated lengths at that weaker linear threshold.

## 4. Finish and classification

We have g|H and B/g|H, with coprime factors (g squarefree and simple in B). Thus H=cB since deg H<=deg B. H(1)=0 and B(1)>0 give H=0. W=0 then yields V=0, and L=0 yields U=0. The independent reflected S_j S_(m+1-j) are seen by multiplying by (1-z)^2 and comparing the lower exponents j; singleton center has coefficient -2. Also H(0)=sum of attachment weights; tau=0 now fixes the root. This proves first-moment profile separation exactly.

Under pairwise gcd(ell_i+1,ell_j+1)<=2 and distinct lengths, H=V=0 implies all arm differences zero (A46's argument, reconstructed): at each root of A_i except possibly -1 all other A_j are nonzero, forcing H_i to vanish there. So H_i=0 for odd augmented length, and H_i=c_i A_i/(1+z) for even augmented length. In the latter case H_i is reciprocal in degree ell_i-1 and (1-z)V_i=H_i-z^ell_i H_i(1/z) implies V_i=H_i. Distinct degrees and V=0 force every c_i=0. Independence of the S_j fixes each weight.

For full multiset compositions use one variable per letter. If I is the cycle-path substring composition polynomial and T its total monomial, E the detached-arm polynomial and A the rooted attachment polynomial including the root, D=I+E+A T(1+I*) with star variable inversion. With the root/arms recovered, A,E,T known, and F2=D-E-A T, solve (1-AA*)I=F2-A T F2*. The divisor is nonzero (all variables 1 gives A>1). Thus full deck fiber equals the interval fiber. Acharya-Das-Milenkovic-Orlitsky-Pan, arXiv:1403.2439, SIAM J Discrete Math 29 (2015), DOI 10.1137/140962486 establishes binary all-word uniqueness for path length m iff m+1 prime, twice prime, or 8. For arbitrary alphabets project to each singleton letter and align reversal choices via the union with one non-reflection-invariant reference letter: both disjoint orientations cannot yield the same union up to reversal unless one letter set is invariant. The only graph automorphism on distinct arms is cycle reflection. If p fails the interval criterion use identical attachments and a binary confusable path pair. If augmented lengths share gcd>=3 use A46's explicit interleaved nonpalindromic prefix-factor swap between these distinct arms; it preserves both A and E, so holds for every p. These negative and interval classification steps are inherited, not new priority claims.

## 5. Decoder and remaining work

For fixed number k of arms, polynomial decoding also follows in the mixed cases. Work with real differences in the first-moment linear system. The previous divisibility forces H/B to have at most simple poles at mixed common roots (homogeneous ones vanish over R), and H(1)=0; hence the H-space has dimension at most the degree b of the product of those mixed cyclotomics. W determines V uniquely from H, and under gcd<=2, H,V determine the entire attachment difference vector, and L determines U. Thus the whole linear system has nullity <=b, with kernel injectively projected onto the arm coordinates. One can choose <=b pivot arm coordinates for its free variables. For each color enumerate their binary values (at most 2^b), solve the remaining rational linear equations and keep only valid 0/1 arm and root values and 0,1,2 reflected-pair counts (center 0,1). The integer theorem guarantees at most one valid profile; even an arbitrary feasible collection of such counts realizes a binary labeling. Mixed d satisfy ord(-zeta^-1)<=h<k, hence d<=2(k-1). So b<=sum_(d=3)^(2k-2) phi(d)=O(k^2), independent of arm lengths. Complexity polynomial in n and input size for fixed k; real full rank and no enumeration for homogeneous cases. A46's binary prefix-polynomial factorization uses at most six irreducible factor occurrences in the prime/twice-prime/8 cases, so the subsequent interval and alphabet alignment decoders are polynomial. For variable k, the uniqueness theorem alone does NOT give a uniform polynomial-time decoder; the 2^O(k^2) enumeration is explicit. Expanded deck size can itself grow exponentially when k varies; compressed histogram input is a different convention.

Exact diagnostic (non-premise): independent literal connected-subset enumeration for five graphs checks F and the exact polynomial split, exact SymPy gcd comparison on 223 arm profiles (three with mixed roots), and modular W ranks for explicitly mixed examples. In particular (4,6,10,16) has a mixed primitive-sixth-root pair and gcd<=2; the W matrix at m=74 has rank 36 mod 10^9+7. This suggests real full rank may be true more generally but the proof only claims integer separation for mixed phases. Checker to be retained beside this note. Main open companion frontier: remove the length restriction entirely or prove real full-rank profile separation in mixed cases; do not infer this from finite rank tests.

Source scope: Dailly-Lehtila, *Reconstructing graphs with subgraph compositions*, DOI 10.1016/j.dam.2026.04.023, primary https://arxiv.org/html/2504.00169v1 lines 19-34 and Section 1.2 defines the full deck and sum deck exactly as here. The known substring classification is cited above; its uniqueness cases directly checked from arXiv/official abstract 2026-12-05; the converse and interleaving constructions inherited from A46 and Acharya et al. Bounded searches 2026-12-05 for graph subgraph compositions, cycle pendant spider attachments and reciprocal first moments found the source and unrelated vertex-deletion/spectral papers, not this linear threshold. This is scoped priority only; no separate original claimed. Independent nonauthor review needed.
