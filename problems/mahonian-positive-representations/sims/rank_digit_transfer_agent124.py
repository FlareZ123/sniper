#!/usr/bin/env python3
"""Run-growth digit transfer, with four marked boundary ranks."""
from collections import Counter, defaultdict
from itertools import permutations
from functools import lru_cache
try:
    from rank_run_transfer_agent124 import literal, typ, P,S,T,E,LA,LB,RA,RB
except ImportError:
    from rank_run_transfer import literal, typ, P,S,T,E,LA,LB,RA,RB

# S = singleton new run, O = open new run, A = append without closing,
# C = append and close. First letters are S/O, last letters S/C.
KINDS='SOAC'
FIRST={'S','O'}; LAST={'S','C'}
CHANGE={'S':0,'O':1,'A':0,'C':-1}

def digits(w):
    runs=[[]]
    for x in w:
        if runs[-1] and x<runs[-1][-1]: runs.append([])
        runs[-1].append(x)
    ids={x:(i,j) for i,r in enumerate(runs) for j,x in enumerate(r)}
    active=[]; started=[]; out=[]
    for x in sorted(w):
        i,j=ids[x]; h=len(active); L=len(runs[i]); first=j==0; last=j==L-1
        kind=('S' if last else 'O') if first else ('C' if last else 'A')
        if first:
            pos=sum(z<i for z in started)
            if pos:
                prev=started[pos-1]; assert prev in active
                k=1+active.index(prev)
            else:k=0
            started.insert(pos,i)
            if not last:active.insert(k,i)
        else:
            k=active.index(i)
            if last:active.pop(k)
        out.append((kind,h,k))
    assert not active
    return tuple(out)

def fromdigits(events):
    runs=[]; active=[]
    for x,(kind,h,k) in enumerate(events,1):
        assert h==len(active)
        if kind in FIRST:
            assert 0<=k<=h
            pos=runs.index(active[k-1])+1 if k else 0
            new=[x]; runs.insert(pos,new)
            if kind=='O':active.insert(k,new)
        else:
            assert 0<=k<h
            active[k].append(x)
            if kind=='C':active.pop(k)
    assert not active
    return tuple(x for run in runs for x in run)

def interval(x,kind,h,marks):
    a,b,c,d=marks
    L=0; U=h-int(kind not in FIRST)
    top=U
    def bottom():
        nonlocal U
        U=min(U,0)
    def notbottom():
        nonlocal L
        L=max(L,1)
    def upper():
        nonlocal L
        L=max(L,top)
    def notupper():
        nonlocal U
        U=min(U,top-1)
    if U<0:return None
    # Leftmost run is last insertion at position 0. If first run is
    # singleton, its predecessor in the history is the eventual second run.
    if x==a:
        if kind!=('O' if a<b else 'S'):return None
        bottom()
    elif x>a and kind in FIRST:notbottom()
    if a<b:
        if a<x<b and kind not in FIRST:notbottom()
        if x==b:
            if kind in FIRST:return None
            bottom()
    else:
        if b<x<a and kind in FIRST:notbottom()
        if x==b:
            if kind not in FIRST:return None
            bottom()
    # The rightmost run freezes at its first closing event at the top digit.
    if x<d and kind in LAST:notupper()
    if x==d:
        if kind!=('C' if c<d else 'S'):return None
        upper()
    if c<d:
        if x==c:
            if kind in LAST:return None
            upper()
        elif c<x<d:notupper()
    else:
        if d<x<c and kind in LAST:notupper()
        elif x==c:
            if kind not in LAST:return None
            upper()
    return (L,U) if L<=U else None

def mak_digits(events):
    return sum((x-1)*int(kind in FIRST)+k for x,(kind,h,k) in enumerate(events,1))

def marked_hist(n,marks,event_weight=None,constant=0):
    """Polynomial histogram in q, conditioning on exact boundary rank quadruple.

    event_weight(x,kind,h,marks) independent of digit; may be signed.
    This is exact for any fixed coefficient representation of that form.
    """
    if event_weight is None:event_weight=lambda x,kind,h,marks:0
    D={0:Counter({constant:1})}
    for x in range(1,n+1):
        N={}
        for h,poly in D.items():
            for k in KINDS:
                inter=interval(x,k,h,marks)
                hh=h+CHANGE[k]
                if inter is None or hh>n-x:continue
                if hh not in N:N[hh]=Counter()
                p=N[hh]
                delta=(x-1)*int(k in FIRST)+event_weight(x,k,h,marks)
                # Multiplication by a q-integer via a difference array.
                diff=Counter()
                for z,ct in poly.items():
                    diff[z+inter[0]+delta]+=ct
                    diff[z+inter[1]+delta+1]-=ct
                running=0
                for z in range(min(diff),max(diff)):
                    running+=diff[z]
                    if running:p[z]+=running
                assert running+diff[max(diff)]==0
        D=N
    return D.get(0,Counter())

def selftest(maxn=8):
    import time,random
    rng=random.Random(124)
    zero=[0]*50
    count=0
    for n in range(4,maxn+1):
        tab=defaultdict(Counter)
        for w in permutations(range(1,n+1)):
            ev=digits(w); marks=w[:2]+w[-2:]
            assert fromdigits(ev)==w
            assert mak_digits(ev)==literal(w,zero)
            for x,(kind,h,k) in enumerate(ev,1):
                b=interval(x,kind,h,marks)
                assert b is not None and b[0]<=k<=b[1],(w,x,kind,h,k,b)
            tab[marks][mak_digits(ev)]+=1
            count+=1
        for m,p in tab.items():
            got=marked_hist(n,m)
            assert got==p,(n,m,p,got)
        print(n,len(tab),'boundary fibres',sum(map(lambda c:sum(c.values()),tab.values())),flush=True)
    print('PASS',count,'literal histories')

# Additional polynomial transfer for the 28-dimensional grouped-triple space.
def group_index(left_desc,right_desc):
    return {(False,False):0,(False,True):1,(True,False):2,(True,True):5}[bool(left_desc),bool(right_desc)]

def grouped_weights(n,marks,W):
    """Return constant and a digit-independent event increment for the grouped
    P/S/T subspace (132=231, 213=312 in each of these three tables)."""
    a,b,c,d=marks
    for p in (P,S,T):assert W[p+1]==W[p+3] and W[p+2]==W[p+4]
    t0,t1,t2,t3=(W[T+i] for i in (0,1,2,5))
    da,dd=int(a>b),int(c>d)
    C=W[48+(a>d)]-t1-t2+dd*(t1-t3)+da*(t2-t3)
    for x in range(1,n+1):
        if x not in (a,d):C+=W[E+typ(a,x,d)]
        if x not in (a,b):C+=W[LA+typ(a,b,x)]
        if x not in (c,d):C+=W[RA+typ(x,c,d)]
    # (anchor first? asc below, asc cross, asc above, desc below, desc cross, desc above)
    table=[]
    for t,off,left in ((a,LB,True),(d,RB,False)):
        def pt(u,v):return W[off+typ(3,u,v)] if left else W[off+typ(u,v,3)]
        ab,ax,aa,db,dx,dh=(pt(u,v) for u,v in ((1,2),(1,4),(4,5),(2,1),(4,1),(5,4)))
        incident_desc=da if left else dd
        C+=ax*(n-1+incident_desc)+dx*(-1-incident_desc)
        # total asc=n-r-(1-incident_desc), total desc=r-1-incident_desc
        C-=(db-dx)*int(left and d<t)+(dh-dx)*int(not left and a>t)
        table.append((t,ab-ax,aa-ax,db-dx,dh-dx,dx-ax))
    def weight(x,kind,h,m):
        first=kind in FIRST;last=kind in LAST
        z=t0+(-2*t0+t1+t2)*first+(t0-t1-t2+t3)*(kind=='S')
        if x==b:
            i=group_index(da,last);z+=W[P+i]-W[T+i]
        if x==c:
            i=group_index(first,dd);z+=W[S+i]-W[T+i]
        for t,ab,aa,db,dh,r in table:
            z+=r*first
            if x<t:z+=ab*(not first)+db*last
            if x>t:z+=aa*(not last)+dh*first
        return z
    return C,weight

def grouped_hist(n,marks,W):
    C,f=grouped_weights(n,marks,W)
    return marked_hist(n,marks,f,C)

def grouped_selftest(maxn=8):
    import random
    rng=random.Random(1244169);W=[rng.randrange(-5,6) for _ in range(50)]
    for off in (P,S,T):W[off+3]=W[off+1];W[off+4]=W[off+2]
    tot=0
    for n in range(4,maxn+1):
        tab=defaultdict(Counter)
        for w in permutations(range(1,n+1)):
            marks=w[:2]+w[-2:];ev=digits(w);C,f=grouped_weights(n,marks,W)
            z=mak_digits(ev)+C+sum(f(x,k,h,marks) for x,(k,h,j) in enumerate(ev,1))
            v=literal(w,W);assert z==v,(w,z,v)
            tab[marks][v]+=1;tot+=1
        for m,p in tab.items():assert grouped_hist(n,m,W)==p,(n,m)
        print(n,len(tab),'signed grouped boundary fibres',flush=True)
    print('PASS',tot,'signed grouped histories',flush=True)

if __name__=='__main__':
    import sys
    n=int(sys.argv[1]) if len(sys.argv)>1 else 8
    selftest(n)
    grouped_selftest(n)
