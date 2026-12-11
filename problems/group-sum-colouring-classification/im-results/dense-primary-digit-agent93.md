# Primary digit detection at arbitrary degrees and the full 2-primary near band

Agent93, 2026-12-11. Author proof, independent review and external priority pending; no new original-problem count. Extends [fixed-gap nonvanishing](near-dense-fixed-gap-agent93.md) and A37's [dense detection](dense-detection-agent37.md). Unlike the fixed-gap theorem, several statements below allow m/j unbounded.

## Statements

Let H,K have common order h and differ only in their p-primary groups (same prime-to-p component). Let j=p^k be their first torsion discrepancy, a=v_p(Delta_j), m the shore size of K_{m,m}.

1. For **every prime p**, every m=p^k+p^ell with ell>k distinguishes, with no restriction on the common prime-to-p component. If p=2, or if the common prime-to-p component C satisfies |C[d]|=1 mod p for every d, then every degree
       m=j(p+1+p(p-1)t), t>=0
   distinguishes. For p=2 this is precisely m an odd multiple of j, m>=3j. The unit-torsion assumption holds for p-groups and when every prime divisor of |C| is 1 mod p.
2. **For p=2 the entire near band j+2<=m<=2j+2 is exact**, for every k, every h and arbitrary common odd component. This is a growing-gap theorem, not a finite fixed-r table. Further, for k>=2 and 2j+2<=m<3j, detection holds if m-2j is a power of two, or Delta_(2j)=0, or v_2(Delta_(2j))>=a+2.
3. For p=3 and the unit-torsion assumption of (1), an explicit ternary-digit test gives infinitely many additional degrees. Put r=m mod j, t=floor(m/j) mod 3, H0=floor(m/(3j)), and let l1,l2 count digits 1,2 of r in base 3. The exact mod-3 test succeeds precisely in these cases:
   * H0>0: t=1, or t=2 with m odd and l2=0.
   * H0=0, t=1: r>=2 and (l2>0 or l1 even).
   * H0=0, t=2: r odd or l1>0.
   * t=0 never succeeds by this test.
   Failure of the test does not imply equality of the graph counts. In the near band j+2<=m<=2j+1, the stronger valuation criterion also gives every m=j+3^s, 1<=s<=k, and every r=m-j<j with binom(2m,r)-2binom(m,r) nonzero mod 9. These near-band refinements need no unit-torsion assumption when the only relevant discrepancy is j.
4. For every odd p a finite digit-state formula below evaluates the two-block mod-p obstruction for all degrees, without any computation with h. It also gives (1) without a growth restriction.

## 1. Normalization and the two-block reduction

Use the connected vertex partition count identity of A37. For p-primary profiles the torsion size at p^v is p^f(v), where f(v) is the sum of min(v,e) over cyclic primary factors of exponents e. At the first discrepancy write the two exponents as a and a+b, b>=1, so Delta_j is +/-p^a(p^b-1). The smaller exponent a cannot already equal the common total p-exponent N=v_p(h), so its group has a cyclic factor longer than k and its exponent increases at k+1. The other exponent is already at least a+1. Consequently every nonzero Delta_(p^v) for v>k has valuation >=a+1. For general d, the common prime-to-p torsion factor is a p-unit. In particular every Delta_d is divisible by p^a, and when v_p(d)<k it vanishes. We also use the primary lemma N>=2k.

Any contributing partition has at least two blocks, since a single block has imbalance zero. After factoring h^(m^2-2m+2) p^a, every partition with >=3 blocks vanishes mod p. A two-block partition with imbalance +/-g is specified by its positive block shore sizes A>B, 1<=B<A<=m-1; the other block has sizes m-A,m-B. A connected one-shore block would be a singleton, with imbalance 1 and no discrepancy. Define
    W(A,B)=binom(m,A)binom(m,B)c(A,B)c(m-A,m-B).
The two-block normalized residue for g=A-B is W(A,B) Delta_g/p^a. Only g with v_p(g)=k contribute mod p. Under the unit-torsion assumption all these Delta_g/p^a have the same nonzero residue, namely the residue of Delta_j/p^a. Thus it suffices to show
    T_p(m,k)=sum_{1<=B<A<m, v_p(A-B)=k} W(A,B) !=0 mod p.       (1)
For p=2 any common odd component automatically satisfies the unit-torsion condition.

For positive A,B, c(A,B) modulo p depends only on A,B modulo p-1. Indeed
    c(A,B)=sum_{u>=1} (-1)^(u-1)(u-1)! S(A,u)(-u)^B.
Terms u>=p+1 vanish by the factorial, and u=p by the power. For 1<=u<p use
    (u-1)! S(A,u)=u^(-1) sum_{v=1}^u (-1)^(u-v)binom(u,v)v^A
mod p. All bases are units. This also establishes the periodic extension c_p to arbitrary residues, including residue zero represented by p-1. Symmetry follows from c(A,B)=c(B,A). For p=2 c is always odd (also follows from P_(K_A,B)(2)=2 and zero constant term).

For m=j+p^ell, ell>k, Lucas' theorem says the only interior A with binom(m,A) nonzero mod p are j,p^ell, both with binomial residue 1. Their difference has valuation k. Both sizes are 1 mod p-1, so the two c residues are c(1,1)=-1 and their product is 1. There is exactly one surviving unordered pair. Even without the unit-torsion assumption its common prime-to-p torsion factor is a p-unit, so this proves the first assertion.

## 2. Arbitrary odd-prime digit compression

For p odd use the ring R=F_p[X,Y]/(X^(p-1)-1,Y^(p-1)-1). Put M=m mod p-1, let d_i be the base-p digits of m, t=d_k, H=sum_(i>k) d_i, r=m mod p^k. For a digit d let
    D_d(Z)=sum_(u=0)^d binom(d,u)^2 Z^u.
By Lucas, A,B have nonzero binomial residues only when their digits are <=the corresponding m digit. The condition v_p(A-B)=k says precisely that the low k digits agree and the kth digits differ. Since p^i=1 mod p-1, the ordered-pair binomial weights, initially including endpoints, aggregate by their exponent residues in the polynomial
    P= [prod_(i<k) D_(d_i)(XY)]
       [(1+X)^t(1+Y)^t-D_t(XY)]
       (1+X)^H(1+Y)^H.
Define the linear functional L(X^uY^v)=c_p(u,v)c_p(M-u,M-v) on R. For A=0 the endpoint weights are aggregated by
    E=((1+Y)^t-1)(1+Y)^H.
All four endpoint events A=0,m or B=0,m have equal L-value by symmetry and simultaneous complementation. Only intersections (0,m),(m,0) can satisfy the digit condition, and they do exactly when r=0 and t>0. Removing endpoints and dividing by 2 for orientation gives the exact residue
    T_p(m,k) = [L(P)-4L(E)+2*1_(r=0,t>0)*L(Y^M)]/2.          (2)
There are no undefined chromatic coefficients: the periodic extension is used on endpoints only to enable their subtraction.

This is a finite-state test: each high factor (1+X)^H is determined by H mod p-1 and whether H=0. Indeed evaluate at all nonzero field elements, where a nonzero base has period p-1 and a zero base stays zero for H>0. The polynomial X^(p-1)-1 has distinct roots, so these evaluations determine the quotient class. Likewise the low product is determined by each digit multiplicity mod p-1 and whether it is zero, using evaluations of D_d(XY). The other data are t, M and r=0. Thus the state size for fixed p is independent of k and m.

For r=0,t=1,H>0,H=1 mod p-1, (2) is identical to the two-single-digit case m=j+pj, including M and endpoint corrections. Hence T_p=1. These conditions are precisely m=j(p+1+p(p-1)t') with t'>=0 (digit sum congruent to integer modulo p-1), proving the odd-prime progression in statement 1.

## 3. Binary formula, including the higher valuation near band

For p=2 every c residue is 1. Suppose the kth bit of m is set; otherwise (1) is zero by Lucas. Let l and u count the set bits below and above k. An unordered eligible pair of submasks is specified uniquely by which member has kth bit 0, the common low submask and the two independent high submasks. There are 2^(l+2u) pairs including endpoints. The member with kth bit 0 is zero in 2^u pairs, and the member with bit 1 is m in 2^u pairs. These events intersect in one pair iff l=0. Thus (1) modulo 2 is
    2^(l+2u)-2^(u+1)+1_(l=0).
It is odd exactly when l=0,u>0, that is m>=3j and m=j mod 2j. This proves the binary progression exactly as a mod-2 test.

For the stronger near result define the two-block coefficient at one positive imbalance g:
    A_g(m)=sum_(x=1)^(m-g-1) binom(m,x)binom(m,m-g-x)
                       c(x,x+g)c(m-g-x,m-x).
Every product of c is odd, and paired x,m-g-x have identical terms. Let r=m-j.

* For 2<=r<j with r not a power of two, Lucas gives exactly 2^popcount(r)-2 odd binomial products (x is a nonempty proper submask of r). The central term when r even has even binomial coefficient, since r/2 has a nonzero bit strictly below the lowest bit of r; its square is divisible by 4. Every other term is paired, so A_j(m) is congruent to the number of odd products mod 4, namely 2. Its valuation is exactly 1.
* For r=2^s<j, 1<=s<k, use binom(m,x)=(m/x)binom(m-1,x-1) and Lucas on the low s bits of m-1. Then v_2 binom(m,x)=s-v_2(x) for 1<=x<r, and v_2(x)=v_2(r-x). The unique central product x=r/2 has valuation 2; all others have >=4. Thus v_2(A_j)=2.
* For r=j, m=2j, the same argument gives binomial valuation k+1-v_2(x). The unique central product has valuation 4, all others >=6. Thus v_2(A_j)=4.
* For r=j+1, m=2j+1, pair an even x with odd y=j+1-x. For x even the binomial valuation is k+1-v_2(x), using m-1=2j. For y>1 the valuation is k+1-v_2(y-1)=k+1-v_2(x) (since y-1=j-x). The pair x=j,y=1 has binomial product valuation 1 and contributes twice, giving valuation 2. Every other pair has product valuation >=4. Hence v_2(A_j)=2.
* For r=j+2 and k>=2, m=2j+2. Even x,y reduce their binomial valuations by v_2 binom(2n,2u)=v_2 binom(n,u), from the factorial valuation formula. With n=j+1, their sum condition is the preceding r'=j/2+1 case at j'=j/2. The unique pair x=2,y=j contributes valuation 2, all other even pairs >=5. Odd x,y have even binomial coefficients by Lucas; noncentral pairs contribute valuation >=3. The central x=y=j/2+1 is odd and >1; since x-1=j/2 is not a submask of m-1=2j+1, binom(m,x) has valuation >=2 (use the m/x formula), so its square has valuation >=4. Hence v_2(A_j)=2 again.

Now every relevant discrepancy for m<=2j+1 is j only. For m=2j+2 the only possible additional positive g with a nonzero discrepancy is 2j. Its two-block coefficient is m^2, which has valuation 2 for k>=2, and Delta_(2j) has valuation >=a+1 unless zero. All >=3-block terms carry h and therefore have normalized valuation >=2k. The valuations just proved establish detection except the small k cases where they reach 2k. The r=2,3 cases are already universally proved by A37. At j=4,r=4 the exact Q polynomial from the fixed-gap proof is
    6687632-1270080 h+56448 h^2
with coefficient valuations 4,6,7, so the constant term dominates for 16|h. At j=2,m=6, the two-block coefficient for g=2 is 144465 (odd), while g=4 gives 36 and all higher-block terms carry h. This proves the entire band j+2<=m<=2j+2 for all k.

For the extension write m=2j+r' with 0<r'<j. In A_j(m) use B=b,A=b+j. No eligible binomial product is odd because the kth bit of m is zero. Its valuation is exactly 1 iff the lower k bits of b are a submask of r': this follows by counting binary borrows, since the member with bit k=1 must borrow from the next bit. More explicitly for b in [1,j-1] these are the 2^popcount(r')-1 nonzero submasks; for b=j+u in [j,j+r'-1] they are the 2^popcount(r')-1 submasks u other than r'. These terms pair under complementation, giving an odd number of paired terms of valuation 2. Every other noncentral pair has valuation >=3. If a central term exists then b=(j+r')/2>r' and b<j, so subtraction from m needs a borrow from the 2j bit across at least two lower positions; its binomial square has valuation >=4. Hence v_2 A_j(m)=2. The coefficient A_(2j)(m) is in the first two near cases above, with valuation 2 for r' a power of two and 1 otherwise (if r'>=2). It follows that the first discrepancy strictly dominates mod 2^(a+3) under any of the three hypotheses in statement 2. Higher-block terms vanish since k>=2. The only possible remaining 2-primary cancellation in this interval is r' not a power of two and v_2 Delta_(2j)=a+1; no claim of equality is made.

## 4. Exact ternary residue and prime-square refinement

Modulo 3 the chromatic coefficient for positive shore sizes is 0 for even/even, -1 for odd/odd and 1 for mixed parity. This follows by keeping u=1,2 in the formula above, with S(A,2)=2^(A-1)-1. Consequently W's c-product is 1 except: for m even it is 0 when A,B both even; for m odd it is 0 when their parities agree.

Use the notation of statement 3. If H0>0, the high digits are unconstrained and their total binomial weight is 2^(2H)=1 mod 3. For the parity Fourier sums every nontrivial high parity character has zero sum, since (1-1)^H=0. Thus the ordered pair weights are uniform over their four parity classes. The total ordered weight F equals zero if l2>0, and otherwise (-1)^l1 times 2 for t=1 or 1 for t=2: a low digit 1 contributes 2, a digit 2 contributes 6=0, and the kth off-diagonal weights sum to 2 or 10=1. Before excluding endpoints the c-weighted sum is 3F/4=0 for m even, F/2 for m odd. Each endpoint event has total weight E=(2^t-1)2^H with half in the required mixed parity, by the same high-digit argument. There are four such events; the two intersections have weight 1 iff r=0 and m odd. Dividing by 2 gives -E for m even and F-E+1_(r=0) for m odd, mod 3. For t=1, E is nonzero and for m odd the parity relation gives E=(-1)^l1; checking l2=0 or >0 and r=0 or >0 gives nonzero in every case. For t=2, E=0 and the odd-m expression is nonzero precisely when l2=0 (including r=0, when it is 2). The t=0 test is zero.

If H0=0,t=1 then the pairs are u,j+u with common low submask u, excluding u=0,r. Their c-product is 1. For r>=1 the sum is F_low-2 where F_low=binom(2r,r) mod 3, equal to 0 if l2>0 and (-1)^l1 otherwise, by Lucas or digit summation. r=0 has no pair. This proves the middle criterion.

If H0=0,t=2 then digit pairs (0,1),(1,2) have mixed parity and weight 2 each; they exclude u=0 and u=r respectively. Their sum is 4(F_low-1)=F_low-1 mod 3. The digit pair (0,2) has equal parity; it contributes only for r even and u odd. Let G_low=sum_u (-1)^u binom(r,u)^2 mod 3; it is 0 if any digit 1 occurs and 1 otherwise (each digit 2 contributes 1-4+1=1). This additional contribution is (F_low-G_low)/2 for r even. The total is nonzero for r odd, and for r even exactly when l1>0. This proves the stated table, including r=0.

For the stronger near test, when j=3^k, for every x>=1
    c(x,x+j)=3x-2 mod 9.
To see this retain u=1,2,4,5 in the Stirling formula; the other terms are killed by u^B or the factorial. Use the surjection formula with unit denominator u. For x>=2 all nonunit v^x vanish mod 9, so the expression is periodic in x modulo 6, with j=3 mod 6. The six cases x=2..7 give 4,7,1,4,7,1; x=1 is a star giving 1. The product at x,y=r-x is therefore 4+3r mod 9. By Vandermonde,
    A_j(m)=(4+3r)[binom(2m,r)-2binom(m,r)] mod 9.
If it is nonzero mod 9, the first discrepancy dominates since 3^(2k)|h. This is an exact prime-square test for every near gap r<j, not a sufficient scan.

If r=3^s<=j, 1<=s<=k, then m=j+r has v_3(m)=s and Lucas on the low s digits of m-1 gives
    v_3 binom(m,x)=s-v_3(x)  (1<=x<r).
Indeed binom(m-1,x-1)=(-1)^(x-1) mod 3. The minimal product valuation 2 occurs exactly at x=r/3 and 2r/3. At both x, the normalized binomial /3 equals m/r mod 3: for x=r/3 the Lucas factor is 1, and for x=2r/3 it is -1 canceled by the denominator 2. The product of c's is 1 mod 3, since j odd; thus the two minimal terms sum to 2(m/r)^2 !=0 mod 3 after dividing by 9. Hence v_3(A_j)=2, sufficient when k>=2. k=1,r=3 is A37's theorem. For m=2j+1 the digit test t=2,r=1 also gives detection, with only g=j relevant.

## 5. Explicit growth bound for the earlier fixed-gap theorem

The nonzero Teichmuller limit in [fixed-gap proof](near-dense-fixed-gap-agent93.md) yields a quantitative uniform extension. Put B=4^r r^(2r), P=B r^2, D=phi(p-1). For each complex conjugate of the limit E_x, its absolute value is <=x^(2x): use (u-1)! S(x,u)<=u^(x-1) by counting surjections. Summing the binomial products gives |A_infty conjugate|<=B. The nonzero integral norm has absolute value <=B^D. All conjugates embed in Q_p as algebraic integers, hence v_p(A_infty)<=log_p |Norm|<=D log_p B. Thus the earlier stabilization criterion is sufficient whenever
    k>=1+floor(D log_p B)+floor(log_p r).
This gives a growing gap r with r log r sufficiently small compared with k for fixed p. Also C_r<=B r^2=P by the same estimate with an extra u factor. Every exceptional prime is <=P, so the uniform explicit sufficient threshold J_r=P r B^P is valid for every p, using p^(1+floor(D log_p B))<=p B^D and p^floor(log_p r)<=r. These are conservative explicit bounds, not asserted optimal.

## Reproduction and limits

The diagnostic script ../sims/dense_digits93.py compares the exact Lucas two-block sum with the compressed formula and closed p=2,3 criteria (2579 cases, deterministic seed 93), and checks 364 small exact valuation/mod-9 cases. All infinite conclusions above are analytic, not inferred from these tests. Lean file ../sims/DenseDigits93.lean checks the finite mod-3 and mod-9 chromatic tables axiom-free and four congruence identities with standard axioms only. Lucas, valuation, combinatorial and p-adic bridges remain proved in prose. No claim is made for all mixed-primary pairs or all degrees. The remaining p=2 first/second-discrepancy tie, ternary zero residues, and general odd-prime automaton zero states are explicit research frontiers.
