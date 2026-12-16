"""Exact 11-vertex graph, repair and parity-polynomial diagnostics. stdlib only."""
from itertools import combinations
from collections import defaultdict
from fractions import Fraction
import random

F0={tuple(map(int,s)) for s in ("123","124","135","146","156","236","245","256","345","346")}
S0={e:int(e in {(2,5),(2,6),(3,4),(3,6),(4,5)}) for f in F0 for e in combinations(f,2)}
SUBS=[(2,6),(2,3),(1,3),(4,5),(3,5),(1,5)]

def subedge(F,S,e):
    u,v=e;w=max(max(f) for f in F)+1;N=set(F);common=[]
    for f in F:
        if u in f and v in f:
            a=next(x for x in f if x not in e)
            N.remove(f);N.add(tuple(sorted((u,w,a))));N.add(tuple(sorted((v,w,a))));common.append(a)
    assert len(common)==2
    R=dict(S);R.pop(e);R[u,w]=0;R[v,w]=S[e]
    for a in common:R[a,w]=S[tuple(sorted((u,a)))]
    assert all(sum(R[p] for p in combinations(f,2))%2==0 for f in N)
    return N,R

def contract(F,S,e):
    u,v=e;t=S[e];R={}
    for (a,b),s in S.items():
        s^=t*(a==v or b==v)
        a,b=sorted((u if a==v else a,u if b==v else b))
        if a==b:continue
        if (a,b) in R:assert R[a,b]==s
        R[a,b]=s
    N={tuple(sorted({u if a==v else a for a in f})) for f in F}
    N={f for f in N if len(f)==3}
    assert all(sum(R[p] for p in combinations(f,2))%2==0 for f in N)
    return N,R

Fs=[F0];Ss=[S0]
for e in SUBS:
    F,S=subedge(Fs[-1],Ss[-1],e);Fs.append(F);Ss.append(S)
Fc,Sc=contract(Fs[-1],Ss[-1],(9,11))
V=sorted({x for e in Sc for x in e})
assert (len(V),len(Sc),len(Fc))==(11,30,20)
assert {f for f in combinations(V,3) if all(e in Sc for e in combinations(f,2))}==Fc
assert {x for x in range(1,13) if tuple(sorted((11,x))) in Ss[-1]}=={3,5,9,10}
assert Ss[-1][9,11]==0 and len(Fs[-1])==22 and len(Ss[-1])==33
assert {f for f in combinations(range(1,13),3) if all(e in Ss[-1] for e in combinations(f,2))}==Fs[-1]
assert {e for e in Sc if Sc[e]}=={(2,5),(3,4),(3,6),(3,10),(5,7),(5,10),(6,7),(9,10)}

def cycles4():
    a,b=0,0
    for v in combinations(V,4):
        for p in ((v[0],v[1],v[2],v[3]),(v[0],v[1],v[3],v[2]),(v[0],v[2],v[1],v[3])):
            ee=[tuple(sorted(e)) for e in zip(p,p[1:]+p[:1])]
            if all(e in Sc for e in ee):
                if sum(Sc[e] for e in ee)%2:b+=1
                else:a+=1
    return a,b

def inv(p):
    z=[0]*len(p)
    for i,j in enumerate(p):z[j]=i
    return tuple(z)
def mul(*p):
    v=tuple(range(len(p[0])))
    for t in reversed(p):v=tuple(t[i] for i in v)
    return v
def dist(p,q):return sum(i!=j for i,j in zip(p,q))
def edge_get(P,u,v):
    if u==v:return tuple(range(len(next(iter(P.values())))))
    return P[u,v] if u<v else inv(P[v,u])
def edge_set(P,u,v,p):
    if u<v:P[u,v]=p
    else:P[v,u]=inv(p)
def D_faces(P,F):
    I=tuple(range(len(next(iter(P.values())))))
    return sum(dist(mul(edge_get(P,c,a),edge_get(P,b,c),edge_get(P,a,b)),I) for a,b,c in F)

def repair(P,q):
    I=tuple(range(q));D=D_faces(P,Fc);mp=lambda x:9 if x==11 else x
    PP={e:edge_get(P,*map(mp,e)) for e in Ss[-1]}
    assert D_faces(PP,Fs[-1])==D
    chain=[None]*7;chain[6]=PP
    for k in range(5,-1,-1):
        u,v=SUBS[k];w=7+k
        old={e:PP[e] for e in Ss[k] if e!=(u,v)}
        old[u,v]=mul(edge_get(PP,w,v),edge_get(PP,u,w))
        assert D_faces(old,Fs[k])<=D_faces(PP,Fs[k+1])
        chain[k]=old;PP=old
    gauges={1:I}
    for v in range(2,7):gauges[v]=inv(PP[1,v])
    t=mul(gauges[5],PP[2,5],inv(gauges[2]));t2=mul(t,t)
    h=tuple(t[i] if t2[i]==i else i for i in range(q))
    assert mul(h,h)==I
    R={e:mul(inv(gauges[e[1]]),h if s else I,gauges[e[0]]) for e,s in Ss[0].items()}
    assert max(dist(PP[e],R[e]) for e in R)<=2*D
    for k,(u,v) in enumerate(SUBS):
        w=7+k;Pnext=chain[k+1];ruw=edge_get(Pnext,u,w)
        Rnext={e:R[e] for e in R if e!=(u,v)}
        edge_set(Rnext,u,w,ruw);edge_set(Rnext,w,v,mul(edge_get(R,u,v),inv(ruw)))
        for f in Fs[k]:
            if u in f and v in f:
                x=next(x for x in f if x not in (u,v))
                edge_set(Rnext,w,x,mul(edge_get(R,u,x),inv(ruw)))
        assert set(Rnext)==set(Ss[k+1])
        assert D_faces(Rnext,Fs[k+1])==0
        assert max(dist(Pnext[e],Rnext[e]) for e in Rnext)<=(3+k)*D
        R=Rnext
    g=inv(R[9,11]);R={e:mul(g if e[1]==11 else I,R[e],inv(g) if e[0]==11 else I) for e in R}
    assert R[9,11]==I
    Q={}
    for e in R:
        a,b=map(mp,e)
        if a==b:continue
        p=edge_get(R,*e)
        if a>b:a,b,p=b,a,inv(p)
        if (a,b) in Q:assert Q[a,b]==p
        Q[a,b]=p
    H=sum(dist(P[e],Q[e]) for e in P)
    assert D_faces(Q,Fc)==0 and H<=248*D
    return D,H

def orbit_coeffs():
    n=len(V);ix={v:i for i,v in enumerate(V)}
    edges=[(ix[a],ix[b],1^s) for (a,b),s in Sc.items()]
    A=[[] for _ in V]
    for i,j,z in edges:A[i].append((j,z));A[j].append((i,z))
    w=[0]*(1<<n);ind=[False]*(1<<n);ind[0]=True;w[0]=1
    for M in range(1,1<<n):
        col={};nc=0;ok=True
        for i in range(n):
            if not (M>>i&1) or i in col:continue
            nc+=1;col[i]=0;stack=[i]
            while stack and ok:
                j=stack.pop()
                for k,z in A[j]:
                    if not (M>>k&1):continue
                    a=col[j]^z
                    if k in col:
                        if col[k]!=a:ok=False;break
                    else:col[k]=a;stack.append(k)
            if not ok:break
        w[M]=(2**nc if ok else 0)
        ind[M]=not any((M>>i&1) and (M>>j&1) for i,j,z in edges)
    dp=[[0]*(n+1) for _ in w];dp[0][0]=1
    for M in range(1,1<<n):
        v=M&-M;R=M^v;U=R
        while True:
            B=U|v
            if w[B]:
                for k,c in enumerate(dp[M^B][:-1]):
                    if c:dp[M][k+1]+=w[B]*c
            if U==0:break
            U=(U-1)&R
    a=dp[-1];b=[sum(dp[((1<<n)-1)^M][k] for M in range(1<<n) if ind[M]) for k in range(n+1)]
    return a,b

def expand(c,fixed):
    # sum c[k] * ((q-fixed)/2)_k
    out=[Fraction(0)]*len(c);p=[Fraction(1)]
    for k,ck in enumerate(c):
        for i,a in enumerate(p):out[i]+=ck*a
        z=[Fraction(0)]*(len(p)+1)
        for i,a in enumerate(p):z[i]-=a*Fraction(fixed+2*k,2);z[i+1]+=a/2
        p=z
    assert all(a.denominator==1 for a in out)
    return [int(a) for a in out]

if __name__=="__main__":
    assert cycles4()==(31,26)
    a,b=orbit_coeffs()
    assert a==[0,0,16,105872,4155040,23240160,38825536,26054272,8043776,1195520,81920,2048]
    assert b==[0,0,8448,1836872,26070368,84553568,98387328,50525824,12628736,1576960,93184,2048]
    p0,p1=expand(a,0),expand(b,1)
    assert p0==[0,222504,-576704,681382,-487766,235965,-80961,19981,-3499,415,-30,1]
    assert p1==[-136704,504640,-823974,801303,-522698,242106,-81567,20007,-3499,415,-30,1]
    print("PASS exact polynomial coefficients in ascending order:",p0,p1)
    rng=random.Random(921127);nn=0;mx=0
    for q in range(2,13):
        I=tuple(range(q));h=tuple(i^1 if (i^1)<q else i for i in range(q))
        for rep in range(30):
            if rep==0:P={e:tuple(rng.sample(range(q),q)) for e in Sc}
            else:
                P={e:h if s else I for e,s in Sc.items()}
                for e in rng.sample(list(P),rep%10):
                    p=list(P[e]);a,b=rng.sample(range(q),2);p[a],p[b]=p[b],p[a];P[e]=tuple(p)
                ga={x:tuple(rng.sample(range(q),q)) for x in {x for e in P for x in e}}
                P={e:mul(ga[e[1]],P[e],inv(ga[e[0]])) for e in P}
            D,H=repair(P,q);nn+=1
            if D:mx=max(mx,H/D)
    print("PASS",nn,"explicit repairs; max H/D",mx)
