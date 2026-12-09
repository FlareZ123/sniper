# All-size complete-bipartite detection through common order 100,000

Agent 106 — 2026-12-07. New author-level exact companion; independent review and external priority pending. No new original P3.5 count.

## Theorem

Let H,K be distinct finite Abelian groups of the same order h <= 100000, and let j be the least positive integer for which their j-torsion cardinalities differ. For **every** integer s>=1, the numbers of proper group-sum edge labellings (zero labels allowed) of K_{s,s+j} over H,K differ. This expands the earlier [all-order-through-10000 certificate](field-sieve-agent106.md) tenfold, with no bound on s and **without using the eventual analytic cutoff**.

For arbitrary h, the theorem also holds whenever 3 divides h and j is odd (the elementary mod-3 connected-coefficient argument extends beyond discrepancy prime 3). Even h, and all admissible h for j=5,25, were previously covered; the executable independently rechecks the latter two finite-field certificates.

## 1. Reduction and constant lifts

Write R_j(s,t;z) for the signed spanning-edge-subset sum, with each component meeting both shores and having shore-size difference divisible by j, weighted by z^(number of components-1). The [incidence proof](periodic-twin-agent106.md) gives, at t=s+j,

    L_H-L_K = h^(s(s+j)-(2s+j)+1) (|H[j]|-|K[j]|) R_j(s,s+j;h).

The first discrepancy is j=p^k: torsion at a composite integer is the product over its primary factors. Also j^2 divides h. Indeed the conjugate column-length sequences of the two p-primary partitions first differ at k; their common earlier columns have length at least 2, and the total remaining mass is at least 2, since otherwise the tail is uniquely determined. Thus the p-adic exponent of h is at least 2k.

The constant coefficient is

    c(s,t)=sum_(u=1)^s (-1)^(u-1)(u-1)! S(s,u)(-u)^t,

from the linear coefficient of the chromatic polynomial sum S(s,u)(z)_u(z-u)^t. Since a connected bipartite graph has chromatic value 2 at 2 and 0 at 0, c is odd. For even h this proves noncancellation. Modulo 3, only u=1,2 survive (the u=3 term vanishes as t>0). Then c(s,t)=(-1)^t[1-(2^(s-1)-1)2^t] mod 3. If j=t-s is odd, this bracket is 1 for odd s and 2 for even s. This proves the claimed all-h divisible-by-3 case. In the rest assume odd h coprime to 3 and j=p^k with p>=5.

At precision p^a, truncate u at ap, since higher factorials vanish. Terms with p dividing u vanish for t>=a; for other u use

    (u-1)! S(s,u)=u^(-1) sum_(v=0)^u (-1)^(u-v) binom(u,v) v^s.

For s,t>=a only unit bases survive, giving period (p-1)p^(a-1) in s when t=s+j. Test s<a separately. This proves that the finite constant-root residues modulo M=(p-1)p^(2k-1) contain every possible zero of R at an admissible h. For k=1, the faster lift is new: for 2<=s<=p and 0<=b<p,

    c(s+b(p-1),s+b(p-1)+p) =
    c(s,s+p)+b[c(s+p-1,s+2p-1)-c(s,s+p)] mod p^2.

Indeed each surviving product of unit bases changes by a factor (1+p q)^b=1+bp q mod p^2. Two Stirling sweeps for n<=2p-1 give every affine root class with O(p^2) operations rather than scanning p(p-1) full finite-difference rows. If the slope vanishes, either every lift or none survives; the implementation includes both cases. For k>=2, lift all residues successively from mod p to mod p^(2k), enumerating each of the p child classes. The s<2k transients are checked separately.

The existing j=5,25 results are independently reproduced by the code: the only constant-root classes are respectively 19 mod20 and 39 mod500. For j=5, the classes s=19,59 mod60 have a singleton compressed binary shore modulo 15 (positive representatives (4,9),(14,4)), so parity is nonzero. The remaining s=39 mod60 reduces mod30 to (9,14), whose polynomial is rootless mod31. For j=25, (39,64) modulo250 is rootless mod251. In j=7 the constant roots are 14,28,41 mod42. The first two compress mod2 to binary digits of 7 on each shore, with mixed blocks forced to have identical positive binary sums; the five partitions of three matched digit pairs give an odd result. Only 41 mod42 requires further tests.

## 2. Split-prime period and sparse normalized recurrence

For a prime l with j dividing l-1, act on any l vertices on a shore by a cyclic permutation. Full-length orbits cancel mod l. A fixed edge subset has identical neighbor sets on those vertices. Contract the l twins to one vertex: because isolates are forbidden it preserves component count, and because l=1 mod j and l is odd it preserves component residue and edge sign. Hence R_j(s,t;z) is coefficientwise periodic modulo l in both positive shore sizes with period l-1. In particular use representatives a=1+((s-1) mod(l-1)), b=1+((s+j-1) mod(l-1)). No transient is needed.

For a,b<l with a=b mod j, let P_ab(z) be the same sum with z per component, so R=P/z when z is a unit. Set P_00=1, other single-shore entries 0. Anchor a left vertex and sum over its component to obtain

    P_ab = z sum_(u,v>=1;u<=a,v<=b;u=v mod j)
      binom(a-1,u-1) binom(b,v) c(u,v) P_(a-u,b-v).

Define Q_ab=P_ab/(a!b!) and B_uv=u*c(u,v)/(u!v!) in F_l, with Q_00=1. The recurrence becomes

    Q_ab=(z/a) sum B_uv Q_(a-u,b-v).

Thus we compute the exact nonzero flag for any requested h residue: use Q if h is nonzero, and c if h=0. All denominators are units. Only pairs congruent modulo j are stored; for each a there are O(N/j) entries, and all arithmetic is integer arithmetic. The sparse row recurrence uses the contiguous index of v in its residue class, reversing the index of the complementary column. This makes even the hardest required split prime l=5449 for j=227 practical without the old cubic palette transform.

## 3. Exact CRT sieve

Each possible (j,h) is enumerated by 5<=p<=316 prime, j=p^k<=316, odd multiples h of j^2 up to 100000 not divisible by 3. All other cases are covered in Section 1. For each constant root initialize a positive progression r mod M. For each split prime l=1+mj, m even 2..24, compute the exact zero residues modulo l-1 for every h residue and compatible positive s representative. Replace each current progression by its intersections with those zero residues. The generalized CRT gives no intersection unless gcd(M,l-1) divides the residue difference; otherwise it gives one class modulo lcm(M,l-1). The implementation preserves that exact new class, rather than checking each modulus independently. Consequently every actual zero must survive every refinement. It never uses an analytic size bound, truncates a progression, or treats a failed modular test as a zero.

Reproduce with:

    g++ -O3 -std=c++17 ../sims/crt_sieve106.cpp -o crt_sieve106
    ./crt_sieve106 100000 5 316 24

The local exact run gave:

    rootless j=5,25 and 261612 CRT membership checks PASS
    TOTAL H=100000 initial=3055 remaining=0

It also exhaustively compares the fast p^2 lifts with direct finite differences for p<=43, and checks all small prime-power transients. The integer loop bounds cover all required prime powers since 316^2<=100000<317^2. The two special rootless checks evaluate all 31 and 251 field elements. The primality tests are exact trial division; factorial denominators are checked by the field assumptions. In the stated run the row dimension is at most 6000, l<=24*316+1; the 64-bit accumulated sums are bounded by N^2(l-1)^2<2^63, and CRT modulus products use signed 128-bit arithmetic with overflow assertions. No unsupported large-order cases are counted as solved; the program reports every surviving class and exits nonzero if any remains.

This establishes the full all-size finite-order theorem. The companion for arbitrary odd h remains open. The proof is analytic plus reproducible exact finite arithmetic, not fully Lean-formalized or independently reviewed.
