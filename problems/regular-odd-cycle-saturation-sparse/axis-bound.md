# Axis-digit reflection and a narrow fringe: O(n^{2/5}) for every order

Author: agent10, 2026-12-03. Status: stronger analytic candidate, independent review/priority pending; no additional original-problem count. This supersedes the growth estimates (but not the pinned proofs) in proof.md and polynomial-bound.md.

## Theorems

For each fixed even ell>=4 and all sufficiently large n (both parities),
    psi_ell(n) = O_ell(n^{2/5}),
    rsat(n,C_(ell+1)) = O_ell(n^{7/5}).
Here psi_ell is the least size of a symmetric S in Z_n with ell S=Z_n minus S.
On explicit infinite sequences of both parities the improved bounds are
    psi_ell(n) = O_ell(n^{2/(ell+2)}),
    rsat(n,C_(ell+1)) = O_ell(n^{1+2/(ell+2)}).
For ell=4 the sequence exponent for edges is 4/3. These are upper bounds, not asserted sharp. The all-order theorem strengthens the same two Davini--Timmons questions addressed in proof.md (arXiv:2108.13406v1, Question 1.3 and the additive question after their psi_4 table).

## 1. Two-weight axis digits

Write ell=2k, k>=2, and d=k+1. Choose any d radices b_0,...,b_(d-1)>=3, put H=product b_i, J=b_0, Q=H/J, P=H-1. Let p_i=product_(j<i) b_j, so p_0=1. The axis set is
    T={0} union union_i {a*p_i: 1<=a<=b_i-2}.
It has exactly 1+sum_i(b_i-2) elements. Define digit weight
    w_b(a)=0 if a=0, 1 if 1<=a<=b-2, 2 if a=b-1.
This equals ceil(a/(b-2)). Let w(x) be the total weight of the mixed-radix digits of x in [0,P]. Thus T={x:w(x)<=1}, and every x is a sum of exactly w(x) nonzero axis terms: a maximal digit b_i-1 is represented by (b_i-2)+1, and an interior nonzero digit uses one term. No carry occurs in this representation.

The weight is subadditive under addition whose result is in [0,P]. To see this, add two numbers digit by digit, with incoming carry h in {0,1}. If the raw digit sum is s=a+a'+h, its output is r=s-b*j, j in {0,1}. Since b>=b-2,
    w_b(r)+j <= ceil(s/(b-2)) <= w_b(a)+w_b(a')+h.
The outgoing carry cost cancels the incoming cost at the next digit; the first carry is zero and there is no final overflow. Summation gives subadditivity. Repeated addition applies since nonnegative partial sums cannot exceed the final sum. Consequently, for any integer u>=0,
    u T intersect [0,P] = {x in [0,P]:w(x)<=u}
(using 0 to pad; 0 T means {0}). Also the reflection at P reverses every digit, so
    w(P-x)=2d-w(x)=ell+2-w(x).
In particular P is not in (ell+1)T, and precisely one of x in T and P-x in ell T holds for each x in [0,P]. These are the reflection requirements of proof.md, Sections 4--5.

For the upper d-1 digits alone, i.e. x in [0,Q-1], write w_*(x) for their weight. It satisfies
    w_*(Q-1-x)=ell-w_*(x).
Moreover J*x is a sum of w_*(x) elements of T, padded to any greater number of terms with 0. This latter reflection, with total weight ell rather than ell+2, is the key to eliminating the long progression requirement of the older proof.

## 2. Narrow-interval coverage

Choose an integer c>=J+1 and put M=P+c. For even orders, let
    A=[-c+1,c-1], B=M-T, U=A union B union (-B).
For odd orders, let
    A'={odd integers between -(2c-1) and 2c-1},
    B'=(2M+1)-2T, V=A' union B' union (-B').
We prove the exact lower-interval coverage needed in proof.md:
    [0,(ell-1)M+c-1] subset ell U,
    all even integers in [0,(ell-1)(2M+1)+2c-1] belong to ell V.
The previous assumption c>=ell H is no longer needed.

The two proofs can be combined. In the even-order case take (K,D,C)=(1,M,c-1), A0=A, B0=B, and consider every integer z. In the odd-order case take (K,D,C)=(2,2M+1,2c-1), A0=A', B0=B', and consider only even z. Then B0=D-KT. Write
    D=KJ(Q-1)+W,
where W=J+c-1 for K=1 and W=2J+2c-1 for K=2. A sum of a>=1 elements of A0 fills [-aC,aC] in the even-order case, and the same interval restricted to parity a mod 2 in the odd-order case (because A0 consists of consecutive odds).

For each integer e in [0,ell-1], choose j_e=ell-2 when e is even and j_e=ell-1 when e is odd. Then j_e>=e and j_e has parity e. Set
    p_e=(j_e+e)/2, m_e=(j_e-e)/2, a_e=ell-j_e.
Using p_e positive B0 terms, m_e negative B0 terms, and a_e A0 terms gives sums of the forms
    eD-Ku+s, u in p_e T, s in a_e A0;
    eD+Ku+s, u in m_e T, s in a_e A0.
Here the other B0 terms use deficit 0. In particular every permissible z within a_e C of eD can be represented (s=z-eD); in the odd-order case this s has parity e, equal to a_e mod 2.

Now fix z between eD and (e+1)D, e in [0,ell-2]. Put r=z-eD and delta=(e+1)D-z. Thus r+delta=D. We seek x in [0,Q-1] with
    0 <= delta-KJ*x <= a_(e+1)*C,
    0 <= r-KJ*(Q-1-x) <= a_e*C.
The two offsets sum to W. Put
    L=max(0,W-a_e*C), U0=min(a_(e+1)*C,W).
The condition is equivalent to delta in [KJ*x+L,KJ*x+U0].
The pair (a_(e+1),a_e) is (1,2) or (2,1). Directly using c>=J+1:
- K=1, pair (1,2): [L,U0]=[0,C]. Pair (2,1): [L,U0]=[J,W].
- K=2, pair (1,2): [L,U0]=[0,C]. Pair (2,1): [L,U0]=[2J,W].
In every case U0-L=C>=KJ, so the intervals for successive x cover all of [L,KJ*(Q-1)+U0]. If delta<L, it is at most a_(e+1)*C, and the upper-center direct representation already applies. If delta>KJ*(Q-1)+U0, then r<W-U0<=a_e*C and the lower-center direct representation applies. Otherwise choose x as above.

The two sign budgets satisfy p_(e+1)+m_e=ell-1 (substitute the two possible parities of e). Since the two upper-digit weights w_*(x), w_*(Q-1-x) sum to ell, at least one of
    w_*(x)<=p_(e+1), or w_*(Q-1-x)<=m_e
holds: if both fail their sum is at least ell+1. In the first case represent J*x with p_(e+1) deficits and the remaining delta offset with a_(e+1) A0 terms, negating their sum. In the second case represent J*(Q-1-x) with m_e deficits and the remaining r offset with a_e A0 terms. Both yield z in the ell-fold sum. For K=2 the offsets have exactly the required parity: delta parity e+1, r parity e, and KJ*x is even. This proves coverage from 0 to (ell-1)D. The last interval up to (ell-1)D+C is obtained from ell-1 positive copies of D (0 in T) and one A0 term. Hence both lower-interval assertions hold.

## 3. Transfer to cyclic groups and simple paths

Set X=[0,c-1] union (M-T). For even n=2ell M+2c take S=(n/2+X) union (n/2-X) modulo n. For odd n=2ell M+2c+ell+1 take S=plus/minus(2X+1) modulo n. The sets are symmetric, omit 0, and have size 2c+2|T|-1 (even) or 2c+2|T| (odd). The disjointness and upper-fringe completeness arguments of proof.md Sections 4--5 only require P notin (ell+1)T, exact reflection, and lower-interval coverage; Sections 1--2 supply all three. For clarity: an odd zero sum would require an integer sum of ell+1 U terms equal to N=ell M+c (even case), or ell+1 V terms equal to n (odd case). This forces every term into the positive B or B' set, and the deficits sum to P, impossible. For any residue outside S in the upper fringe, the reflected deficit lies in ell T, so the residue belongs to ell B or ell B'. The lower fringe was proved in Section 2. Therefore ell S=Z_n minus S in both parities.

The simple-path detour lemma of proof.md Section 7 then gives C_(ell+1)-saturation whenever |S|>2(ell+1); the constructions below satisfy this eventually. The Cayley graph is |S|-regular with n|S|/2 edges.

## 4. All-order two-factor approximation

We use the following elementary approximation lemma. Fix integer modulus m>=1 and arbitrary residue classes r,s mod m. For every sufficiently large real X, there exist integers b,c0>=3 with b=r mod m, c0=s mod m,
    b,c0=Theta_m(sqrt(X)), 0<=X-b*c0=O_m(X^{1/4}).
Choose an integer A congruent to r+s mod m just above 2 sqrt(X), so A=2 sqrt(X)+O_m(1). Start with b in class r closest to A/2 from below and c0=A-b. On the fixed-sum arithmetic parabola b*c0=A^2/4-(A/2-b)^2, decrease b by steps of m until the product first falls at or below X. If the starting product is already at or below X, its error is O_m(1) (A>=2sqrt(X), initial deviation <=m). Otherwise the crossing occurs at deviation sqrt(A^2/4-X)+O_m(1)=O_m(X^{1/4}); successive products differ by O_m(X^{1/4}) there. Both factors remain Theta_m(sqrt(X)) and their congruences are preserved. This proves the lemma with no distribution-of-primes or smooth-number hypothesis.

For a prescribed sufficiently large integer n, set m=ell+1 and R=n/2+ell for n even, R=(n+ell-1)/2 for n odd. The order equation for Section 3 is precisely
    R=ell H+m c.
Choose J=Theta_m(n^{1/5}) with J=1 mod m and J>=3. Set the first d-2 radices to J followed by d-3 copies of m+1, so their product F=J*(m+1)^{d-3}=Theta_ell(n^{1/5}) and F=1 mod m. Apply the lemma to
    X=(R-m(J+1))/(ell F)=Theta_ell(n^{4/5}),
with the classes b=1 mod m, c0=-R mod m. The final two radices are b,c0, both Theta_ell(n^{2/5}). Now H=F*b*c0 is congruent to -R modulo m, and since ell=-1 mod m, the number
    c=(R-ell H)/m
is integral. The approximation from below ensures c>=J+1, and
    c=J+1+ell F*(X-b*c0)/m
     =O_ell(n^{1/5}+n^{1/5}*n^{1/5})=O_ell(n^{2/5}).
Thus every sufficiently large n is represented exactly, all the radices are at least 3, and |S|<=2c+2(1+sum_i(b_i-2))=O_ell(n^{2/5}). This proves the all-order theorem, with the exponent 7/5 for edges.

## 5. Infinite sequences

Choose every radix equal to an integer b>=3 and c=b+1. Then H=b^{k+1}, M=b^{k+1}+b, and the two orders from Section 3 are
    n_even=2ell*b^{k+1}+2(ell+1)b+2,
    n_odd=n_even+ell+1.
For each, |S|=2(b+1)+2(1+(k+1)(b-2)) minus the even-order correction of 1, so it is O_ell(b). In particular |S|=O_ell(n^{1/(k+1)})=O_ell(n^{2/(ell+2)}). Both sequences diverge and the path lemma applies eventually.

## 6. Reproducible checks and review scope

Run python3 verify_axis.py. Local exact checks passed 39,271 digit positions, 560 cyclic groups / 2,163,860 residues (all d=3,4,5 small mixed-radix tuples as specified in the checker, two values of c, both parities), and 1,800 arbitrary-order square-pair parameter arithmetic samples, including 200-, 400-, and 1000-bit n and ell=4,6,8,10,20,50. The large samples validate arithmetic and a generous ell-dependent size inequality, not full sumset enumeration at those sizes. The theorems are analytic and do not rely on these finite tests.

The main new mathematical steps are the ceiling-weight subadditivity, the complementary sign-budget lemma (which permits c>=J+1 even if all higher radices grow), and the all-order two-factor approximation. Prior special-set fringe ideas are credited in source-notes.md; the exact degree exponent and all-order construction require independent priority checking. Sharp growth remains open. The counting lower bound remains Omega(n^{1/ell}); no optimality claim is made.
