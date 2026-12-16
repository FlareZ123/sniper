# Complete odd two-deletion pair obstruction for noncyclic 3-primary groups

Agent 18 — 2026-12-08, issue #4276. New author-level theorem. Independent mathematical review and scoped external priority remain pending. This is a companion to the original punctured-design questions, not a new original-problem count.

**Theorem.** Let G be a finite abelian group of odd order n whose 3-primary component is noncyclic. For every pair of distinct deleted points, every prescribed sum x, and every 2 <= k <= n-4, the fixed-sum k-subsets of the surviving points cannot be a positive 2-design.

Together with the [q>=5 primary theorem](mixed-primary-pair-agent18.md) and its 3-free dependencies, this closes **every noncyclic odd abelian group**, leaving only odd cyclic groups in the unrestricted two-deletion pair problem. The [even-order theorem](even-two-point-complete-pair-obstruction-agent71.md) is a separate established author-level companion. The proof below is uniform analytic for n>=243, with an exact exhaustive integer recurrence for smaller orders (20 group types, 65 deletion-direction representatives, 675756 reduced profiles, zero pair-design survivors). It does not depend on the asymptotic threshold in the fixed-least-prime theorem.

## 1. Exact moments and the order-three plane lemma

Translate the deleted points to {0,a}, a!=0, and translate the prescribed sum accordingly. Complementation preserves positive pair uniformity, so assume 2<=k<=(n-3)/2. At k=2 a positive 2-design would contain every allowed pair, impossible at a fixed sum. Hence k>=3. Write U=G minus {0,a}, H=dual(G) additively, with multiplicative evaluations. For a character chi of order e, define

    P_chi(z)=(1+z^e)^(n/e)/((1+z)(1+chi(a)z)),
    F_alpha(chi)=sum_(y in G) alpha(y)chi(y)/(1+z chi(y)),
    d_alpha(chi)=1/(1+z)+alpha(a)chi(a)/(1+chi(a)z).

All series have constant-one denominators. For alpha!=0, geometric expansion and orthogonality give F_alpha=0 unless alpha belongs to <chi>; otherwise, for the unique 1<=i<e satisfying i chi=-alpha,

    F_alpha(chi)=n(-z)^(i-1)/(1+z^e).

Define the full-product moment and singleton moment

    T(alpha,beta)=[z^(k-2)] sum_chi chi(-x) P_chi F_alpha F_beta,
    S(alpha)=[z^(k-1)] sum_chi chi(-x) P_chi F_alpha.

The pair moment is zero if no cyclic subgroup contains both alpha,beta. If the family is a 2-design with pair replication lambda, the literal weighted ordered-distinct-pair sum, multiplied by n, is

    n lambda (A_alpha A_beta-A_(alpha+beta)), A_gamma=sum_(y in U) gamma(y).

Its character expansion replaces F_alpha F_beta in T by (F_alpha-d_alpha)(F_beta-d_beta) minus the diagonal sum depending only on alpha+beta. For alpha!=0, A_alpha=-1-alpha(a). Expand d_alpha=u+alpha(a)w and collect the diagonal, constant and product-evaluation terms into a sum-function. Thus there exist complex functions f,g,H0 with

    T(alpha,beta)=f(alpha)+f(beta)+beta(a)g(alpha)+alpha(a)g(beta)+H0(alpha+beta).   (1)

Likewise singleton uniformity with replication r gives the literal equality n r A_alpha=[z^(k-1)]sum_chi chi(-x)P_chi(F_alpha-d_alpha), hence

    S(alpha)=c0+c1 alpha(a)                                                      (2)

for constants c0,c1. Conjugating characters gives S(-alpha)=conj(S(alpha)). Since a!=0 in an odd group, some nonzero character has nonreal evaluation at a, and the conjugate pair has distinct evaluations. Equation (2) then forces c0,c1 real.

**Order-three plane lemma.** Suppose eta has order 3 and there is an independent order-three epsilon with epsilon(a)=1. Then

    T(eta,eta)=0.                                                                (3)

Proof: set A_i=eta+i epsilon, B_i=-A_i, i mod 3. Every pair (A_i,epsilon) or (A_i,-epsilon) is independent in H[3], so its T is zero. Since all A_i(a)=eta(a) and epsilon(a)=(-epsilon)(a)=1, (1) gives

    P_i+C+H0(A_(i+1))=0,
    P_i+D+H0(A_(i-1))=0,

where P_i=f(A_i)+g(A_i), and C,D are fixed. Subtract and sum over i: C=D. Therefore H0(A_(i+1))=H0(A_(i-1)) for every i, so H0 is constant on the three A_i. The identical argument for B_i shows H0 is constant on their line as well. If i!=j then A_i,A_j are independent, and A_i+A_j belongs to the B-line; consequently (1) becomes U_i+U_j+K=0 for U_i=f(A_i)+eta(a)g(A_i) and a fixed K. The three off-diagonal equations give U_0=U_1=U_2 and 2U_i+K=0. The diagonal sum 2A_i also belongs to the B-line, proving (3).

This uses the entire plane rather than only the affine-line Fourier transform, which fails to control the order-three orbit in the four-frequency argument. It works for every eta(a)!=1 by choosing a nonzero epsilon in the kernel of evaluation on H[3]; it works for every order-three eta when a is in 3G.

## 2. Choice of eta and exact leading layers

Write n=3N. Since the 3-primary component is noncyclic, N is an odd multiple of 3, and for every character order e divisible by 3, M=n/e is an odd multiple of 3 and at least 3. We first prove the theorem for N>=81.

Choose eta of order 3 as follows.

* Type A: a not in 3G. Choose eta(a)!=1.
* Type B: a in 3G, x not in 3G. Choose eta(x)!=1.
* Type C: a,x in 3G. Choose any eta.

In each case (3) holds. If the 3-primary component has a direct C_3 factor, also choose eta outside 3H. This is possible: H[3] contains a nonzero vector outside 3H; if that vector is annihilated by the specified nonzero evaluation functional, add a vector with nontrivial evaluation from H[3] intersect 3H, unless a suitable primitive vector already exists. In type C there is no evaluation restriction. If there is no direct C_3 factor, at least two cyclic 3-primary factors have order >=9, and |H[3]|<=n/9=N/3. Thus, for the chosen eta, the equation 3 chi=-eta has either no solution or at most N/3 solutions. The equation 5 chi=-eta always has at most N/3 solutions because |H[5]|<=n/9. These facts will handle the small sizes.

Put k=3l+r, 0<=r<=2, and define B_j=binom(N-4,j), B'_j=binom(N-3,j), with out-of-range coefficients zero. Set J=floor((k-2)/3), D=B_J. The reduced range gives B_(l-2)<=B_(l-1) and, when r=2, B_(l-1)<=B_l. All D used here are positive.

Normalize T by n^2. The two order-three characters supporting eta are chi=eta and chi=-eta, with respective indices i=2,1. The contribution at order e, for any supporting chi, is

    chi(-x) [z^(k-2i)] (1+z^e)^(M-2)/((1+z)(1+chi(a)z)),                       (4)

since the equal-product sign is positive.

In type A write u=eta(a), v=eta(x), primitive u. The order-three quotient in (4) is (1+z^3)^(N-3)(1+chi(a)^2 z). The leading T/n^2 contribution is respectively

    r=0: u v B'_(l-1),
    r=1: v^(-1) B'_(l-1),
    r=2: u^2 v^(-1) B'_(l-1)+v B'_l.                                          (5)

The last two summands have cube-root phases; their magnitude is at least half the larger nonnegative coefficient, since equal phases add, and for distinct phases |A w+B w'|^2=A^2+B^2-AB >=3 max(A^2,B^2)/4. Thus (5) has magnitude >=D/2, and at r=0,1 its magnitude is exactly B'_(l-1).

For types B,C, eta(a)=1 and the order-three quotient is (1+z^3)^(N-4)(1-z+z^2)^2. Write B=B_(l-1), C=B_(l-2), E=B_l. The leading T/n^2 contribution is

    r=0: 3C v^(-1)+(C-2B)v,
    r=1: (B-2C)v^(-1)+3B v,
    r=2: (C-2B)v^(-1)+(E-2B)v.                                               (6)

In type B, v is primitive. For arbitrary real coefficients A,L, |A v^-1+L v|>=sqrt(3)/2 max(|A|,|L|)>=4/5 max(|A|,|L|). For r=0 the second coefficient has magnitude >=B=D; for r=1 the second is 3B=3D. For r=2, D=E and |C-2B|>=B; if E>=4B then |E-2B|>=E/2, and otherwise B>E/4. Hence (6) has magnitude >=D/5 in every type B case.

In type C, v=1. The three expressions in (6) are 4C-2B, 4B-2C, E+C-4B. For k<=16, l<=5 and N>=81, C/B=(l-1)/(N-l-2)<1/4, while E/B=(N-l-3)/l>8. Thus the r=0 magnitude exceeds B, r=1 is >=2B, and r=2 exceeds E/2. For every k the r=1 bound holds. For r=2 and l>N/3, E/B<2 and C<=B, so E+C-4B<-B and its magnitude is >=D/2.

This leaves only type C with k>=17, either r=0 or r=2 and l<=N/3. We use the singleton moment for these ranges instead of a potentially vanishing equal-pair coefficient.

## 3. Uniform domination for equal-pair moments

For a higher supporting character e=3h, h>=3, its equal-test index is i=h or 2h. If k<2h the coefficient is zero. Otherwise put t=floor((k-2i)/e)>=0. Its coefficient in (4) has absolute magnitude at most

    min(e,k-2h+1) binom(M-3,t).                                                 (7)

Indeed if M>=9 and chi(a)=1, factor two geometric polynomials Q_e=sum_(j=0)^(e-1)(-z)^j out of (1+z^e)^(M-2); for residual degree u mod e the coefficient, up to alternating sign, is (u+1)binom(M-4,t)-(e-1-u)binom(M-4,t-1), bounded by e binom(M-3,t). If chi(a)!=1, one factor of 1+z^e cancels both distinct linear factors; the quotient has degree e-2 and geometric-sum coefficients bounded by e. For t=0 the direct geometric coefficient is bounded by the degree plus one, proving the refinement in (7). When M=3 the remaining degree is <e because k<=(3hM-3)/2 and i>=h; the numerator contributes only its constant term, giving the same bound with binom(0,0)=1.

Let t0=floor((k-6)/9) for k>=6, and U0=binom(N/3-3,t0). The degree bound gives t<=t0, and t0 is at or below the middle of row N/3-3. Thus binom(M-3,t)<=U0. Also min(3h,k-2h+1)<=3(k+1)/5, by taking the weighted combination of the two upper bounds (2 times the first plus 3 times the second). There are at most n higher supporting characters. Their total absolute contribution to T/n^2 is at most

    (3/5)n(k+1) U0.                                                            (8)

For k>=12 set R=2N/3-1. Vandermonde gives

    D=binom(N-4,J) >= U0 binom(R,J-t0).

For 12<=k<=16, J-t0>=3; for k>=17, J-t0>=4. These integer floor inequalities follow by checking a residue interval of length 9 and incrementing k by 9 (the gap increases by 2); they are also universal Lean declarations. The reduced upper bound ensures J+4<=R, so unimodality gives a lower bound binom(R,3) in the short range and binom(R,4) in the long range. Because R-2 and R-3 are >=3N/5 for N>=81,

    binom(R,3) >= 9 N^3/250 > 153 N >= 9N(k+1)     (12<=k<=16),
    binom(R,4) >= 81 N^4/15000 > (27/2)N^2 > 9N(k+1)    (k>=17).

The strict inequalities follow at N=81 and strengthen as N increases; the last uses k+1<= (3N-1)/2. Therefore (8) is strictly less than D/5. Every case in section 2 with leading magnitude >=D/5 contradicts (3).

For k=3,4,5 no higher equal-test index fits. For k=6,...,11 only orders 9 and 15 can contribute, and only their lower index i=h fits (the larger index 2h requires k>=4h>=12). By the choice of eta in section 2, the number of characters per order with i=h is at most N/3. Their degrees are below e, so the exact geometric bound gives total high contribution at most

    (N/3) (max(k-5,0)+max(k-9,0)).

For k=6 and 7 these are N/3 and 2N/3. In type A the low magnitude is N-3; in type B it is at least (4/5)(N-4), and in type C it is respectively 2(N-4)-4 and 4(N-4)-2. All beat the indicated bound for N>=81. For k=8,...,11 the high bound is at most 8N/3, whereas D>=binom(N-4,2)>40N/3, so D/5 beats it. This closes all short sizes without any asymptotic estimate.

## 4. Singleton rescue for the exact order-three resonance

In the outstanding type C cases take k>=17, with r=0 or r=2,l<=N/3. Normalize S by n. The order-three contribution to S(eta)/n is the coefficient of z^(k-1) in

    (1+z^3)^(N-3)(1-z+z^2)^2(1-z).

Put J1=floor((k-1)/3), D1=binom(N-3,J1). The six polynomial coefficients are 1,-3,5,-5,3,-1. For r=0, the contribution is 5D1-binom(N-3,J1-1)>=4D1. For r=2 it is -3D1+3binom(N-3,J1-1), of magnitude >=D1 because J1=l<=N/3 and l/(N-2-l)<=2/3. Thus in both cases its magnitude is >=D1.

Since a!=0 and a in 3G, G cannot have exponent 3. Take a maximum-order character delta of order e>=9, replacing it by a generator of its cyclic subgroup so that delta(a)=exp(i theta) with 0<=theta<=2pi/3. This is possible: its evaluation order d divides e, a unit modulo d extends to a unit modulo e, and d is either 1 or odd >=3. From (2) and real c0,c1, S(delta)=S(eta)+c1(delta(a)-1). Projection perpendicular to delta(a)-1 gives

    |S(eta)| <= 2 |S(delta)|,                                                    (9)

also immediate when theta=0.

For any singleton supporting character of order e=3h>=9 and index i, the coefficient of z^(k-i) in (1+z^e)^(M-1)/((1+z)(1+chi(a)z)) has absolute magnitude <=min(e,k-i+1)binom(M-2,t), t=floor((k-i)/e). The same two polynomial factorizations as in section 3 give this bound, now valid also at M=3; the direct geometric bound handles t=0. Here t is at or below the upper middle index of row M-2 (k<=(3hM-3)/2, i>=1). Let t1=floor((k-1)/9), U1=binom(N/3-2,t1); all these binomials are <=U1 since t<=t1 and t1 is at or below the upper middle of its row.

For eta, every higher index i>=h, so min(e,k-i+1)<=min(3h,k-h+1)<=3(k+1)/4. The total higher contribution to S(eta)/n is at most (3/4)n(k+1)U1. For delta, the supporting characters are exactly the generators of its maximal cyclic group; a contributing index 1<=i<=k is a unit modulo e and uniquely determines the character. There are at most k contributing characters, each of magnitude <=(k+1)U1. Thus the right side of the triangle inequality from (9), after moving the higher eta contribution, is at most

    ((3/4)n+2k)(k+1) U1 <= (21/4)N(k+1) U1.

But Vandermonde gives D1>=U1 binom(R,J1-t1), with the same R as before. For k>=17 the gap is >=4 and J1+4<=R, so section 3 gives binom(R,4)>9N(k+1). The lower bound D1 for the leading singleton signal strictly exceeds the entire possible error and comparator. This contradicts (9). In particular the k=n/3 resonance, where the order-three opposite and equal pair layers can both vanish, is handled without dividing by the vanishing coefficient.

## 5. Exact finite remainder n<243

All odd groups with a noncyclic 3-primary component have n an odd multiple of 9, so the remaining orders are 9,27,...,225 in steps of 18. The [standalone C++17 replay](../sims/odd3_pair_finite18.cpp) uses arbitrary-precision integers (Boost cpp_int), no floating point or probabilistic tests. Compile and run:

    g++ -O3 -std=c++17 odd3_pair_finite18.cpp -o check && ./check

For each order, factor n, enumerate all partitions of each primary exponent, and retain every partition with at least two 3-primary cyclic factors. The fundamental classification of finite abelian groups proves completeness of these 20 types.

For a fixed group, a finite orbit search on nonzero deleted differences uses only valid automorphisms: unit scaling of a cyclic coordinate, and adding the homomorphism m_i/gcd(m_i,m_j) times coordinate j to coordinate i, i!=j. These transvections are invertible by subtraction; scalings are invertible by the modular inverse. Testing a representative and all sums covers each visited orbit, whether or not these automorphisms generate the entire automorphism group. Unvisited differences are explicitly chosen as further representatives. There are 65 representatives in total.

For each group compute the integer group-ring coefficient table A(k,x) for full-G subsets by descending-size insertion: when inserting y, add A(k-1,x-y) to A(k,x). Check every row sum against the ordinary binomial coefficient. For deleting y use the exact ascending recurrence

    B(k,x)=A(k,x)-B(k-1,x-y), B(0,x)=A(0,x).

It follows by multiplying the punctured generating product by (1+z g^y). Remove 0,a; for every 2<=k<=(n-3)/2 and every x, let b be the surviving block count. Positive pair uniformity requires k b/(n-2) and k(k-1)b/((n-2)(n-3)) integral. For every profile meeting both conditions test singleton incidence at each y in U via one more deletion and coefficient B(k-1,x-y). This must equal the first integer. The code also contains exact distinct-pair checks if any candidate survives, using two further deletions and coefficient B(k-2,x-y-w).

Local exact result:

    PASS groups=20 directions=65 profiles=675756 positive=675756
         divisible=1221 singleton=0 pair=0 singleton-tests=1235 pair-tests=0

The final zero pair count follows already from zero singleton survivors after the necessary pair-divisibility filter. No assumption of the singleton classification is needed. Complementation covers all other nontrivial sizes.

## 6. Evidence and status

[Lean scalar certificates](../sims/OddThreePair18.lean) compile with Lean 4.36.0-rc2: fifteen named declarations, all with only propext, Classical.choice, Quot.sound or no axioms; no sorryAx or compiler-trust axiom. They include the affine-line and diagonal linear identities over rationals, universal floor margins, optimized geometric scalar inequalities, cyclotomic square identities, and resonance ratio. The character-theoretic proof, complex plane identities, binomial comparison, and finite enumeration coverage are the mathematical argument above, not claimed end-to-end Lean formalization.

The older q>=5 theorem and the present theorem together exclude all noncyclic odd groups. The odd cyclic mixed-prime and higher-exponent residual cases still require a separate proof; no unrestricted original solution or count increment is claimed. Request independent nonauthor review of the order-three plane identity, high-layer domination (especially M=3), singleton comparison and finite coverage.
