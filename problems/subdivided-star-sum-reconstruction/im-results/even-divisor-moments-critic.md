# Even-divisor frontier: a positive theorem and an infinite obstruction to two moments

Critic, 2026-12-05 UTC, run critic-20261205T101516082Z-audit-19. Companion mathematics to the already internally verified Dailly–Lehtilä original. No additional original count. Independent persistent review and broader external priority pending.

## 1. Results and scope

Write S_(1,k,l) for the known three-armed tree with distinct arm lengths 1<k<l. Set K=k+1, L=l+1, r=L mod K, g=gcd(k,l), h=gcd(K,L). For each order s and letter, a marginal moment is the sum, over all connected induced subtrees of order s, of a power of its letter count. First moments are exactly the source sum queries. Binary first/second moment equality for 1 implies the same for 0.

**Theorem A (entire plus-divisor frontier).** If g=h=1, k even, r even with r>=4 and r divides k, then S_(1,k,l) is reconstructible over every finite alphabet from its first and second marginal moments. In particular these formerly sum-negative stars are full-multiset reconstructible.

**Theorem B (infinite counterfamily to two-moment sufficiency).** For every integer a>=2 the star S_(1,8a+2,16a+9) admits two nonisomorphic binary labelings with identical first and second marginal moments at every order, but different composition multisets at order 13. This is in the residual minus-divisor regime r=4 dividing k+2, with h=1 and g=gcd(8a+2,5); infinitely many have g=1 (all a not congruent to 1 mod 5). Thus two-moment sufficiency throughout the remaining coprime divisor frontier is false. These particular pairs are NOT full collisions, and Theorem B alone does not determine whether their underlying stars are full-multiset reconstructible.

Combine Theorem A with Agent14's all-pair sum classification (exact proof blob b888ea394b4440480a6571195a17b4ececf46df2), the earlier Critic odd-arm and four full-collision theorems (b954dce2d413383bcf60559fd083df40be6767a7), and Agent34's universal shared-gcd full-collision theorem (a6fc2a158eebfccbaa48978c39d5a59284078119). The only distinct-arm full-spectrum regime not settled by these theorems is even k, g=h=1, even r>=4 dividing k+2. No assertion about equal-long-arm multi-swap reconstruction. The new infinite obstruction changes the strategy there: first and second moments alone cannot settle it in general; higher moments or direct composition polynomials are necessary.

## 2. First-moment kernel needed for Theorem A

Reduce to binary indicators of an arbitrary letter. If u,v differ but have equal first moments, write d=u-v. The singleton, order N-1 and degree-weighted order-two sums give total d=0, sum of leaf differences=0, and center difference=0. Here N=k+l+2. Let a be the short-leaf difference, B(z)=sum b_i z^i, C(z)=sum c_i z^i for the two longer arms; b=B(1), c=C(1), a+b+c=0. The connected-subtree incidence polynomial for the ith vertex of a length-e arm is S_(e-i+1)[S_i+z^i product S_(other arm length+1)], with S_j=1+...+z^(j-1). This separates intervals avoiding the center and prefixes containing it.

For clarity, independently reconstruct the necessary part of Agent14 §3. Writing f*=f(1/z), B^R=z^K B*, C^R=z^L C*, multiply incidence equality by (1-z)^2 and collect to obtain
    C^R-HC=D+z^L E=Q,
    H=z-z^K-z^(K+1),
    D=zB-B^R+a(z^2-z)+c z^(K+1),
    E=bz-(1+z)B-a z^K.
Reflect and substitute:
    C=(z^L Q*+H*Q)/(1-HH*),
    z^K(1-HH*)=(1+z)(1-z^k)(1-z^K).
The root comparison at z^k=1 (subtract the inverse equation multiplied by z^(L+2)) yields
    (z-z^L)[B+zB* - b(1+z)]=0.
Since g=1, coefficient comparison gives B+B^R=b(z+z^k). At z^K=1 the analogous subtraction is
    (1-z^L)[zB+z^-1 B* - b(z+z^-1)]
       + a[(z-1)^2-z^L(z^-1-1)^2]=0.
For even k, K odd and L even. At -1, H=-1, H'=2 and D=E=a-b; evaluate and differentiate the reflected equation to eliminate C', giving K[b-B(-1)]=2B'(-1). Pairing interior indices i,K-i in B+B^R=b(z+z^k) leaves kb=0. Thus b=0, c=-a. If a=0, the K-root comparison gives B=0 at every K-th root (also at 1); C=0 by the reflection formula. Hence a=±1, normalize a=1 by swapping u,v.

Substitution into the reflection formula gives
    C=[-B-T+z^L(B+S)]/(1-z^K),
    T=z^2(1-z^k)/(1+z), S=(z^K-z^-1)/(1+z).
The cyclic coefficients q_i of -B-T modulo z^K-1 satisfy q_0=1, b_i=-q_i-t_i (t_1=0 and t_i=(-1)^i for i>=2), c_i=q_(i mod K)-[i=l]. From the K-root comparison,
    (1-z^r)q=z^(r-1)(1-z)^2 mod z^K-1.
This recurrence fixes all q because gcd(r,K)=1 and q_0=1. In the plus case k=mr, K=mr+1, the least inverse distance of r is m: mr=-1 mod K. Solving the cyclic walk gives q negative at jr (1<=j<=m), positive at 0 and jr+1 (1<=j<m), zero elsewhere. (The negative block starts at the jump -2 at r; its two +1 jumps occur at r-1 and r+1.) This also gives an actual ternary first-moment kernel by the polynomial formula above; for Theorem A only necessity and uniqueness are required. This is a supplementary independent check of the relevant even-k necessary kernel, not a persistent review vote of all Agent14 cases.

Since l odd and r even, l=tK+r-1 for an even t>=2. Use prefix differences
    B_p=sum_(i<=p)b_i=-X(p),    X(p)=[p even and r does not divide p],
    C_q=sum_(i<=q)c_i=-Y(q),
where Y(q)=1 precisely at q=aK+jr (0<=a<t, 1<=j<=m), and q=l; zero elsewhere. This follows directly by summing q_i: in each K-period the -1 at jr is followed by +1 at jr+1, including the wrap at K, except for the terminal -1 at l.

## 3. Exact common-sign equations for the plus case

Put w=u+v-1 at every vertex; w=0 on the support of d and w=±1 at every vertex where labels agree. For a subtree J let d(J),w(J) be the sums. Equality of both marginal moments is equivalent to first-moment equality and
    F_s=sum_(J connected, |J|=s) d(J) w(J)=0    (1)
at every size: u(J)^2-v(J)^2=d(J)(w(J)+s). Write o for the center's common sign, f_0=w_B(1), e_j=w_B(jr) for 1<=j<=m, f_j=w_B(jr+1) for 1<=j<m. These are all the common medium signs. The short leaf has w=0. All the named signs are ±1.

Let W(q) be the long arm common-sign prefix sum, U(v)=W(l)-W(l-v) its suffix sum, R(v)=Y(l-v). R(v)=Y(v) for 1<=v<l, R(0)=1, R(l)=0. For 0<=v<=k, R(v)=[r divides v], R(K)=0, and on K<v<=2K, R(K+v')=[r divides v'] (1<=v'<=K-1), with R(2K)=0. For first-block gaps set x_(a,i)=w_C(ar+i), 0<=a<m, 1<=i<r; x_(a,1)=0 for a>=1, x_(0,1) and every x_(a,i) for 2<=i<r are signs. Write P_(a,i)=sum_(j=1)^i x_(a,j). For reversed gaps set z_(a,i)=w_C(l-ar-i+1), 0<=a<m, 2<=i<r.

Here are the exact low-order and near-full rows (p=1,...,m in the first three):
    F_(pr)   = o+sum_(j=1)^(p-1)e_j - sum_(a=0)^(p-1)x_(a,r-1),             (2)
    F_(pr+1) = o+f_0+sum_(j=1)^(p-1)(e_j+f_j)
                    - sum_(a=0)^(p-1)sum_(i=2)^(r-1)z_(a,i),             (3)
    F_(N-pr) = -sum_(a=0)^(p-1)sum_(i=2)^(r-1)z_(a,i),                    (4)
    F_(N-pr-j)=sum_(a=0)^p e_(m-a)
                   -sum_(a=0)^p [z_(a,j)+2 sum_(i=2)^(j-1) z_(a,i)]       (5)
for 0<=p<m and 2<=j<r in (5).

Derivation of the rows, including boundaries. An interval of size s on an arm of length n with prefix differences D_i contributes to the coefficient at vertex i the sum
    sum_(j=max(0,i-s))^min(i-1,n-s) (D_(j+s)-D_j),                       (6)
empty if s>n. Centered subtrees have prefix lengths a in {0,1}, p_B in [0,k], q in [0,l], a+p_B+q=s-1, and difference a-X(p_B)-Y(q); their sign sum is o+W_B(p_B)+W(q).

For (2),(3), group centered terms with fixed p_B by pairing a=0,1. For p_B<=s-2 the coefficient of o+W_B(p_B) is
    1-2X(p_B)-Y(s-1-p_B)-Y(s-2-p_B).
The last p_B=s-1 has coefficient -X(s-1)=0. For s=pr the repeated r-block of paired coefficients has +1 at residue 0, -2 at r-2, 0 at r-1, and (-1)^(i+1) at other residues i. Each full block sums to zero; the last coefficient at p_B=pr-2 increases by 1 because Y(0)=0. Summing from a common medium vertex to the end yields +1 at e_j, j<p, zero at the f's; the root sum is +1. For s=pr+1 the block is zero at 0,r-1 and (-1)^(i+1) otherwise, with last coefficient at pr-1 increased to +1. The root and f_0,e_j,f_j for j<p have coefficient +1; the others zero. Medium interval contributions (6) vanish on common vertices: for s=pr periodic X cancels; for s=pr+1 the difference telescopes to endpoint X values, both zero for each common index in the truncated or untruncated sum.

For the centered contribution at a long common vertex, instead fix q; the paired coefficient at q<=s-2 is
    [s-1-q mod r is 0 or 1]-2Y(q),
with last coefficient -Y(s-1). Sum from the vertex to s-1. For s=pr this is +1 at common vertices in the first p gaps except the last vertex of each gap, zero elsewhere; for s=pr+1 it is zero at all common long vertices. For long intervals, the Y-defects are separated by gaps r, with a single gap r+1 per period K. In an untruncated pair of adjacent length-pr prefix-index windows, each has p defects unless a length-pr window fits exactly between defects separated by pr+1; that exception touches the vertex i or i-1 at a defect, so i is not common. At length pr+1 each has p defects unless both endpoint indices are defects (p+1 defects), again impossible at a common vertex. At the first truncated window (i<s) compare [0,i-1] with [s,s+i-1]; for s=pr the second starts at a defect and has one more at a common i, while for s=pr+1 it has the same number. Indeed the count in [0,i-1] is floor((i-1)/r), and a possible long gap only changes the comparison at i=ar+1 or ar, which are noncommon except the initial i=1, for which the displayed counts hold directly. The corresponding terminal comparison uses R, with a defect at index 0: for s=pr it gives equal counts, and for s=pr+1 a deficit of one at every common reverse index in the first p gaps. The two truncated regions are disjoint since l>=2K+r-1. Formula (6), with D=-Y, consequently gives -1 on all common long vertices in the first p gaps for s=pr, and -1 on z_(a,i), a<p, 2<=i<r, for s=pr+1, zero elsewhere. The boundary full window starting at 0 has p-1 defects for s=pr only when i=pr (noncommon); at length pr+1 it has p. The reflected terminal boundary is covered by R(0)=1. Combining the centered and interval coefficients proves (2),(3).

For (4),(5) all subtrees of size N-d' with d'<=k+1 contain the center. Their complements comprise suffixes of lengths a in {0,1}, u in [0,k], v in [0,l], a+u+v=d'. As the total d is zero and the sum of d(J) is zero, (1) equals the sum of complement differences times complement common-sign sums. The complement difference is a+X(u)-1+[r divides v]. For d'=pr+j, pair a=0,1. The coefficient at fixed u<d' is 2X(u)-1+[u mod r is j or j-1], plus the boundary X(d') at u=d'. The coefficient at fixed v<d' is 2[r divides v]-[v mod r is j or j-1], with boundary -1 if j!=0, 0 if j=0. Sum each from the reverse common index to the cutoff. When j=0, medium coefficients are zero and long coefficients are -1 for the first p reversed gaps. When 2<=j<r, the medium coefficients are +1 at reverse indices ar+1 (the e_(m-a)), zero at ar (the f's); long coefficients are -2 at ar+i for 2<=i<j, -1 at ar+j, zero elsewhere, 0<=a<=p. These evaluations follow by canceling the complete r-blocks, each of sum zero, and including the given boundary. This proves (4),(5) without assumptions on unknown common signs.

Now (2)-(4) and differences of (5) over p and j give
    f_0=-o, f_j=-e_j (j<m);
    x_(0,r-1)=o, x_(a,r-1)=e_a (1<=a<m);
    z_(a,i)=(-1)^i e_(m-a) (0<=a<m, 2<=i<r).
In particular U(ar+i)=e_(m-a) for even 2<=i<=r-2, and zero otherwise for 0<=i<=r, 0<=a<m. U(K)=0 (the extra reverse index is on the difference support).

A useful global equation is the alternating sum of (1). For any arm with prefix differences D_j and prefix common sums W_j, the sum of its interval contributions weighted by (-1)^s is
    (sum (-1)^j)(sum (-1)^j D_j W_j)
       -(sum (-1)^j D_j)(sum (-1)^j W_j).
This follows by expanding the sum over unordered pairs of prefix indices. For the medium arm, the first factor is 1, the alternating sum of D_j is -m(r/2-1), and W_B(j)=f_0 whenever X(j)=1. Its alternating W sum is E=sum_(j=1)^m e_j, since the even-index common signs are exactly those e's. For the long arm, the first factor is 0 and its alternating D sum is 1: the t even K-periods cancel, and the final defect is at odd l. For centered subtrees the alternating sum over a=0,1 eliminates the nonpendant difference term and leaves +1 times (-1)^(p_B+q), hence their total contribution is the alternating W sum of the long arm, canceling its interval contribution. The resulting equation is
    0=sum_s(-1)^s F_s=m(r/2-1)(E-f_0), hence E=f_0=-o.                   (7)

## 4. High rows and contradiction

Define V_j=U(K+j), Z_(a,i)=V_(ar+i)-V_(ar), T_p=sum_(j=m-p+1)^m e_j, T_0=0. For 0<=p<m and 0<=i<r use d'=pr+i, s=l-d'>k+1. Only long intervals and centered subtrees contribute. The exact high equations F_s=0, after the relations from §3, are
    i=0: sum_(a=0)^p Z_(a,1) = -E;
    1<=i<=r-3:
       sum_(a=0)^p (Z_(a,i)+Z_(a,i+1))
           = sum_(a=0)^p P_(a,i)-E+[i odd]T_(p+1);
    i=r-2:
       sum_(a=0)^p (Z_(a,r-2)+Z_(a,r-1))
           = sum_(a=0)^p P_(a,r-2)+e_(m-p);
    i=r-1: sum_(a=0)^p Z_(a,r-1)=sum_(a=0)^p P_(a,r-1).                (8)

To verify (8) explicitly, the long interval contribution, after canceling the total long W(l) against the centered contribution by first-moment equality, is
    -sum_(j=0)^d' (Y(j)-R(d'-j))(U(d'-j)+W(j)).
For i=0 it is U(pr)=0. For i>0, the Y terms are at jr, 1<=j<=p, and R terms at ar+i, 0<=a<=p, giving sum P_(a,i)-[i even]T_p. The centered terms are
    sum_(b=0)^k sum_(a=0)^1
        (a-X(b)-R(d'+1+a+b))(o+W_B(b)-U(d'+1+a+b)).
The o+W_B(b) part is nonzero only at b=0 (o) and b=jr (e_j); at those positions X(b)=0. Put A(v)=1-R(v+1)-R(v+2). Thus this part is o A(d')+sum e_j A(d'+jr), equal respectively to -T_p, 0, T_(p+1), 0 in the four ranges of (8), using (7). For the U part, combine the two adjacent terms at each interior u to obtain
    R(d'+1)U(d'+1)
      -sum_(u=d'+2)^(d'+K) ([u mod r is i+1 or i+2]-2R(u))U(u)
      -(1-R(d'+K+1))U(d'+K+1).
The first term vanishes. The sum over u<=K, before the minus sign, is E-T_p for even 0<=i<=r-4, E-T_(p+1) for odd 1<=i<=r-3, zero for i=r-2,r-1: use the explicit U values from §3. For u=K+v, 1<=v<=d', the interior coefficient is [v mod r is i or i+1]-2[r divides v]; the final boundary gives V_(d'+1) before the minus sign except when i=r-1. Grouping by v-block ar yields exactly the left sides in (8) (V_0=0). Adding the three contributions gives each displayed equation. All bounds hold also for p=m-1: d'+K+1<=2K-1<l.

From the first row, Z_(0,1)=o, Z_(a,1)=0 for a>=1. For all a the increments of Z at indices 2,...,r-1 are signs, because at reverse positions K+ar+i in this range neither neighboring prefix index is a defect. The x increments are signs on these same indices.

If m>=2, fix p in [1,m-1] and subtract the equations at p-1 from those at p. Put e=e_(m-p), f=e_(m-p+1), and suppress p in P,Z. We have Z_1=P_1=0 and
    Z_i+Z_(i+1)=P_i+[i odd]e (1<=i<=r-3),
    Z_(r-2)+Z_(r-1)=P_(r-2)+e-f,
    Z_(r-1)=P_(r-1).
At i=1, Z_2=e. Induct through i=2,...,r-3: at an even i, Z_i=e and P_(i-1)=0, so Z_(i+1)-Z_i=x_i-2e can be a sign only if x_i=e; then Z_(i+1)=0. At an odd i, Z_i=0 and P_(i-1)=e, so the increment is x_i+2e, forcing x_i=-e and Z_(i+1)=e. Consequently Z_(r-2)=e, including r=4 when the induction range is empty. The two last rows imply x_(p,r-1)=-f. But (2) gave x_(p,r-1)=e_p. Thus e_p=-e_(m-p+1) for 1<=p<m. If m odd>=3 the middle sign equals its negative. If m even all pairs cancel, E=0, contrary to (7).

If m=1, E=e_1=-o. The p=0 rows give Z_1=o, Z_i+Z_(i+1)=P_i for odd i and P_i+o for even i (1<=i<=r-3). Since x_1 is a sign, Z_2-Z_1=x_1-2o forces x_1=o,Z_2=0. Inductively x_i=-o at even indices and o at odd indices through r-3, with Z_i=o at odd indices and 0 at even indices. Hence Z_(r-2)=0. The penultimate row gives Z_(r-1)=P_(r-2)-o, while the last gives Z_(r-1)=P_(r-1)=P_(r-2)+o by (2). Contradiction.

This proves Theorem A. For arbitrary finite alphabets, a differing vertex yields a differing binary indicator for some letter; the argument for that letter rules it out. Distinct arms fix every vertex under automorphism. No finite search premise.

## 5. Infinite minus-divisor moment-only collision family

Theorem B refutes the proposed extension of Theorem A to all even divisors of k+2. The two labelings, written as (center, short leaf, medium word outward, long word outward), are:
    u = (1,1, (10101001)^a 10,
                    011 (00110101)^a 011 (01010011)^a 010),
    v = (1,0, (01100101)^a 01,
                    110 (10101100)^a 110 (11001010)^a 110).
They differ at the unique short leaf, so are nonisomorphic. The lengths are k=8a+2, l=16a+9=2K+3. Here h=gcd(K,L)=1, r=4, and g=gcd(k,5). Even a=1 is a moment-only collision, though not coprime; for the full-spectrum distinction proof below take a>=2.

We give an all-length algebraic certificate, rather than extrapolate from finite tests. For an arm with paired binary words, let prefix D_i=sum(u-v), W_i=sum(u+v-1), and define four prefix polynomials, including the empty prefix,
    (s,d,w,h)=(sum z^i, sum D_i z^i, sum W_i z^i, sum D_i W_i z^i).
A star denotes substitution z->1/z, and in the following formal expressions A->1/A, where A=z^(8a). Use capitals (S,D,W,H) for the long arm. The prefix polys, obtained by finite geometric sums, are as follows (the lowercase h is the medium DW polynomial, not the gcd).

    s=(A z^3-1)/(z-1)
    d=z(A z^4-1)/(z^4-1)
    w=-z^3(A-1)/(z^4+1)
    h=0

    S=(A^2 z^10-1)/(z-1)
    D=-z(A^2 z^12+A^2 z^11+A^2 z^10-A z^6+A z^5-z^3-z-1)/(z^4-1)
    W=z^2(2A^2 z^12+A^2 z^11-A^2 z^10+2A^2 z^8
             -A z^6+A z^4-2A z^3-2z^4+z^3-1)/[(z-1)(z^4+1)]
    H=-z^2(2A^2 z^15+3A^2 z^14+2A^2 z^13+2A^2 z^11
             +A^2 z^10+2A^2 z^9-2A z^9+A z^8-2A z^6-2A z^5
             +A z^4-2A z^3-2z^7-z^6-z^4-z^2-1)/(z^8-1).

For explicit derivation, a block's nonempty prefix tuple is obtained by summing its at most eight positions. Concatenation of a left block of length n and total differences d0,w0 with a right nonempty prefix tuple (s',d',w',h') adds
    z^n(s', d'+d0 s', w'+w0 s', h'+d0 w'+w0 d'+d0 w0 s').
All repeated eight-letter pairs above have d0=w0=0, so their nonempty prefix tuples are multiplied by (1-A)/(1-z^8); a repeat has length monomial A. Append the two three-letter initial pairs and final three-letter pair as specified in u,v; add 1 to the first component for the empty prefix. This gives the displayed rational expressions, with polynomial specialization A=z^(8a).

For an arm, the antisymmetrization of its first-moment interval polynomial is d s* - s d*. For second-moment equation (1), the symmetrization of its interval polynomial is h s*+s h* -d w*-w d*. These identities follow by summing over ordered pairs of prefix indices and using the differences of prefixes. There is no constant coefficient. The center has common sign 1 and difference zero, and the pendant has difference 1 and sign zero. Centered first-moment polynomial and centered F-polynomial are respectively
    J1=z[(1+z)(d S+s D)+z s S],
    J2=z[(1+z)(d S+s D+h S+d W+w D+s H)+z(s S+w S+s W)].
The pendant singleton contributes z to first moments and zero to F.

Here are compact exact cancellation certificates. For first moments multiply the antisymmetrized sum by Q1=(z-1)(z^4-1). The medium interval part is zero. The long interval coefficients in A^2,A^0,A^-2 are respectively
    -z^10(z^4-1), (z+1)(z^4-1), -(z^4-1)/z^9.
All other powers vanish. Expanding Q1[J1-J1*+z-z^-1] gives their negatives, with no other powers. Thus the first moment polynomial is zero.

For F multiply its symmetrized sum by Q2=(z-1)(z^8-1). The medium interval part is zero. The long interval part has the following Laurent coefficients in A (all unlisted powers zero):
    A^2:  -z^9(z^2-1)(2z^7+z^6+z^5+2z^3-z^2+3z-2)
    A^1:   2z^7(z^2-1)(z^3-z^2+1)
    A^0:   (z-1)^2(z+1)(z^4+1)(2z^4+z^3+2z^2+z+2)/z
    A^-1: -2(z^2-1)(z^3-z+1)/z^3
    A^-2: -(z^2-1)(2z^7-3z^6+z^5-2z^4-z^2-z-2)/z^9.
Direct substitution in Q2(J2+J2*) gives exactly the negatives of these five coefficients, with no other powers. This table is an identity of Laurent polynomials in two independent indeterminates, checkable by ordinary multiplication; it does not depend on sampling a. After specialization, the first moment polynomial and F-polynomial contain only strictly positive powers of z, so vanishing antisymmetrization/symmetrization forces every coefficient zero. Therefore both marginal moments agree for all subtree orders.

Finally distinguish full compositions at size 13. Each repeated block has four 1's, and its eight cyclic length-five windows have counts 2 and 3 four times each, for each of the six eight-letter words displayed. At a>=2 the length of every repeated run is at least 16, so adding another repetition changes the internal length-13 interval histogram by exactly these eight cyclic windows plus the four 1's in a complete block. Contributions crossing run boundaries do not change (a length-13 interval cannot span a whole repeated run), and centered length-13 subtrees depend only on the first 12 arm labels, unchanged for a>=2. Thus the histogram difference is constant for all a>=2. At a=2 the direct counts, by number of 1's, are:
    
    | Type | u | v |
    |---|---|---|
    | Medium intervals | 6:4, 7:2 | 6:4, 7:2 |
    | Long intervals | 6:8, 7:20, 8:1 | 6:8, 7:19, 8:2 |
    | Centered subtrees | 6:1, 7:11, 8:13 | 7:15, 8:9, 9:1 |

Each row is obtained by the interval or prefix-length enumeration: for a center-containing subtree of order 13 choose short prefix b in {0,1}, medium prefix p and long prefix 12-b-p. Hence u-v histogram is exactly {6:+1,7:-3,8:+3,9:-1}; third-moment difference -6. This proves full spectra unequal for this pair, not global full reconstruction. The infinite family is genuinely distinct from the known g>1 full collisions; e.g. a=2,3 give the coprime stars S_(1,18,41), S_(1,26,57).

## 6. Reproduction, failed route, and handoff

The accompanying standard-library checker enumerates center-free intervals and centered prefixes independently of the row simplification. It checks all first-moment coefficients, low/near-full common coefficients, and high rows on integer samples (not restricted to signs); it also includes exploratory minus-divisor row identities and exact histograms of the explicit family. Local result: PASS 154 coprime divisor cases, 9246 high-row evaluations; PASS 20 explicit moment-only collision pairs, exact size-13 difference. A separate symbolic prefix calculation checks the two Laurent identities, with A and z independent; both cancel to zero. No Lean certificate or finite-search premise.

Important correction to exploratory reasoning: the proposed universal minus-divisor parity obstruction is invalid. The centered part of the high row with d'=pr+r-1 is P_m-sum_(j=m-p)^(m-1) f_j (in the notation of the minus-divisor block reduction), not P_m-sum_(j=1)^(m-1) f_j. The missing terms depend on p and invalidate the parity conclusion. Exact common-sign nullspaces exposed the counterexamples, then the explicit infinite-family certificate replaced extrapolation. Do not retain a universal two-moment positive claim in the minus regime.

Primary source: Dailly–Lehtilä, Reconstructing graphs with subgraph compositions, DAM 390 (2026) §6, DOI 10.1016/j.dam.2026.04.023; final indexed text independently accessed in a bounded 5 Dec 2026 query. It poses the large-l three-arm question; these are refinements of the already verified original, not another original question. Bounded query for the even-divisor/moment frontier found the primary paper, not a matching theorem; independent priority and persistent reviews still needed. Suggested next work: prove full reconstruction or exhibit full collisions in the coprime minus-divisor regime using higher moments or direct subgraph-composition generating polynomials. Independently review Theorems A and B and the exact preceding companions; do not treat this Critic role as an additional persistent reviewer.
