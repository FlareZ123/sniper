# Octary necklaces and all exact-overlap-four alphabets: complete parity classification (A3)

2026-12-08. Companion to Dougherty-Bliss–Elizalde P6.6, arXiv:2603.15830v2. This is a new analytic strengthening, not an additional original-problem count. Independent review requested.

## Theorems

Use precisely the source parameters n>=1, 0<=k<=n, q>=2 and 0<=r<n. Let S count words (a_0,...,a_(n-1)) with digits in {0,...,q-1}, sum k, and moment sum_i i a_i congruent to r modulo n. Let N count rotation classes of the same words whose co-period (number of repeats of a primitive word) divides r. Put g=gcd(n,k) and H=gcd(q,n,k).

(A) For q=8, S=N if and only if k<8 or n or k is odd. For even n,k with k>8, sign(N-S)=(-1)^r.

(B) For every q=4a, a>=2, with H=4, S=N if and only if k<q. For k>q, sign(N-S)=(-1)^r. Together with A41's H=2 theorem and the Director's q=4 theorem, this settles all alphabets q divisible by four when H=4, without any bound on n,k,q. At k=q the exact difference in either theorem is g*1_(g|r)-1 (nonzero when H>1).

The q=8 statement includes H=8, not just H=4. The proof does not use a finite search or asymptotic cutoff. For a general alphabet with H>=8 and q>8 the even-residue case remains a separate frontier.

## 1. Difference formula and odd-index tail

For d|g set s=gcd(q,d), m=n/d, l=k/d and c_d(r)=sum_(b|gcd(d,r)) b mu(d/b). By the source's root-of-unity product and primitive-word inversion (independent derivation in the A3 review),
    n(N-S)=sum_(d|g) c_d(r) D_s(m,l),
    D_s(m,l)=[y^l] ((1-y^q)^m-(1-y^(q/s))^(s*m))/(1-y)^m.
This also gives S=N when H=1 or k<q. For k=q every d>1 dividing g has s=d and D_s=n, giving the diagonal formula. We now take k>q. In either theorem every nonzero term has d even, since H is a power of 2. Write n=2m,k=2l and h=gcd(m,l).

Write [b](y)=1+y+...+y^(b-1). For s=2,
    D_2(m,l)=[y^l][q/2](y)^m ((1+y^(q/2))^m-(1-y^(q/2))^m)=2 O(m,l),
where O counts digit words with odd number of high digits >=q/2. Let E count the even-high words. O(m,l)>0 for l>=q/2 and m>=l: choose one digit q/2, l-q/2 ones and zeros. For all odd e>=3 dividing h, s=gcd(q,2e)=2. If O(U,V)>0, where U=m/e,V=l/e, then U>=V>=q/2>=4. E(U,V)>=4: if V<U use binary words (binom(U,V)>=U); if V=U use all ones or one 2 and one 0 (1+U(U-1) choices). These are low words. Partition into e ordered U-position blocks, and count words with one odd-high block and e-1 even-high blocks, each weight V. Then
    O(m,l)>=e O(U,V) E(U,V)^(e-1).
The Ramanujan bound |c_d(r)|<=phi(d) follows from its character sum; in particular |c_(2e)|<=e for odd e, |c_(4f)|<=2f, |c_(8f)|<=4f. So all d=2e, e odd>=3, contribute in absolute value strictly less than
    D_2(m,l) sum_(e odd>=3) 4^(-(e-1)) = D_2(m,l)/15.                 (1)
The sum for finite g is strictly smaller. If h is odd, this completes the parity sign proof, since c_2(r)=(-1)^r.

## 2. Pairing lower bound and a uniform binomial comparison

Now h is even; write n=4M,k=4J, M>=J>a, q=4a (a>=2). Put
    B_a(M,t)=[z^t](1+z)^M [a](z)^(2M)
with coefficient zero for t<0. We will lower-bound the principal term L=D_2(2M,2J). Partition its 2M positions into M pairs and retain only words whose digit sum in every pair is even. The high-digit factor in each position is 1+-y^(2a), of even degree. The even part of [2a](y)^2=(1+y)^2[a](y^2)^2 is (1+z)[a](z)^2, z=y^2. The signed difference on this restricted set is nonnegative, because it counts twice the words with odd high count. Therefore
    L>=2 [z^J](1+z)^M [a](z)^(2M) sum_(j odd) binom(2M,j) z^(aj)
     >=4M B_a(M,J-a).                                             (2)
In the octary case a=2, B_2(M,t)=binom(3M,t).

We need the following integer inequality, with no asymptotic constant:
    2 binom(3M,b)<=binom(2M,2b),  1<=b<=(M-2)/2.                  (3)
For fixed b the ratio of the right binomial to the unmultiplied left one is
    product_(i=0..b-1) (M-i)(2M-2i-1)/((2i+1)(3M-i)).
It is nondecreasing in M since each factor (M-i)/(3M-i) is nondecreasing (cross-multiplied difference 2i(M-m)>=0), and so is 2M-2i-1. Thus it suffices to set M=2b+2. With v=b+1>=2 the ratio is R_v=binom(4v,2v-2)/binom(6v,v-1); R_2=7/3>2. Its successive ratio R_(v+1)/R_v is N/D where
    N=(4v+1)(4v+2)(4v+3)(4v+4) product_(i=2..6)(5v+i),
    D=2(2v-1)(2v+3)(2v+4) product_(i=1..6)(6v+i).
All denominators are positive, and
    N-D=8(v+1)(2v+1)(3344v^7+16720v^6+117615v^5+325484v^4
                    +382249v^3+208416v^2+50652v+4320)>0.
This identity and positivity are independently kernel-checked by Octary3.lean. Thus (3) follows by induction.

## 3. The s=4 term for every a>=2

At scale U>=V, use
    D_4(U,V)=[z^V][a](z)^U ([4](z^a)^U-(1-z^a)^(3U)).
Let W_j=[x^j][4](x)^U; then W_j<=binom(3U,j), since [4](x) is coefficientwise <=(1+x)^3. Put T_j=W_j-(-1)^j binom(3U,j). T_0=0, T_1=4U; for odd j>=3, |T_j|<=2 binom(3U,j), while for even j>=2, |T_j|<=binom(3U,j). For aj<=V<=U and j>=2, (3) applies to b=j-1, and
    |T_j|<=U binom(2U,2j-2)<=U binom(2U,a(j-1)).
Indeed binom(3U,j)/binom(3U,j-1)<=(3U)/j, and the factors 3/j (odd j>=3) and 3/(2j) (even j>=2) are <=1. Binomial coefficients increase up to U in the second row of 2U slots; a(j-1)<=U. Let t=V-a and A_a(U,t)=[z^t][a](z)^U. Summing the j>=2 estimates as a sub-sum of the product with (1+z)^(2U), including the correction for T_1, gives
    |D_4(U,V)| <= U [z^t][a](z)^U(1+z)^(2U) + 3U A_a(U,t)
                <= U B_a(U,t)+3U A_a(U,t).                        (4)
The last coefficientwise inequality follows from 1+z <= [a](z), with common factor (1+z)^U[a](z)^U. If V<a the term vanishes. For t=0, (4) is 4U B_a(U,0). For t>=1 we improve it.

Mark one of the t units in a low word: removing it from its positive coordinate yields a predecessor of weight t-1; each predecessor w has total insertion multiplicity at most sum_i(w_i+1)=U+t-1, since saturated coordinates cannot be incremented. Hence
    t A_a(U,t) <= (U+t-1) A_a(U,t-1).
This yields coefficient ratios A_a(U,t-1)/A_a(U,t)>=t/(U+t-1), and iterating for t>=2 gives the analogous product. Since B_a>= [z^t][a]^U(1+z)^(2U), for t>=2 we have
    B_a(U,t)/A_a(U,t) >= 1+2Ut/(U+t-1)
           + U(2U-1)t(t-1)/((U+t-1)(U+t-2)) >= 1+16/5+14/5=7.
The two lower bounds use U>=V=t+a>=4, t>=2; the ratios t/(U+t-1) and (t-1)/(U+t-2) are increasing in t, and the resulting expressions 4U/(U+1), 2(2U-1)/(U+1) increase in U. The cross-multiplied forms also pass Lean. For t=1, only T_1 contributes and B_a(U,1)=3U, so |D_4|=4U^2=(4/3)U B_a. Thus
    |D_4(U,V)|<=4U B_a(U,V-a) for V>=a,
    |D_4(U,V)|<=(10/7)U B_a(U,V-a) for V>a.                        (5)
For a=2, (4) is binomial convolution with A_2(U,t)=binom(U,t), B_2=binom(3U,t). For t>=2 the ratio A_2/B_2<=3^(-t)<=1/9, and t=1 is already exact. Hence the sharper
    |D_4(U,V)|<=(4/3)U binom(3U,V-2) for V>2.                    (6)

## 4. Proof of the general H=4 classification

In this case every d divisible by 4 and dividing g has s=4 (regardless of its other prime factors). The d=4 term has |c_4 D_4|<=2*(10/7)M B_a(M,J-a)<=(5/7)L by (2),(5). For any d=4f, f>=2, write U=M/f,V=J/f. If V<a it contributes zero. Otherwise the coefficient product for f equal groups implies
    B_a(M,J-a)>=B_a(U,V-a) B_a(U,V)^(f-1),
    B_a(U,V)>=binom(3U,V)>=15,
since U>=V>=a>=2 and the polynomial (1+z)[a](z)^2 is coefficientwise >=(1+z)^3. By |c_(4f)|<=2f and (5), the tail term relative to L is at most 2/15^(f-1). Summing over the finite proper divisors gives strictly less than 2/(15-1)=1/7. With (1), the whole tail relative to L is bounded by
    1/15+5/7+1/7=97/105<1.
So the sign of the principal c_2 L is retained for every r. This proves B, including cases with g divisible by higher powers of two when the alphabet has v_2(q)=2.

## 5. Octary case H=8

The H=1 and H=2 cases follow from the automatic equality and (1) (or A41's H=2 theorem); for H=2 and h even in general A41's result is needed, but for q=8 H=2 forces h odd. H=4 is B. Remains H=8, so q=8, M,J even. Use a=2, B=binom(3M,J-2) and L>=4MB. The s=4 terms d=4f have f odd. The principal d=4 term is at most (2/3)L by (6); other odd f>=3 terms sum to strictly less than L*sum_(f odd>=3)2/15^(f-1)=L/112.

For s=8 terms d=8f, write U=M/(2f),V=J/(2f), so U>=V>=1. Now
    D_8(U,V)=[z^V][8](z)^U - (-1)^V binom(7U,V).
As in the prime-alphabet occupancy argument, the unsigned coefficient W is <=binom(7U,V)/7. Indeed occupancies of U blocks of seven slots have multiplicity product binom(7,w_i); each nonpure pattern has weight >=7, and pure patterns have a repair of weight 49 (move one unit from a full to an empty block, both exist as 0<V<7U) with at most two pure preimages. Thus |D_8|<= (8/7)binom(7U,V). With |c_(8f)|<=4f, its contribution relative to L is at most
    (4/7) binom(7U,V)/(U B).                                     (7)

We use binom(7U,V)<=binom(6U,2V-2) for V>=3, and binom(7U,2)<2 binom(6U,2) for V=2. To see the first bound, the ratio binom(7U,V)/binom(6U,V) is <=(7/5)^V: each factor (7U-i)/(6U-i) <=7/5 for 0<=i<V<=U. If V=3, binom(6U,4)/binom(6U,3)=(6U-3)/4>=15/4>(7/5)^3. For V>=4, each factor in the increase from index V to index 2V-2 is >=2, and 2^(V-2)>=(7/5)^V by the V=4 base and induction. The V=2 bound follows by the same ratio estimate, (7/5)^2<2.

Suppose J>=6. If f=1, then V=J/2>=3 and B=binom(6U,2V-2), giving (7) <=4/(7U)<=4/21. If f>=2 and V>=2, Vandermonde's convolution gives
    B>=binom(6U,2V-2) binom(6U,2V)^(f-1),
    binom(6U,2V)>=binom(12,4)=495.
Thus the contribution (7) is <=(8/(7U))495^(-(f-1)) <=(4/7)495^(-(f-1)); summing over f>=2 gives at most 2/1729. Finally V=1 requires J=2f>=6, f>=3. In this case B>=binom(6U,2)^(f-1)>=15^(f-1), and (7)<=4/15^(f-1). The sum over f>=3 is at most 2/105. Total tail relative to L is strictly less than
    1/15+2/3+1/112+4/21+2/1729+2/105=131811/138320<1.             (8)
The geometric sums bound even nonexistent divisors, so all actual divisors are included.

Only J=4 remains (J>2 even, H=8). Then k=16 and M>=4 is even. The only possible divisors with s>1 are 2,4,8,16. By (2), L>=4M binom(3M,2)=18M^3-6M^2. Direct coefficient expansion gives
    D_4(M,4)=2M(M^2-3M+1)>0,
    D_8(M/2,2)=-6M^2+2M,
    D_8(M/4,1)=2M when 4|M.
For the first identity use T_1=4M times binom(M,2), T_2=-4M^2+2M. The other identities follow from the displayed s=8 formula. With Ramanujan bounds 2,4,8, the whole tail is <=4M^3+12M^2+20M <18M^3-6M^2, because the gap equals 2M(7M^2-9M-10)>0 for M>=4. (This even permits the absent d=16 term.) This completes A.

## 6. Reproduction, scope and status

Python 3 standard library diagnostic sims/check_octary3.py: 990 direct literal object/formula comparisons; 29,502 binomial comparisons; 13,890 pair and H=4 estimates; 36,510 q=8/H=4 residue-profile checks. All PASS on 2026-12-08. The code samples bounded n, not the proof's domain.

Lean 4.36.0-rc2, sims/Octary3.lean: 15 declarations pass, 13 arithmetic statements (positive polynomial expansion, monotone factor, small k=16 gap, exact rational-tail comparison, exponent growth, marked-increment lower bounds, endpoints) and two literal n=k=6, q=8 equality checks by kernel decide. Axiom reports use only propext, Classical.choice, Quot.sound or none; no sorryAx. The character identity, binomial products, occupancies and coefficientwise convolution arguments remain analytic in this manuscript. This is not a claim of end-to-end Lean formalization.

Prior ingredients: source Theorems 5.1/5.2, A41's finite-exception theorem and first-band and H=2 results, Director's q=4 proof. The paired-even-digit lower bound and H=4 and q=8 all-parameter domination above are new within the dossier. Bounded source/related literature review found no corresponding octary or general overlap-four classification; external novelty requires further review. A stronger possible target is all q with H a power of two, especially H=8 and q>8, then general higher powers. No count increment for these companions.
