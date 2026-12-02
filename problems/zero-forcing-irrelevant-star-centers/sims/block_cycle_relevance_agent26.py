#!/usr/bin/env python3
"""Exact decorated-core, clique-cycle transfer and whole-graph subset checks."""
import itertools, math, random
from collections import Counter, defaultdict

IDP=(0,1,0,0)
Z=(0,0,0,0)

def adj(n, edges):
    A=[0]*n
    for i,j in edges:A[i]|=1<<j;A[j]|=1<<i
    return A

def forts(A,mask=None):
    if mask is None: mask=(1<<len(A))-1
    S=[];x=0
    while True:
        x=(x-mask)&mask
        if not x:break
        if any(f&x==f for f in S):continue
        if all((x>>v&1) or not(mask>>v&1) or (A[v]&x).bit_count()!=1 for v in range(len(A))):
            S.append(x)
    return S

def conn(A):
    if not A:return False
    s=1
    while True:
        t=s
        for i in range(len(A)):
            if (s>>i)&1:t|=A[i]
        if t==s:return s==(1<<len(A))-1
        s=t

def profiles(A,u):
    n=len(A); U=1<<u
    F=forts(A); D=[x for x in forts(A,((1<<n)-1)^U) if (x&A[u]).bit_count()==1]
    T=[x for x in F if x&U]
    E=[x for x in T if not any(x&d==d for d in D)]
    C=[x for x in F if not x&U]
    return C,T,E,D

def get_counts(A,u=0):
    c,t,e,d=profiles(A,u)
    return len(c),len(t),len(e),len(d)

def augment(core, branches):
    k=len(core); A=core[:]
    for v,B in enumerate(branches):
        idx=[v]+list(range(len(A),len(A)+len(B)-1))
        A.extend([0]*(len(B)-1))
        for i in range(len(B)):
            for j in range(i+1,len(B)):
                if B[i]>>j&1:
                    a,b=idx[i],idx[j];A[a]|=1<<b;A[b]|=1<<a
    return A

def count_core(core, branches, root=None, cycle=False, path=False, endpoint_only=False):
    k=len(core)
    counts=[get_counts(B) for B in branches]
    ans=0;th=0;clean=0
    for X in range(1,1<<k):
        if endpoint_only and ((X&1)!=0)==((X>>(k-1)&1)!=0):continue
        vs=[v for v in range(k) if X>>v&1]
        Q=sum(1<<v for v in range(k) if not(X>>v&1) and (core[v]&X).bit_count()==1)
        w0=math.prod(counts[v][3] for v in range(k) if Q>>v&1)
        if not w0:continue
        for dirty in range(1<<len(vs)):
            W=w0;R=Q
            for i,v in enumerate(vs):
                b,a,e,d=counts[v]
                if dirty>>i&1:
                    W*=a-e;R|=1<<v
                else:W*=e
            if not W:continue
            def admissible(Y,ignore=-1):
                return all(v==ignore or (Y>>v&1) or (R>>v&1) or (core[v]&Y).bit_count()!=1 for v in range(k))
            Y=(X-1)&X;ismin=True
            while Y:
                if admissible(Y):ismin=False;break
                Y=(Y-1)&X
            if cycle or path:
                if any((core[v]&X).bit_count()==2 for v in vs):
                    ismin2=False
                elif len(vs)==1:ismin2=True
                else:
                    gaps=[(vs[i],vs[i+1],vs[i+1]-vs[i]) for i in range(len(vs)-1)]
                    if cycle:gaps.append((vs[-1],vs[0],k+vs[0]-vs[-1]))
                    arcs=[(g==2 or g==1 and not(R>>v&1),g==2 or g==1 and not(R>>u&1)) for u,v,g in gaps]
                    if cycle:
                        ismin2=all(a for a,b in arcs) or all(b for a,b in arcs) or sum(not a or not b for a,b in arcs)==1 and any(not a and not b for a,b in arcs)
                    else:ismin2=all(a and b for a,b in arcs)
                assert ismin2==ismin,(core,branches,X,R,ismin,ismin2)
            if not ismin:continue
            ans+=W
            if root is not None and (X>>root&1):
                th+=W;clean0=True;Y=X^(1<<root)
                while Y:
                    if admissible(Y,root):clean0=False;break
                    Y=(Y-1)&(X^(1<<root))
                if clean0:clean+=W
                if cycle:
                    if (core[root]&X).bit_count()==0:clean2=True
                    else:
                        u=next(v for v in vs if core[root]>>v&1)
                        if (u+1)%k==root:
                            clean2=all(b for (i,j,g),(a,b) in zip(gaps,arcs) if not (i==u and j==root and g==1))
                        else:
                            assert (root+1)%k==u
                            clean2=all(a for (i,j,g),(a,b) in zip(gaps,arcs) if not(i==root and j==u and g==1))
                    assert clean0==clean2,(core,branches,X,R,clean0,clean2)
    if not endpoint_only:ans+=sum(b for b,a,e,d in counts)
    return ans,th,clean

def cyc(k):return adj(k,[(i,(i+1)%k) for i in range(k)])
def path(k):return adj(k,[(i,i+1) for i in range(k-1)])
def clique(k):return adj(k,itertools.combinations(range(k),2))

def randgraph(n):
    while True:
        A=adj(n,[(i,j) for i,j in itertools.combinations(range(n),2) if rng.random()<.45])
        if conn(A):return A

def pa(p):return p[1]+p[2]

def join(p,q):
    b,e,c,d=p;B,E,C,D=q
    return (b+B+d*D,e*E,e*C+c*E,d+D)

def combine(s,t):
    return (min(2,s[0]+t[0]),min(2,s[1]+t[1]),min(2,s[2]+t[2]),s[3] or t[3])

def triple(p,s,t,prof):
    b,e,c,d=prof
    if p and s and t:return None
    w=(e if s==1 else c if s==2 else d if bool(p)!=bool(t) else 1)
    if not w:return None
    if p and not s and not t:mp=mm=bad=1
    elif s and t:mp=int(t==2);mm=int(s==2);bad=int(mp or mm)
    else:mp=mm=bad=0
    return ((mp,mm,bad,bool(s)),w)

def I():return [{(j,Z):1} for j in range(9)]

def mat(P):
    out=[{} for _ in range(9)]
    for p,s,t in itertools.product(range(3),repeat=3):
        a=triple(p,s,t,P)
        if a:
            z,w=a
            out[3*p+s][(3*s+t,z)]=w
    return out

def mul(A,B):
    C=[]
    for row in A:
        acc=defaultdict(int)
        for (mid,z),w in row.items():
            for (end,zz),ww in B[mid].items():
                acc[end,combine(z,zz)]+=w*ww
        C.append(dict(acc))
    return C

def scans(ms,mult,ident):
    n=len(ms);pre=[ident]
    for x in ms:pre.append(mult(pre[-1],x))
    suf=[None]*(n+1);suf[n]=ident
    for i in range(n-1,-1,-1):suf[i]=mult(ms[i],suf[i+1])
    return pre,suf

def cycle_outputs(P):
    k=len(P);Ms=[mat(p) for p in P]
    pre,suf=scans(Ms,mul,I())
    rp,rs=scans(Ms[::-1],mul,I())
    Bsum=sum(p[0] for p in P);ans=[]
    for x in range(k):
        U=mul(suf[x+1],pre[x]);y=k-1-x
        V=mul(rs[y+1],rp[y])
        b=Bsum-P[x][0];e=c=d=0
        for p,s,t in itertools.product(range(3),repeat=3):
            loc=triple(p,s,t,IDP)
            if not loc:continue
            z,w=loc
            for (end,zz),ww in U[3*s+t].items():
                if end!=3*p+s:continue
                mp,mm,bad,nonempty=combine(z,zz)
                if not nonempty or not(mp==0 or mm==0 or bad==1):continue
                W=w*ww
                if s==0:b+=W
                else:
                    clean=(not p and not t) or (p and mm==int(p==2)) or (t and mp==int(t==2))
                    if clean:e+=W
                    else:c+=W
        for M in (U,V):
            for (end,z),w in M[0].items():
                if end in (3,6) and z[2]==0:
                    d+=w
        ans.append((b,e,c,d))
    return ans

def merge_clique(p,q):
    B,A,D,S,R=p; bb,aa,dd,ss,rr=q
    return (B+bb,A+aa,D*dd,S*dd+D*ss,R+rr+A*aa)

def clique_outputs(P):
    stats=[(b,e+c,d,e+c,0) for b,e,c,d in P]
    pre,suf=scans(stats,merge_clique,(0,0,1,0,0));out=[]
    for i in range(len(P)):
        B,A,D,S,R=merge_clique(pre[i],suf[i+1])
        out.append((B+R,D+A,0,S))
    return out

def block_out(kind,P):
    if kind=='edge':
        return [(p[0],p[3],p[1],pa(p)) for p in P[::-1]]
    if kind=='clique':return clique_outputs(P)
    if kind=='cycle':return cycle_outputs(P)
    raise ValueError(kind)

def test_matrix(num=100):
    cases=Counter()
    for _ in range(num):
        k=rng.randrange(3,10)
        B=[randgraph(rng.randrange(1,4)) for i in range(k)]
        if sum(map(len,B))>14:continue
        P=[(b,e,a-e,d) for b,a,e,d in map(get_counts,B)]
        for kind in ('clique','cycle'):
            Q=block_out(kind,P)
            H=clique(k) if kind=='clique' else cyc(k)
            for x in range(k):
                Bs=B[:];Bs[x]=[0]
                A=augment(H,Bs)
                b,a,e,d=get_counts(A,x)
                assert Q[x]==(b,e,a-e,d),(kind,k,x,Q[x],(b,e,a-e,d),P)
                cases[kind]+=1
    return cases

def blocks_of(A):
    n=len(A);edges=[[] for _ in A]
    for i in range(n):
        edges[i]=[j for j in range(n) if A[i]>>j&1]
    disc=[-1]*n;low=[0]*n;t=0;stack=[];blocks=[]
    def visit(u,par):
        nonlocal t
        disc[u]=low[u]=t;t+=1
        for v in edges[u]:
            if v==par:continue
            if disc[v]<0:
                stack.append((u,v))
                visit(v,u)
                low[u]=min(low[u],low[v])
                if low[v]>=disc[u]:
                    B=[]
                    while True:
                        e=stack.pop();B.append(e)
                        if e==(u,v):break
                    S=sorted(set(sum(([a,b] for a,b in B),[])))
                    k=len(S)
                    if k==2:blocks.append(('edge',S));continue
                    if len(B)==k*(k-1)//2:blocks.append(('clique',S));continue
                    adjB={w:[] for w in S}
                    for a,b in B:adjB[a].append(b);adjB[b].append(a)
                    if len(B)!=k or any(len(adjB[w])!=2 for w in S):
                        raise ValueError('not block-cycle')
                    order=[S[0]]
                    while len(order)<k:
                        order.append(next(w for w in adjB[order[-1]] if len(order)==1 or w!=order[-2]))
                    blocks.append(('cycle',order))
            elif disc[v]<disc[u]:
                stack.append((u,v));low[u]=min(low[u],disc[v])
    for u in range(n):
        if disc[u]<0:visit(u,-1)
    return blocks

def full_profiles(n,blocks):
    N=n+len(blocks);adjT=[[] for i in range(N)]
    for i,(kind,vs) in enumerate(blocks,n):
        for v in vs:
            adjT[i].append(v);adjT[v].append(i)
    seen=set();msg={};out=[None]*n;comps=[]
    for root in range(n):
        if root in seen:continue
        parent={root:-1};order=[root];seen.add(root)
        for u in order:
            for v in adjT[u]:
                if v==parent[u]:continue
                if v in seen:raise ValueError('cycle in incidence graph')
                seen.add(v);parent[v]=u;order.append(v)
        def local(u,up):
            nbr=adjT[u]
            P=[msg[v,u] if (v,u) in msg else IDP for v in nbr]
            if u<n:
                pre,suf=scans(P,join,IDP)
                if not up:out[u]=pre[-1]
                for i,v in enumerate(nbr):
                    if not up or v==parent[u]:
                        msg[u,v]=join(pre[i],suf[i+1])
            else:
                Q=block_out(blocks[u-n][0],P)
                for v,q in zip(nbr,Q):
                    if not up or v==parent[u]:msg[u,v]=q
        for u in order[::-1]:
            if u!=root:local(u,True)
        for u in order:local(u,False)
        vs=[u for u in order if u<n]
        m=sum(out[root][:3]);comps.append((vs,m))
    total=sum(m for vs,m in comps)
    for vs,m in comps:
        for u in vs:
            b,e,c,d=out[u];out[u]=(b+total-m,e,c,d)
    return out,msg

def random_blocks(n):
    k=1;bs=[];es=[]
    while k<n:
        s=rng.randint(2,min(6,n-k+1));u=rng.randrange(k)
        vs=[u]+list(range(k,k+s-1));k+=s-1
        kind='edge' if s==2 else 'clique' if s==3 or rng.random()<.5 else 'cycle'
        bs.append((kind,vs))
        es.extend(itertools.combinations(vs,2) if kind!='cycle' else [(vs[i],vs[(i+1)%s]) for i in range(s)])
    return adj(n,es),bs

def verify_whole(A,blocks):
    Q,msg=full_profiles(len(A),blocks)
    for u,q in enumerate(Q):
        b,a,e,d=get_counts(A,u)
        assert q==(b,e,a-e,d),(A,blocks,u,q,(b,e,a-e,d))
        if all(kind!='cycle' for kind,vs in blocks):
            bad=sum(msg[next(v for v in vs if v!=u),len(A)+i][3]==0 for i,(kind,vs) in enumerate(blocks) if kind=='edge' and u in vs)
            assert (a==0)==(bad>=2),(A,blocks,u,a,bad)
    return len(A)

if __name__=='__main__':
    rng=random.Random(261202)
    counts=test_matrix(120)
    ng=marked=0
    for n in range(1,6):
        es=list(itertools.combinations(range(n),2))
        for m in range(1<<len(es)):
            A=adj(n,[e for j,e in enumerate(es) if m>>j&1])
            try:B=blocks_of(A)
            except ValueError:continue
            marked+=verify_whole(A,B);ng+=1
    for i in range(300):
        A,B=random_blocks(rng.randrange(1,14))
        marked+=verify_whole(A,B);ng+=1
    assert (counts,ng,marked)==(Counter({'clique':398,'cycle':398}),1018,5704)
    rng=random.Random(261203);counts2=Counter()
    for i in range(1350):
        kind=['cycle','clique','path','arbitrary'][i%4]
        k=rng.randrange(3,8)
        H={'cycle':cyc,'clique':clique,'path':path,'arbitrary':randgraph}[kind](k)
        B=[randgraph(rng.randrange(1,4)) for i in range(k)]
        root=rng.randrange(k);B[root]=[0]
        A=augment(H,B);b,a,e,d=get_counts(A,root)
        q=count_core(H,B,root,cycle=kind=='cycle',path=kind=='path')
        assert q==(b+a,a,e),(kind,H,B,root,q,(b+a,a,e))
        counts2[kind]+=1
    assert counts2==Counter({'cycle':338,'clique':338,'path':337,'arbitrary':337})
    print('PASS decorated cores',dict(counts2),'transfer comparisons',dict(counts),'whole graphs',ng,'marked profiles',marked)
