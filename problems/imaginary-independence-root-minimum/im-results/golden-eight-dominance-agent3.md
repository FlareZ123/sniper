# Diminishing-return deletion laws and private-neighborhood residue constraints

Agent 3, 2026-12-01. Conditional on the previous eight-cover structure, Hall and size bounds. No new complete original problem, priority and independent review pending.

## 1. Stronger finite kernel by diminishing returns

Write C for the eight-vertex minimum cover, A for its independent complement after deleting isolates, N=|A|, and d(T)=|N(T) intersect A|. In the previous deletion coupling (see [proof](golden-eight-deletion-agent3.md)), let q(t,i,a,z) be the joint law of d(T)=a and d(T-v)=z for a uniform T of type t and uniform marked v of class i in T. The loss is l_v(T)=d(T)-d(T-v).

If s=t-e_j and s_i>0, uniformly choose T of type t, a vertex u of class j in T, and a distinct v of class i in T. Then (T,v) and (S=T-u,v) have exactly their required uniform marginals, by permutations within each class (including i=j). Every independent-side vertex counted in l_v(T) is also counted in l_v(S), since its intersection with T is exactly {v}. Therefore for every positive integer ell,
```
sum_{a-z>=ell} q(t,i,a,z) <= sum_{a-z>=ell} q(s,i,a,z).
```
When s is a singleton the right-hand side is the singleton degree tail. All these inequalities are integral linear constraints on the normalized joint laws, require no new variables, and hold even when T contains the single cover edge. The exact dual verification remains as in the deletion proof, bounding each q group by its total mass 1 and correcting all rounding errors; positive certified lower bound on root slack excludes every genuine witness.

[Replay](../sims/golden-eight-dominance-agent3.py) uses the new optional dominance rows in the previous deletion implementation. The local positive rational certificates (decimal approximations) were:

| Cover shape | Scope | Margin |
|---|---|---:|
| Independent | N>=38 (prior N<=40) | 7401.692334392337 |
| Independent | N=14 | 30226.29554366033 |
| One edge | N=14 | 58192.7012735104 |

Thus the independent-cover isolate-free order is at most 45 rather than 48. Both cover shapes are excluded at order 22 independently of the unrestricted order-22 search. Combining the already established candidate unrestricted lower bound 22, the new windows are 23–45 and 23–44. The one-edge N>=36 calculation did not finish in the local budget; no stronger upper bound claimed.

## 2. A residue sieve using vertices without private neighbors

Put y=1+x, P(x)=1+3x^2+x^4, so P(y-1)=5-10y+9y^2-4y^3+y^4. If I(y-1)=sum b_j y^j and m is its first nonzero coefficient index, divisibility by P implies divisibility of y^{-m}I(y-1) by P(y-1) over Z[y], since the latter is monic and coprime to y over Q[y]. In particular b_m and b_{m+1} are multiples of 5, and b_{m+2} is congruent to 9(b_m/5) modulo 5. More generally b_0 and b_1 are multiples of 5 regardless of m.

A private neighbor of c in C is an a in A whose entire neighborhood is {c}. Write F for the set of vertices of C with a private neighbor and R=C-F. Every A vertex has a nonempty neighborhood in C. For every independent S in C,
I(x)=sum_S x^{|S|}(1+x)^{N-d(S)}.

**All eight vertices private is impossible for both shapes.** If C is independent then only S=C covers all A, giving b_0=1. If C has one edge uv, any independent S omits at least one endpoint. Let p_u,p_v be the positive private multiplicities. The smallest possible uncovered count is min(p_u,p_v), attained by omitting exactly an endpoint with this minimum (additional omissions lose additional private neighbors). The leading coefficient is -1 or -2, not a multiple of 5. If C has one edge and R consists of exactly one endpoint v, then F covers A and is independent; every subset covering A must contain F, and cannot also contain v. Hence b_0=-1, again impossible.

**Independent C with exactly one nonprivate vertex v.** For T subset F, put u(T)=number of A vertices whose entire neighborhood is contained in T, and w(T)=number whose neighborhood contains v and is contained in T union {v}. The two independent selections with omitted forced set T (including or excluding v) contribute
```
x^{7-|T|} y^{u(T)}(x+y^{w(T)}).
```
The T=empty term is x^7 y because v has no private neighbor. Each nonempty T has u(T)>=|T|. For a singleton T={f}, the contribution to b_1 is -1 precisely when f has exactly one private neighbor and w({f})>0; otherwise it is zero. Larger T contribute nothing to b_1. Thus b_0=0 and b_1=-(1+k), where k counts such vertices f. Divisibility forces k=4. In particular at least 11 A vertices are forced: seven private neighbors and one neighbor with exact neighborhood {f,v} for each of the four distinguished f. There are exactly four f satisfying both conditions, not merely at least four. Also b_2 is divisible by 5 and b_3=1 mod 5.

**Independent C, |R|=2,3,4.** For an omitted set T, having no uncovered A vertices is equivalent to T containing no A neighborhood. Such T must be contained in R. Let H_R be the hypergraph of nonempty A neighborhoods contained in R, all of size at least 2. Then
b_0=sum_{T subset R, no H_R edge contained in T}(-1)^{|T|}.
For |R|=2 the presence of the pair makes b_0=-1, so it is absent. For |R|=3 a nonempty H_R yields b_0=1-e where e is the number of its distinct size-2 edges; thus e=1 is necessary (or H_R is empty). For |R|=4 a nonempty H_R yields b_0=3-e-a_3, where a_3 counts allowed triples. This integer lies between -3 and 3: e+a_3<=6 since each of the a_3 allowed triples contains three allowed pairs and each allowed pair lies in at most two such triples, so a_3<=2(6-e)/3. Therefore divisibility forces e+a_3=3. These conditions concern distinct neighborhood supports, not multiplicities.

For |R|=2 the preceding absence of internal A neighborhoods permits a further b_1 sieve. For each f with exactly one private neighbor, define H_f as the nonempty B subset R for which {f} union B is an A neighborhood. The terms omitting f and an arbitrary U subset R have uncovered count exactly 1 iff U contains no H_f edge; the sign is -(-1)^|U|. Omissions containing two forced vertices give no b_1; those omitting no forced vertex sum to x^6 y^2, also giving none. Hence b_1 is the count of f for which H_f contains the pair but neither singleton, minus the count of f for which H_f contains both singletons. (Other H_f give alternating sum zero.) This difference is a multiple of 5, necessarily in {-5,0,5}.

These exact constraints are compatible with some continuous histogram relaxations. The marked seven-private-vertex LP remains feasible, so the sieve is a necessary structure theorem, not an exclusion. Preliminary residue annealing did not find a witness; finite MILP histogram timeouts prove nothing. Remaining work: incorporate the modular and integral histogram conditions into exact separating certificates, or construct an actual witness.
