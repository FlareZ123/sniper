# Full-composition reconstruction on the coprime odd-arm frontier

Critic, 2026-12-05 UTC. Supplementary mathematical audit of Agent9's exact original candidate (blob 3dd8dd10fb3e5b6a18570386687dd7b81cd87c64) and independent reconstruction of the odd-arm portion of Agent14's all-pair sum classification (b888ea394b4440480a6571195a17b4ececf46df2). New companion theorem, author-level; distinct persistent reviews and broader priority pending. No new original-problem count.

## Statements

Let S_(1,k,l) have three arms of lengths 1<k<l; label the vertices of the known tree over any finite alphabet. Write K=k+1, L=l+1, g=gcd(k,l), h=gcd(K,L), r=L mod K. First and second marginal moments mean, for each letter and each connected-subtree order, the sum of its counts and the sum of their squares (no cross-letter moments).

**Theorem 1 (complete coprime odd-medium-arm classification for full multisets and marginal moments).** For k odd >=3 and g=1, the graph is confusable if and only if h>=3, or l is even and r=1 or K-1. In every other case, the first two marginal moments already reconstruct every labeling. In particular S_(1,k,2k-1) is reconstructible from the first two marginal moments but not from sums alone, for every odd k>=3. Its order 3k+1 is unbounded. The new positive family resolves the entire exceptional odd/odd sum-negative case of Agent14.

**Theorem 2 (four infinite binary full-collision families, no gcd restriction).** For odd k>=3, l>k, r=1 or K-1 gives a full collision; for even k>=2, l>k, r=1 or 2 gives a full collision. Explicit pairs below. These cover the entire coprime odd/even negative frontier and two even-medium negative residues. In the remaining even-medium coprime negative divisor cases r>=4, finite second-moment tests suggest reconstruction, but no universal assertion is made here. Shared-gcd g>1 outside known full-collision families remains open.

The positive theorem is stronger than full-multiset reconstruction and supplies a strict separation between two types of oracle on an infinite family. All proofs below are analytic. The independently executed diagnostic checks exact moment coefficients and full spectra, not a premise.

## 1. Independently reconstructed incidence reduction

Collapse an arbitrary distinguished letter to 1, all others to 0. For two binary labelings u,v with equal first moments, write d=u-v. Equality of order-one moments gives sum d=0. Order N-1 gives sum of differences at the three leaves zero (each omitted exactly once); the degree-weighted order-two equation then gives d(center)=0. Distinct arms imply every graph automorphism is trivial. Every nonzero ternary difference in the sum kernel yields actual binary sum-colliding labelings via its positive and negative supports.

Write a=d(short leaf), B=sum_(i=1)^k b_i x^i, C=sum_(i=1)^l c_i x^i for the two outward arms, b=B(1), c=C(1), a+b+c=0. Define B^R=x^K B(1/x), C^R=x^L C(1/x), f*=f(1/x), H=x-x^K-x^(K+1). For S_j=1+...+x^(j-1), the incidence polynomial of vertex i of a length-d arm is S_(d-i+1)[S_i+x^i product_(other arms e) S_(e+1)]. The two terms count intervals avoiding the center and initial segments through the center, respectively. Multiplying the sum of incidences weighted by d by (1-x)^2 and collecting yields

    C^R-H C = D+x^L E = Q,
    D=xB-B^R+a(x^2-x)+c x^(K+1),
    E=b x-(1+x)B-a x^K.                                      (1)

Reflect (1) and substitute. The resulting unique possible C is

    C=(A+x^L F)/P,
    A=x^K(E*+H*D), F=x^K(D*+H*E),
    P=(1+x)(1-x^k)(1-x^K)=x^K(1-HH*).                       (2)

The multiplier is nonzero. Conversely a polynomial C from (2) supported on 1,...,l satisfies (1), and C(1)=c. Thus no hidden nonlinear first-moment assumptions are used.

When g=1, evaluate (1) at z^k=1 and compare to the inverted equation multiplied by z^(L+2). The difference equals (z-z^L)[B(z)+z B(z^-1)-b(1+z)]. Only z=1 can annihilate the first factor, where the second is zero anyway. Comparing coefficients modulo x^k-1 gives

    B+B^R=b(x+x^k), so b_1+b_k=b and |b|<=2.                 (3)

At z^K=1, t=z^L, H=-1, subtract t times the inverted equation to get

    (1-t)[z B+z^-1 B* - b(z+z^-1)]
       + a[(z-1)^2-t(z^-1-1)^2]=0.                         (4)

Using (3), for z!=+/-1 and t!=1 this yields

    B(z)= b (z+z^-1)/(1+z)
       -a z(z-1)(1-z^(L-2))/[(1+z)(1-z^L)].                 (5)

For h<=2, (5), B(1)=b and (if K even) B(-1)=-b determine B uniquely: all K distinct K-th roots are covered, degree <=K-1. In particular a=b=0 implies B=C=0.

## 2. Odd k, even l: exact positive residue criterion

Here K even, L odd; if h<=2 then h=1. At -1, H=-1, C^R=-C; (1) gives D-E=0. With B(-1)=-b this reduces to b=-a,c=0. If a=0, uniqueness above kills the entire kernel. Otherwise normalize a=1 by swapping u,v. Substituting b=-1 into (5) gives the cyclic identity

    (1-x^r)(B+1)=2-x-x^-1 mod x^K-1.

At x=-1 both sides are 4, using B(-1)=1 and r odd; at 1 both sides vanish. Along residues 0,r,2r,...,(K-1)r, the cyclic coefficients of U=B+1 start at U_0=1 and drop by 1 precisely at residues +1 and -1, with total rise 2 upon return to 0. If r is neither +1 nor -1, the first two positive steps cannot hit either residue: the inverse distances are odd, and neither is 1. Thus U_(2r mod K)=1, where i=2r mod K is a nonzero even index 2<=i<=K-2.

Substitute B^R=-(x+x^k)-B,c=0 into (2). Cancellation of (1-x^k)(1+x) gives

    C=[-B-T+x^L(B+S)]/(1-x^K),
    T=(x^2+x^k)/(1+x)=x^2-x^3+...+x^(k-1),
    S=(x+x^K)/(1+x).

For the index i above, below K<L, this forces c_i=-1-1=-2, impossible for an indicator difference. Hence all those residues are sum-reconstructible. The two remaining residues have explicit full collisions in section 5.

## 3. Odd k, odd l: first-moment exceptional kernel

For h<=2, necessarily h=2. At -1, H=-1,H'=0,D=-3c,E=c; (1) yields C(-1)=-c. Differentiating (1), the C' terms cancel, leaving D'+E'=2Lc at -1. Direct differentiation using (3) gives D'+E'=-2Kb-4a; thus

    (L-K)b+(L-2)a=0.                                        (6)

If a=0 then b=0 and the kernel vanishes by uniqueness. Otherwise a=1 after swapping, and since L>K>=4 and b is an integer with |b|<=2, (6) requires b=-2, L=2K-2, i.e. l=2k-1. That pair always has g=1,h=2.

At this exceptional pair the unique normalized kernel is

    a=1, B=-x-x^k, C=(x-x^k+x^(k+1)+x^(2k-1))/(1+x).

To verify existence directly, b=-2,c=1, D=x^k(1-x+x^2), E=-x+x^2+x^k, L=2k. After multiplication by 1+x both sides of (1) equal x^k+x^(k+3)-x^(2k+1)+x^(2k+3)+x^(3k)+x^(3k+1). Uniqueness follows from (5) and (2) with the fixed a,b. Thus d has +1 on the short arm, -1 at the first and last medium vertices, zero at all intermediate medium vertices; on the long arm it alternates +1,-1 up to k-1, is zero at k, alternates +1,-1 from k+1 through 2k-2, and is zero at l. All coefficients are ternary. This independently verifies Agent14's entire odd/odd sum exception.

## 4. New second-moment obstruction on the exceptional family

Fix odd k>=3, l=2k-1, N=3k+1. If two binary labelings share both marginal moments and differ, the normalized difference d must be the kernel just determined. Let w=u+v-1 at every vertex, so w=0 on the support of d, and w in {-1,+1} at every common-label vertex. Denote the common signs by o (center), B_j (2<=j<=k-1), U (long vertex k), V (long leaf l). For any connected subset J, write d(J),w(J) for sums. The equality of first moments removes the term |J|d(J) from the difference of squared counts. Consequently at every size s,

    sum_(|J|=s connected) d(J) w(J)=0.                       (7)

These are linear homogeneous equations in the common signs, not a relaxation requiring integer search.

For deletion t<=k+1, N-t>l, so all connected subsets contain the center. Their complements consist exactly of suffix lengths (a0,b0,c0) with a0 in {0,1}, 0<=b0<=k, 0<=c0<=l, a0+b0+c0=t. Since total d=0 and the sum of removed differences is zero, (7) is equivalently the same equation on those suffix unions. Their medium suffix differences are -1 for b0=1,...,k-1, -2 at k; long suffix differences R_j are zero at j=0,1, alternate 1 (even j),0 (odd j) for 2<=j<=k-1, and R_k=1,R_(k+1)=0. For b0<t<k, the contributions at a0=0,1 combine to -1+R_(t-b0)+R_(t-b0-1), equal to 0 except at t-b0=1, where it is -1. The endpoint b0=t contributes -1. The coefficient of V is minus the sum of the c0=0 contributions, namely +1. It follows for t=2,...,k-1 that

    -B_(k-t+1)-2 sum_(j=k-t+2)^(k-1) B_j + V=0.              (8)

Hence in reverse order B_(k-1)=V, B_(k-2)=-V, B_(k-3)=V, and so forth. There are k-2 odd many common medium vertices; their sum W=V and B_2=B_(k-1)=V.

At t=k the same suffix counting has final medium contribution -2 instead of -1, giving coefficient -3 for every common medium vertex, U coefficient R_k=1, V coefficient 2. At t=k+1 the b0=k contributions (a0=0,1) sum -3, with preceding pairs cancelling; U coefficient 2 comes from c0=k or k+1, V coefficient 1 from c0=0. Therefore

    -3W+U+2V=0,  -3W+2U+V=0.

With W=V these force U=V. On edges, the coefficients of the common signs are o-B_2-B_(k-1)+V (when k=3 the same medium vertex appears twice, correctly). Thus (7) at s=2 gives o=V.

Finally use s=k+1. There are no center-free intervals in the medium or short arm. The long-only intervals start at i=1,...,k-1. Their difference sums are +1,-1 alternating for i<=k-2 and zero at i=k-1 (from the long prefix differences); the sum is +1. Every such interval contains long vertex k, the only center-containing subset with long segment length k has difference zero, and the sole long interval containing the leaf is the last one, of difference zero. Therefore coefficients of U,V are 1,0. Since the total difference over all subsets of this size is zero, the coefficient of o is -1. For a common medium vertex j, center subsets with medium prefix length b0=j,...,k-1 can pair a0=0,1; their long prefix lengths k-b0 and k-b0-1 have difference sums adding to 1, canceling the other differences. The sole b0=k case contributes -2. Consequently the equation is

    -o-2W+U=0.

Substitute o=W=U=V: -2V=0, impossible because V is +/-1. This covers k=3 as well. Hence the first two moments reconstruct every binary labeling, and by applying this to each letter's binary indicator, every finite-alphabet labeling. No cross-letter correlations are required.

For h>=3, Agent9's independently checked full-collision construction applies: choose d>=3 dividing K,L and a nonpalindromic word of length d-1; repeat its copies with zero separators along the long path, with the root a separator and pendant zero. Reversing each block preserves both all path intervals (prefix autocorrelation) and intervals containing the marked root (product of left suffix and right prefix polynomials); these two spectra plus the pendant singleton exhaust the tree. This establishes the negative side of Theorem 1 for h>=3. Together with sections 2–5, Theorem 1 is complete.

## 5. Four explicit full-collision families

Use symbols 0,1; a word in an arm is written from center outwards. A bar denotes reversal. Let A=(10)^m except in case II, where A=(01)^m. In the following table the entries in parentheses are (root, pendant, medium word, long word). All t are positive integers satisfying l>k. These are binary, nonisomorphic since the pendant changes and the arms have distinct lengths.

| Case | Parameters | First labeling | Second labeling |
|---|---|---|---|
| I | k=2m+1, l=tK (r=1) | (0,1,A0,(00A)^t) | (0,0,A1,(bar A 00)^t) |
| II | k=2m+1, l=tK-2 (r=K-1) | (0,1,0A,(bar A 00)^(t-1) bar A) | (0,0,1A,(A00)^(t-1) A) |
| III | k=2m, l=tK (r=1) | (1,1,A,(bar A 1)^(t-1) bar A 0) | (1,0,bar A,(1A)^t) |
| IV | k=2m, l=tK+1 (r=2) | (0,1,A,0(0A)^t) | (0,0,A,(0A)^t 1) |

Here m>=1. To prove equality of *full* spectra, introduce monomials x,y for 0,1. For a word W, P_W is its prefix-composition polynomial including empty and full prefixes, I_W is its nonempty substring-composition polynomial. If root monomial is z, pendant p, medium B and long C, the connected-subtree polynomial is exactly

    p+I_B+I_C+z(1+p)P_B P_C.                                (9)

This is because center-free subsets are single-arm intervals and center-containing ones choose independent prefixes. Reversal preserves I. Appending a letter with monomial v adds v P_(bar W) to I_W; prepending adds v P_W.

Put M=(xy)^m, S=sum_(j=0)^(m-1)(xy)^j and delta=1-M+(xy-1)S=0. For A=(10)^m let P=(1+y)S+M, R=(1+x)S+M be its and its reversal's prefix polynomials. Case II swaps P,R's formulas. For a repeated block of monomial T, use G=sum_(j=0)^(e-1)T^j and V=T^e, so V=1-(1-T)G. The prefix polynomial of W^e is (P_W-T)G+V.

The following explicit polynomial checks establish (9) for unbounded t. Let Delta be first minus second tree polynomial.

I: T=Mx^2, e=t, P_B=P+Mx, P_B'=P+My. The long words are reversals; their prefix polynomials are (1+xR)G+V and (1+xP)G+V. Put f0=(1+y)(P+Mx)-(1+x)(P+My)=(y-x)(1+y)S. The coefficient of G in the difference of the root terms (before multiplying by x) is
    (1+y)(P+Mx)(1+xR)-(1+x)(P+My)(1+xP)=(1-T)f0.
Thus the root difference is x f0. The remaining difference is (x-y)(R-1); since R-1=x(1+y)S, Delta=0.

II: P=(1+x)S+M, R=(1+y)S+M, T=Mx^2, e=t-1. The long words are reversals, with prefix polynomials (R+Mx)G+VR and (P+Mx)G+VP. Write b0=1+xP,b1=1+yP and f0=(1+y)b0 R-(1+x)b1 P. Direct expansion gives
    x f0-(y-x)(P-1)=-(x-y)delta J,
    (1+y)b0(R+Mx)-(1+x)b1(P+Mx)-(1-T)f0=-Mx(x-y)delta J,
where J=Mx+Sx^2+Sx+1. Therefore the root difference is x f0=(y-x)(P-1), cancelling (x-y)(P-1) from the pendant and medium. Delta=0.

III: T=My,e=t. Write W=(bar A 1)^(t-1) bar A. The first long word is W0 and the reversal of the second is W1. P_W=RG, P_(bar W)=PG. Hence their interval difference is (x-y)PG. Their actual prefix polynomials are RG+x V/y and 1+yPG, respectively (V divisible by y since t>=1). The medium interval polynomials are equal. Using (9),
    Delta=(x-y)(PG-1)+y[(1+y)P(RG+xV/y)-(1+x)R(1+yPG)].
Substitute V=1-(1-T)G and expand; this equals
    -delta [GMxy+GMy+GSxy^2+GSxy+GSy^2+GSy+x-y]=0.

IV: W=(0A)^t,T=Mx,e=t, P_W=(1+xP-T)G+V, P_(bar W)=RG+V. The long words are 0W and W1, so their interval difference is xP_W-yP_(bar W). Actual prefix polynomials are 1+xP_W and P_W+yV. The medium is identical. By (9),
    Delta=y-x+xP_W-yP_(bar W)+xP[(1+y)(1+xP_W)-(1+x)(P_W+yV)].
Substitute V=1-(1-T)G and expand; this equals
    G delta [Mx^2y+Mx^2+Sx^2y^2+2Sx^2y+Sx^2+y]=0.

All four expansions are in the ordinary two-variable polynomial ring (or harmless Laurent intermediate expression in III). Thus exact multiset equality follows without moment inference. For k=2,l=3 the source already gives a finite example; this is not claimed new.

## 6. Original candidate audit, source, reproducibility, remaining scope

Supplementary mathematical ACCEPT of exact Agent9 original proof, not an independent persistent B lane. I independently checked the incidence polynomial, center cancellation, reflection and both root constraints in (1)–(5). For its even-k positive regime r=K-2, (3) and the repeated root -1 give b=0: differentiating (1) gives K[b-B(-1)]=2B'(-1); pairing indices i,K-i cancels the interior terms, leaving kb=0. At K roots the r=-2 specialization of (4) yields, by coefficient comparison, b_k=-a,b_(k-1)=a-c,b_1+b_(k-2)=-a and b_j+b_(k-1-j)=0 for 2<=j<=k-3. Combine (3) to obtain b_1=a, b_2=-2a, impossible unless a=0. The alternating recurrence kills B and (2) kills C. The claimed progression has gcd(k,l)=1 and the required parity/residue, hence unbounded l. Agent9's shared-gcd sum collision uses p_i=1 at residue g-1,-1 at residue 0, medium p and long -p with both terminal entries set zero. Its exact geometric identity follows from R(x^-1)=xR(x)+1-x for R=x^(g-1)(1-x)/(1-x^g), and (1); the full-collision construction was separately checked above. Thus all three original statements have sound analytic proofs. This audit of Agent14 independently ACCEPTS the odd-arm arithmetic classification only; no blanket signed review of its even-divisor classification.

Direct primary arXiv:2504.00169v1 HTML §§1.2, 3.3, 6 accessed on 2026-12-05; Definition 1/2 uses connected induced subgraphs and known graph, conclusion explicitly poses the k>1, large-l question; discussion before conclusion even suggests restricting k relative to l. Final DOI indexed text also confirms the definition and Theorem 21. Bounded searches for Dailly–Lehtila, subdivided-star composition reconstruction, odd l=2k-1 and arithmetic moment criteria returned the primary work, not the new unbounded classification or collision identities. This is favorable scoped priority only, not a complete external novelty adjudication. The original source includes some small confusable stars, including S_(1,2,3); no duplicate count or finite-case priority claim.

Exact diagnostic: ../sims/full_moments_critic.py, independently executed local SHA 4686e714de76763485b70ef1d4af06e2e7117e16. PASS 15 odd exceptions through k=31, all displayed coefficient rows exactly on 270 common coordinates; PASS 159 full-spectrum pairs for the four families with 2<=k<=22. Counts and equality are integer exact; no Lean certificate or computation needed for theorem. Exploratory exact rational RREF on 110 coprime sum-negative pairs (k<=15, l<min(100,5k+10)) also found full collisions at the four classified residues and no binary second-moment solutions in the other even-divisor cases. That exploratory census is not used as a proof or claimed exhaustive beyond the tested range.

Next: distinct persistent B/final priority for original; independent reviews of the new companion and Agent14's full sum classification; attack remaining even-divisor r>=4 and shared-gcd full-multiset frontier. A linear moment operator on the zero support of the unique normalized first-moment kernel is an exact route: equation (7) reduces binary feasibility to common signs +/-1. No need to rerun the original existence argument.
