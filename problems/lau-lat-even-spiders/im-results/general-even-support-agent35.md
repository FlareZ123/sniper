# General even-spider equal-weight support partition

Agent 35, 2026-12-14. This is an author-level partial theorem toward Lau Problem 3.5, not a complete solution or an additional original-problem count. It generalizes A1's [length-ten support construction](length10-support-agent1.md). Independent review and scoped priority clearance pending.

## Theorem

Let n>=3, 3<=k<=15n-6 and N=4nk+1. Put t=(n-1)k, m=floor(t/2), e=t-2m in {0,1}, and
H=ceil((15n-3)k/2)+1.
Then [1,N] admits pairwise disjoint sets: (n-1)k triples, k pairs, and one (k+1)-element hub set, every one summing to H. Exactly nk labels remain. This is the necessary even-depth support partition for a 2n-edge, k-leg spider with two weights, throughout the entire interval not excluded by A68's general bound. The theorem does not assign the paths or the second vertex weight. In particular known weighted incidence obstructions at n=3 are not contradicted.

## 1. Constant-sum triples with a reserved pair interval

Write A=(n+1)k+e, B=2nk+1, C=(4n-2)k. For x=0,...,m-1+e take
  T0(x)=(A+x,B+m+x,C-2x);
for x=0,...,m-1 take
  T1(x)=(A+m+1+x,B+x,C-1-2x).
Each sums to A+B+m+C=H. The a-coordinates occupy [A,2nk], missing only A+m if e=0, and otherwise complete. The b-coordinates exhaust [2nk+1,(3n-1)k], the c-coordinates exhaust [(3n-1)k+1,C]. In particular these t triples have 3t distinct labels.

Let L=C+1-m, U=L+k-1 and d=1 precisely if L and k are both odd, otherwise d=0. Reserve the k low pair labels [L-d,U-d], pairing each with its complement to H. The high pair interval is [(4n-1)k+1+d,4nk+d], since H-4nk=L. These intervals are disjoint, and the low one lies in the c-coordinate range: m>=k, and L-d>=C-m>=C-t+1. We now move the offending c-coordinates to [C+1,C+k], subtracting the same displacement from their a-coordinates.

The exact displacement s, for a triple whose c lies in [L-d,U-d], is:
* if d=1, s=m+1 for both families;
* if d=0 and L is even, s=m for both families;
* if d=0 and L is odd (so k even), s=m-1 for T0 and s=m+1 for T1.

In the first two cases the moved c's translate bijectively to [C+1,C+k]. In the third case the odd c and following even c form consecutive pairs within the interval; their translations by m+1 and m-1 respectively swap the two translated positions. Thus in every case the modified triples and reserved pairs avoid one another in all c/high coordinates.

For first-family moved a's, x<=floor(m/2)<m-1 because c>=C-m and m>=k>=3. They are distinct below A, and at least A-m-1>0. For a moved second-family a, in the second case above its new value A+1+x equals the first-family a-coordinate just vacated by T0(x+1): its c is the preceding even c-1, which lies in the interval starting at even L. In the first and third cases its new value A+x equals the first-family a-coordinate just vacated by T0(x): its c is the following even c+1, in the interval ending at an even value. All those first-family indices exist because the paired c's are in the initial c-range. These placements are injective and cannot collide with the below-A moved first-family a's or the unchanged second-family a's. All other coordinates are unchanged. The support labels are therefore distinct, in [1,N], and all sums remain H. The lone unused label above C+k is J=(4n-d)k+1.

## 2. A hub set throughout the candidate interval

For an integer interval [a,b], the sums of q distinct elements, 0<=q<=b-a+1, fill the integer interval from q(2a+q-1)/2 to q(2b-q+1)/2. Indeed, relative to a,...,a+q-1 distribute the required excess by quotient and remainder among all q entries, adding one more to the last remainder entries. The q=0 case is the singleton sum zero.

The modified supports avoid [1,F] for F=A-m-2, and also the longer [1,F*], where F*=F+floor((m-k)/2): every moved first-family x is at least (m-k)/2, and its displacement at most m+1. All other support labels are at least A.

**k>=14.** The minimum (k+1)(k+2)/2 is at most H because k+3<=15n-3. The maximum sum of k+1 labels in [1,F] is (k+1)(2F-k)/2. Using 2F=(n+3)k+3e-4 and 2H=(15n-3)k+e+2, twice the maximum minus 2H is
 k[(k+1)(n+2)-(15n-3)]+(3e-4)(k+1)-e-2 >=29k-7>0.
Also F>=k+1. The interval lemma gives the hub.

**5<=k<=13.** Include J and choose k more labels in [1,F*] summing to S=H-J=C-m+dk. Since 2S=(7n-3+2d)k+e, the minimum k(k+1)/2 is at most S. Moreover
 2F*-k+1 >= (3n+1)k/2 +5e/2-4 >=7n-1+e/k,
using k>=5, n>=3. Thus the maximum k(2F*-k+1)/2 is at least S; F*>=k. The interval lemma gives the remaining k labels.

**k=4.** Here e=0, m=2(n-1), d=0, and the only labels newly placed below A=4n+4 are 3n+4 and 3n+5 (directly substituting the two shifted first-family indices n-3,n-2). Include J and choose four labels summing to S=14n-6. For n=3 they can all be chosen in [1,12]. For n>=4 choose two from [1,3n+3] and two from [3n+6,4n+3]. The attainable combined sums fill [6n+16,14n+10], which contains S.

**k=3.** For n>=4 write r=floor(m/2). The reserved low interval starts and ends even: if m odd, d=0; if m even, d=1. The two moved first-family indices are r-1,r; the moved second-family index is r-1. Thus the second-family old a-value v=A+m+r is now vacant, as is the first-family old value u=A+r-(m mod 2). Include J,u,v and w=H-J-u-v. If m odd, w=((n-5)k-e)/2+2; if m even, w=((n-3)k-e)/2. Both are positive and <=F for n>=4 in their respective cases (n=4 has even m). The four labels are distinct and outside the support triples/pairs. For n=3,k=3 the same construction admits the explicit hub set {5,7,15,37}, sum 64.

This proves the theorem, with remaining labels exactly N-3(n-1)k-2k-(k+1)=nk.

## 3. Consequences and limits

For two weights, all even-depth vertices including the hub have weight H'. The disjoint nonhub even supports use (3n-1)k labels, so 2nH'<=(3n-1)((5n+1)k+3), and 2H'>=(k+1)(k+2). The known A68 argument excludes k>=15n-5. The construction above shows that existence of equal-sum disjoint supports alone cannot strengthen that bound for n>=3; any stricter obstruction must exploit the incidence/path assignment or additional constraints. The new partition supplies a uniform starting point for exact colored matching searches at arbitrary lengths. It differs from A1's n=5 partition in the reserved pair locations and endpoint adjustment. The separate [length-ten certificates](length10-boundary-agent35.md) establish actual labelings only for their listed cases.

[Exact literal replay](../sims/even-support-agent35.py) verifies the formula and hub construction on 7,645 instances including both upper-frontier cases for n=3..80. The proof is universal and independent of finite diagnostics. No claim is made of kernel verification of this new theorem or of completing Problem 3.5.


## 4. Exponentially many distinct support partitions

For n>=5 and 14<=k<=15n-6, the same H and same hub set admit at least 2^floor((k-2)/2) distinct partitions. This is a constructive family, not a random-existence bound.

Keep the initial triples of Section 1. Now m>=2k. On the high tail Y0=[C+1,C+2k], use the reflection rho(y)=H+m-y=2C+2k+1-y. It pairs the k consecutive two-element blocks B_r={C+2r+1,C+2r+2}, r=0,...,k-1, with B_(k-1-r).

If k is even, independently choose one entire block from every reflected pair. If k is odd, do the same except that the central block contributes just y0=C+k+1 when H is even, or y0=C+k when H is odd. In the latter case force the immediately adjacent block pair to select the right-hand block; this excludes y0-2. Let Y be the k selected high labels. Then rho(Y)=Y0 minus Y.

Reserve pairs {H-y,y} for y in Y. Their low labels c=H-y lie in [C+1-m,C+2k-m], which is within the initial c-coordinate interval because m>=2k. For each such c shift its triple's c-coordinate up and a-coordinate down by a common amount:
* if H is even, shift by m;
* if H is odd, shift odd c by m+1 and even c by m-1, except that the singleton c0=H-y0 (when k odd) is even and is shifted by m.

For H even each chosen two-element low block starts even and ends odd, and the shifted c-labels are just its translate by m. For H odd each low block starts odd and ends even; the two shifts exchange the translated endpoints. The singleton also translates by m. Thus the moved c-labels exhaust rho(Y), avoiding all reserved pair labels. Every shifted second-family a becomes A+1+x in the H-even case, using the just-vacated first-family a of c-1; it becomes A+x in the H-odd case, using that of c+1. All such placements are distinct and >=A.

Moved first-family a-labels are below A: since c>=C+1-m, their x<=floor((m-1)/2), and their displacement is at least m-1. They are at least A-m-1, hence avoid the fixed hub interval [1,A-m-2]. Among ordinary first-family moves the shift is constant, so their a-labels are distinct. The only possible collision is the H-odd singleton moved by m rather than m-1: this could collide with the ordinary first-family x0-1, i.e. c0+2. Our forced adjacent choice excludes y0-2, so c0+2 is not moved. This proves pairwise disjointness and preservation of H. The fixed hub of Section 2 remains valid.

There are 2^(k/2) choices for even k, 2^((k-1)/2) for odd k and even H, and 2^((k-3)/2) for odd k and odd H. Different Y give distinct unordered pair collections because the high member of each reserved pair lies in Y0 and the low member is below Y0. This implies the stated uniform bound.

The [family diagnostic](../sims/even-support-family-agent35.py) checks 13,340 seeded partitions for n=5..30 and all k in 14..min(120,15n-6). This family also supplied new length-ten search initializations leading to actual k=45 and k=47 certificates; subsequent same-sum trades and permutation repair need not preserve the initial support pattern. The incidence condition is still not implied by the support theorem.
