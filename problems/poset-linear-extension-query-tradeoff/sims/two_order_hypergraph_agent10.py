from itertools import combinations
from math import comb

def subsets(n,k):
    return [sum(1<<j for j in c) for c in combinations(range(n),k)]

def mono(e,a,full):
    return e&a==e or e&a==0

def extremal(n):
    q=n//2
    if n%2: return subsets(n,q+1)
    return [e for e in subsets(n,q) if e&1]+[e for e in subsets(n,q+1) if not e&1]

def private(n,H):
    full=(1<<n)-1
    p={}
    for a in range(1<<(n-1)):
        m=[e for e in H if mono(e,a,full)]
        if not m: return None
        if len(m)==1:p[m[0]]=a
    return p if len(p)==len(H) else None

def enlarge(n,H,p):
    full=(1<<n)-1
    H=list(H); cuts=[p[e] for e in H]
    steps=0
    while True:
        pair=next(((i,j) for i in range(len(H)) for j in range(i) if H[i]&H[j]==0),None)
        if pair is None:break
        i,j=pair; e,f=H[i],H[j]; a=cuts[i]
        side=a if e&a==e else full^a
        v=f&side
        assert v and f&~side
        H[i]=e|(v&-v);steps+=1
        for k,g in enumerate(H):
            assert all(mono(h,cuts[k],full)==(i==k) for i,h in enumerate(H))
    assert len(set(H))==len(H)
    assert all(a&b and a&b!=a and a&b!=b for a,b in combinations(H,2))
    return steps

def sum_or(xs):
    r=0
    for x in xs:r|=x
    return r

def enumerate_minimal(n):
    full=(1<<n)-1; cuts=list(range(1<<(n-1))); edges=[e for e in range(1,full+1) if e.bit_count()>=2]
    masks=[sum(1<<a for a in cuts if mono(e,a,full)) for e in edges]
    U=(1<<len(cuts))-1; seen=set(); result=[]
    bycut=[[j for j,m in enumerate(masks) if m>>a&1] for a in cuts]
    def dfs(F,C):
        key=sum(1<<j for j in F)
        if key in seen:return
        seen.add(key)
        if C==U:result.append(tuple(edges[j] for j in F));return
        missing=[a for a in cuts if not C>>a&1]
        a=min(missing,key=lambda a:len(bycut[a]))
        for j in bycut[a]:
            G=F+[j]
            if all(masks[g]&~sum_or(masks[h] for h in G if h!=g) for g in G):dfs(G,C|masks[j])
    dfs([],0)
    return result,len(seen)

if __name__=='__main__':
    total=0
    for n in range(3,10):
        H=extremal(n); p=private(n,H); B=comb(n,n//2+1)
        assert p is not None and len(H)==B
        for e,a in p.items():
            assert a and a!=(1<<n)-1
            assert [f for f in H if mono(f,a,(1<<n)-1)]==[e]
        print('extremal',n,B,'PASS',flush=True)
    for n in range(3,6):
        families,states=enumerate_minimal(n); B=comb(n,n//2+1); steps=0
        for H in families:
            p=private(n,H);assert p is not None and len(H)<=B
            steps+=enlarge(n,H,p)
        assert max(map(len,families))==B
        total+=len(families)
        print('exhaustive',n,'families',len(families),'states',states,'max',B,'enlargements',steps,'PASS',flush=True)
    print('total',total,'minimal families PASS')
