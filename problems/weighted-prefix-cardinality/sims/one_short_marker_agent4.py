"""Exact diagnostics for unit exterior marker mixed packing (not proof substitute)."""
from collections import defaultdict
from itertools import combinations
import random,sys

def residuals(C):
    seen=set();front={v[len(u):] for u in C for v in C if len(v)>len(u) and v.startswith(u)}
    while front:
        if '' in front:return None
        front-=seen
        if not front:break
        seen|=front
        front={v[len(u):] for u in C for v in front if v.startswith(u)}|{u[len(v):] for u in C for v in front if u.startswith(v)}
    return seen

def words(r,S):
    for B in range(S+1):
        for A in combinations(range(B+r),r):
            yield ''.join('a' if k in A else 'b' for k in range(B+r)),B

def gaps(w):return tuple(map(len,w.split('a')))

def check(C,q,S):
    M='ba'+'b'*q; t=q+1
    D=[w for w in C if w in ('b',M) or w.count('b')<=S]
    R=residuals(D);assert R is not None
    R1=[gaps(w) for w in R if w.count('a')==1]
    assert R1 and all(i==0 for i,j in R1)
    k=min(j for i,j in R1);assert k<=q
    V={};T={}
    for w in D:
        g=gaps(w)
        if len(g)==3:
            i,s,j=g;assert s<t and s not in V;V[s]=(i,j)
        if len(g)==4:
            I,x,y,J=g;assert min(x,y)<t and (x,y) not in T;T[x,y]=I,J
    U={s:max(0,S-s+1) for s in range(t)}
    cap={s:min(U[s],sum(V[s])) if s in V else U[s] for s in U}
    n={s:0 for s in U}
    for (x,y),(I,J) in T.items():
        s=x if x<t else y;n[s]+=1
        if x in V:
            i,j=V[x];assert y<=j
            if y==j:assert J>=k
        if x>=t and y in V:assert x<q+V[y][0]
    assert all(n[s]<=U[s] for s in U)
    for s,(i,j) in V.items():
        if i==0:assert s<=k and (s<k or j>=k)
        else:assert n[s]<=cap[s]
    assert sum(n.values())<=sum(cap.values())
    if S>=2*q:return (0,0,0)
    over=[s for s in U if n[s]>cap[s]]
    charge=defaultdict(int);exception=0;overlap=0
    for s in over:
        i,j=V[s];H=S-s;assert i==0 and n[s]==j+1 and n[s]==cap[s]+1
        assert (s,j) in T and H>=j+k
        x=min(H,q);assert (x,s) not in T
        assert x not in over
        if x==q:
            if x in V and V[x][0]>=1:assert s<=V[x][1]
            charge[x]+=1;continue
        assert H==x and S-x==s
        if x not in V or V[x][0]==0 or s<=V[x][1]:charge[x]+=1;continue
        i2,j2=V[x];overlap+=1
        if n[x]<=cap[x]-1:charge[x]+=1;continue
        assert i2==1 and j2==0 and s==k and k>0
        assert (x,0) in T and T[x,0]==(0,k) and x>=2*k
        assert exception==0;exception+=1
        assert n[0]<=cap[0]-1
        charge[0]+=1
    for s,m in charge.items():assert n[s]+m<=cap[s],(C,q,S,k,V,T,n,cap,over,dict(charge))
    assert sum(charge.values())==len(over)
    return len(over),overlap,exception

def main():
    rng=random.Random(412501)
    N=0;O=0;H=0;E=0
    fixtures=[(3,['b','babbb','aab','abab','aaabb','babba','aabab','bbabaa']),
              (3,['b','babbb','babba','aab','aba','bbaaa','abaabb','aababb']),
              (2,['b','babb','aaa','baab','baba','abaab','aabab'])]
    for q,C in fixtures:
        for S in range(10):
            o,h,e=check(C,q,S);N+=1;O+=o;H+=h;E+=e
    for q in range(1,10):
        for S in range(0,min(9,2*q+1)):
            fixed=['b','ba'+'b'*q]
            V=[(w,S-B+1 if r==2 else 1) for r in (2,3) for w,B in words(r,S) if residuals(fixed+[w]) is not None]
            for k in range(int(sys.argv[1]) if len(sys.argv)>1 else 40):
                C=fixed.copy();W=V.copy();rng.shuffle(W)
                if k%3==0:W.sort(key=lambda x:x[1]*rng.random(),reverse=True)
                if k%3==1:W.sort(key=lambda x:(x[0].count('a')==2)*2+rng.random(),reverse=True)
                for w,v in W:
                    if residuals(C+[w]) is not None:C.append(w)
                o,h,e=check(C,q,S);N+=1;O+=o;H+=h;E+=e
        print('q',q,'checks',N,'overfull',O,'overlaps',H,'exception',E,flush=True)
    print('PASS',N,O,H,E)
if __name__=='__main__':main()
