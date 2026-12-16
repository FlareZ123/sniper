"""Exact certificate completing the minimum-shore-centered star+edge case.
Requires ThreeCut101.py and MatchingShore101.py. Python 3.10+.
"""
from ThreeCut101 import *
from MatchingShore101 import star

def first():
    E2,_,add2=space(2);E3,_,add3=space(3);E5,ix,_=space(5)
    C={enc(((x+y+2*p)%4,(z+2*q)%4,(x+2*p)%4,(y+2*p)%4,(z+2*q)%4)) for x,y,z,p,q in product(range(2),repeat=5)}
    def add5(a,b):return enc(tuple((x+y)%4 for x,y in zip(dec(a,5),dec(b,5))))
    S={v:sum(1<<ix[w] for w in {add5(v,t) for t in C}) for v in E5};full=(1<<512)-1
    def universal(a,b):
        s=0
        for i in bits(a):
            for j in bits(b):
                s|=S[E2[i]|(E3[j]<<4)]
                if s==full:return True
        return False
    _,A2,_=closure(2,True,1);_,B3,_=closure(3,False,0)
    assert A2=={0x3f,0xff}
    P={(a,b) for a in A2 for b in B3 if not universal(a,b)}
    assert len(P)==8
    Q={(a,b) for a,b in P if geometry(2,(2,1),True,a) and geometry(3,(1,1,1),False,b)}
    assert Q=={(0x3f,0x251d25),(0x3f,0xa5ffa5)}
    print('min-two: eight initial bad pairs, two geometry-admissible',flush=True)

def a_main():
    # Track cross-group stubs from a0 (i.e. those in the component of a1 after deleting a0).
    E,ix,add=space(2);target=0x3f
    G=[(n,p,g) for n,p,g in groups(2,True) if not g&~target and not(sum(n)==2 and max(n)==2)]
    S=(1,0,0,False,0,0,False,False,0);Q=deque([S]);seen={S};out=[]
    while Q:
        m,cr,pa,ri,ac0,ac1,ed,b1,cross=Q.popleft()
        if m==target and cr>=2 and pa==1 and ri and ac0+ed>=1 and ac1+ed>=2 and not(cr==2 and b1):
            out.append((m,cr,pa,ri,ac0,ac1,ed,b1,cross))
        for n,p,g in G:
            mm=add(m,g)
            if mm&~target:continue
            x,y=n;rich=x+y>=3
            v=(mm,min(3,cr+min(n)),pa^(x%2+2*(y%2)),ri or rich,min(2,ac0+(x if rich else 0)),min(2,ac1+(y if rich else 0)),ed or (n==(1,1) and p==0),b1 or (rich and y>=x),min(3,cross+(x if y else 0)))
            if v not in seen:seen.add(v);Q.append(v)
    assert out and all(s[-1]==3 for s in out)
    print('A: every admissible profile has >=3 a0-to-main stubs; states',len(seen),'terminal',len(out),flush=True)

def b_shape(target):
    # Complete closure with capped occurrence counts; no strictly-increasing assumption.
    # Count cap 3 suffices to establish one rich group, no other types, positive odd number of leaf pairs.
    E,ix,add=space(3)
    G=[(n,p,g) for n,p,g in groups(3,False) if not g&~target and not(sum(n)==2 and max(n)==2)]
    prs=list(combinations(range(3),2));flags=[sum(1<<j for j,(a,b) in enumerate(prs) if i in (a,b)) for i in range(3)]
    S=(1,(0,0,0),0,(0,0,0),0,False,(0,)*len(G));Q=deque([S]);seen={S};out=[]
    while Q:
        mask,cr,pa,ac,ed,rich,counts=Q.popleft()
        if mask==target and min(cr)>=2 and pa==0 and rich and all(ac[i]+(ed&flags[i]).bit_count()>=2 for i in range(3)):out.append(counts)
        for i,(n,p,g) in enumerate(G):
            mm=add(mask,g)
            if mm&~target:continue
            q=sum((t%2)<<j for j,t in enumerate(n));a=tuple(min(2,x+(y if sum(n)>=3 else 0)) for x,y in zip(ac,n));e=ed|sum((sum(n)==2 and p==0 and n[j]==n[k]==1)<<l for l,(j,k) in enumerate(prs));cc=tuple(min(3,x+(i==j)) for j,x in enumerate(counts));v=(mm,tuple(min(2,x+min(y,sum(n)-y)) for x,y in zip(cr,n)),pa^q,a,e,rich or sum(n)>=3,cc)
            if v not in seen:seen.add(v);Q.append(v)
    assert len(out)==1
    shape={G[i][:2]:x for i,x in enumerate(out[0]) if x}
    assert shape=={((1,1,0),0):(1 if target==0x251d25 else 3),((1,1,2),0):1}
    print('B',hex(target),'states',len(seen),'terminal',len(out),'shape',shape,flush=True)

def local_triangle():
    E,ix,add=space(3);G=groups(3,False);full=(1<<64)-1
    pair=next(g for n,p,g in G if n==(1,1,0) and p==0)
    M=[(n,p,g) for n,p,g in G if n[0]>=3 and n[1]<=1 and n[2]>=1]
    D=[(n,p,g) for n,p,g in G if (n[0]==0 and n[1]<=1 and (sum(n)>=3 or n==(0,1,1))) or (n[0]>=4 and n[1:]==(0,0))]
    seen=set();Q=deque()
    for n,p,g in M:
        m=add(pair,g)
        if star(m)==full:continue
        s=(m,(n[0]+1)%2,n[1],n[2]%2,min(2,n[2]),0)
        if s not in seen:seen.add(s);Q.append(s)
    out=[]
    while Q:
        m,p0,n1,p2,ac,edge=s=Q.popleft()
        if p0==0 and n1==1 and p2==0 and ac+edge>=2:out.append(s)
        for n,p,g in D:
            if n1+n[1]>1:continue
            mm=add(m,g)
            if star(mm)==full:continue
            v=(mm,p0^(n[0]%2),n1+n[1],p2^(n[2]%2),min(2,ac+(n[2] if sum(n)>=3 else 0)),edge or (n==(0,1,1) and p==0))
            if v not in seen:seen.add(v);Q.append(v)
    assert len(seen)==10 and not out
    print('local triangle: ten nonfull states, zero admissible terminals',flush=True)

if __name__=='__main__':
    first();a_main();b_shape(0x251d25);b_shape(0xa5ffa5);local_triangle()
