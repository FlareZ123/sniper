from math import isqrt,prod
from itertools import combinations_with_replacement,permutations
from functools import lru_cache
from ordinary7_fano import block6,mixed6,FANO
import numpy as np
SEVEN=[41,44,48,51,54,58,62,66,69,72,75,78,82,86,89,92,95,98,101,103,106,108,110,113,115,117,120,122,124,127,129,131,133,135,137,140,142,144]
MAXQ=65
@lru_cache(None)
def D(j,a):
    if a==0:return 0
    if j<2:return 10**9
    return min(s*(s-1)//2*x*x+D(j//s,max(0,a-(s-1)*x)) for s in range(2,j+1) for x in range(1,(a+s-2)//(s-1)+1))
@lru_cache(None)
def m(j,b):
    a=1
    while D(j,a)<=b:a+=1
    return a
@lru_cache(None)
def F(p,b):
    s=max(6,isqrt(12*b+8)+1)
    return max(2*p,(p*s+2)//3,s+sum(max(2,m(j,b)) for j in range(4,p+1)))
def clique_lower(p,q):return 3*q+min(F(p,b)-b for b in range(q+1))
def lower7(q):return SEVEN[q-7] if q<=44 else max(SEVEN[-1],clique_lower(7,q))
def upper8(q):return q+min(8*t+28*q//(3*t) for t in range(1,q+1))
@lru_cache(None)
def pair_profiles8():
    # all 3 x 2-block pair products and all 2 x 4-block clique products
    pairs=[(x,y,x*y) for x,y in combinations_with_replacement(range(9),2) if x*y<=MAXQ]
    profiles={}
    def add(a,c):
        a=tuple(sorted(a));
        if a[0]>=2 and c<=MAXQ:profiles[a]=min(profiles.get(a,MAXQ+1),c)
    for (x,y,c),(u,v,e),(r,s,f) in combinations_with_replacement(pairs,3):
        if c+e+f<=MAXQ:add((a+b+g for a in (x,y) for b in (u,v) for g in (r,s)),c+e+f)
    for u in combinations_with_replacement(range(9),4):
        c=sum(u[i]*u[j] for i in range(4) for j in range(i));S=sum(u)
        for x,y,e in pairs:
            if c+e<=MAXQ:add((a+S-b for a in (x,y) for b in u),c+e)
    arr=sorted((c,a) for a,c in profiles.items());print('pair profiles',len(arr),flush=True)
    return np.array([a for c,a in arr],dtype=np.int16),np.array([c for c,a in arr],dtype=np.int16)
@lru_cache(None)
def block8(a):
    # The earlier six-block constructions and two new 8-block constructions.
    best=block6(a[:6]);A,C=pair_profiles8();ok=np.all(A>=a,axis=1)
    return min(best,int(C[ok][0]) if np.any(ok) else MAXQ+1)
@lru_cache(None)
def fano_profiles():
    planes={tuple(sorted(tuple(sorted(p[i] for i in e)) for e in FANO)) for p in permutations(range(7))}
    assert len(planes)==30
    d={}
    for w in combinations_with_replacement(range(7),7):
        if sum(w)<5:continue
        for edges in planes:
            c=sum(w[i]*w[j]*w[k] for i,j,k in edges)
            if c>MAXQ:continue
            a=tuple(sorted(w[i]+w[j]+w[k] for i,j,k in edges))
            if a[0]<2:continue
            d[a]=min(d.get(a,MAXQ+1),c)
    arr=sorted((c,a) for a,c in d.items());print('Fano profiles',len(arr),flush=True)
    return np.array([a for c,a in arr],dtype=np.int16),np.array([c for c,a in arr],dtype=np.int16)
@lru_cache(None)
def fano_cost(a):
    A,C=fano_profiles();ok=np.all(A>=a[:7],axis=1)
    return int(C[ok][0]) if np.any(ok) else MAXQ+1
@lru_cache(None)
def mixed_profiles8():
    # 2-block pair x 4-block quadruple: 8 palettes, pair and 4-list blockers.
    d=set()
    for u in combinations_with_replacement(range(9),4):
        c=prod(u)
        if c>MAXQ:continue
        for x,y in combinations_with_replacement(range(9),2):
            e=x*y
            if c+e>MAXQ:continue
            a=tuple(sorted(a+b for a in (x,y) for b in u))
            if a[0]>=2:d.add((a,e,e+c))
    arr=sorted(d,key=lambda x:(x[1],x[2],x[0]));print('mixed 8 profiles',len(arr),flush=True)
    return np.array([a for a,e,c in arr],dtype=np.int16),np.array([[e,c] for a,e,c in arr],dtype=np.int16)
@lru_cache(None)
def mixed8(a):
    A,C=mixed_profiles8();v=C[np.all(A>=a,axis=1)]
    best=[];hi=MAXQ+1
    for e,c in v:
        if c<hi:best.append((int(e),int(c)));hi=c
    return tuple(best)
def blocked23(a,c2,c3):
    return c2+c3>=fano_cost(a) or any(x<=c2 and x+y<=c2+c3 for x,y in mixed6(a[:6]))
def blocked234(a,c2,c3,c4):
    return any(x<=c2 and y<=c2+c3+c4 for x,y in mixed8(a[:8]))
@lru_cache(None)
def core_data():
    p=np.loadtxt('blocker8_profiles_plus.txt',dtype=np.int16)
    def bits(x):return int.from_bytes(np.packbits(x,bitorder='little').tobytes(),'little')
    A=[[bits(p[:,i]>=j) for j in range(int(p[:,i].max())+1)] for i in range(8)]
    C=[[bits(p[:,i]<=j) for j in range(MAXQ+1)] for i in range(8,12)]
    return A,C,(1<<len(p))-1
@lru_cache(None)
def core_mask(a):
    A,C,m=core_data()
    for i,x in enumerate(a):
        if x>=len(A[i]):return 0
        m &= A[i][x]
        if not m:return 0
    return m
def blocked_core(a,c):
    m=core_mask(a[:8])
    if not m:return False
    A,C,_=core_data();z=0
    for i in range(4):
        z+=c[i] if i<len(c) else 0;m &= C[i][min(z,MAXQ)]
        if not m:return False
    return bool(m)
def lower(q,prev):
    s=lower7(q);best=min(s+q+1,prev+9,upper8(q)+1)
    checked=0;survivor=None
    for a in combinations_with_replacement(range(2,best-s),8):
        if s+a[-1]>=best:continue
        A=sum(a)
        if A+2*q>=best:continue
        D=prod(a);w=[D//prod(a[:k]) for k in range(1,9)]+[0]
        if q*w[0]<D:B=q
        else:
            for k in range(1,9):
                if q*w[k]<D:
                    B=k*q+(q*w[k-1]-D)//(w[k-1]-w[k])+1;break
        if A+B>=best:continue
        cap=block8(a)-1
        def rec(c,left,cost,W):
            nonlocal best,checked,survivor
            i=len(c);size=i+2
            if A+cost+size*left>=best or W>=D:return
            if i>=2 and blocked23(a,c[0],c[1]):return
            if i>=3 and blocked234(a,c[0],c[1],c[2]):return
            if i>=2 and blocked_core(a,tuple(c[:4])):return
            if i==7:
                c=c+[left];cost+=9*left
                if A+cost>=best or cost+sum(a[:7])<s:return
                b=tuple(j for j,count in enumerate(c,2) for _ in range(count))
                if a.count(2)>=block8(b[:8]) or blocked23(b[:8],a.count(2),a.count(3)) or blocked234(b[:8],a.count(2),a.count(3),a.count(4)) or blocked_core(b[:8],tuple(a.count(j) for j in range(2,6))):return
                E=prod(b);Z=sum(E//prod(b[:v]) for v in a if v<=q)
                if Z>=E:return
                checked+=1;best=A+cost;survivor=(a,b);return
            mx=min(left,cap) if i==0 else left
            for count in range(mx,-1,-1):
                if A+cost+count*size+(left-count)*(size+1)>=best:break
                rec(c+[count],left-count,cost+count*size,W+count*w[i+1])
        rec([],q,0,0)
    return best,checked,survivor
if __name__=='__main__':
    import sys
    first=int(sys.argv[1]) if len(sys.argv)>1 else 8
    last=int(sys.argv[2]) if len(sys.argv)>2 else 58
    prev=int(sys.argv[3]) if len(sys.argv)>3 else lower7(8)
    for q in range(first,last+1):
        L,checked,surv=lower(q,prev)
        print(q,L,upper8(q),checked,surv,flush=True)
        prev=L
