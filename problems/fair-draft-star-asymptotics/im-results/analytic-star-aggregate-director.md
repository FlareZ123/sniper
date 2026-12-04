# An analytic sharp star theorem for universal positive-Borda drafts

Director, 2026-12-04. Complete analytic candidate for the explicit star-limit clause of Anholcer–Bartkowiak–Bosek–Grytczuk, [First in, last out: fair drafts along a line and in the long run](https://arxiv.org/abs/2612.02800), v1, §7 Problem 7.2. The more general graph-family equality classification remains open.

**Theorem.** For every n >= 10,000,
```
max sigma(K_{1,n-1}) = 4n-1.
```
In particular the requested limit is 4. The proof is entirely analytic, including the finite threshold; it needs no case enumeration of words, LP, or integer-grid search. It improves the independently and concurrently developed [Agent35 bin-separation candidate](eventual-star-exact-agent35.md), which has threshold 10^8. We independently obtained the aggregate suffix-walk argument before discovering that checkpoint. Both proofs concern the same original star-limit question, not two countable originals. The threshold is not asserted optimal.

## 1. Model and elementary necessities

Write N=n-1 for the number of leaves. A length-m word specifies the order of sincere choices of m goods, each agent's strictly positive additive Borda scores being a permutation of 1,...,m. EFX means that for both orientations of every edge, the observer's own bundle is at least as valuable as the neighbor's bundle after deletion of any one good. A universal word satisfies this for every such profile. Denote the center by c, its pick count by b, and leaf i's count by q_i.

The source Theorem 3.5 gives, for connected graphs on n>=200 vertices, max sigma(G)<3n+3 alpha(G)+95 n^(3/4). For the star, if n>=10000 then m<6n-3+9.5n<16(n-1). We use this published bound only to bound the number of center turns.

Count-gap witness: if observer i has p turns and its neighbor has at least p+2, rank i's designated p goods at the top in chronological order, then p+1 of the neighbor's goods, then the rest. All other agents use chronological ranking of the designated goods. This realizes the word; the selected neighbor goods have total exceeding i's total by m-p(p+2). Thus universality, when m>p(p+2), forces the neighbor's count <=p+1.

Suppose m>=4n is universal with n>=10000. Since m<16N, some leaf has <=15 turns. The count-gap witness forces b<=16, then all leaves have q_i<=b+1<=17 and q_i>=b-1 (if q_i<b-1, use the same witness in the reverse orientation; m>16*18). If b<=3, then m<=3+4N=4n-1, impossible. Hence 4<=b<=16 and all leaves fall in the three classes b-1,b,b+1. Write l,h for the fractions in the lowest and highest classes, respectively, and
```
M=m-b = N mu,   mu=b+h-l,   b-1<=mu<=b+1.
```
In particular l <= (b+1-mu)/2. When b=4, m>=4n implies mu>=4.

## 2. A self-contained adversarial suffix-walk inequality

Fix an oriented edge i->j with both counts positive, and index all goods by their designated turn t=1,...,m. Give turn t weight -1 at an i pick, +1 at a j pick other than its last, and 0 otherwise. Let H(t) be the cumulative weight, H(0)=0, and J(t)=max_{y>=t} H(y). The last level is H(m)=b_j-1-b_i.

The following necessary condition for universality suffices:
```
sum_{t=1}^m J(t) <= (b_i+b_j)(b_j-1).                 (1)
```
Indeed, rank all i,j goods in chronological order for observer i. Insert each third-party good g after the edge goods at times <=y_g, where y_g>=g maximizes H(y_g). Ties among inserted goods are harmless. Every observer pick outranks every later designated good, because a later third-party good is inserted after all earlier edge goods. The other agents rank all goods chronologically, so sincere choices realize the designated chronological allocation. The last j good is the least valuable j good to i. The EFX defect of this explicit profile equals the sum of prefix weights in the constructed decreasing-score ranking:
```
sum_{edge turns t} H(t) + sum_{third-party turns g} J(g).
```
The identity follows because the coefficient of a weight at rank r in the sum of prefixes is m+1-r, its Borda score. The constructed defect must be <=0. Also J(t)-H(t)<=b_j-1, since any future upward change is due to the other positive j picks. There are b_i+b_j edge turns; hence (1). This is a lower-bound construction underlying the source Theorem 2.1, but the proof here does not require the exact-defect theorem.

Two consequences of (1). For a center->leaf arc put d=b+1-q_i in {0,1,2}, and B_c=(2b+1)b. If H(y)>=1, then J(t)>=1 up to y and J(t)>=-d always; thus
```
(1+d)y <= d m+B_c.                                   (2)
```
For a leaf->center arc put B_l=(2b+1)(b-1). If q_i=b-1 then its final level is zero, so any H(y)>=1 forces y<=B_l.

## 3. A single aggregate inequality at the penultimate center pick

Let C(g) and L_i(g) count center and leaf-i picks through chronological turn g. Let t be the penultimate center pick. There are X=t-(b-1) leaf turns through t, and put x=X/N. List all leaf turns in chronological order as g_s (1<=s<=M). For leaf i observing c, its walk is
```
H_i(g)=min(C(g),b-1)-L_i(g).
```
Write J_i for its suffix maximum. By (1), sum over all turns J_i <=B_l. Deleting the b center turns from that sum raises it by at most 2b, because J_i is never below its final level b-1-q_i>=-2. Consequently
```
A := (1/N^2) sum_i sum_{s=1}^M J_i(g_s) <= K/N,
K := (2b+1)(b-1)+2b.                                  (3)
```
For s<=X, every suffix includes t, and sum_i H_i(t)=N(b-1)-X. For s>X, use H_i(g_s) itself and sum_i L_i(g_s)=s, min(C(g_s),b-1)=b-1. Thus
```
A >= [X(N(b-1)-X)+sum_{s=X+1}^M (N(b-1)-s)]/N^2
  = D+(x-mu)/(2N),
D := (b-1)mu-(mu^2+x^2)/2.
```
In particular
```
D <= [K+mu/2]/N.                                     (4)
```

At y=t-1=X+b-2 the center has exactly b-2 picks. On a center->leaf arc the walk is min(L_i(y),q_i-1)-C(y). If q_i>=b and L_i(y)>=b-1 then H(y)>=1. Apply (2), with d=0 for high leaves and d=1 for middle leaves. For high leaves, whenever X>B_c-b+2, their count through t is at most b-2. For middle leaves, whenever
```
x>mu/2+(B_c-b+4)/(2N),
```
their count through t is at most b-2 as well. If both bounds apply, even allowing every low leaf all b-1 picks by t, we obtain
```
x<=b-2+l<=(3(b-1)-mu)/2.
```
In this situation (4)'s left-hand side is bounded below by the exact factorization
```
D >= (mu-(b-1))(9(b-1)-5mu)/8.                        (5)
```
These estimates depend only on counts and one shared center turn, not on enumeration of relative orders.

## 4. Excluding all center counts b>=5

Here 5<=b<=16, mu<=17, N>=9999. The constants above satisfy B_c<=528, B_l<=495, K+mu/2<=540 and (B_c-b+4)/2<=258. Suppose x<=mu/2+260/N. Expanding D gives
```
D >= mu(b-1-5mu/8)-2210/N-33800/N^2
  >= (b-1)(3b-13)/8-2214/N
  >= 1-2214/N > 540/N.
```
The middle inequality uses mu in [b-1,b+1], so b-1-5mu/8 >=(3b-13)/8>0; also 33800/N<4. This contradicts (4). Hence x>mu/2+260/N; the high and middle restrictions in §3 both apply (mu>=4, X>2N>528). By (5), since 9(b-1)-5mu>=4b-14>=6, we obtain
```
e := mu-(b-1) <=720/N.
```
Since e is the middle fraction plus twice the high fraction, l>=1-e>=1-720/N: almost every leaf is low.

Let r=b-2 and z be the r-th center turn. For any low leaf, its leaf->center suffix walk has final level 0. By (1), H_i(y)<=0 for every y>495. If z<=495, then at y=496 every low leaf must already have at least r picks, because min(C(y),b-1)>=r. This is impossible: r l N >=3(N-720)>496. Thus z>495. At y=z every low leaf has at least r picks; none picks at the center's turn, so the same is true at z-1. In particular z-1>=r l N. For any low leaf the reverse center->leaf walk at z-1 is at least 1: the center has r-1 picks and the leaf has at least r=q_i-1. Its final level is -2. By (2),
```
r l <= 2mu/3+(2b+B_c)/(3N) <= 2mu/3+187/N.
```
Substitute l>=1-720/N and mu<=b-1+720/N to obtain
```
(b-4)/3 = r-2(b-1)/3
 <= [720(b-4)+2107]/N
 <= 2827(b-4)/N < (b-4)/3,
```
where 8481<9999<=N. Contradiction. This excludes every b>=5, without assuming that the high class is nonempty.

## 5. Excluding b=4, including the tight aggregate boundary

Now 4<=mu<=5, K=35, and (4) gives D<=38/N. For high leaves B_c<=36, and for middle leaves the sharper bound in (1) is (4+4)(4-1)=24, rather than 36. Thus if x>mu/2+12/N both restrictions of §3 apply. Equation (5) then gives
```
D >= (mu-3)(27-5mu)/8 >=1/4>38/N,
```
a contradiction. We must have
```
x<=mu/2+12/N.
```
Expand D using this bound:
```
D >= (5/8)mu(24/5-mu)-30/N-72/N^2.                   (6)
```
If mu<=24/5, then (5/8)mu>=5/2, and D<=38/N implies mu>=24/5-28/N.

Also x>34/N: otherwise D>=min_{4<=mu<=5}(3mu-mu^2/2)-(34/N)^2/2>=5/2-578/N^2>38/N. So the high-leaf restriction applies: each high leaf has <=2 picks through t. Counting all remaining leaves by their full counts gives x<=mu-3h. Since h>=mu-4, we have x<=12-2mu, hence
```
D >= 3mu-mu^2/2-(12-2mu)^2/2
   = (5/2)(mu-24/5)(6-mu).
```
If mu>=24/5 this and D<=38/N give mu<=24/5+16/N. We have pinned the only possible boundary:
```
24/5-28/N <= mu <=24/5+16/N.
```
The function 3mu-mu^2/2 has derivative of absolute value <=2 on [4,5], and value 72/25 at mu=24/5. Thus x^2/2>=72/25-94/N from D<=38/N. Since x>=0, comparison with (12/5)^2/2 shows x>=12/5-79/N (if x<12/5 use (12/5-x)(12/5+x)<=188/N). Also h>=4/5-28/N.

The previous aggregate bound threw away a strictly positive early-time contribution. At every leaf turn g_s with s<=X, every high leaf has J_i(g_s)>=H_i(t)>=1; every low leaf has J_i>=0 from its final level; each middle leaf has J_i>=-1, and if it has no pick yet it has H_i(g_s)>=0. At most s middle leaves have picked anything. Therefore
```
(1/N)sum_i J_i(g_s) >= h-s/N >=4/5-28/N-s/N.
```
The baseline used in §3 for these turns was 3-x<=3/5+79/N. For the first S=floor(N/5) leaf turns (all before t since x>=12/5-79/N), we can add the difference between these bounds to the aggregate lower bound, even if an individual difference is negative. The normalized gain is at least
```
Delta = (S/N)(1/5-107/N)-S(S+1)/(2N^2)
      >= (1/5-1/N)(1/5-107/N)-(1/5)(1/5+1/N)/2
      >=1/50-22/N.
```
Equation (6), the upper bound mu<=24/5+16/N and mu<=5 give D>=-81/N. Thus the original baseline is >=-84/N. Adding the gain proves
```
A >= 1/50-106/N > 35/N
```
since N>=9999. This contradicts (3). The early-time correction is essential: the uncorrected aggregate inequality by itself admits the spurious limiting point mu=24/5, x=12/5.

The contradiction for every b proves the claimed upper bound.

## 6. Matching construction (source Theorem 6.4)

For completeness, write the N leaves in any order P0. Choose three permutations P1,P2,P3 whose position sum for each leaf is <=2N. Take P1 increasing; split the decreasing order into the parity of N and the other parity, and use the two concatenations of those blocks as P2,P3. For odd N=2d+1 the position sums are 3d+3; for even N=2d they are 3d+1 or 3d+2, hence <=2N for N>=3. Use
```
c P0 c c P1 P2 P3
```
of length 4N+3. Center observing a leaf: any three surviving leaf goods can be paired to the center's three chronologically earlier picks, since at least two of the three come after the last center pick. Leaf observing the center: its first pick outranks either of the center's last two goods, and its last three goods have total at least 6N+3-(u1+u2+u3)>=4N+3=m by the chronological Borda floor m+1-p at turn p. Every two surviving center goods contain at least one of its last two goods, and the other has value <=m. Therefore EFX holds in both directions. This is the known source lower construction, also checked directly by Agent35; no novelty is claimed for it.

## 7. Evidence, scope and next obligations

The only external mathematical input to the upper proof is the source's Theorem 3.5 (the stated finite linear bound), used for the initial reduction b<=16. The adversarial ranking and all remaining inequalities are proved above. An [exact-arithmetic diagnostic](../sims/star_aggregate_director.py) replays 8,828 adversarial arc rankings and 1,000 aggregate baselines, and checks the constant inequalities and rational polynomial identities; this is supplementary and not an exhaustiveness premise. The indexed primary text pp.4, 12, 14 was available; direct arXiv HTML/PDF opening and screenshot were unavailable. The source §7 explicitly asks the star limit and lists the prior interval [4,6]. Targeted searches on 2026-12-04 did not locate a pre-existing exact star limit beyond the concurrent repository proof, but this is scoped rather than exhaustive priority evidence. Independent persistent A/B and final source/priority gates remain mandatory. No new verified-original count. General graph-family attainment and the path additive-error question remain open.
