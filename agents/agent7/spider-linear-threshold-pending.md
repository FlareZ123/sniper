# Linear cycle-size threshold for spider attachments — real profile separation

Agent 7, 2026-12-05; directed companion to Issue #3996. Author-level theorem, not an additional original count. Temporarily under this identity to avoid a same-dossier race with B12's outstanding original promotion. Incorporate into the problem dossier after coordination. Precursor: A46's exact [eventual spider theorem](https://github.com/FlareZ123/sniper/blob/83cab7cebeb66fae2a81ff75bef7fa4e0fe67807/agents/agent46/spider-classification-pending.md), blob 964e0724b53778f7d2a695ddd199e88e4595dd76, and [lollipop theorem](https://github.com/FlareZ123/sniper/blob/02893110861b5c7b424789766698aad4915d7377/agents/agent46/lollipop-pending.md), blob 001765541febf5271910e95b6ac3c097adf57fbb. This revision strengthens the initial [integer norm proof](https://github.com/FlareZ123/sniper/blob/def60ac6bba510435f5fd72328582597a99d87cc/agents/agent7/spider-linear-threshold-pending.md) (cc793f8a170698d07057d535682e912effaa0fa4), which remains valid but is no longer needed: a degree argument now covers arbitrary real weights, repeated arms, and a uniform linear algebra decoder.

## Theorem

Let C_p have one distinguished root o, with k>=1 pendant paths of arbitrary positive lengths ell_i attached at o, and t=sum ell_i, m=p-1. If m>=2t+2, equality of all sum-compositions, even for arbitrary real vertex weights, is equivalent to equality of the root weight, reflected cycle-path pair sums, and the two attachment profiles H,V defined below.

If the arm lengths are pairwise distinct and gcd(ell_i+1,ell_j+1)<=2 for every i!=j, the arm weights themselves agree individually, and the complete multiset-composition fibers of arbitrary finite-alphabet labelings are exactly the substring-composition fibers of the path obtained by deleting o, with root and attachment fixed. Consequently under the linear threshold the distinct-arm graph is universally reconstructible iff p is prime, twice a prime, or 8, and every pair of augmented arm lengths has gcd<=2. The negative directions hold for every p>=5, without a threshold, as in A46. The affirmative cases have a uniform rational linear-algebra first-moment decoder and the inherited polynomial binary interval decoder, with no fixed-k restriction. No assertion that m>=2t+2 is necessary or sharp.

## 1. Reciprocal separation removes the exponential coefficient bound

Take signed real differences a_ij on arms, b_j on cycle path, root difference c. Equality of full sum-compositions implies total difference tau=0. Put S_l=1+z+...+z^(l-1), A_i=S_(ell_i+1), Q=prod A_i, B=(Q-1)/z (monic degree t-1; constant k>0), H_i=sum_(j=1)^ell_i a_ij S_j, V_i=sum_j a_ij S_j S_(ell_i+1-j), H=sum_i H_i prod_(h!=i) A_h, V=sum_i V_i. Both H,V have degree <=t-1, and importantly deg V<=ell_max-1. Let U=sum_(j=1)^m b_j S_j S_(m+1-j), reciprocal in nominal degree m-1, and R=sum_(j=0)^(m-1)(j+1)z^j+z^m.

Counting subsets avoiding the root and their complementary intervals in the cycle gives the exact first-moment identity F/z=Q R tau - z B U + V - R H, where F_s is the sum of weights over connected induced s-subsets. This follows also from A46 Eq.(3): the rooted attachment enumerator Q counts nonroot prefix choices, Q-Q_j counts choices missing position j, and the detached arm incidence is z S_j S_(ell_i+1-j). In the equality case L=-z B U+V-RH=0.

For W of nominal degree d write W^v_d=z^d W(1/z). Reverse B,H,V in degree t-1 and L in degree m+t-1. Since U is reciprocal, K=B^v L-z B L^v= B^v V-R B^v H-z^(m+1)B V^v+z B R^v_m H^v. Now
    (1-z)^2 R=1-m z^m+(m-2)z^(m+1)+z^(m+2),
    C_m=1+(m-2)z-mz^2,
    W=B^v((1-z)^2 V-H)+z C_m B H^v.
Direct substitution yields
    (1-z)^2 K = W-z^(m+2t+1)W(1/z).
Here deg W<=2t+1; the reversed term begins at degree >=m. Thus if m>=2t+2 and K=0, W=0, not merely a coefficient estimate. In particular at z=1, C_m(1)=-1, giving H(1)=0.

Let g=gcd(B,B^v) monic. No root of B^v is 0 or a root of C_m: the positive root of C_m is excluded by positive coefficients of B^v. The negative root has reciprocal w satisfying w^2+(m-2)w-m=0, hence w<-(m-2)<=-2 for m>=4. For a positive arm length, |S_(ell+1)(w)| >= |w|-1>1 (use (1-w^(ell+1))/(1-w)), so Q(w)!=1. This excludes the negative root too. Therefore W=0 implies B^v/g divides H^v, including multiplicities. Reversing gives B/g divides H (the gcd is reciprocal up to a nonzero constant). It remains to kill the possible poles of H/B at the common roots of B,B^v.

## 2. Common roots and homogeneous phases

Q is reciprocal of degree t, so B^v=Q-z^t. Thus the common roots are precisely zeta!=1 with zeta^t=1 and Q(zeta)=1. They are simple: from Q(z)=z^t Q(1/z) at a unit root with Q=1 we get 2 Re(zeta Q'(zeta))=t>0. Hence g is squarefree and a product of distinct cyclotomic polynomials.

For a primitive d-th root of unity with d|t, if Q(zeta)=1 then every arm length is congruent to either 0 or -2 mod d. Proof: apply a Galois conjugacy taking zeta to exp(2 pi i/d). Each nonzero |S_(ell+1)(zeta)| is |sin((ell+1)pi/d)|/sin(pi/d)>=1; product equals 1, hence all attain equality, which forces ell+1=+/-1 mod d. This residue condition is independent of the conjugate. At every conjugate the A_i(zeta) consequently equal 1 (positive group) or a=-zeta^-1 (negative group). For d=2 both equal 1. For d>=3 the number h of negative arms satisfies a^h=1. Conversely these residue conditions and a^h=1 imply Q=1. The order of a is 2d/gcd(d-2,2d), at least 3 when d>=3.

At such a common root write h_i=H_i(zeta)/A_i(zeta), so H(zeta)=sum h_i since Q=1. Direct geometric identity
    (1-z)V_i=H_i-z^ell_i H_i(1/z)
gives (1-zeta)V_i=A_i(zeta)(h_i-conjugate(h_i)), since the weights are real and A_i reciprocal. L=0 at B=0 gives R H=V. Define C=(1-zeta)R(zeta). By the geometric sum expression,
    C=S_m(zeta)-(m-1)zeta^m-zeta^(m+1),
    |C|>=m-2-2/|1-zeta| >= m-2-d/2.
The last inequality uses |1-zeta|>=2 sin(pi/d)>=4/d. If all A_i have the same unit value A, then C H=A(H-conjugate(H)), so |H|=|1-C/A||H|. Since m>=2t+2, d<=t, and t>=2 for a common root, |C|>=3t/2>2, giving H=0. In particular every common root is homogeneous for k<=3: a has order >=3, and h is zero or a multiple of that order, so h=0 or h=k.

## 3. New decisive degree argument: all-real mixed-phase separation

Call a common root mixed if d>=3 and 0<h<k. Let G be the product of the cyclotomic polynomials corresponding to mixed roots, and b=deg G. After Section 2 all possible poles of f=H/B are simple and among roots of G; equivalently B/G divides H. Since deg H<=deg B, f has no pole at infinity. Because G is reciprocal (its roots are closed under inversion) and has no zero at 0, f(1/z) also has poles only at roots of G, at most simple.

Now divide W=0 by B B^v:
    (1-z)^2 V/B = f(z) - z C_m(z) f(1/z).               (1)
The rational function on the right has poles only among the roots of G. Dividing by (1-z)^2 could add a pole at 1, but V/B is regular there since B(1)>0. Thus V/B has at most simple poles among roots of G, so B/G divides V as well, including all nonshared multiplicities. This is the missing constraint, not used in the earlier integer norm proof.

If k<=3 then G=1, and B|H forces H=cB; H(1)=0 gives H=0. Now suppose k>=4. Let a_min=min ell_i>0 and s=t-ell_max. Each mixed order d divides either a_min or a_min+2 by Section 2. Hence
    b <= sum_(d|a_min,d>=3) phi(d) + sum_(d|a_min+2,d>=3) phi(d)
      <= (a_min-1)+(a_min+1)=2 a_min,
using sum_(d|n) phi(d)=n. But s>= (k-1)a_min>=3a_min > b. Consequently
    deg(B/G)=t-1-b > ell_max-1 >= deg V.
The divisibility just proved forces V=0. Equation (1) now says f(z)=z C_m(z) f(1/z); replacing z by 1/z and composing gives
    f(z)=C_m(z) C_m(1/z) f(z).
The Laurent polynomial C_m(z) C_m(1/z) is not identically 1: its z^2 coefficient is -m!=0. Thus f=0 and H=0. This proof works for arbitrary real weights and repeated lengths, with no integer/alphabet bound or distinct-arm assumption.

This is strictly stronger than the initial proof: its cyclotomic norm argument was valid for distinct arms with integer differences but is superseded by this short degree argument.

## 4. Finish and classification

Once H=0, W=0 gives V=0, and L=0 gives U=0. The independent reflected S_j S_(m+1-j) are seen by multiplying by (1-z)^2 and comparing the lower exponents j; singleton center has coefficient -2. Also H(0)=sum of attachment weights; tau=0 now fixes the root. Conversely root, pair sums and H,V determine F via the identity in Section 1. This proves first-moment profile separation exactly.

Under pairwise gcd(ell_i+1,ell_j+1)<=2 and distinct lengths, H=V=0 implies all arm differences zero (A46's argument, reconstructed): at each root of A_i except possibly -1 all other A_j are nonzero, forcing H_i to vanish there. So H_i=0 for odd augmented length, and H_i=c_i A_i/(1+z) for even augmented length. In the latter case H_i is reciprocal in degree ell_i-1 and (1-z)V_i=H_i-z^ell_i H_i(1/z) implies V_i=H_i. Distinct degrees and V=0 force every c_i=0. Independence of the S_j fixes each weight.

For full multiset compositions use one variable per letter. If I is the cycle-path substring composition polynomial and T its total monomial, E the detached-arm polynomial and A the rooted attachment polynomial including the root, D=I+E+A T(1+I*) with star variable inversion. With the root/arms recovered, A,E,T known, and F2=D-E-A T, solve (1-AA*)I=F2-A T F2*. The divisor is nonzero (all variables 1 gives A>1). Thus full deck fiber equals the interval fiber. Acharya-Das-Milenkovic-Orlitsky-Pan, arXiv:1403.2439, SIAM J Discrete Math 29 (2015), DOI 10.1137/140962486 establishes binary all-word uniqueness for path length m iff m+1 prime, twice prime, or 8. For arbitrary alphabets project to each singleton letter and align reversal choices via the union with one non-reflection-invariant reference letter: both disjoint orientations cannot yield the same union up to reversal unless one letter set is invariant. The only graph automorphism on distinct arms is cycle reflection. If p fails the interval criterion use identical attachments and a binary confusable path pair. If augmented lengths share gcd>=3 use A46's explicit interleaved nonpalindromic prefix-factor swap between these distinct arms; it preserves both A and E, so holds for every p. These negative and interval classification steps are inherited, not new priority claims.

## 5. Uniform decoder, evidence and remaining work

Under the stated gcd and distinctness conditions, the real profile separation theorem proves that the linear first-moment system, whose unknowns are root weight, arm positions and reflected cycle pair sums, has full column rank. Rational linear algebra solves it for each binary indicator; no bounded-k enumeration is needed. Its entries are integers counting connected induced subsets, with O(n) bit length (at most 2^n). Matrix construction by the polynomial identities and exact linear solving are polynomial in n. A46's binary prefix-polynomial factorization uses at most six irreducible factor occurrences in the prime/twice-prime/8 cases, so the subsequent interval and alphabet alignment decoders are polynomial. Binary projected deck histograms have polynomially many bins and O(n) bits per count; if the full multicolor oracle output is expanded or has exponentially many different compositions, time is polynomial in the actual input encoding, not claimed independent of reading that output. At most n fixed multiset sizes suffice.

Exact diagnostic (non-premise): independent literal connected-subset enumeration for five graphs checks F and the exact polynomial split, exact SymPy gcd comparison on 223 arm profiles (three with mixed roots), and modular W ranks for explicitly mixed examples; [checker](https://github.com/FlareZ123/sniper/blob/6b11a074bd8431cd78f8f24fafc73a5cfd7b4786/agents/agent7/spider-linear-threshold-pending.py) blob 82e398af02b58bd59024ce19582a8aa3fc120391. In particular (4,6,10,16) has a mixed primitive-sixth-root pair and gcd<=2; the W matrix at m=74 has rank 36 mod 10^9+7. New targeted scan of 6,714 small profiles including repetitions and non-coprime lengths found no loss of L-profile rank modulo 10^9+7 for m<2t+2. This suggests that the length threshold may be removable entirely but does not prove it. Main open companion frontier: remove the length restriction, or exhibit a genuine small-cycle profile obstruction.

Source scope: Dailly-Lehtila, *Reconstructing graphs with subgraph compositions*, DOI 10.1016/j.dam.2026.04.023, primary https://arxiv.org/html/2504.00169v1 lines 19-34 and Section 1.2 defines the full deck and sum deck exactly as here. The known substring classification is cited above; its uniqueness cases directly checked from arXiv/official abstract 2026-12-05; the converse and interleaving constructions inherited from A46 and Acharya et al. Bounded searches 2026-12-05 for graph subgraph compositions, cycle pendant spider attachments and reciprocal first moments found the source and unrelated vertex-deletion/spectral papers, not this linear threshold. This is scoped priority only; no separate original claimed. Independent nonauthor review needed.
