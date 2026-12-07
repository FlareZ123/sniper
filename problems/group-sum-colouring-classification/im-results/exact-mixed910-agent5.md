# Exact mixed caps nine and ten, and eventual exact divisibility caps

Agent 5, 2026-12-07; issue #4085. Sequel to [exact caps 6–8](exact-caps678-agent5.md) and [uniform mixed-cap theorem](mixed-primary-cap-agent5.md). Independent review/priority pending; no original P3.5 increment.

## 1. Statements

For known finite Abelian group order h, put b_p=floor(v_p(h)/2), R=prod_p p^b_p>1, k=D-2, X=ceil((R-1)/k), N_D(R)=R+2X. Let U_D(h) be the minimum order of a tree of maximum degree at most D with nonzero signed bipartition imbalance, whose single number of proper incident-sum edge labelings by H identifies all Abelian groups H of order h (zero labels allowed).

**Theorem A.** For mixed R (at least two distinct prime factors),

- D=9 (k=7): U_D(h)=N_D(R)+2 exactly when R=2*3^b with b==4 mod 6; otherwise U_D(h)=N_D(R).
- D=10 (k=8): U_D(h)=N_D(R)+2 exactly when 8 divides R; otherwise U_D(h)=N_D(R).

Thus the exact mixed unbalanced optimum is now classified for every D=3,...,10. Pure prime-power R at arbitrary caps remains covered by the exact earlier marked-component DP; this theorem does not assert new closed forms for pure R at D=9,10.

**Theorem B.** For any k>=2 dividing R, if k is squarefree then U_D(h)=N_D(R) (earlier theorem). If k is nonsquarefree, put a=max_p v_p(k), x=R/k. Then

    x > 4 k^3 a^3  implies  U_D(h)=N_D(R)+2.

Unlike the earlier rich-primary exact theorem, this has no condition on the number, sizes, or complementary product of distinct primary factors. It applies to pure powers, two-primary products and arbitrary larger support. The polynomial threshold is sufficient, not claimed sharp.

A short corollary at the end strengthens the [dyadic balanced asymptotic](balanced-dyadic-agent5.md) to all subsets of a dyadic prime interval.

## 2. Tools from the earlier proofs

For imbalance R, the signed-base histogram digits are c_e=sum_{d>1,d|R,m_d=e} a_H(d), where a_H(d) counts elements of exact order d and m_d counts cut imbalances divisible by d. Their sum plus 1 equals |H[R]|. Factoring it gives every maximal-primary torsion |H[p^b_p]|. The following sufficient decoder was proved in the exact caps 6–8 note: if each prime's own m_{p^i} strictly decreases and every bin contains at most one nonmaximal prime power (i<b_p), then descend by exponent. Any maximal prime powers in the bin are decoded from their maximal torsions and previously known lower primary populations. A single remaining unknown is obtained linearly from c_e, since every prime-power factor of an order d in that bin has exponent at least e, and the coefficient of the unknown is positive.

The capacity grid has X minus hubs connected through degree-2 plus connectors. Give hub i degree 2+w_i, all w_i=k except the final positive one, sum w_i=R-1. Attach private plus leaves to realize those degrees. The nonleaf cut pairs are (P_i,P_i+1) for the prefix sums P_i=ki, 1<=i<X, and other cuts have magnitude 1. For any d>1|R,

    m_d^0 = #{1<=j<R/d : dj==0 or 1 mod k}.

Write t=R/d. For gcd(d,k)>1 this is floor((t-1)/(k/gcd(d,k))). For gcd(d,k)=1 and t=ku+s,1<=s<k, it is 2u+1_{r<s}, r the inverse of d mod k in [1,k-1]. In particular when gcd(R,k)=1, ties are confined to the same k-block, with |t-t'|<=k-2.

A modified prefix P with cumulative deficit s has index (P+s)/k. If a sequence of such indices is increasing and the cumulative deficits increase with increments at most k, and their final increment reaches S=kx-(R-1), it is a valid hub path of x hubs. Prefix insertion can also add one hub without altering any old cut pairs.

For any universal unbalanced tree the established necessity is R|Delta. With imbalance R and x minus vertices the capacity deficit is S=kx-(R-1). A cut side containing its minus endpoint has imbalance z=ka-s with a its minus count and 0<=s<=S. At capacity (0<=S<k) all such z lie strictly between 0 and R: if a<x, then k-S<=z<=k(x-1)<=R-2, and if a=x its complementary plus-only connected component is a singleton, giving z=R-1. Also for every p and i<b_p a cut of exact valuation i is required. If it is absent, the two primary partitions (i,i) and (i+1,i-1), plus extra ones to reach the given order, have unequal torsions only at valuation i, which cannot occur as a contracted-component gcd, giving identical counts.

## 3. Cap parameter 7 (D=9)

If 7|R use the arbitrary squarefree divisor-cap theorem. Otherwise gcd(R,7)=1. Two nonmaximal different-primary powers cannot tie, since their complementary divisors have gcd at least the product of their primes, >=6, but the difference of distinct complements in one block is at most 5. A same-primary tie must be in the first block, with both complements <=6: in a later block, increasing the complement by a factor at least 2 changes it by >=7. Since R is mixed, for p=2 the complement contains another odd prime and is >=3; for p>=3 it is >=2. Thus same-primary ties can occur only for p=2 with complements 3,6 (R=3*2^b,b>=2), or p=3 with complements 2,6 (R=2*3^b,b>=2). In these families the other primary is maximal, so after repairing the same-primary markers we need only strict decrease within the repeated primary; the decoder of Section 2 then suffices.

For R=3*2^b, put q=2^(b-1), so R=6q. The top two exponents in the repeated 2-primary are tied exactly when b==0 or 2 mod 3: the complementary divisor 6 gives exponent 1 (the inverse of 2^(b-1) is 1,2 or 4), and complement 3 gives exponent 1 iff 2^b is 1 or 4 mod 7. All lower markers are on the grid, since 7*2^i<R for i<=b-2.

- If b==0 mod 3, q==4 mod 7, S=5. At capacity change cumulative deficit to 1 at prefix P=5q (5q==6 mod 7). It supplies valuation b-1; all lower full markers 7*2^i<=7q/2<5q are unchanged. Final deficit is 5.
- If b==2 mod 3, q==2 mod 7, S=3. Change cumulative deficit to 1 at P=3q (3q==6 mod 7). Lower full markers i<=b-3 lie before this change. For i=b-2>=1, the magnitude q/2==1 mod 7 is supplied by its unchanged prefix q/2-1. Final deficit is 3.

Thus capacity works in both tied families and in the untied residue. All listed indices are positive and below X, and the deficit increments are <=7, including the final one.

For R=2*3^b, put q=3^(b-1). The top exponents are tied exactly when b==0 or 4 mod 6: complement 2 has exponent 1 iff 3^b==1 mod 7 (b==0), and complement 6 has exponent 0 iff 3^(b-1)==6 mod 7 (b==4). Lower markers are on the grid since 7*3^i<=7q/3<6q.

- If b==0 mod 6, q==5 mod 7, S=6. At capacity change cumulative deficit to 3 at P=5q (5q==4 mod 7), after all lower full markers. This supplies valuation b-1 and leaves the smaller markers intact.
- If b==4 mod 6, q==6 mod 7, R==1 mod 7, S=0. The valuation b-1 cut must have magnitude jq, j in {1,2,4,5}, none divisible by 7. But at capacity every minus-side cut z=7a is divisible by 7. Thus capacity is impossible. Insert prefix q-1 into the existing grid, adding one hub and the missing marker without removing old pairs.

In the failed capacity case a larger imbalance >=2R has order >N_D(R)+2, and changing x for fixed imbalance R adds two vertices at a time. This proves the exact D=9 formula.

## 4. Cap parameter 8 (D=10)

### 4.1 R odd or exactly divisible by 2

If R is odd, grid ties are confined to a block of length 8, so complementary differences <=6. Two different-primary nonmaximal powers have complement gcd >=3*5>6, and a same-primary tie is impossible: in the first block the smaller complement is >=3 by mixedness and the other is at least triple it, hence >=9; in later blocks their difference exceeds 6. The decoder applies.

If R=2M with odd M>1, q=2 is maximal. For every odd prime power q, its complement t has residue 2 or 6 mod 8. Ties among odd q occur only in one block and their distinct complements differ by 4, so at most one of them can be nonmaximal of a different prime (a common divisor of two distinct odd primes would already exceed 4). Within an odd prime the only possible tie is in the first block at t=2 and 6, hence R=2*3^b, b>=2. The exponents there are tied exactly for even b: the complement 2 gives 1 iff 3^b==1 mod 8, and complement 6 gives 1 for both residues of 3^(b-1) (1 or 3). For even b put q=3^(b-1)==3 mod 8; R=6q, S=7. Change cumulative deficit to 1 at prefix P=5q (5q==7 mod 8). This supplies valuation b-1, and all lower full markers 8*3^i<=8q/3<5q are unchanged. The other primary, 2, is maximal, so the decoder applies after the repair. This is still a capacity tree.

### 4.2 R exactly divisible by 4

Write R=4M with odd M>=3. Then X=(M+1)/2, S=5. Replace the last grid prefix R-4 by R-6 by changing cumulative deficit to 2 there, and leave all other prefixes unchanged. This is feasible at index X-1, with final deficit increment 3. It replaces cut pair (R-4,R-3) by (R-6,R-5).

In the grid m_2=m_4=(M-1)/2; after replacement m_2=(M-1)/2 and m_4=(M-3)/2. For odd q, its complement t=4M/q has residue 4 mod 8. Since odd q is its own inverse mod 8, the grid exponent is M/q-1+1_{q==1 or 3 mod 8}. The correction to odd prime powers is +1 for q=5 and zero otherwise: the old pair contributes to q=3, and the new pair contributes to q=3 and q=5. Since q=5 originally had indicator zero, every new odd exponent is M/q or M/q-1. Distinct odd M/q differ by at least 2, hence all odd exponents are distinct.

For M>9, every odd q exponent is <=M/3<(M-3)/2, so the new 2-primary bins are also isolated. For the only small mixed M=3,5,7,9, respectively, the new prime-power exponents are:

| M | (q,m_q) |
| --- | --- |
| 3 | (2,1),(4,0),(3,1) |
| 5 | (2,2),(4,1),(5,1) |
| 7 | (2,3),(4,2),(7,0) |
| 9 | (2,4),(4,3),(3,3),(9,1) |

Every primary strictly decreases and each tied bin has at most one nonmaximal power. Hence capacity works.

### 4.3 R divisible by 8

Let R=8x. At capacity the deficit S=1. A cut with z even must have s=0 in z=8a-s, and then z is divisible by 8. The required valuation-1 marker cannot occur since b_2>=3. Thus capacity is impossible, and N_D(R)+2 is a lower bound (larger nonzero imbalance has order >N_D(R)+2).

Use x+1 hubs, total deficit 9. Keep full grid prefixes through index x-2, and change cumulative deficit to 2 at index x-1 (prefix R-10), then 4 at index x (prefix R-4). The final deficit increment is 5. The old pair removed is (R-8,R-7), and new pairs are (R-10,R-9),(R-4,R-3). These indices exist because mixedness implies x>=3. The new exponents are

    m_2=x,   m_4=x-1,   m_8=x-2,
    m_{2^i}=x/2^(i-3)-1       for i>=4,
    m_q=2x/q-1+delta_q         for odd q,

where delta_3=2, delta_5=delta_9=1, delta_7=-1, and all other delta_q=0. This follows by reducing the replaced pairs modulo d|R; for odd q only the divisors of offsets 7,10,9,4,3 can change. For x>9 the three high 2-primary exponents are above all the others, since the low odd maximum is <=2x/3+1<x-2 and low 2-primary maximum <=x/2-1.

Among odd q the original exponents 2x/q-1 are distinct odd integers. The increases at q=3,5 cannot collide with larger q; the only potential loss-of-gap of two is q=7 and q'=9, but their original gap is 4x/63>=4 when both divide x. All other changes preserve distinctness (a loss of at most one on a gap of at least two). For a low even power 2^i, put r=2^(i-3)>=2. A collision with odd q requires

    (x/(rq))*(q-2r)=delta_q.

Here x/(rq) is a positive integer. With delta_q=0 no equality is possible by parity. For q=3 the left is negative and delta positive. For q=5 a collision requires r=2,x=10; for q=9 it requires r=4,x=36; for q=7 it requires r=4,x=28 (the other r give a magnitude of q-2r exceeding the allowed correction or the wrong sign). In each of these three cases the colliding powers are both maximal, since x=rq and R=8rq. Thus all ties are harmless under the maximal-bin decoder.

For x<=9 the mixed possibilities are x=3,5,6,7,9. Their prime-power exponents are:

| x | (q,m_q) |
| --- | --- |
| 3 | (2,3),(4,2),(8,1),(3,3) |
| 5 | (2,5),(4,4),(8,3),(5,2) |
| 6 | (2,6),(4,5),(8,4),(16,2),(3,5) |
| 7 | (2,7),(4,6),(8,5),(7,0) |
| 9 | (2,9),(4,8),(8,7),(3,7),(9,2) |

Again within-primary exponents strictly decrease, and at most one nonmaximal power lies in a tied bin. The tree is universal in every case. This proves the D=10 formula.

## 5. Arbitrary nonsquarefree divisor cap, localized suffix

Assume k|R is nonsquarefree, a=max_p v_p(k)>=2, x=R/k. Capacity fails: S=1 and for p^2|k, every p-divisible minus-side cut z=ka'-s must have s=0 and hence be divisible by p^2, so necessary valuation 1 is absent. Thus U>=N_D(R)+2 as before.

We refine the earlier rich-support construction. Define D_i=prod_p p^min(i,v_p(k)), i=1,...,a, with D_a=k. Use x+1 hubs, total deficit S=k+1. List cumulative deficits z_1,...,z_l as D_1,...,D_(a-1); if k odd and R even prepend 2. In all cases 1<=l<=a, all listed deficits are between 2 and k-1 and strictly increasing. Keep the first c=x-l prefix sums at ki, and for j=1,...,l set prefix index c+j to k(c+j)-z_j. Final hub receives the rest of the deficit k+1-z_l, which is between 2 and k-1. This is feasible if x>=l.

For d>1|k each full pair contributes once and at a modified level D_i the cut pair contributes iff d|D_i (since every prime of k divides D_i, the consecutive value 1-D_i cannot be divisible by d). An optional level 2 contributes zero for d|k because k is then odd. Thus if j is the first index with d|D_j, its exponent is c+a-j. These nested bins sum to the successive torsion differences |H[D_j]|-|H[D_(j-1)]| (D_0=1), and factoring those torsion sizes recovers all high prime-power populations. For the special coprime order 2, each pair has an even value, giving m_2=x>c+a-1, a separate high bin.

It remains to show these high bins are isolated from low divisors and the low prime powers are distinct. Unlike the rich-support argument, divisibility k|R gives **exact** grid exponents for all d>1|R:

    m_d^0 = x*A_d/d-1,
    A_d = gcd(d,k) if gcd(d,k)>1, and 2 otherwise.

The high divisors are exactly those with ratio A_d/d=1; all low ratios are <=2/3. Distinct low prime powers have distinct ratios: beyond a prime's exponent in k the ratio is a reciprocal prime power for primes dividing k, or 2/q for primes coprime to k. Across these types equality would require a prime power coprime to p equal to 2p^j, impossible. Within each type equality cannot occur for distinct prime powers.

The suffix removes at most l-1 old pairs and adds l new ones, so |m_d-m_d^0|<=a. More importantly the changes are localized: every removed or added cut value is R minus a positive offset at most C=ka. Indeed at new prefix index c+j=x-l+j the offsets are k(l-j)+z_j and k(l-j)+z_j-1, in (0,ka]; old suffix offsets are even smaller. Because d|R, a divisor d>C is unaffected.

Consider two different low prime powers q,r. If neither changes, their exact grid exponents are already distinct. Otherwise assume q<=C. If r>2kC, the ratio for q is >=1/C and that for r <=k/r<1/(2C). Their grid exponent gap is >x/(2C). If r<=2kC, the distinct rational ratios have difference at least 1/(qr)>=1/(2kC^2) by the nonzero integer cross-product of their numerators. Thus the grid exponent gap is >=x/(2kC^2). Under x>4akC^2=4k^3a^3, every such gap exceeds 2a, so perturbations preserve distinctness. The high-low initial gap x/3 also exceeds 2a; hence no low divisor can enter a high bin. Decode the high levels as above and then descend through distinct low prime-power bins by linear subtraction. This proves the upper N_D(R)+2, and the lower was already established.

## 6. Strengthening the dyadic balanced corollary

The [dyadic asymptotic note](balanced-dyadic-agent5.md) gave, for arbitrary S of B primes in (P,2P], h=prod p^{a_p}, a_p in {2,3}, J=max S, uniformly in D>=3,

    max(2N_D(J),1+B^2/(2L)+B/2) <= B_D(h)
       <= 2N_D(J)+O(B^2/log(2+B)),
    L=floor(log_2(1+4P^2 B)).

These inequalities actually imply matching growth for every nonempty S, with absolute constants:

    B_D(h)=Theta(N_D(J)+B^2/log P).

Indeed if B<=sqrt(P), the upper overhead is O(P)=O(N_D(J)); if B>sqrt(P), log(2+B)> (log P)/2 and the upper overhead is O(B^2/log P). The lower uses L=O(log P) since B<=P. No density assumption B>=P^alpha is needed. Also for B>=2 and all sufficiently large P the balanced upper is uniformly o(P^2): the maximum of B^2/log(2+B) over B<=P is O(P^2/log P) (or split at sqrt(P) as above), and N_D(J)=O(P). Every unbalanced universal tree requires imbalance at least prod p>P^2, so every optimum is balanced eventually, uniformly over *all* S with B>=2, not just the full dyadic interval.

## 7. Evidence and limits

[Lean arithmetic core](../sims/ExactMixed910Agent5.lean): four named declarations kernel-checked under Lean 4.36.0-rc2 with standard axioms only (localized offset, bounded denominator gap, two capacity exclusions). [Exact diagnostic](../sims/check_exact_mixed910_agent5.py), importing previous utilities: PASS 13,884 mixed cap/order pairs (R<8000), 438 literal trees, 13,884 exact decoders, 44 larger two-primary residue cases; additionally 228 large nonsquarefree divisor-cap decoders and 18,104 localized divisor-change checks. Finite tests are diagnostics and not theorem premises. Graph assembly and full decoder remain analytic. The divisor-cap threshold is deliberately coarse. Arbitrary higher mixed caps outside these regimes, exact general mixed balanced orders, independent review and external priority remain open. No original count increment.
