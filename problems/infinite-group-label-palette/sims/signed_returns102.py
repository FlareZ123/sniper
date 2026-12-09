"""Exact signed/primitive three-palette constructor; Python 3, no dependencies."""
from itertools import product, permutations
from collections import Counter
from math import gcd
from random import Random

C=(-1,0,1)
P={-1:(1,0),0:(1,1),1:(0,1)}
Q={-1:1,0:2,1:1}

def safe(s,w):
    d=abs(s-sum(w))
    return d==1 or (d==2 and P[s]!=(w.count(-1)%2,w.count(1)%2))

def middle(s,t,a,z,kind):
    for l in C:
        if kind==2:
            ok=safe(s,[a,z,l]) and safe(t,[a,z,l])
        else:
            ok=safe(s,[a,l]) and safe(t,[z,l])
        if ok:return l
    raise AssertionError((s,t,a,z,kind))

def pathword(s,a,L,t=None,z=None):
    assert L>=2 and (t is None or L>=4)
    opts=[C for _ in range(L)]
    opts[0]=(a,);opts[1]=tuple(l for l in C if safe(s,[a,l]))
    if t is not None:
        opts[-1]=(z,);opts[-2]=tuple(l for l in C if safe(t,[z,l]))
    states={(None,None)};hist=[]
    for cs in opts:
        back={(v,c):(u,v) for u,v in sorted(states,key=str) for c in cs if u!=c}
        assert back
        hist.append(back);states=set(back)
    state=min(states,key=str);w=[]
    for back in reversed(hist):
        w.append(state[1]);state=back[state]
    return w[::-1]

def allocate(b,r,h,s):
    for k in range(min(r+h,3)+1):
        if (b+r+k)%4==Q[s]:
            a=min(k,h);return a,k-a
    return None

def local_checks():
    n=0
    for s,a in product(C,C):
        assert sum(safe(s,[a,l]) for l in C)>=2;n+=1
    for s,a,z in product(C,C,C):
        if a!=z:middle(s,s,a,z,3);n+=1
    for s,t,a,z in product(C,C,C,C):
        if s!=t and ((a==0)!=(z==0) or (s*t==-1 and a*z==-1)):
            for k in (2,3):middle(s,t,a,z,k);n+=1
    for s in C:
        for a in ((-1,1) if s==0 else (0,)):
            assert safe(s,[a]);n+=1
    for f in product(range(4),repeat=3):
        cs=[(1,1,1),(2,0,2),*permutations(range(3))]
        assert any(all(a!=b for a,b in zip(c,f)) for c in cs);n+=1
    for b,r,h,s in product(range(4),range(8),range(8),C):
        if r+h>=3:assert allocate(b,r,h,s) is not None
        if r+h>=2:assert sum(allocate(b+c,r,h,s) is None for c in range(3))<=1
        n+=1
    return n

# Nodes 0..n-1 are hubs in an arbitrary ordering. A piece is (u,v,kind)
# with u<v; kind 2 is a decorated L2, kind 3 a plain L3. A long item is
# (u,v,L), v=None for a pendant (L>=2), otherwise L>=4, u=v permitted.
def construct(s, pieces, direct, returns, leaves, longs, root=False):
    n=len(s);assert all(s[u]!=s[v] for u,v in direct)
    ports=[[None,None] for _ in pieces]
    lp=[[None,None] for _ in longs]
    dp=[[None]*k for k in leaves]
    rp=[[[None,None] for _ in range(k)] for k in returns]
    free=[[] for _ in s];fixed=[[] for _ in s];owned=[[] for _ in s]
    double=[0]*n
    def active(v,arr,i):free[v].append((arr,i))
    def orient(i,who):
        u,v,k=pieces[i];a=ports[i]
        if who==0:active(u,a,0);a[1]=0
        else:a[0]=0;active(v,a,1)
    selected={}
    for i,(u,v,k) in enumerate(pieces):
        assert u<v and s[u]!=s[v] and k in (2,3)
        if root and v<3:
            if (u,v) not in selected:selected[u,v]=i
            else:orient(i,0)
        else:owned[v].append(('p',i,1))
    for i,(u,v,L) in enumerate(longs):
        owned[u].append(('l',i,0))
        if v is not None:owned[v].append(('l',i,1))
    for v,row in enumerate(dp):
        for i in range(len(row)):
            if s[v]==0:active(v,row,i)
            else:row[i]=0
    def pick(v,a,x):
        for j,(kind,i,end) in enumerate(owned[v]):
            if kind=='p':orient(i,1 if j<a else 0)
            elif j<a:active(v,lp[i],end)
            else:lp[i][end]=0
        double[v]=x
        for i,row in enumerate(rp[v]):
            if i<x:row[:]=[-1,1]
            else:row[0]=0;active(v,row,1)
    stop=3 if root else 0
    for v in range(n-1,stop-1,-1):
        b=len(free[v]);r=returns[v];h=len(owned[v])
        assert r+h>=3
        ax=allocate(b,r,h,s[v]);assert ax is not None
        pick(v,*ax)
    if root:
        assert len(selected)==3 and set(s[:3])==set(C)
        e=list(selected);opts=[]
        for o in product((0,1),repeat=3):opts.append(o)
        kext=next(i for i,(u,v) in enumerate(e) if s[u]*s[v]==-1)
        opts.append(tuple(2 if i==kext else (0 if s[u]!=0 else 1) for i,(u,v) in enumerate(e)))
        for o in opts:
            counts=[0]*3
            for (u,v),w in zip(e,o):
                if w in (0,2):counts[u]+=1
                if w in (1,2):counts[v]+=1
            ax=[allocate(len(free[v])+counts[v],returns[v],len(owned[v]),s[v]) for v in range(3)]
            if all(x is not None for x in ax):break
        else:raise AssertionError(('root',s[:3],returns[:3]))
        for (u,v),w in zip(e,o):
            i=selected[u,v]
            if w==2:
                ports[i][:]=[s[u],s[v]];fixed[u].append(s[u]);fixed[v].append(s[v])
            else:orient(i,w)
        for v in range(3):pick(v,*ax[v])
    for v in range(n):
        m=len(free[v]);ss=s[v]-sum(fixed[v])
        assert abs(ss)<=m and (m+ss)%2==0
        p=(m+ss)//2
        for j,(arr,i) in enumerate(free[v]):arr[i]=1 if j<p else -1
    edges=[];nv=n
    def fresh():
        nonlocal nv
        v=nv;nv+=1;return v
    def add(u,v,c):edges.append((u,v,c))
    def path(u,v,w):
        for i,c in enumerate(w):
            z=v if i==len(w)-1 and v is not None else fresh()
            add(u,z,c);u=z
    for u,v in direct:add(u,v,0)
    for (u,v,k),(a,z) in zip(pieces,ports):
        l=middle(s[u],s[v],a,z,k)
        if k==2:
            w=fresh();add(u,w,a);add(w,v,z);add(w,fresh(),l)
        else:path(u,v,[a,l,z])
    for v,row in enumerate(rp):
        for a,z in row:path(v,v,[a,middle(s[v],s[v],a,z,3),z])
    for v,row in enumerate(dp):
        for c in row:add(v,fresh(),c)
    for (u,v,L),(a,z) in zip(longs,lp):path(u,v,pathword(s[u],a,L,None if v is None else s[v],z))
    d=[Counter() for _ in range(nv)]
    seen=set()
    for u,v,c in edges:
        assert c in C and u!=v and tuple(sorted((u,v))) not in seen
        seen.add(tuple(sorted((u,v))));d[u][c]+=1;d[v][c]+=1
    for v in range(n):
        assert d[v][1]-d[v][-1]==s[v]
        assert (d[v][-1]%2,d[v][1]%2)==P[s[v]]
    for u,v,c in edges:assert gcd(*(d[u][a]-d[v][a] for a in C))==1,(u,v,d[u],d[v])
    return len(edges)

def trial(seed,root):
    g=Random(seed);n=g.randrange(3,60);s=list(C);g.shuffle(s);H=[(0,1),(0,2),(1,2)]
    for v in range(3,n):
        if root:
            u,w=g.choice(H);s.append(next(c for c in C if c not in (s[u],s[w])))
            H.extend([(u,v),(w,v)])
        else:
            s.append(g.choice(C));H.extend((u,v) for u in range(v) if s[u]!=s[v] and g.random()<.14)
    pieces=[(u,v,g.choice((2,3))) for u,v in H for _ in range(g.randrange(1,4))]
    direct=[e for e in H if g.random()<.7];rs=[g.randrange(0,11) for _ in s]
    leaves=[g.randrange(7) for _ in s];longs=[]
    for v in range(n):
        for _ in range(g.randrange(3)):longs.append((v,None,g.randrange(2,9)))
        for _ in range(g.randrange(3)):longs.append((v,g.randrange(n),g.randrange(4,9)))
    owned=[0]*n
    for u,v,k in pieces:
        if not(root and v<3):owned[v]+=1
    for u,v,L in longs:
        owned[u]+=1
        if v is not None:owned[v]+=1
    for v in range(n):
        target=2 if root and v<3 else 3
        rs[v]=max(rs[v],target-owned[v])
    return construct(s,pieces,direct,rs,leaves,longs,root)

if __name__=='__main__':
    print('PASS local/interval obligations',local_checks())
    for root in (False,True):
        n=sum(trial(102000+i,root) for i in range(1000))
        print('PASS',1000,'literal',('2-tree' if root else 'properly 3-colored'),'expansions;',n,'actual edge gcd checks')
    # All three roots forbid one active incidence; ordinary orientations fail.
    # Extra root bundles give baselines (3,3,0) in type order (-,+,0).
    H=[(0,1,2),(0,2,2),(1,2,2)]+[(0,2,2)]*3+[(1,2,2)]*3
    print('PASS forced double-active root;',construct([-1,1,0],H,[(0,1),(0,2),(1,2)],[2]*3,[0]*3,[],True),'actual edge gcd checks')
