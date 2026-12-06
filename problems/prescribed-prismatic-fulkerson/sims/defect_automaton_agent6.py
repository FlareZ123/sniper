"""Directed-path finite-state antichain prototype, Agent6.
Finite budget stops INCOMPLETE, not with a universal assertion.
"""
from collections import defaultdict, deque
from itertools import combinations, product
from defect_width_agent6 import PAIRS, assignments
import argparse, time
from functools import lru_cache

@lru_cache(maxsize=200000)
def canon(A):
    s=[sum((1<<i) for i,m in enumerate(A) if m>>c&1) for c in range(5)]
    order=sorted(range(5),key=lambda c:s[c])
    return tuple(sum(1<<j for j,c in enumerate(order) if m>>c&1) for m in A)

def components(sizes,off):
    C=[]
    for k in sizes:C.append(tuple(range(off,off+k)));off+=k
    return C

def side_options(C,out,wrap,newbase):
    k=2-wrap
    if out:
        A=tuple(range(newbase,newbase+k));yield C+[A],A,False;return
    flat=[x for A in C for x in A];which={x:i for i,A in enumerate(C) for x in A}
    for S in combinations(flat,k):
        I={which[x] for x in S}
        if len(I)!=k:continue
        R=[A for i,A in enumerate(C) if i not in I]
        rem=tuple(x for i in sorted(I) for x in C[i] if x not in S)
        if rem:R.append(rem);yield R,S,False
        elif not R:yield [],S,True

def moves(K,D,eps):
    rs,bs,jp,jm,wr,wb,ncap,parity=K
    R=components(rs,2);B=components(bs,2+sum(rs));base=2+sum(rs)+sum(bs)
    for sr,sb in product((-1,1),repeat=2):
        npj=jp+int(sr!=eps*sb and sr==1);nmj=jm+int(sr!=eps*sb and sr==-1)
        offset=(1-eps)//2
        if npj>(D+offset)//2 or nmj>(D-offset)//2:continue
        for er,eb in product(range(1+int(sr==1 and wr<2)),range(1+int(sb==1 and wb<2))):
            nr,nb=wr+er,wb+eb
            ro=sr==1;bo=eps*sb==-1
            for X,ri,rd in side_options(R,ro,er,base):
                for Y,bi,bd in side_options(B,bo,eb,base+2):
                    if rd!=bd:continue
                    if rd and (nr!=2 or nb!=2 or ncap<4 or parity!=0):continue
                    X=sorted(X,key=lambda A:(len(A),A));Y=sorted(Y,key=lambda A:(len(A),A))
                    nx=tuple(map(len,X));ny=tuple(map(len,Y))
                    if sum(nx)+sum(ny)>2*D+2:continue
                    nc=min(5,ncap+1);np=parity^1
                    re=ri+((0,) if er else ());be=bi+((1,) if eb else ())
                    dest=(0,1)+tuple(x for A in X+Y for x in A)
                    nextK=(nx,ny,npj,nmj,nr,nb,nc,np)
                    yield nextK,re,be,dest,rd,(sr,sb,er,eb,ri,bi)

def transfer(F,re,be,dest):
    H=set()
    for A in F:
        known=dict(enumerate(A))
        for c in range(5):
            for rr,bb in product(assignments(known,*re,c),assignments(known,*be,c)):
                ext=dict(zip(re+be,rr+bb));H.add(canon(tuple(ext[x] if x in ext else known[x] for x in dest)))
    return frozenset(H)

def reconstruct(trace,eps):
    """Recover literal paths from slot history, independently check signs."""
    from near_parity_agent6 import signs
    R={};B={};wrap=[[],[]];origin={};sg=[{},{}]
    for i,(move,dest) in enumerate(trace):
        sr,sb,er,eb,ri,bi=move
        new={};sg[0][i]=sr;sg[1][i]=sb
        for h,(C,S,out,e) in enumerate(((R,ri,sr==1,er),(B,bi,eps*sb==-1,eb))):
            C[i]=[]
            if e:wrap[h].append(i)
            if out:
                for x in S:new[x]=i
            else:
                for x in S:
                    j=origin.pop(x);C[i].append(j);C[j].append(i)
        origin={j:(new[x] if x in new else origin[x]) for j,x in enumerate(dest) if j>=2}
    assert not origin
    ans=[]
    for h,C in enumerate((R,B)):
        a,b=wrap[h];P=[a]
        while P[-1]!=b:
            P.append(next(x for x in C[P[-1]] if len(P)==1 or x!=P[-2]))
        assert len(P)==len(trace) and len(set(P))==len(P) and signs(P)==sg[h]
        ans.append(P)
    return ans

def run(D,eps,limit=1000,state_cap=100000,seconds=15):
    K=((),(),0,0,0,0,0,0);F=frozenset(canon((a,b)) for a,b in product(PAIRS,repeat=2))
    Q=deque([(K,F,())]);A=defaultdict(set);A[K].add(F);steps=pruned=accepted=largest=0;start=time.monotonic()
    while Q:
        if steps>=limit or time.monotonic()-start>=seconds:
            print('INCOMPLETE',D,eps,'steps',steps,'queue',len(Q),'structures',len(A),'antichain',sum(map(len,A.values())),'pruned',pruned,'accepted positive',accepted,'max color set',largest,flush=True);return
        K,F,trace=Q.popleft()
        if F not in A[K]:continue
        steps+=1
        for L,re,be,dest,done,move in moves(K,D,eps):
            H=transfer(F,re,be,dest);largest=max(largest,len(H))
            if len(H)>state_cap:
                print('INCOMPLETE state cap',D,eps,steps,len(H));return
            if done:
                if not H:
                    T=trace+((move,dest),);R,B=reconstruct(T,eps);print('NEGATIVE ENCODING',D,eps,R,B,flush=True);return
                reconstruct(trace+((move,dest),),eps);accepted+=1;continue
            old=A[L]
            if any(T<=H for T in old):pruned+=1;continue
            old.difference_update([T for T in old if H<T]);old.add(H);Q.append((L,H,trace+((move,dest),)))
    print('EXHAUSTED',D,eps,'steps',steps,'structures',len(A),'antichain',sum(map(len,A.values())),'pruned',pruned,'accepted positive',accepted,'max color set',largest)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--D',type=int,default=3);ap.add_argument('--eps',type=int,choices=(-1,1),default=-1);ap.add_argument('--limit',type=int,default=1000);ap.add_argument('--seconds',type=int,default=15);a=ap.parse_args();run(a.D,a.eps,a.limit,seconds=a.seconds)
