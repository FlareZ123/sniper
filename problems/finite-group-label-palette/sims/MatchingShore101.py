"""All-order matching-cut classification and local propagation certificates.
Requires ThreeCut101.py in the same directory. Python 3.10+.
"""
from ThreeCut101 import *


def valid(seq,minimum):
    c=[sum(min(n[i],sum(n)-n[i]) for n,p in seq) for i in range(3)]
    if min(c)<2:return False
    if minimum and any(c[i]==2 and any(sum(n)>=3 and 2*n[i]>=sum(n) for n,p in seq) for i in range(3)):return False
    for i in range(3):
        a=sum(n[i] for n,p in seq if sum(n)>=3)
        e={j for j in range(3) if j!=i and any(sum(n)==2 and p==0 and n[i]==n[j]==1 for n,p in seq)}
        if a+len(e)<2:return False
    return True


def matching():
    E,ix,add=space(3);_,A,_=closure(3,True,0);_,B,_=closure(3,False,0)
    full=(1<<32)-1
    bad=[(a,b) for a in A for b in B if a.bit_count()+b.bit_count()<=32 and add(a,b)!=full]
    assert len(bad)==564 and len({a for a,b in bad})==65 and len({b for a,b in bad})==89
    aok={a for a in {a for a,b in bad} if geometry(3,(1,1,1),True,a)}
    bok={b for b in {b for a,b in bad if a in aok} if geometry(3,(1,1,1),False,b)}
    P=[(a,b) for a,b in bad if a in aok and b in bok]
    assert len(P)==20 and len({a for a,b in P})==6 and len({b for a,b in P})==9
    Ash={a:[s for s in reconstruct(a,True) if valid(s,True)] for a in {a for a,b in P}}
    Bsh={b:[s for s in reconstruct(b,False) if valid(s,False)] for b in {b for a,b in P}}
    for a,b in P:
        for sa in Ash[a]:
            for sb in Bsh[b]:
                k23=len(sa)==2 and all(n==(1,1,1) for n,p in sa)
                six=sa==[((2,2,2),1)]
                double=len(sa)==2 and sa[0]==sa[1] and sorted(sa[0][0])==[1,1,2] and sa[0][1]==1
                assert k23 or six or double
                if k23:continue
                if six:
                    low=all(sum(n[i] for n,p in sb)==2 for i in range(3))
                    if low:assert sum(p for n,p in sb)%2==1
                    else:
                        high=[i for i in range(3) if sum(n[i] for n,p in sb)==4];assert len(high)==1
                        h=high[0];assert len(sb)==2 and all(sum(n)==4 and n[h]==2 and p==1 for n,p in sb)
                        assert sorted(tuple(n[i] for i in range(3) if i!=h) for n,p in sb)==[(0,2),(2,0)]
                else:
                    h=sa[0][0].index(2);assert len(sb)==2
                    nn,p=next((n,p) for n,p in sb if sum(n)==2);mm,q=next((n,p) for n,p in sb if sum(n)==4)
                    assert nn[h]==0 and sorted(nn)==[0,1,1] and p==0 and mm[h]==2 and sorted(mm)==[1,1,2] and q==1
    print('matching: 564 initial, 20 filtered pairs; 6 A and 9 B masks; exact reconstructed families',flush=True)
    return P


# Three neighbor rows, center has no nonloop reserve. Quotient E4 by common high phase.
E,ix,add=space(3)
S=[x for x in range(256) if sum(dec(x,4))%2==0 and x<=(x^170)]
si={x:i for i,x in enumerate(S)};T=[]
for z in E:
    d=dec(z,3);m=0
    for x in product(range(2),repeat=3):
        a=enc((sum(x),*((a+b)%4 for a,b in zip(d,x))))
        m|=1<<si[min(a,a^170)]
    T.append(m)
@lru_cache(None)
def star(m):
    s=0
    for i in bits(m):s|=T[i]
    return s


def local(mode):
    # mode: boundary-low (one main group with 2 mate stubs), boundary-high
    # (one main with 4 or two with 2), interior (main >=4, high nonloop neighbor).
    inside=mode=='interior';I=list(range(1,15 if inside else 8))
    base=[sum(bool(i&1)!=bool(i&(1<<j)) for j in (range(1,4) if inside else (1,2)))+(0 if inside else bool(i&1)) for i in I]
    prs=list(combinations(range(3 if inside else 2),2));flags=[sum(1<<j for j,(a,b) in enumerate(prs) if i in (a,b)) for i in range(3 if inside else 2)]
    k=3 if inside else 2;cap=3 if inside else 2
    def data(n,p,g,main=False):
        s=sum(n);rich=s>=3;ks=[];fl=0
        for j,i in enumerate(I):
            t=sum(n[u] for u in range(k) if i>>(u+1)&1)
            if main:ks.append(min(4,t))
            else:
                ks.append(min(4,t,s-t))
                if rich and t>=s-t:fl|=1<<j
                if not rich and p==1 and t==1:fl|=1<<j
        return (g,tuple(ks),fl,sum((t%2)<<i for i,t in enumerate(n)),tuple(min(cap,t) if rich else 0 for t in n[:k]),sum((s==2 and p==0 and n[a]==n[b]==1)<<j for j,(a,b) in enumerate(prs)),tuple(min(4,t) if inside and (rich or max(n)==1) else 0 for t in n[:k]))
    def start(ds):
        v=(1,tuple(base),0,0,(0,)*k,0,(0,)*k)
        for n,p,g in ds:v=step(v,data(n,p,g,True))
        return v
    def step(v,d):
        m,c,f,p,a,e,l=v;g,ks,fl,par,ac,ed,nl=d
        return (add(m,g),tuple(min(4,x+y) for x,y in zip(c,ks)),f|fl,p^par,tuple(min(cap,x+y) for x,y in zip(a,ac)),e|ed,tuple(min(4,x+y) for x,y in zip(l,nl)))
    def term(v):
        m,c,f,p,a,e,l=v
        return p==0 and all(a[i]+(e&flags[i]).bit_count()>=2 for i in range(k)) and (not inside or max(l)>=4) and all(t>=(4 if i.bit_count()>=2 or f>>j&1 else 3) for j,(i,t) in enumerate(zip(I,c)))
    G=[];M=[]
    for n,p,g in groups(3,False):
        s=sum(n)
        if inside:
            if s>=4:M.append((n,p,g))
            if s==2 or s>=4 or n==(1,1,1):G.append((n,p,g))
        else:
            if n[2] in ((2,4) if mode=='boundary-high' else (2,)) and s>=3:M.append((n,p,g))
            if n[2]==0 and (s==2 or s>=4):G.append((n,p,g))
    def seeds():
        for i,t in enumerate(M):
            if inside or mode=='boundary-low' or t[0][2]==4:yield [t]
            else:
                for u in M[i:]:
                    if u[0][2]==2:yield [t,u]
    GG={data(*t) for t in G};Q=deque();seen=set()
    for ds in seeds():
        v=start(ds)
        if star(v[0])==(1<<64)-1:continue
        if v not in seen:seen.add(v);Q.append(v)
    bad=[]
    while Q:
        v=Q.popleft()
        if term(v):bad.append(v)
        for d in GG:
            w=step(v,d)
            if star(w[0])==(1<<64)-1:continue
            if w not in seen:seen.add(w);Q.append(w)
    targets={v[0] for v in bad}
    expected={'boundary-low':{0x1d371d},'boundary-high':{0x1d371d07,0x2e3b2e19,0x47cd470d,0x47cd4701,0x1d371d15,0x2e3b2e29},'interior':{0xbaeeb9,0x2e3b2e29,0x1f3f3d,0xd9775d,0x351d271d,0x2f3f3d}}[mode]
    assert targets==expected and len(bad)==len(expected)
    print(mode,'states',len(seen),'terminal',len(bad),'masks',len(targets),flush=True)
    # Exact reconstruct every nontrivial group. Zero masks are private odd loops.
    assert all(sum(n)==2 and max(n)==2 and p==1 for n,p,g in G if g==1)
    for target in targets:
        assert [i for i in range(32) if add(target,1<<i)==target]==[0]
        D=[t for t in G if t[2]!=1 and not t[2]&~target];sol=[]
        def dfs(v,ms,ds,j):
            if v[0]==target:
                if term(v):sol.append((ms,ds))
                return
            for i in range(j,len(D)):
                t=D[i];w=step(v,data(*t))
                if w[0]==v[0] or w[0]&~target:continue
                dfs(w,ms,ds+[t],i)
        for ms in seeds():
            if any(t[2]&~target for t in ms):continue
            v=start(ms)
            if not v[0]&~target:dfs(v,ms,[],0)
        assert len(sol)==1,(mode,hex(target),sol)
        ms,ds=sol[0];ms=[(n,p) for n,p,g in ms];ds=[(n,p) for n,p,g in ds]
        if mode=='boundary-low':assert ms==[((2,2,2),1)] and not ds
        elif mode=='boundary-high':
            assert len(ms)==2 and not ds and all(n[2]==2 for n,p in ms)
            assert tuple(sum(n[i] for n,p in ms) for i in range(3))==(2,2,4)
            assert ms[0][1]==ms[1][1]
        else:
            assert len(ms)==1 and sorted(ms[0][0])==[1,1,2] and ms[0][1]==1
            h=ms[0][0].index(2)
            if len(ds)==1:assert ds==ms
            else:
                assert len(ds)==2 and all(p==0 and n[h]==1 and sorted(n)==[0,1,1] for n,p in ds)
                assert tuple(sum(n[i] for n,p in ds) for i in range(3))==ms[0][0]
        print('  ',hex(target),'main',ms,'other',ds,flush=True)

if __name__=='__main__':
    matching()
    for mode in ('boundary-low','boundary-high','interior'):local(mode)
