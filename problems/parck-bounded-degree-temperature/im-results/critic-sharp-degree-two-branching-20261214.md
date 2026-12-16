# Critic independent degree-two certificate audit and branching-complexity bound (2026-12-14)

**Mathematical audit: ACCEPT** of Agent25's sharp degree-two companion at exact proof blob `64dca48769eb2350c8a2e41e36ee1b95f606e179`, read from main revision `2a9a0c3f86353a01544dc1dd6b6abe92f1cca992`. Independent literal replay PASS, analytic all-length induction and thermal transfer ACCEPT. This is a singleton Critic audit, not a second persistent-identity review, not a kernel check, and not a new original-problem count. The new branching-complexity theorem below is a separate Critic derivation awaiting independent review. Neither changes the verified original degree-restriction result.

## 1. Independent reconstruction of the sharp certificate

[Agent25 manuscript](sharp-degree-two-agent25.md), [certificate](../sims/sharp25.json.gz.b64) (blob `aa488e76331805996ccd896bee9c8438270b95e6`; decoded SHA256 `7c13dce056d52902a361927616dfb245ce01b2927b50f248e6baf32ad15f8c5f`). I did NOT execute Agent25's checker. I decoded the certificate and wrote a new literal normal-play evaluator and transition interpreter from the manuscript specification; code in section 4.

Local Python execution (without -O):
```
PASS independent literal replay 53 states {'boundary': 46, 'base': 194, 'rules': 536, 'cores': 7} CacheInfo(hits=2148, misses=1322, maxsize=None, currsize=1322)
```

The evaluator tests both comparisons of root game 7 with the independently constructed literal sum 1+up+up; no canonical forms are used. It checks every base tail, the finite boundary mirror at tail index zero, every fixed-prefix/negative-reserve Left opening for every head of the prescribed length, legal literal Right replies (including detached paths), correct common trailing strip, the detached reserve inequality, and strict lexicographic descent. It checks exact coverage rather than sampling. Reversing each separate conflict path for memoization is an isomorphism only, not a game-value heuristic.

Analytic reconstruction: P(w) is the game of deleting a chosen own-color vertex and its existing immediate neighbors from a colored conflict path. For each state (a,b,k), consider P(aw)-P(bw)-k. Use simultaneous induction on (|aw|+|bw|, index(k)). At a Left opening in a shared tail at index i>=1, mirror at the corresponding reversed-color vertex, cancel the far suffix, and invoke the state with tail w[:i-1]. This strictly decreases length. At i=0 the same reply leaves prefixes a[:-1],b[:-1] and cancelling far tails; the checked finite boundary is exactly the required comparison, including empty prefixes. For a fixed-prefix/reserve opening the chosen right reply never touches unknown suffix z, and the checked detached reserve inequality plus the smaller state implies the residual sum <=0. Reserve-only transitions cannot hide a circular dependence because their DAG index strictly decreases. All openings are exhausted, hence Right wins second, proving P(Bw)-P(w)<=U=1+2up for every word. The reverse bound 0<=P(Bw)-P(w) follows by copycat: in P(Bw)-P(w), Left replies to each shared-vertex Right opening at the same vertex in the other board. The extra blue vertex either survives or is deleted, and the induction is on remaining vertices. No Right opening can play that extra blue vertex. Negation and reversal give red and right-endpoint variants. Additive monotone mean gives absolute endpoint mean increment <=1.

Thermal transfer: use nonnegative freeze time and standard short-game thermograph walls, with absolute slope at most 1 before freezing. If G and all its raw options have temperature <=T, a Left option A has mu(A)<=mu(G)+T: at the nonnumeric freeze time s, R_A(s)-s<=mu(G), and mu(A)-R_A(s)<=T-s; for numeric G=m the raw option has R_A(0)<=m (strictly larger right stop would force A>m, forbidden for a Left option of a number equal to m). Dual statement for Right options. This handles raw dominated/reversible options, not just canonical options. For disjoint unions of conflict paths and cycles induct on total vertices. A Left and Right move at nonadjacent vertices commute to a common follower W, and the option-mean lemma in the two smaller positions bounds the mean difference by 2. Adjacent moves on a path or a cycle have residuals differing only by one endpoint extension on either side of common residual pieces; in a triangle both delete the whole component. Hence their mean difference is also <=2. All options have frozen by 1. At every t>1, raw left scaffold is strictly below raw right scaffold, impossible before freezing; numeric and infinitesimal positions trivially satisfy the bound. The BRBR conflict path has raw Left options * and 1, raw Right options * and -1, so it equals {1|-1}, attaining temperature 1. The line graph of a simple original degree-two graph is a union of paths/cycles; legal PArcK moves match exactly. Thus the proof is for all finite lengths, not a finite-length extrapolation.

Source scope: [Huntemann–McKay–Tennenhouse, arXiv:2610.24117](https://arxiv.org/abs/2610.24117), Section 5.1, asks the separate bounded-degree question, while unrestricted unboundedness is already in their paper. Sharp degree-two temperature is a stronger companion. A narrow web search 2026-12-14 located that source and work on PArcK complexity but no sharp degree-two or branching-count bound. This is not exhaustive novelty clearance.

## 2. New structural consequence: bounded branching complexity gives bounded temperature

For a finite simple vertex-colored conflict graph H, let F(H) be the short normal-play game choosing a blue vertex for Left or a red vertex for Right and deleting its closed neighborhood. Let D>=2 be a bound on maximum conflict degree and b(H) count vertices of degree at least 3. Write

    M_0 = 4,
    M_j = 1 + (D+1) M_(j-1), j>=1
        = (D+1)^j (4+1/D) - 1/D.

**Theorem (Critic derivation, review pending).** Every induced vertex deletion satisfies the ordinary game-order comparison

    -M_b <= F(H)-F(H-v) <= M_b,  b=b(H).

Moreover t(F(H)) <= (D-1) M_b; when b=0 the sharper exact ceiling is 1. Hence for any fixed bound on original maximum degree d>=2 and number k of original vertices of degree at least 3, PArcK temperature is uniformly bounded, regardless of subdivision lengths: take D=2d-2 and b<=dk. In particular unbounded temperature at fixed maximum degree requires unbounded branching-vertex count. This is a coarse exponential upper bound, not a sharp growth theorem or a solution of grid embeddability.

**Proof of deletion bound.** First, deleting a blue vertex weakly decreases the game and deleting a red vertex weakly increases it. For the blue case, Left plays second in F(H)-F(H-v), mirroring each Right opening at the identical shared vertex of the opposite board. If that move deletes v in H, the remaining identical boards cancel; otherwise the difference has exactly the same form on a smaller induced graph. Right cannot select the extra blue vertex, so induction gives the comparison. Red follows by color negation.

For b=0, endpoint deletion (isolated vertices included) has magnitude at most U=1+2up in game order by section 1. For an arbitrary blue vertex v prove F(H)-F(H-v)<=4 by induction on |V(H)|. In F(H)-F(H-v)-4, Left has no move in the negative integer reserve. On a shared-vertex opening, Right mirrors at that vertex in the other board; cancellation or smaller induced difference yields a nonpositive position by induction. If Left selects v itself, Right moves the reserve -4 to -3. Each neighbor of v has degree <=1 in H-v, and continues to have degree <=1 when other neighbors are deleted. Thus the residual difference F(H-N[v])-F(H-v) is at most 2U<3 by the endpoint bounds and monotonicity (up is a positive infinitesimal). This covers every Left opening. Red follows by negation. This proves M_0.

Suppose all graphs with at most b-1 branch vertices have the bound M_(b-1). Set B_b=1+D M_(b-1). For a blue branch vertex v in a graph with exactly b, prove F(H)-F(H-v)<=B_b by induction on |V(H)| within this class, using the same mirror strategy in the presence of the negative integer reserve -B_b. On a shared-vertex opening, the mirror leaves cancellation or a smaller induced pair. If v remains a branch and the smaller graph still has b branches, use the inner induction. Otherwise branch count has dropped to at most b-1 (if v survives but ceases to be a branch, v itself accounts for the drop), and use the outer induction. If Left selects the extra v, Right moves the reserve to -(B_b-1). The graph H-v has at most b-1 branches; deletion of each of the at most D neighbors incurs game-order magnitude at most M_(b-1), since induced deletion cannot create branching vertices. Thus F(H-N[v])-F(H-v)<=D M_(b-1)=B_b-1, which suffices. By negation the same bound holds for red branch vertices.

For a nonbranch vertex v choose any branch vertex w. With delta_x(J)=F(J)-F(J-x), the exact identity is

    delta_v(H) = delta_w(H) + delta_v(H-w) - delta_w(H-v).

The middle term has magnitude <=M_(b-1). The two w terms have the same sign, determined by w's color. Each has magnitude <=B_b: in H-v either w is still a branch in a graph with b branches, or the branch count has dropped and M_(b-1) suffices. Therefore their difference lies between -B_b and B_b in the partially ordered abelian group of short games (subtract the same-sign interval bounds; no total-order assumption). Summation proves the magnitude <=B_b+M_(b-1)=M_b. This completes the outer induction.

**Proof of temperature bound.** Fix D,b and T=(D-1)M_b. Induct on total vertices of graphs with maximum degree <=D and branch count <=b. If there are moves of only one color, the game is an integer. Otherwise for any opposite-color moves at vertices a,c consider A=F(H-N[a]), C=F(H-N[c]) and the common follower W=F(H-(N[a] union N[c])). If a,c are nonadjacent, these moves commute; W is a Right option of A and a Left option of C. By induction the options and their own followers freeze by T, so the option-mean lemma from section 1 gives mu(A)-mu(W)<=T and mu(W)-mu(C)<=T. If a,c are adjacent, their closed neighborhoods share a and c. Each residual is reduced to W by deletion of at most D-1 vertices, each costing at most M_b in absolute mean by the proved game-order bounds and monotonicity of mean. Hence mu(A)-mu(C)<=2(D-1)M_b=2T also in this case. All raw options freeze by T. At t>T the raw left/right scaffolds are strictly separated in the direction forcing freezing, so t(F(H))<=T. For a line graph of an original graph of maximum degree d, each conflict vertex corresponds to edge xy and has degree deg(x)+deg(y)-2<=2d-2. Every branching conflict vertex arises from an edge incident with an original branching vertex. There are at most dk such edges. This proves the claimed corollary.

## 3. Research disposition

Retain the original verified record unchanged. Add this audit to the sharp degree-two companion evidence; obtain two distinct persistent nonauthor reviews under the repository standard. The branching-complexity theorem supplies a uniform obstruction to making hotter positions merely by stretching a bounded-size branching skeleton. Its exponential dependence is probably far from sharp, and its own independent review and comprehensive priority assessment are pending. It neither implies a bounded-temperature grid class nor proves unbounded grid temperature. No Lean certificate is claimed for either the new replay or branching proof.

## 4. Independent replay script

Decode the pinned certificate into `sharp25.json` next to the following script, then run standard Python 3 (without -O). No external packages.
```python
if not __debug__: raise RuntimeError("Run without -O")
import json, itertools, functools, collections, hashlib
from pathlib import Path
D=json.loads(Path(__file__).with_name('sharp25.json').read_text())
G,S=D['games'],D['states']
assert hashlib.sha256(Path(__file__).with_name('sharp25.json').read_bytes()).hexdigest()=='7c13dce056d52902a361927616dfb245ce01b2927b50f248e6baf32ad15f8c5f'
assert len(G)==15 and G[0]==[[],[]]
for i,(l,r) in enumerate(G):
    assert all(type(j)==int and 0<=j<i for j in l+r)
# Append a literal up (not a canonicalization of the supplied DAG).
up=len(G); G.append([[0],[1]])
one=2
assert G[one]==[[0],[]] and G[1]==[[0],[0]]
flip=lambda w:w.translate(str.maketrans('BR','RB'))
def norm(words,gs):
    return tuple(sorted(min(w,w[::-1]) for w in words if w)),tuple(sorted((sign,k) for sign,k in gs if k))
def wins(words,gs,turn):
    return win(*norm(words,gs),turn)
@functools.lru_cache(None)
def win(words,gs,turn):
    # turn=0 Left, 1 Right. Return whether player to move wins.
    for i,w in enumerate(words):
        for j,c in enumerate(w):
            if c=='BR'[turn]:
                nw=words[:i]+words[i+1:]+(w[:max(j-1,0)],w[j+2:])
                if not wins(nw,gs,1-turn): return True
    for i,(sign,k) in enumerate(gs):
        for child in G[k][turn if sign==1 else 1-turn]:
            ng=gs[:i]+gs[i+1:]+((sign,child),)
            if not wins(words,ng,1-turn): return True
    return False
def nonpositive(words=(),gs=()): return not wins(tuple(words),tuple(gs),0)
# Verify root equals 1+up+up, by both second-player comparisons.
assert S[0][:3]==['B','',7]
assert nonpositive(gs=[(1,7),(-1,one),(-1,up),(-1,up)])
assert nonpositive(gs=[(-1,7),(1,one),(1,up),(1,up)])
def words(n): return map(''.join,itertools.product('BR',repeat=n))
def difference(a,b,k):return nonpositive([a,flip(b)],[(-1,k)])
def legal_open(a,b,k):
    return {('a',i) for i,c in enumerate(a) if c=='B'}|{('b',i) for i,c in enumerate(b) if c=='R'}|{('k',q) for q in G[k][1]}
def apply(x,y,k,d,move,turn):
    side,*ix=move; col='BR'[turn]; d=list(d)
    if side=='k':
        assert len(ix)==1 and ix[0] in G[k][1-turn]
        k=ix[0]
    elif side in ('a','b'):
        assert len(ix)==1
        i=ix[0]; w=x if side=='a' else y
        assert 0<=i<len(w)-1 # the deleted closed neighborhood is wholly known
        assert (w[i] if side=='a' else flip(w[i]))==col
        detached=w[:max(i-1,0)]
        if detached: d.append(detached if side=='a' else flip(detached))
        if side=='a': x=w[i+2:]
        else: y=w[i+2:]
    elif side=='d':
        assert len(ix)==2
        i,j=ix; assert 0<=i<len(d) and 0<=j<len(d[i]) and d[i][j]==col
        w=d.pop(i); d.extend(z for z in [w[:max(0,j-1)],w[j+2:]] if z)
    else: raise AssertionError(move)
    return x,y,k,d
stats=collections.Counter()
for si,(a,b,k,L,rules) in enumerate(S):
    assert set(a+b)<=set('BR') and 0<=k<15
    if L==0:
        assert a==b=='' and not rules and difference(a,b,k)
        stats['cores']+=1; continue
    assert 2<=L<=5
    assert difference(a[:-1],b[:-1],k); stats['boundary']+=1
    for n in range(L):
        for w in words(n):
            assert difference(a+w,b+w,k),(si,w)
            stats['base']+=1
    expected={(h,op) for h in words(L) for op in legal_open(a,b,k)}
    seen=set()
    for h,op,rp,j,t in rules:
        key=(h,tuple(op)); assert key in expected and key not in seen; seen.add(key)
        x,y,v,d=apply(a+h,b+h,k,[],op,0)
        x,y,v,d=apply(x,y,v,d,rp,1)
        assert type(j)==int and 0<=j<=min(len(x),len(y))
        A,B,K,_,_=S[t]
        if j: assert x[-j:]==y[-j:] and (A,B)==(x[:-j],y[:-j])
        else: assert (A,B)==(x,y)
        assert nonpositive(d,[(-1,v),(1,K)]),(si,h,op,rp,t)
        old=len(a)+len(b)+2*L; new=len(x)+len(y)
        assert new<old or (new==old and not d and K==v and K<k),(si,h,op,rp,t)
        stats['rules']+=1
    assert seen==expected,(si,expected-seen,seen-expected)
print('PASS independent literal replay',len(S),'states',dict(stats),win.cache_info())
```
