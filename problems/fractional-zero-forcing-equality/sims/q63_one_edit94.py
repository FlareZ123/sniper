"""Exact replay of Agent94 one-edit Q6.3 exclusion. Standard library only."""
import itertools as it
from fractions import Fraction as F
from collections import Counter
from pathlib import Path

def canon(n,d,p):
    return n,tuple(sorted(d)),tuple(sorted(p))

def cores():
    n=6
    D=((0,1),(0,2),(0,3),(0,5),(3,4),(3,5))
    P=((0,1),(0,2),(0,5),(1,3),(2,4),(4,5))
    allpairs=list(it.combinations(range(n),2))
    yield canon(n,D,P)
    for i,e in enumerate(D):
        d=D[:i]+D[i+1:]
        yield canon(n,d,P)
        yield canon(n,d,P+(e,))
        for a in allpairs:
            if a not in D: yield canon(n,d+(a,),P)
    for i,e in enumerate(P):
        p=P[:i]+P[i+1:]
        yield canon(n,D,p)
        if e not in D: yield canon(n,D+(e,),p)
        for a in allpairs:
            if a!=e: yield canon(n,D,p+(a,))
    for e in allpairs:
        if e not in D: yield canon(n,D+(e,),P)
        yield canon(n,D,P+(e,))

def znum(n,D,P):
    adj=[0]*(n+len(P))
    for a,b in list(D)+[(a,n+j) for j,(a,b) in enumerate(P)]+[(b,n+j) for j,(a,b) in enumerate(P)]:
        adj[a]|=1<<b; adj[b]|=1<<a
    allv=(1<<len(adj))-1
    for k in range(1,len(adj)+1):
        for S in it.combinations(range(len(adj)),k):
            blue=sum(1<<v for v in S)
            while True:
                new=blue
                for v in range(len(adj)):
                    if blue>>v&1:
                        white=adj[v]&~blue
                        if white and white&(white-1)==0: new|=white
                if new==blue: break
                blue=new
            if blue==allv: return k
    raise AssertionError("impossible")

def signatures(n,D,P):
    N=[0]*n; J=[0]*n
    for a,b in D: N[a]|=1<<b; N[b]|=1<<a
    for j,(a,b) in enumerate(P): J[a]|=1<<j; J[b]|=1<<j
    out=[]
    for c in range(1<<n):
        must=0
        for i in range(n):
            if c>>i&1: must|=J[i]
        free=((1<<len(P))-1)^must
        r=free
        while True:
            h=r|must
            if (c or h) and all(c>>i&1 or (N[i]&c).bit_count()+(J[i]&h).bit_count()!=1 for i in range(n)):
                out.append((c,h))
            if r==0: break
            r=(r-1)&free
    return out

def insufficient_parities(P,S,t):
    p=len(P)
    allmask=(1<<(1<<p))-1
    odd=[sum(1<<q for q in range(1<<p) if q>>j&1) for j in range(p)]
    adj=[{} for s in S]
    for i,(c,h) in enumerate(S):
        for l in range(i+1,len(S)):
            d,k=S[l]
            if c&d: continue
            z=allmask; u=c|d
            for j,(a,b) in enumerate(P):
                if not ((h&k)>>j&1): continue
                if not (u>>a&1 and u>>b&1):
                    z=0; break
                z &= odd[j] if ((c>>a)^(c>>b))&1 else allmask^odd[j]
                if not z: break
            if z: adj[i][l]=z
    bad=allmask
    def visit(candidates,k):
        nonlocal bad
        if k==1:
            for z in candidates.values(): bad &= ~z
            return
        for i,z in candidates.items():
            z &= bad
            if not z: continue
            nxt={j:z&u&candidates[j] for j,u in adj[i].items() if j in candidates}
            visit({j:u for j,u in nxt.items() if u},k-1)
            if not bad:return
    if t<=1: return []
    for i in range(len(S)):
        visit(adj[i],t-1)
        if not bad: break
    return [q for q in range(1<<p) if bad>>q&1]

def column(n,P,s):
    c,h=s
    C=[c>>i&1 for i in range(n)]
    H=[h>>j&1 for j in range(len(P))]
    return C+H+[H[j]-C[a] for j,(a,b) in enumerate(P)]+[H[j]-C[b] for j,(a,b) in enumerate(P)]

def read_cert():
    a,b=Path(__file__).with_name('q63_one_edit94.cert').read_text().split('MAP:')
    proofs=[l.split(';') for l in a.splitlines() if l.strip()]
    mapping={}
    for l in b.splitlines():
        if not l.strip():continue
        i,k,u,pp=l.split()
        for p in pp.split(','):
            key=(int(i),int(k),int(p))
            assert key not in mapping
            mapping[key]=proofs[int(u)]
    assert len(proofs)==79 and len(mapping)==155
    return mapping

def verify(n,P,S,k,par,proof):
    b=[1]*n+[2]*len(P)+[1]*(2*len(P))
    A=[(s,column(n,P,s)) for s in S]
    steps=0
    for i,step in enumerate(proof):
        cmd,coeff=step.split()
        y={int(j):F(v) for j,v in (x.split(':') for x in coeff.split(','))}
        assert all(0<=j<len(b) and v>=0 for j,v in y.items())
        cost=sum(b[j]*v for j,v in y.items())
        dot=lambda col:sum(col[j]*v for j,v in y.items())
        if cmd=='u':
            assert i==len(proof)-1 and cost<k
            assert all(dot(col)>=1 for s,col in A)
            return steps
        j,lam=cmd[1:].split(':');j=int(j);lam=F(lam)
        assert cmd.startswith('s') and 0<=j<len(P)
        assert k*lam-cost>=2
        assert all(lam-dot(col)<=((s[1]>>j)&1) for s,col in A)
        a,c=P[j];odd=par>>j&1
        A=[(s,col) for s,col in A if not(s[1]>>j&1) or (((s[0]>>a)^(s[0]>>c))&1)==odd]
        steps+=1
    raise AssertionError('missing final upper certificate')

def main():
    cc=sorted(set(cores()));assert len(cc)==184
    mapping=read_cert();stats=Counter()
    for i,(n,D,P) in enumerate(cc):
        k=znum(n,D,P);stats['Z'+str(k)]+=1
        S=signatures(n,D,P)
        pp=insufficient_parities(P,S,(k+1)//2)
        if not pp:stats['enough_forts_all']+=1
        else:stats['bad_cores']+=1
        for par in pp:
            proof=mapping.pop((i,k,par))
            stats['saturation_steps']+=verify(n,P,S,k,par,proof)
            stats['certified']+=1
    assert not mapping
    assert stats==Counter(Z3=100,Z4=75,Z5=9,enough_forts_all=104,bad_cores=80,certified=155,saturation_steps=78),stats
    print('PASS',dict(stats))
if __name__=='__main__':main()
