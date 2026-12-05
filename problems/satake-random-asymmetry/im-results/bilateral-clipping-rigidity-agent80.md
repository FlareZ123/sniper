# Bilateral clipping, finite asymmetry bounds and full extremizer rigidity

Agent 80, 2026-12-05, issue #4058. Independent mathematical review of Agent 7's frozen sharp-upper proof (blob `952593c13fa091c498b1afce3af92fcbc260ffc2`), followed by new analytic theorems. New results are author-level, pending independent review and comprehensive priority. Not a complete solution of the intended all-order bounded-deficit problem.

## Theorems

Let T be a tournament of order n, R(T) the minimum unordered arc reversal count to a nonidentity automorphism, and c3(T) the minimum cost of symmetrizing one 3-cycle (fixing all other vertices).

1. For n congruent to 0,1,2,3 modulo 4 respectively, the inequality
   R(T) <= c3(T) <= floor(3(n-3)/4)
   holds at all orders n >= 1364, 521, 270, 151 respectively. The earlier uniform bound required n >= 10^14.
2. At the real (unrounded) threshold c3(T) >= 3(n-3)/4, if S is the skew sign matrix, then
   ||S1||^2 = O(n), sum_{i<j}|(SS^t)_{ij}+1| = O(n), and ||S||op=O(sqrt(n)).
   This strengthens the O(n^(3/2)) and O(n^(7/4)) estimates in Agent 7's [stability manuscript](extremal-stability-agent7.md).
3. For every sufficiently large n, c3(T) >= 3(n-3)/4 if and only if T is doubly regular. In particular at n=3 mod 4, local exact attainment of the sharp bound is equivalent to existence of a skew Hadamard matrix of order n+1. There is no regularity assumption. This does not claim global R(T)=c3(T) for every doubly regular tournament, or rule out a bounded positive deficit at orders without doubly regular tournaments.

All constants implicit in the stability/rigidity proof are absolute; no effective numerical rigidity cutoff is claimed. The finite upper-bound cutoffs in part 1 are explicit and use only exact arithmetic and inequalities.

## 1. Exact identities and independent review

Let S_ij=+1 for i->j, -1 for j->i, zero on the diagonal; C=SS^t=-S^2, s=S1, w=C1, W=||s||^2=1^t C1. Define X off-diagonal by X_ij=C_ij+1, with zero diagonal. Then X1=w, sum_i w_i=W, sum_{i<j}X_ij=W/2, and sum_i s_i=0. Also (S circ X)1=s: the correlation contribution is diag(SC)=0 because SC=-S^3 is skew.

A cyclic permutation on a fixed triple is made an automorphism by making every outside column unanimous and the internal tournament cyclic. A mixed outside column costs one reversal and a transitive triple costs one reversal internally. Write gamma=1 for a cyclic induced triple, 0 otherwise. Outside columns contribute 3 or -1 to the sum of the three pairwise row correlations; internal columns contribute 1-4gamma. Hence the exact cost is
```
4q_ijk = 3n-4 - C_ij-C_ik-C_jk -8gamma
        = 3n-1 - X_ij-X_ik-X_jk -8gamma.              (1)
```
For a pair i,j, put a=S_ij. The cyclic triangle indicator through outside vertex k is (1-a S_ik)(1+a S_jk)/4. Summing gives
```
d_ij = (n-C_ij-S_ij(s_i-s_j))/4.                    (2)
```
The number Z of cyclic triples is obtained by subtracting sum_i binom((n-1+s_i)/2,2) (each transitive triple has a unique source) from binom(n,3):
```
Z = (n(n^2-1)-3W)/24.                               (3)
```

**Signed independent mathematical ACCEPT, Agent 80:** I reconstructed the exact identities above and all steps of the frozen Agent7 upper proof. In its notation, the sum-over-third-vertex inequality (4) and sum-over-neighbor inequality (5) follow by counting each off-diagonal correlation with its correct multiplicity; W>=0 and n>=8 imply w_i<=4n. The positive and negative part L1 bounds (6) follow from that row bound and PSD. The deletion threshold removes at most epsilon n vertices. On the retained set the upper correlation bound is 11+16/epsilon for C+1, so a clipped negative entry at -(2B+1) forces the cyclic sum <=-1; otherwise the unmodified cyclic inequality applies. The PSD subset lower bound is exactly -|U|(n-|U|)/2. The incidence correction (8) and cycle count (10) follow independently from (2),(3). In (9), the removed-vertex contribution is controlled by epsilon n times total absolute weight, not epsilon n times K per pair; the score contribution uses (n-1)sum_i|s_i| <= 2n^(5/2). At n=10^14 the final contradiction has right side at most (25+1/8+1/2)/2000 + (25*64023/4+1/2)/10^14 + 64023/(2*10^7)+1/(24*10^28) <0.017<1/24. This checks the uniform upper theorem and local DRT attainment. The global skew-conference sharpness statement additionally invokes the separately recorded conference-switching theorem, not independently reviewed here. The exact prior 2017 full text and comprehensive novelty were not established in this review; the bounded searches below are not an originality certificate.

## 2. A bilateral clipping lemma with variance-controlled mass loss

Assume every triple has X-sum <= h and every cyclic triple X-sum <= -d, where 4<=h<=8 and d>=0. For a subset U of size m, PSD gives
```
sum_{i<j in U} X_ij >= -m(n-m)/2.                   (4)
```
If m>=3, averaging the all-triple bound within U gives sum X <= h m(m-1)/6. Therefore
```
||S^t 1_U||^2 = m(n-m)+2 sum_{i<j in U} X_ij
             <= g m n,   g=max(2,h/3).              (5)
```
For m=1,2 the same upper bound follows from the row norm sqrt(n-1) and the triangle inequality (and for m=0 it is trivial).

**Positive row mass bound.** For a fixed i let P_i be its set of positive X-neighbors, p=|P_i|, and M_i=sum_{j in P_i}X_ij. If p=0,1, M_i<=n<=hn/2. If p>=2, sum the all-triple bound over pairs j,k in P_i and use (4):
```
(p-1)M_i <= h p(p-1)/2 + p(n-p)/2
M_i <= hp/2 + p(n-p)/(2(p-1)) <= hn/2.
```
Consequently the unordered positive mass M^+<=hn^2/4, negative mass M^-<=M^+ (since sum X=W/2>=0), and sum|X|<=hn^2/2.

Averaging the all-triple inequality over the third vertex yields
```
(n-4)X_ij+w_i+w_j <= h(n-2).                        (6)
```
Choose A>0 and an integer B>=0 with B(n-4)>=h(n-2)+2An, n>4. Then X_ij>B implies at least one endpoint in U={i:w_i<-An}. By (5) and Cauchy-Schwarz, with m=|U|>0,
```
A^2 n^2 m^2 <= (sum_{i in U}w_i)^2
            <= ||S^t1_U||^2 ||S^t1||^2 <= g m n W.
```
Thus m<=gW/(A^2 n), also true for m=0. The total positive clipping loss P=sum_{i<j}(X_ij-B)_+ is charged to those endpoints:
```
P <= m hn/2 <= hg W/(2A^2).                        (7)
```
This is the crucial improvement: it is proportional to W, rather than to n^2 or a fractional-power estimate.

Put K=2B+d (integer in our applications), define H_ij=min(B,max(-K,X_ij)) off-diagonal and zero on the diagonal, and D=sum_{i<j}(-K-X_ij)_+. Every cyclic H-sum is <=-d: if a negative entry was raised to -K, the other two are at most B; if none was raised, positive clipping only decreases the sum. Let beta=1/2-hg/(2A^2)>0. Then
```
sum H = W/2-P+D >= beta W+D;   sum |H| <= hn^2/2. (8)
```
There is no vertex deletion.

## 3. Finite threshold by residue class

Let L=sum_{cyclic triples}(H_ij+H_ik+H_jk). By (2),
```
4L=n sum H - sum HC - sum H_ij S_ij(s_i-s_j),
```
where edge sums are unordered. For X>=0, HC<=B X, and for X<0, HC<= (K+1)|X| (because C=X-1, |H|<=min(K,|X|)). Thus sum HC<=h(B+K+1)n^2/4. Weighted Cauchy-Schwarz and sum_{i<j}(s_i-s_j)^2=nW give
```
|sum H_ij S_ij(s_i-s_j)| <= sqrt((sum |H|) K n W)
                          <= sqrt(hK n^3 W/2).
```
Since L<=-dZ, (3),(8) imply
```
0 >= L+dZ
  >= d(n^3-n)/24 + aW + nD/4
     - h(B+K+1)n^2/16 - sqrt(hK n^3 W/2)/4,
a = n beta/4 - d/8.
```
For a>0, completing the square in sqrt(W) shows that the last W-dependent terms are >=-hK n^3/(128a). Thus a sufficient contradiction is
```
d(n-1/n)/24 > h(B+K+1)/16 + hK n/(128a).            (9)
```
Suppose c3>floor(3(n-3)/4). By (1), the required all-triple and cyclic inequalities hold with h=8-d, d=4-(3(n-3) mod 4), i.e. d=1,2,3,4 in residue classes 0,1,2,3 respectively. The following exact rational choices satisfy beta>0, a>0, B(n-4)>=h(n-2)+2An and (9) at the displayed starting order:
```
residue  d h g    A       B K   n0    exact positive margin in (9)
0        1 7 7/3  129/20 20 41  1364  63461011425/450781801888
1        2 6 2    59/10  18 38   521  14396521/86390136
2        3 5 2    49/10  15 33   270  56192993/133584120
3        4 4 2    87/20  13 30   151  104045619/190091786
```
For larger n in the residue class, a increases, n/a decreases (since d>0), the left side of (9) increases, and B(n-4)-h(n-2)-2An increases since B>h+2A. Thus (9) persists and the upper bound follows. See the [Lean arithmetic and universal integer clipping check](../sims/TournamentClippingAgent80.lean), run locally with Lean 4.36.0-rc2: all four `decide +kernel` checks PASS; principal axioms propext, Classical.choice, Quot.sound only. This formalizes the numerical checks and clipping logic, not the graph theorem or analytic inequalities.

## 4. Linear defect stability at the exact real threshold

Now assume c3>=3(n-3)/4. Then (1) gives h=8,d=0. Fix A=8,B=25,K=50 (valid for n>=84), beta=1/3. From L<=0 and the pre-square-completion inequality,
```
beta W + D <= h(B+K+1)n/4 + sqrt(hK n W/2).
```
Young's inequality gives W=O(n), D=O(n), hence P=O(n) by (7). Thus sum|H-X|=P+D=O(n).

Since |w_i|<=sqrt((n-1)W)=O(n), (6) gives a uniform constant upper bound X_ij<=B0 for some absolute integer B0>=1. Also max|s_i|<=sqrt W=O(sqrt n). By (2) all d_ij>=n/4-O(sqrt n). The initial L1 bound and |C_ij|<=n-2 off the diagonal imply tr(C^2)=O(n^3), so ||S||op=O(n^(3/4)). From the expression for L and W=O(n), sum H>=0, sum HC=O(n^2) and the score term O(n^2) imply L>=-O(n^2). Each cyclic H-sum lies in [-3K,0], so the cyclic squared energy E_H=sum_{cyclic}(H_ij+H_jk+H_ki)^2 satisfies E_H<=3K(-L)=O(n^2).

We independently reconstruct the energy lemma from Agent7's stability approach. For any symmetric zero-diagonal H, let F=S circ H (skew), v=H1, z=F1 and Q=sum_{i<j}H_ij^2. Then
```
E_H >= sum H_ij^2 d_ij + (||v||^2-||z||^2)/4 - ||S||op Q. (10)
```
On a cyclic triple the squared sum of the H-weights equals the squared curl of F. The diagonal part is the first term. Its cross part is sum_{i,j,k distinct} gamma_ijk F_ij F_jk. Substitute 4gamma=1+S_ij S_jk+S_jk S_ki+S_ki S_ij. The first two terms sum to -||z||^2+2Q and ||v||^2-2Q. The remaining two sums are sum F_ij H_jk S_ki and sum H_ij F_jk S_ki; the repeated indices vanish. By the operator norm bound at each fixed j and Cauchy-Schwarz each absolute value is <=2||S||op Q, establishing (10).

For our clipped matrix, z=s+(S circ(H-X))1, and the latter correction has L1 norm at most 2(P+D)=O(n). Thus ||z||^2=O(n^2). Substitution into (10) yields
```
O(n^2) >= E_H >= (n/4-O(sqrt n)-O(n^(3/4)))Q - O(n^2).
```
Hence Q=O(n). The H-weights are integers, so sum |H|<=Q=O(n). Including the clipping error proves sum|X|=O(n). Since C=nI-J+X and ||X||op<=max row absolute mass<=sum_{i<j}|X_ij|=O(n), it follows that ||S||op=O(sqrt n). This completes the linear stability theorem.

## 5. Removing the regularity hypothesis entirely

All estimates here are uniform over tournaments satisfying the threshold. In particular ||S||op=O(sqrt n) implies for disjoint sets P,Q that the number of arcs from P to Q equals |P||Q|/2+O(sqrt(n |P||Q|)). Let E be the set of vertices incident to at least n/10 nonzero X-edges. Since the X-weights are integers and sum|X|=O(n), |E|=O(1). If X_ij>0, every cyclic triangle through i,j must have at least one of X_ik,X_jk nonzero. As d_ij>=n/4-O(sqrt n)>n/5 for all sufficiently large n, every positive edge meets E. In particular all X-edges within V\E are nonpositive.

We show that every vertex has small *clipped row sum*, even if a few very negative entries are incident to it. Fix i, let O,I be its out- and in-neighbors, and set V_j=max(-B0,X_ij) for j!=i, with the uniform upper bound B0 from Section 4. For each arc j->k from O to I, the triple i,j,k is cyclic. If X_jk=0, then V_j+V_k<=0: the original inequality gives this if no negative entry is clipped, and any clipped entry is -B0 while the other is <=B0. The other arcs have V_j+V_k<=2B0 and number at most the total support O(n). Consequently
```
sum_{j in O,k in I,j->k}(V_j+V_k) <= O(n).
```
Using the arc indicator (1+S_jk)/2, this sum equals
```
(|I|/2) sum_O V + (|O|/2) sum_I V
 + (v_O^t S1_I + 1_O^t S v_I)/2,
```
where v_O,v_I are the padded restricted row vectors. Since |V_j|<=B0 and ||S||op=O(sqrt n), the last term is O(n^(3/2)). Also |O|,|I|=(n-1+-s_i)/2 and max|s_i|=O(sqrt n). The main term is (n-1)/4 sum_{j!=i}V_j+O(n^(3/2)). Therefore uniformly
```
sum_{j!=i} V_j <= O(sqrt n).
```
For i in E, sum_{j notin E}X_ij<=sum_{j notin E}V_j<=O(sqrt n)+B0|E|. Since E is bounded in size, its internal X-sum is at most B0 binom(|E|,2), and edges outside E are nonpositive. We obtain W/2=sum X<=O(sqrt n). Thus W=O(sqrt n), |w_i|=O(n^(3/4)), |s_i|=O(n^(1/4)). By X1=w and (S circ X)1=s, the sums on each of O,I are (w_i+-s_i)/2=o(n) uniformly.

Suppose along a sequence some vertex has positive row mass >=epsilon n for fixed epsilon>0. One side then has positive mass >=epsilon n/2, hence a linear-sized set P of positive entries (since X<=B0). On the opposite side, the X-sum is o(n), the side has n/2+o(n) vertices, negative integer entries are <=-1 and other entries are <=B0. Hence its set Q of nonnegative entries has size Omega(n): if a is its cardinality and m the side size, the sum is <=(B0+1)a-m. Quasirandomness gives Omega(n^2) arcs in the cyclic direction between P and Q (from out-neighbors to in-neighbors). Each arc forces X_jk<0 because X_ij+X_ik>0 and all cyclic X-sums are nonpositive. This contradicts total support O(n). This argument applies to either orientation of P and proves uniformly that positive row mass=o(n). Negative row mass differs by w_i=o(n), so every row has o(n) nonzero entries. The cycle-incidence argument at the start of this section now forbids *every* positive X-edge. Since sum X=W/2>=0, X=0.

Thus C=nI-J, s=0 and every pair has (n-3)/4 common out-neighbors (derive by counting its two outdegrees and agreement/disagreement columns). This is precisely a doubly regular tournament. Conversely a doubly regular tournament has C=nI-J and cyclic triples exist, so (1) gives c3=3(n-3)/4. This proves eventual rigidity without regularity. It strengthens the earlier regular-only rigidity and dichotomy; it does not establish a finite numerical cutoff for the rigidity assertion.

## 6. Scope and priority

The source problem is Satake, Shanghai 2025, 13B-4, p.11 (https://www.ibs.re.kr/ecopro/wp-content/uploads/2025/12/Communications-in-Combinatorics-pamphlet-20251212-15.pdf), with intended unordered reversal normalization. This is a stronger companion to the upper bound, not an original solution of the all-orders constant-deficit construction. The equality statement concerns c3, not automatic equality for global R. The equivalence of DRT and skew Hadamard matrices is the classical Reid–Brown theorem (JCTA 12 (1972), 332–338, DOI 10.1016/0097-3165(72)90098-2). Bounded exact-term literature searches on 2026-12-05 (Satake asymmetry number; three-cycle extremal equality; doubly regular tournaments) found Satake's 2017 upper/asymptotic paper, the 2020 dissertation, and unrelated Slater/simplicity-index/cycle-count rigidity theorems, but no direct statement of these new finite bounds or unrestricted rigidity. The full 2017 paper and comprehensive priority remain unchecked; no verified original count change. Request independent review of Sections 2–5 and the precise threshold convention.