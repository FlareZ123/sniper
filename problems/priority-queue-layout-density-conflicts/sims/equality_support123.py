"""Independent checks of overlapping support transfer and prime lift weighted elimination."""
from itertools import combinations, product
from random import Random
from collections import deque

def geom(h,r):
    n=len(h)
    return {(i,j) for i in range(n) for j in range(i+1,r[i]+1) if h[i]<h[j]}

def neighbors(n,edges):
    a=[set() for _ in range(n)]
    for i,j in edges:a[i].add(j);a[j].add(i)
    return a

def connected(A,adj):
    if not A:return False
    todo=[next(iter(A))];seen=set(todo)
    while todo:
        x=todo.pop()
        for y in adj[x]&A-seen:
            seen.add(y);todo.append(y)
    return seen==A

def interaction(adj,supports):
    return {(i,j) for i,j in combinations(range(len(supports)),2)
            if supports[i]&supports[j] or any(adj[x]&supports[j] for x in supports[i])}

def NA(n,edges,anchors):
    adj=neighbors(n,edges)
    con=[{i for i in range(n) if m>>i&1} for m in range(1,1<<n)]
    con=[A for A in con if connected(A,adj)]
    for A,B in combinations(con,2):
        if A&B or any(adj[x]&B for x in A):continue
        word=[0 if x in A else 1 for x in anchors if x in A or x in B]
        if sum(x!=y for x,y in zip(word,word[1:]))>=3:return False
    return True

def naked_example():
    h=[2,0,1,4,3,5];r=[4,3,5,5,4,5]
    E=geom(h,r);assert E=={(0,3),(0,4),(1,2),(1,3),(2,3),(2,4),(2,5),(3,5)}
    a=neighbors(6,E);assert a[2]&a[3]=={1,5}
    col=[0,2,0,1,1,2];assert all(col[i]!=col[j] for i,j in E)
    owner=[0,1,2,3,4,1]
    Q={tuple(sorted((owner[x],owner[y]))) for x,y in E}
    assert NA(6,E,list(range(6))) and not NA(5,Q,owner)
    S=[{0},{1,2,5},{2},{3},{4}]
    assert all(connected(T,a) for T in S)
    J=interaction(a,S);assert Q<=J and NA(5,J,owner)

def random_supports(rng):
    count=0
    for n in range(1,8):
        for _ in range(40):
            h=[rng.randrange(n) for _ in range(n)]
            r=[rng.randrange(i,n) for i in range(n)]
            E=geom(h,r);a=neighbors(n,E)
            # Start with singleton owners; combine any two only if their witness sets
            # can be connected in the original graph. Permit overlap with third sets.
            groups=[{i} for i in range(n)]
            S=[{i} for i in range(n)]
            for _ in range(n):
                if len(S)<2:break
                i,j=sorted(rng.sample(range(len(S)),2))
                todo=deque(S[i]);prev={x:None for x in S[i]};hit=None
                while todo:
                    x=todo.popleft()
                    if x in S[j]:hit=x;break
                    for y in a[x]:
                        if y not in prev:prev[y]=x;todo.append(y)
                if hit is None:continue
                while hit is not None:S[i].add(hit);hit=prev[hit]
                S[i]|=S[j];groups[i]|=groups[j];del S[j];del groups[j]
            owner=[next(i for i,A in enumerate(groups) if x in A) for x in range(n)]
            assert all(connected(T,a) for T in S)
            J=interaction(a,S)
            assert NA(n,E,list(range(n))) and NA(len(S),J,owner)
            count+=1
    return count

# The block is laid out in the actual order from A18, not a renumbered abstract graph.
def block_labels(k):
    labels=[('u',0),('v',0),('z',0)]
    labels += [('P',j) for j in range(k,2*k)]
    for j in range(1,2*k+1):
        if 2<=j<=k+1:labels.append(('S',j))
        labels.append(('C',j))
    assert len(labels)==4*k+3
    return labels

def make_lift(Hh,Hr,k):
    n=len(Hh);H=geom(Hh,Hr);lab=block_labels(k);q=len(lab);pos={x:i for i,x in enumerate(lab)}
    low=min(Hh);h=[];r=[];expected=set()
    for i in range(n):
        for j,(t,a) in enumerate(lab):
            if t=='C':h.append(Hh[i]);r.append(q*Hr[i]+pos['C',2*k])
            elif t=='P':h.append(low-4);r.append(q*i+pos['C',a])
            elif t=='S':h.append(low-4);r.append(q*i+pos['C',2*k])
            else:h.append(low+{'u':-3,'v':-1,'z':-2}[t]);r.append(q*i+pos['C',k if t=='z' else 2*k])
        for j,l in enumerate(lab):
            for m,rr in enumerate(lab[j+1:],j+1):
                (t,a),(s,b)=l,rr
                if t=='C':(t,a),(s,b)=(s,b),(t,a)
                edge=(t=='u' and s in ('v','z')) or (s=='C' and (t in ('u','v') or t=='z' and b<=k or t=='P' and b<=a or t=='S' and a<=b))
                if edge:expected.add((q*i+j,q*i+m))
    for i,j in H:
        for a,b in product(range(1,2*k+1),repeat=2):expected.add((q*i+pos['C',a],q*j+pos['C',b]))
    E=geom(h,r);assert E==expected
    # Witness sets: all cores plus u; v,z plus u; singleton u and markers.
    S=[];core_id=[];owner=[None]*(n*q);local=[]
    for i in range(n):
        C={q*i+pos['C',j] for j in range(1,2*k+1)}
        u,v,z=(q*i+pos[t,0] for t in ('u','v','z'))
        core_id.append(len(S));c=len(S);S.append(C|{u});s=len(S);S.append({u,v,z});t=len(S);S.append({u})
        for x in C:owner[x]=c
        owner[u]=t;owner[v]=owner[z]=s
        local.extend([(c,s),(c,t),(s,t)])
        for j,l in enumerate(lab):
            if l[0] in ('P','S'):
                x=q*i+j;owner[x]=len(S);local.append((c,len(S)));S.append({x})
    a=neighbors(n*q,E);assert all(connected(T,a) for T in S)
    J=interaction(a,S);assert J==set(local)|{(core_id[i],core_id[j]) for i,j in H}
    return H,E,lab

I=(1,0,0,1);Z=(0,0,0,0)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(a,b):return (a[0]*b[0]+a[1]*b[2],a[0]*b[1]+a[1]*b[3],a[2]*b[0]+a[3]*b[2],a[2]*b[1]+a[3]*b[3])
def sumM(items):
    s=Z
    for a in items:s=add(s,a)
    return s

def brute(n,E,L,W):
    a=neighbors(n,E);c=[-1]*n;ans=Z;count=0
    order=sorted(range(n),key=lambda i:(len(L[i]),-len(a[i]),i))
    def visit(t):
        nonlocal ans,count
        if t==n:
            P=I
            for i in range(n):P=mul(P,W[i][c[i]])
            ans=add(ans,P);count+=1;return
        i=order[t];ban={c[j] for j in a[i]}
        for x in L[i]-ban:c[i]=x;visit(t+1)
        c[i]=-1
    visit(0);return ans,count

def contract_block(L,W,lab,k):
    pos={x:i for i,x in enumerate(lab)};rows=[];counts=[]
    for c in range(3):
        if any(c not in L[pos['C',j]] for j in range(1,2*k+1)):
            rows.append(Z);counts.append(0);continue
        a,b=[x for x in range(3) if x!=c]
        first=Z;num=0
        for u,v in ((a,b),(b,a)):
            if u in L[0] and v in L[1] and v in L[2]:
                first=add(first,mul(mul(W[0][u],W[1][v]),W[2][v]));num+=1
        P=first
        for j,(t,_) in enumerate(lab[3:],3):
            if t=='C':P=mul(P,W[j][c])
            else:
                allowed=L[j]-{c};num*=len(allowed)
                P=mul(P,sumM(W[j][x] for x in allowed))
        rows.append(P);counts.append(num)
    return rows,counts

def weighted_checks(rng):
    checks=0
    for n,k,rep in [(1,2,30),(1,3,15),(2,2,30),(3,2,5)]:
        for trial in range(rep):
            h=[rng.randrange(n) for _ in range(n)];r=[rng.randrange(i,n) for i in range(n)]
            H,E,lab=make_lift(h,r,k);q=len(lab);N=n*q
            L=[set(x for x in range(3) if rng.random()<.78) for _ in range(N)]
            if trial==0:L=[set(range(3)) for _ in range(N)]
            if n==3 and trial==0:continue # no need to re-enumerate the full large product
            W=[[(tuple(rng.randrange(-2,3) for _ in range(4))) for x in range(3)] for i in range(N)]
            a,c=brute(N,E,L,W)
            R,D=zip(*(contract_block(L[i*q:(i+1)*q],W[i*q:(i+1)*q],lab,k) for i in range(n)))
            b=Z;d=0
            for col in product(range(3),repeat=n):
                if any(col[i]==col[j] for i,j in H):continue
                P=I;t=1
                for i,x in enumerate(col):P=mul(P,R[i][x]);t*=D[i][x]
                b=add(b,P);d+=t
            assert (a,c)==(b,d),(n,k,trial,a,c,b,d)
            checks+=1
    # Larger geometry and exact support graphs, no exponential recoloring.
    for k in range(2,12):make_lift([0,2,1],[2,2,2],k)
    return checks

def fast_intervals(n,E):
    adj=neighbors(n,E)
    lo=[];hi=[]
    for i in range(n-1):
        d=adj[i]^adj[i+1];lo.append(min(d,default=n));hi.append(max(d,default=-1))
    modules=set();R=list(range(n));L=list(range(n))
    for l in range(n):
        a,b=n,-1
        for r in range(l,n):
            if r>l:a=min(a,lo[r-1]);b=max(b,hi[r-1])
            if a>=l and b<=r:
                modules.add((l,r));R[l]=max(R[l],r);L[r]=min(L[r],l)
    strong=set()
    for l in range(n):
        a,b=-1,n
        for r in range(l,n):
            if r>l:a=max(a,R[r]);b=min(b,L[r-1])
            if (l,r) in modules and a<=r and b>=l:strong.add((l,r))
    return modules,strong

def interval_checks(rng):
    count=0
    for n in range(1,17):
        for _ in range(30):
            E={e for e in combinations(range(n),2) if rng.random()<.5};a=neighbors(n,E)
            modules={(l,r) for l in range(n) for r in range(l,n) if all(len(a[x]&set(range(l,r+1))) in (0,r-l+1) for x in range(n) if x<l or x>r)}
            strong={(l,r) for l,r in modules if not any(l<x<=r<y or x<l<=y<r for x,y in modules)}
            assert fast_intervals(n,E)==(modules,strong)
            count+=1
    return count

if __name__=='__main__':
    rng=Random(123);naked_example();print('Six-vertex naked quotient obstruction PASS')
    print('Quadratic interval enumeration checks:',interval_checks(Random(124)))
    print('Overlapping support NA checks:',random_supports(rng))
    print('Arbitrary-list, signed noncommuting block count checks:',weighted_checks(rng))
