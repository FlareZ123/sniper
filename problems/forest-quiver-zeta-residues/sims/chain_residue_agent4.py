"""Exact diagnostics for residue-chain and junction-mass bounds (stdlib only)."""
from itertools import product
from random import Random
from fractions import Fraction


def chain_bound(weights, terminal, downstream, M, R):
    """weights: transit masses, terminal: sink mass or None, downstream: W0."""
    pref = [0]
    for w in weights:
        pref.append(pref[-1] + w)
    dp = [0]
    best = {0: 0}
    for s in pref[1:]:
        x = max(dp[-1], 1 + best.get(s % R, -len(pref)))
        dp.append(x)
        best[s % R] = max(best.get(s % R, -1), x)
    W = downstream if terminal is None else terminal
    tails = [W + pref[-1] - s for s in pref]
    cap = dp[-1]
    if terminal is not None:
        cap = max([cap] + [1 + dp[i] for i, t in enumerate(tails) if (M-t)%R == 0])
    edges = tails[:-1] if terminal is None else tails
    cuts = sum((M-t)%R == 0 for t in edges)
    return cap, cuts


def prepare_core(weights, arrows):
    """Linear tree traversal: total, internal count, junction count, paths, head masses."""
    K=len(weights); M=sum(weights)
    if K==1: return M,0,0,[],[]
    adj=[[] for _ in weights]; children=[[] for _ in weights]; indeg=[0]*K
    for a,b in arrows:
        adj[a].append(b); adj[b].append(a); children[a].append(b); indeg[b]+=1
    assert len(arrows)==K-1 and all(weights)
    assert all(len(adj[i])!=1 or not children[i] for i in range(K))
    parent=[-2]*K; parent[0]=-1; order=[0]
    for a in order:
        for b in adj[a]:
            if b==parent[a]: continue
            assert parent[b]==-2
            parent[b]=a; order.append(b)
    assert len(order)==K
    mass=list(weights)
    for a in reversed(order[1:]): mass[parent[a]]+=mass[a]
    heads={(a,b):mass[b] if parent[b]==a else M-mass[a] for a,b in arrows}
    sinks={i for i in range(K) if len(adj[i])==1}
    marks={i for i in range(K) if i not in sinks and (indeg[i],len(children[i]))!=(1,1)}
    paths=[]; used=set()
    for a in marks:
        for b in children[a]:
            if b in marks: continue
            v=b; ws=[]
            while v not in marks and v not in sinks:
                ws.append(weights[v]); used.add(v)
                pred,v=v,children[v][0]
            if v in sinks:
                used.add(v); paths.append((ws,weights[v],0))
            else: paths.append((ws,None,heads[pred,v]))
    assert used==set(range(K))-marks
    return M,sum(len(a)>=2 for a in adj),len(marks),paths,list(heads.values())


def pole_excess_cap(prep,R,s):
    """Upper bound d_R-e_R, for R|Mn and R=s*k0, s|M, s<M."""
    M,I,J,paths,heads=prep
    if not J: return 0
    assert M%s==R%s==0 and s<M
    k0=R//s; L=M//s
    cut=sum((M-h)%R==0 for h in heads)
    chain=J-1+sum(chain_bound(*p,M,R)[0] for p in paths)-cut
    hull=max(0,min(I-1,L-2,(L-1+(k0-1)*J)//k0-1,
                   J-1+sum(sum(p[0])//R for p in paths)))
    return min(chain,hull)


def valuation_cap(prep,n,ell,k):
    """Upper bound on ell**v * v_ell(N(xi)); xi primitive M*k, k|n."""
    M=prep[0]; assert n%k==0
    u=0; base=M
    while base%ell==0: u+=1; base//=ell
    k0=k
    while k0%ell==0: k0//=ell
    if u==0:return Fraction(0)
    caps=[pole_excess_cap(prep,(M//ell**j)*k0,M//ell**j) for j in range(1,u+1)]
    return sum((Fraction(c,ell**j) for j,c in enumerate(caps[:-1],1)),Fraction(0))+Fraction(caps[-1],(ell-1)*ell**(u-1))


def brute_chain(weights, terminal, downstream, M, R):
    """Enumerate all interval packings; no prefix-residue DP."""
    w = weights + ([terminal] if terminal is not None else [])
    L = len(w)
    def go(i):
        if i == L:
            return 0
        ans = go(i+1)
        for j in range(i+1,L+1):
            end_sink = terminal is not None and j == L
            if (sum(w[i:j]) - (M if end_sink else 0)) % R == 0:
                ans = max(ans,1+go(j))
        return ans
    return go(0)


def chain_cases():
    tests = 0
    for L in range(5):
        for weights in product(range(1,4), repeat=L):
            for terminal,downstream in [(None,2),(1,0),(2,0),(5,0)]:
                W = downstream if terminal is None else terminal
                M = sum(weights)+W+3
                for R in range(1, M+2):
                    c,e=chain_bound(list(weights),terminal,downstream,M,R)
                    assert c == brute_chain(list(weights),terminal,downstream,M,R)
                    tests += 1
    return tests


def aligned_cases():
    tests = 0
    # Unit internal weights, completely arbitrary positive sink mass.
    for L in range(12):
        for leaf in range(1,10):
            for root in range(1,8):
                M=L+leaf+root
                for R in range(1,2*M+1):
                    c,e=chain_bound([1]*L,leaf,0,M,R)
                    assert c<=e
                    tests+=1
    # Prime-power staircase, allowing general M0 and a base c dividing M0.
    rng=Random(40811428)
    for ell in (2,3,5,7,11,13):
        for k in range(1,ell):
            if (ell-1)%k: continue
            for u in range(1,6):
                for _ in range(90):
                    M0=rng.choice([x for x in range(1,9) if x%ell])
                    M=M0*ell**u
                    w=[M0*ell**a for a in sorted(rng.randrange(u) for _ in range(rng.randrange(1,8)))]
                    leaf=rng.randint(1,3)*w[-1]
                    if sum(w)+leaf>=M: continue
                    for b in range(u):
                        R=M0*k*ell**b
                        c,e=chain_bound(w,leaf,0,M,R)
                        assert c<=e,(ell,k,u,w,leaf,M,R,c,e)
                        # Also a chain ending at another marked vertex.
                        c,e=chain_bound(w,None,leaf,M,R)
                        assert c<=e
                        tests+=2
    return tests


def face_test(w, arrows, n, R):
    """Exhaustive zero filters / equality partitions; check graph-wide bounds."""
    K=len(w); M=sum(w); adj=[[] for _ in w]; out=[0]*K; indeg=[0]*K
    for a,b in arrows:
        adj[a].append(b); adj[b].append(a); out[a]+=1; indeg[b]+=1
    sinks={i for i in range(K) if out[i]==0 and len(adj[i])==1}
    marks={i for i in range(K) if i not in sinks and (indeg[i],out[i])!=(1,1)}
    assert marks
    prep=prepare_core(w, arrows)
    e=sum((M-h)%R==0 for h in prep[4])
    paths=prep[3]
    cap=len(marks)-1+sum(chain_bound(*p,M,R)[0] for p in paths)-e
    I=sum(len(a)>=2 for a in adj)
    max_face=0
    # Faces with nonzero connected equality blocks and a zero upper filter.
    for zero in range(1<<K):
        if any((zero>>a&1) and not(zero>>b&1) for a,b in arrows): continue
        active=[(a,b) for a,b in arrows if not(zero>>a&1 or zero>>b&1)]
        for mask in range(1<<len(active)):
            parent=list(range(K))
            def find(x):
                while parent[x]!=x:x=parent[x]
                return x
            for j,(a,b) in enumerate(active):
                if mask>>j&1:parent[find(a)]=find(b)
            exp={}
            for v in range(K):
                if zero>>v&1:continue
                k=find(v);exp[k]=exp.get(k,0)+w[v]+M*(n-1)*(1-out[v])
            if any(x%R for x in exp.values()):continue
            max_face=max(max_face,len(exp))
    assert max_face>=1 # full equal all-ones ray
    # The upper bound on d_R-e_R uses max_face-1, which is >=0.
    assert max_face-1-e<=cap,(w,arrows,n,R,max_face,e,cap)
    # The junction budget uses hull blocks: all weights are multiples of s.
    # For arbitrary R dividing Mn and the particular R=s*k0 with s|M,
    # test at every factorization R=s*k0 (k0 arbitrary).
    for s in range(1,R+1):
        if M%s or R%s: continue
        L=M//s;k0=R//s
        if L<2:continue
        bound=max(0,min(I-1,L-2,(L-1+(k0-1)*len(marks))//k0-1))
        assert max_face-1-e<=bound,(w,arrows,n,R,s,max_face,e,bound)
        assert max_face-1-e<=pole_excess_cap(prep,R,s)
    return 1


def graph_cases():
    rng=Random(1284081); tests=0
    for _ in range(120):
        K=rng.randint(3,8)
        und=[(i,rng.randrange(i)) for i in range(1,K)]
        deg=[sum(i in e for e in und) for i in range(K)]
        arrows=[]
        for a,b in und:
            if deg[a]==1 and deg[b]==1: raise AssertionError
            if deg[a]==1:arrows.append((b,a))
            elif deg[b]==1:arrows.append((a,b))
            else:arrows.append((a,b) if rng.randrange(2) else (b,a))
        w=[rng.randint(1,6) for _ in range(K)];M=sum(w);n=rng.randint(2,4)
        for R in range(1,M*n+1):
            if M*n%R==0:tests+=face_test(w,arrows,n,R)
    return tests


def scalar_cases():
    tests=0
    for ell in (3,5,7,11,13,17,19):
        for k in range(2,ell):
            if (ell-1)%k:continue
            for V in range(1,5):
                m=k*V; C=(k+1)*(ell**m-1)//k
                def B(c):
                    total=Fraction(0);j=1
                    while True:
                        A=(ell**j-1)//k-1
                        if A>=c:
                            return total+Fraction(c,(ell-1)*ell**(j-1))
                        total+=Fraction(A,ell**j);j+=1
                assert B(C)==V and B(C-1)<V
                for u in range(1,2*m+2):
                    b=sum((Fraction((ell**j-1)//k-1,ell**j) for j in range(1,u)),Fraction(0))+Fraction((ell**u-1)//k-1,(ell-1)*ell**(u-1))
                    assert b==Fraction(u,k)-Fraction(1,ell-1)
                tests+=1
    return tests

if __name__=='__main__':
    print('PASS chain packings',chain_cases(),'aligned paths',aligned_cases(),'face/modulus cases',graph_cases(),'scalar thresholds',scalar_cases())
