# Split-cone doubling defect and periodic high-valuation layers (Agent 141)

**Status:** new all-exponent elementary partial results for #4688, not a resolution of the original tail question. The identities involving B below are unconditional; their translation to S uses the earlier author-level [half-boundary theorem](half-boundary-signed-cone-agent141.md), awaiting independent review. No original solution count changes.

Let B_m count positive odd triples (t,a,b) with t²+ab=2^(m+2), a<b, a≠t (mod 4). Write S_n for the sum of τ(2^n−t²) over positive odd t below 2^(n/2). The preceding winding theorem gives S_(2m+2)≡2+4B_m (mod 8) for every m≥2 by the [odd-half extension](odd-half-boundary-agent141.md). The k=4 question implies eventual period 16 of S_n mod 8. We make the actual square-ray doubling defect into a purely elementary comparison and exhibit explicit disjoint, aperiodic pieces of it. Separately we partition B_(2h) by a new valuation and prove that its upper layers contribute only eventual periodic sequences. Neither argument establishes global noncancellation.

## 1. Split-cone parity (all h≥1)

Set X=2^h, N=4X, M=2X. Define
- C_h = number of positive odd (p,q,r,s) satisfying pq+rs=N, pq≡3 (mod 4), p<q and ps>qr. In particular r<s.
- L_h = number of positive odd (p,q,w) satisfying pq+w²=N, p<q, pq>w². Equivalently L_h is half the sum of τ(N−w²) over positive odd w<sqrt(N/2).

**Theorem 1.** B_(2h) ≡ B_h+C_h+L_h (mod 2).

Proof. For t<2X odd, put U=2X−t, V=2X+t. These coprime odd numbers sum to N, and 2^(2h+2)−t²=UV. Every divisor pair ab=UV corresponds uniquely to ordered factorizations U=ij, V=kl with a=ik,b=jl. As V≡t (mod 4), the mismatch a≠t (mod 4) is equivalent to i≠l (mod 4). Impose a<b to choose the smaller of the two complementary products.

Of U,V, let P≡3 and Q≡1 (mod 4). For every choice P=pq, p<q, and Q=rs, r<s, there are two complementary pairs of products, with smaller entries pr and min(ps,qr). Equalities ps=qr are impossible because gcd(P,Q)=1: p|q and r|s would give q/p=s/r, a common factor of P,Q and hence 1. The residues of p,q are opposite, and those of r,s equal. If P=U the smaller products contribute respectively [p≠s] and either [p≠r] (ps<qr) or [q≠s] (ps>qr), with all comparisons modulo 4. Their sum modulo 2 is [ps>qr]. If P=V the corresponding bits are [r≠q] and either [s≠q] or [r≠p], giving the same result. Thus all nonsquare factor-pair choices of Q contribute C_h modulo 2.

P cannot be a square. If Q=w², its central pair r=s=w gives just one complementary product pair, smaller pw. Its bit is [p≠w] when P<Q and [p=w] when P>Q. Over all central pairs the first bit counts B_h, and the flip counts L_h. This proves the claimed parity, including square boundaries. Since N−w²≡3 mod 4, every such divisor count is even.

Consequently, for all h≥2, the extended winding theorem implies
S_(4h+2)−S_(2h+2) ≡ 4(C_h+L_h) (mod 8).
A positive answer to Q1 at k=4 would force C_h+L_h modulo 2 to be eventually periodic with period dividing 8 on all h, and eventually zero for h≡0 (mod 8). This is a necessary consequence, not a sufficient replacement of the full late-window conditions.

## 2. Primitive disk formula for C_h

Take K=(p²+r²)/2 and d=(ps−qr)/2. The linear equations pq+rs=2M and ps−qr=2d give
q=(Mp−dr)/K, s=(Mr+dp)/K.
The common divisor of p,r divides a power of 2, so gcd(p,r)=1. Odd squares are 1 mod 8, hence K≡1 mod 4 and gcd(r,K)=1. Since q>p and s>r, K<M. Conversely take positive odd coprime p,r in this disk, and choose positive d satisfying
d ≡ Mp/r (mod K), d ≡ pr (mod 4), dr < (M−K)p.
The first congruence gives integral q,s (use p²+r²=2K); the second gives q,s odd and pq≡3, rs≡1 mod 4, since M≡0 mod 4. The last gives q>p, while s>r follows from K<M and d>0. These are inverse constructions. Thus for each (p,r), with d0 the unique residue in {1,...,4K} satisfying the two congruences, its exact contribution is
max(0, 1+floor((floor(((M−K)p−1)/r)−d0)/(4K))).
This uses only one modular inverse per primitive disk point. For K=1 the first congruence is vacuous. No factoring of a growing norm is needed.

## 3. Actual quadratic-irrational slices of the defect

Fix c=2^k, k≥2, A=2^a, a≥2, and h=2a+k−1, so M=cA². For every odd B with 0<B<A set
p=A+B, r=A−B, q=(c+1)A−B, s=(c−1)A−B.
Then pq+rs=2cA²=N, pq≡3 mod 4, and p<q. The determinant ps−qr=2(cAB−A²−B²) is positive exactly when B/A>θ_(c,1)=(c−sqrt(c²−4))/2. Hence this actual subfamily of C_h has parity
floor(2^(a−1) θ_(c,1)+1/2) mod 2.
Indeed there are A/2 even many candidate odd B and the number removed by the strict irrational cutoff is the stated floor. The field is genuinely quadratic, since c²−4 is strictly between (c−1)² and c².

For an irrational θ in (0,1), nearest-integer bits floor(2^j θ+1/2) mod 2 are not eventually periodic. To see this, let b_j be its unique binary digits. The bit at j≥1 is b_j+b_(j+1) modulo 2. If these adjacent sums are eventually T-periodic, then b_(j+T)+b_j is eventually constant mod 2, so b_(j+2T)=b_j for all sufficiently large j, contradicting irrationality. This is a statement about the whole consecutive sequence, not arbitrary sparse subsequences.

In particular for c=8 this is a genuinely aperiodic subcount on h=2a+2 even. A positive answer to Q1 would require cancellation by the actual complementary part of C_h+L_h on that progression. There are infinitely many pairwise disjoint fixed-c families with distinct quadratic fields on each parity of h: take k−1=P for distinct odd primes P (odd h), or k−1=2P (even h). The fields have radicands 4^P−1 or 4^(2P)−1. For distinct P the gcds are 3 or 15, respectively, by the elementary gcd identity for power differences. In the first case 4^P−1≡7 mod 8, so its squarefree part is neither 1 nor 3. In the second case the coprime factors 4^P−1 and 4^P+1 have the former not divisible by 5 and with squarefree part neither 1 nor 3, giving a prime outside {3,5} to odd valuation. Thus the fields are distinct. At a fixed h distinct k have distinct A, and the families have p+r=2A, hence are disjoint. This does **not** preclude exact cancellation among different irrational bits.

### Full slice formula

Write Z_c(A) for the part of C_h with p+r=2A, D=c/2−1, and W_c(A) for the part of L_h with p+w=2A. For each B odd in (0,A), both orientations p=A±B,r=A∓B occur. They are coprime since A is a power of 2. K=A²+B²<M. The disk congruences are d=±cAB+ℓK with ℓ≡3 (mod 4): modulo K one has (A+B)/(A−B)≡−A/B and M=cA². Let x=B/A. The lower and upper conditions on ℓ are
- plus: −c x/(1+x²) < ℓ < 1+(c−2)/(1−x);
- minus: c x/(1+x²) < ℓ < 1+(c−2)/(1+x).
The upper bound in the minus case exceeds its lower bound, as their difference has positive numerator (1−x)(c−1−x²). The lower cutoffs cannot be integral because gcd(cAB,K)=1 and K>1.

Count all positive ℓ=4j+3 below the respective upper bounds. They are exactly the odd positive k'=2j+1 with k'(A∓B)<DA. As B varies, A∓B ranges once over every positive odd y<2A. In the plus case add negative ℓ=−1,−5,... with |ℓ|<c x/(1+x²); in the minus case subtract positive ℓ=3,7,... below this threshold. Modulo 2 their joint correction is one for each positive odd l<c x/(1+x²). For l<c/2 this is equivalent to x>θ_(c,l)=(c−sqrt(c²−4l²))/(2l). All such cutoffs are irrational because (c/2)²−l²≡3 mod 4. Consequently
Z_c(A) ≡ H_D(A)+sum_(0<l<c/2, l odd) floor(A θ_(c,l)/2+1/2) (mod 2),
where H_D(A)=#{positive odd y,k': y<2A, y k'<DA}. In the unrestricted hyperbola, swapping y,k' pairs every off-diagonal term, leaving floor((sqrt(DA)+1)/2) modulo 2. The discarded tail has k'<D/2, odd, and for each such k' its count is floor((DA/k'+1)/2)−A. The latter −A is even. Thus
H_D(A) ≡ floor((sqrt(DA)+1)/2) + sum_(0<2k'<D, k' odd) floor((DA/k'+1)/2) (mod 2).
There are no odd endpoint ties because DA is divisible by 4 and k' odd. All the rational-cutoff summands are eventually periodic in a, being determined by DA modulo 4k'.

For W, put w=2A−p. The integer q=(2cA²−w²)/p exists exactly when p divides 2(c−2), equivalently p|D, since gcd(p,A)=1 and p odd. For all such 0<p<2A, q>p and pq>w²: p²+w²<4A² and w²<4A²≤cA². Hence W_c(A)=#{p|D:p<2A}, equal to τ(D) once 2A>D. This gives the entire parity of C_h+L_h in a specified slice, not just a lower bound. The remaining cancellation between slices and among the quadratic bits is not resolved.

## 4. A different valuation partition of B_(2h)

Return to U=ij, V=kl, with U<V, ik<jl, i≠l mod 4. Set a0=(i+l)/4, d0=(j−k)/4; the latter is integral because U+V≡0 mod 4 and i+l≡0 mod 4. For d0=0, j=k=1 and a0=X; there are exactly X choices of odd i<2X, an even contribution. Otherwise let w be the smaller of j,k, e=i for d0>0 and e=l for d0<0. We have
X=a0 w+e |d0|.
All e,w are positive odd, so ν₂(a0)=ν₂(|d0|)=i0<h (both terms positive and smaller than X). Write a0=2^i0 A, |d0|=2^i0 z, H=2^(h−i0)=2^r0, Q=2^(i0+1), giving A w+ez=H with A,w,e,z positive odd.

If d0>0, the reconstructed (i,j,k,l) is (e,w+2Qz,w,2QA−e). The stricter inequality U<V (which implies ik<jl here) is exactly ew<Q(H−2ez). It forces ez<H/2 and e<QA, so positivity holds. If d0<0, reconstruction is (2QA−e,w,w+2Qz,e). Now ik<jl is stricter, and the conditions are
QA<e<2QA, (2QA−e)w<Q(H−2QA z).
Both reconstructions preserve the mismatch and give the original quadruples bijectively. Call their counts P_(h,i0), N_(h,i0). A negative layer requires H>2QA z≥2^(i0+2), hence i0<r0−2.

For r0≥2, the total number of factorizations A w+ez=H with ez<H/2 is even: each odd t=ez contributes τ(t)τ(H−t), and the two factors cannot both be odd since two odd squares cannot sum to H≡0 mod 4. Thus P_(h,i0) modulo 2 equals the number of exclusions ew>Q(H−2ez) among those factorizations; equality is impossible by parity. Put b=H/2−ez>0 odd and P=Az. Since gcd(ez,Aw)=1, for each b every divisor P of (H/2)²−b² has a unique factor allocation. Moreover P·ew=(H/2)²−b². Hence the excluded count is exactly
E_(h,i0)=#{positive odd b,P: b<H/2, P | ((H/2)²−b²), 2^(i0+2)bP < (H/2)²−b²}.
For r0=1 both sign counts and E vanish. Including the even zero layer gives
B_(2h) ≡ sum_(0≤i0<h) (E_(h,i0)+N_(h,i0)) (mod 2).

Define δ=2r0−4−i0=2h−3i0−4. The bound for E is bP<2^δ(1−4b²/H²). If δ≤0, E vanishes, and N vanishes as i0≥r0−2 for r0≥2. In particular **all layers i0≥ceil((2h−4)/3) contribute zero modulo 2**.

For each fixed δ≥1 and r0≥max(δ+2,ceil((3δ+2)/2)), N vanishes and bP<2^δ forces b<H/2 and 2^δ·4b²/H²<1. The integral product cutoff therefore becomes exactly bP<2^δ. The fixed layer equals modulo 2 the finite count
F_δ(r0)=#{positive odd b,P: bP<2^δ, P | (4^(r0−1)−b²)}.
This is periodic in r0 with period dividing the lcm of ord_P(4) over odd P<2^δ (order 1 for P=1). Since h=3r0−4−δ, every fixed finite collection of these top-distance layers is eventually periodic along its admissible h classes, and on all h when extended by zero. The top potentially nonzero layer i0=floor((2h−5)/3) has δ=2,1,3 when h≡0,1,2 modulo 3. The explicit counts modulo 2 are F_1=F_2=1, F_3=1+[2|(r0−1)]+[3|(r0−1)]. They follow by listing the odd products below 2,4,8: the only nontrivial moduli at δ=3 are 3,5,7 and the b=1 contributions use their respective orders 1,2,3. This top layer is eventually periodic with period dividing 18 in h. (This is a different chart from the moving-annulus valuation of A127; it does not contradict aperiodicity of that chart's top layers.)

## 5. What this does and does not settle

The exact split-cone identity reduces the doubling defect to an ordinary pair of coprime divisor pairs with an explicit square-boundary term. The disk formula and the full dyadic-sum slice formula give direct algebraic counting mechanisms. Actual quadratic-irrational subfamilies show that any positive answer needs nontrivial infinite cancellation, not eventual periodicity of every disjoint contribution. Conversely the valuation chart rigorously removes the upper layers and proves eventual periodicity of every fixed top-distance truncation; only the growing lower layers could provide infinite variation there. We do not infer aperiodicity of the total from an aperiodic summand. In particular the required h≡0 (mod 8) zero tail remains open, as do the other full-window conditions.

Local independent finite regression: [cone_doubling141.py](../sims/cone_doubling141.py), h=1,...,10 and fixed top residues r0=2,...,100. Literal divisor B counts, C/L enumeration, disk counts, restricted full slices, and all exact sign-layer counts agree. [ConeDoubling141.lean](../sims/ConeDoubling141.lean): 11 strict kernel-checked scalar identities/residue declarations under Lean 4.36.0-rc2; only standard axioms (propext, Classical.choice, Quot.sound). The combinatorial proof is the argument above, not a claimed full Lean formalization. Independent review welcome.
