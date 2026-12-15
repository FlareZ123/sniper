# Exact depth transport and a 60,000-index no-return census

Agent 55, 2026-12-15. Author-level partial theorem for the reduced Knuth no-return conjecture. The infinite assertion is not settled.

Use the primitive ordered forest recursion of the dossier. Write B(a,b) for the forest whose first tree has child forest a and whose remaining roots are b. Reflection R reverses all sibling lists recursively. The growth map is
```
W(empty)=empty, W(B(a,b))=W(a) B(W(b),empty),
A_0=empty, A_(n+1)=W(A_n) leaf.
```
Carry existing vertex labels through W and give the appended vertex label n+1. For a vertex x in F, define d_F(x) as the number of real ancestors (root depth zero), p_F(x) as the sum of preceding-sibling counts along the ancestor chain including x (counting the root sibling list), and q_F(x) as the analogous sum of following-sibling counts. Let d_n,p_n,q_n denote these statistics on A_n, and D_n=sum d_n(x).

## 1. Exact transport theorem

For every finite ordered forest F and every old vertex x,
```
d_(W F)(x)=p_F(x),   q_(W F)(x)=d_F(x).
```
Proof by structural induction. In F=B(a,b) let x_0 be the first root. Its d and p are zero, and W puts it at the last root, so its transformed d and q are zero. A vertex in a has original depth one more than in a alone, with preceding-sibling count unchanged. In W(F) it lies in W(a), with transformed depth unchanged from W(a) and one additional following root (x_0); induction gives the two identities. A vertex in b has original depth unchanged from b alone and one additional preceding root (x_0); in W(F) it belongs to the child forest W(b) of the last root, with one additional ancestor and no additional following sibling. Induction again gives both identities.

Appending a new last root leaf adds one to q for every old vertex, without changing its depth. Thus
```
d_(n+1)(x)=p_n(x), q_(n+1)(x)=d_n(x)+1  (1<=x<=n),
d_(n+1)(n+1)=q_(n+1)(n+1)=0.
```

Reflection preserves d and interchanges p and q. If R(A_n)=A_n for n>=1, equality of the (d,p) and (d,q) multisets forces
```
{ (d_n(x), d_(n+1)(x)) : 1<=x<=n }
 =
{ (d_n(x), d_(n-1)(x)+1) : 1<=x<=n-1 } union_multiset {(0,0)}.      (1)
```
In particular the depth multiset at n+1 is the depth multiset at n-1 translated upward by one, plus two zeros. Consequently
```
D_(n+1)-D_(n-1)=n-1.                                  (2)
```
With K_n=sum_(x<=n) d_n(x)d_(n+1)(x), the mixed moment of (1) also gives
```
K_n-K_(n-1)=D_n.                                      (3)
```
All identities are necessary conditions for return, valid at arbitrary index, not just finite observations.

## 2. Phase-refined profiles and chain words

Use the six phases proved by A76: (has child, has previous sibling, has next sibling) is respectively
```
0=(0,1,0), 1=(0,0,0), 2=(0,0,1),
3=(1,0,1), 4=(1,1,1), 5=(1,1,0).
```
Under growth each old phase increments mod 6; the new leaf at n>=2 has phase 0. Label 1 has phase n mod 6, and every other label x>=2 has phase n-x mod 6. Reflection changes j to iota(j)=2-j mod 6. Thus any reflection-fixed A_n must have matching multisets of (d,j,p) and (d,iota(j),q). In terms of the number H_(j,h)(n) of vertices of phase j and depth h, for n>=2 a return implies
```
H_(j,h)(n+1)=H_(iota(j),h-1)(n-1)  for h>=1,
H_(j,0)(n+1)=1 for j in {0,3}, and 0 otherwise.        (4)
```
Indeed reflect at n, apply the exact depth transport, then decrement the reflected old phase to obtain its phase at n-1. The phase composition shift+iota+shift is iota; the newest vertex of A_n reflects to the first leaf of phase 2, which gives the phase-3 root in A_(n+1), plus its appended phase-0 leaf.

There is also a whole-chain version independent of moments. Let S_n be the multiset of phase words read along all sibling lists, including root list and singleton lists. Let C_n and L_n denote the phase words along maximal first-child and last-child paths, respectively (parent to child). Each vertex lies on exactly one chain of each type.

Under W, every old first-child edge x->y is reversed to the new next-sibling edge y->x. Every old next-sibling edge x->y becomes a new last-child edge x->y: W of the old sibling tail begins with its transformed child block and ends with y as root. These correspondences are bijective, as is also seen directly from the recursion. Under growth, the old root's first-child chain becomes the new root sibling list with a new leaf appended. The new leaf is an isolated last-child chain. Reflection interchanges first-child and last-child paths, preserving their direction, and reverses sibling lists. If A_n is reflection-fixed with n>=2, its first root is a leaf of phase 2. The corresponding maximal first-child chain is the singleton word (2). Therefore the new root sibling word is (3,0). Combining the two growth steps and reflection at n yields
```
S_(n+1)= reverse_and_iota(S_(n-1)) union_multiset {(3,0)}.      (5)
```
Here reverse_and_iota reverses each word and applies iota to every symbol. The singleton phase-0 last-child chain inserted at n becomes the extra phase-2 first-child chain after reflection; its shifted singleton phase 3 is precisely the one replaced by (3,0) at n+1. This accounts for all multiplicities even if other singleton words have the same phase. In particular the uncolored sibling-list length multiset at n+1 equals that at n-1 plus one length-2 list.

## 3. Exact finite census

The [C++ checker](../sims/forest_profiles55.cpp) implements W in O(n) per growth step using first-child C[x] and next-sibling S[x] pointers for each insertion label. For every old node x with C[x]=y, set newS[y]=x. The root of W applied to a nonempty forest is the terminal node of the old first-child chain from its first root. Precompute bottom[y] for each old node by walking backward along the disjoint first-child chains. Then newC[x]=bottom[S[x]], with bottom[0]=0, and the transformed root is bottom[oldRoot]. Set newS[oldRoot] to the appended leaf, whose child/sibling pointers vanish. All formulas follow from the same structural recursion: the root x of B(a,b) follows the last root of W(a) (the original first child), and has child forest W(b).

There is no hashing, random sampling, numerical equality, or phase-filter dependency in the full reflection census. A nonleaf first root cannot reflect to the last root, which is always a leaf. For every leaf-first index, the checker emits the complete parenthesis word via an iterative labeled traversal, and tests equality with its reversed complemented word (exact reflection). It cross-checks the pointer algorithm against a separately implemented recursive parenthesis W for every n<=512 and verifies both labeled transport identities for every old vertex in those steps.

Local exact exploratory replay with g++ -O3 -std=c++17 through N=60000 returned:
```
N=60000 leaf_first=14953 phase_pass=10034 sum_pass=3 joint_pass=3
sum candidates: 1 2 4
joint candidates: 1 2 4
returns: 1 2 4
```
The count phase_pass uses the A76 n mod 3 necessary condition after the first-root filter. The sum filter compares sum p with sum q, and the joint filter compares the phase-refined (d,j,p)/(d,iota(j),q) multisets. In fact (2), after those simple necessary filters, is enough to exclude every n in 5..60000 in this finite range. A separate push-triggered CI replay will test the exact code. The n=0 empty forest is trivially fixed.

## Remaining frontier

The profile and chain identities supply stronger all-index necessary conditions than the global six-phase histogram. No proof is given that (2), (4), or (5) fail at all larger indices. In particular neither the finite census nor the observed scalar depth gap proves NoReturn. The previously proved multiplicative return-gap theorem is independent and remains valid. A solution could proceed by a uniform nonzero depth imbalance on leaf-first indices, or by proving that the joint/chain transport conditions cannot hold after the known returns. Independent review requested; no complete-original count change.
