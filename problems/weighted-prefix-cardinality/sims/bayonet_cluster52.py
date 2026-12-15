#!/usr/bin/env python3
"""Exact scalar stock tree and finite literal obstruction search (Agent 52)."""
from fractions import Fraction as Q
from math import comb
import sys
BIAS=tuple(map(Q,('1/2','3/5','2/3','7/10','5/7','8/11','3/4','4/5','5/6',
                  '6/7','7/8','8/9','9/10','11/12','15/16','19/20','29/30','39/40')))
GRID=[(p.numerator,p.denominator) for p in BIAS]
LIMIT=30
SCALE=10**12
def lower_gap(w,theta,ell):
    d=w/(1+theta)
    for _ in range(3):
        d=w/((1-d)**(ell-1)+theta)
        d=Q(d.numerator*SCALE//d.denominator,SCALE)
    return d
def pressure(p,m):
    q=1-p
    if m==0:return lower_gap(q*q,q,2)
    if m==-1:
        return min(q*q/(1+q),q**3/(1+q*q*p),
                   q**3*(1-p*p)/(1+q**3*p**3),
                   q*q*(1-p*p)*(1-p**3)/(1+q*q*p**5))
    w=q**3*p**m
    g=lower_gap(w,w/q,3)/p**m
    for a in range(1,(m+1)//2):
        b=m-a
        if a==b:continue
        x=1-p**a;y=1-p**b
        w=q*q*p**m*x*y
        g=min(g,lower_gap(w,w/max(x,y),4)/p**m)
    return g
def literal_witness(m,profile):
    c=[1]*m+list(profile);K=len(c)
    assert c[m]==0
    V=[(i,s-i) for s,v in enumerate(c) if v for i in range(s+1)]
    layers=[sum(1<<l for l,(i,j) in enumerate(V) if i+j==s) for s in range(K)]
    for mask in range(1<<max(0,K-2)):
        S=mask<<2
        adj=[]
        for i,j in V:
            adj.append(sum(1<<l for l,(a,b) in enumerate(V)
                           if (a,b)!=(i,j) and
                           ((i!=a and not (S>>abs(i-a)&1)) or
                            (j!=b and (S>>abs(j-b)&1)))))
        def dfs(A,need,chosen):
            if not any(need):return chosen
            opts=[((A&layers[s]).bit_count(),s) for s,x in enumerate(need) if x]
            if any(n<need[s] for n,s in opts):return None
            _,s=min(opts,key=lambda ns:comb(ns[0],need[ns[1]]))
            def take(A,B,t,chosen):
                if t==0:
                    old=need[s];need[s]=0
                    out=dfs(A,need,chosen);need[s]=old
                    return out
                while B.bit_count()>=t:
                    v=B&-B;B-=v;l=v.bit_length()-1
                    out=take(A&adj[l],B&adj[l],t-1,chosen+[V[l]])
                    if out is not None:return out
                return None
            return take(A,A&layers[s],need[s],chosen)
        w=dfs((1<<len(V))-1,c.copy(),[])
        if w is not None:return w,S
    return None
def certificate(R,m):
    gap=[pressure(p,m) for p in BIAS]
    PA=[[a**k for k in range(LIMIT+160)] for a,b in GRID]
    PB=[[b**k for k in range(LIMIT+160)] for a,b in GRID]
    nodes=[0]*(LIMIT+1);safe_counts=[0]*(R+1)
    failures=[];frontiers=[]
    def upper(k,total,M,t):
        n=k+t;cap=11*n//4-total
        for j,(a,b) in enumerate(GRID):
            w=(b-a)*PA[j][n-1];free=PB[j][n]-M[j]*PB[j][t];g=gap[j]
            cap=min(cap,(free*g.denominator-g.numerator*PB[j][n])//(w*g.denominator))
        return cap
    def greedy(H,c):
        s=[0]*(R+1)
        for j in range(R-1,-1,-1):s[j]=s[j+1]+H[j+1]*2**(R-j-1)
        d=c*2**(R-1)
        if s[0]<d:return None
        h=H.copy()
        for j in range(1,R+1):
            w=2**(R-j);assert d%w==0
            x=max(0,d//w-s[j]//w);h[j]-=x;d-=x*w
        assert d==0 and min(h)>=0
        return h
    def safe(k,total,H,M):
        for b in range(2,R+1):
            need=2**(b-1);t=1
            while 4*comb(t,b)<11*(k+t)*need:
                stock=sum(H[j]*comb(t,b-j) for j in range(b+1))
                if stock*4<need*(11*(k+t)-4*total) and stock<need*upper(k,total,M,t):break
                t+=1
            else:
                safe_counts[b]+=1;return True
        return False
    def dfs(k,total,H,M,p):
        nodes[k]+=1
        if safe(k,total,H,M):return
        if k==LIMIT:frontiers.append((p,H));return
        i=k+1;pre=[1]+[H[j]+H[j-1] for j in range(1,R+1)]
        cap=upper(k,total,M,1)
        if i==1:cap=min(cap,0)
        if m>=0:cap=min(cap,m+i)
        for c in range(cap,-1,-1):
            pp=p+[c];h=greedy(pre,c)
            if h is None:failures.append(pp);continue
            M1=[b*M[j]+c*(b-a)*PA[j][i-1] for j,(a,b) in enumerate(GRID)]
            dfs(i,total+c,h,M1,pp)
    dfs(0,0,[1]+[0]*R,[0]*len(GRID),[])
    print('SCALAR',m,R,'nodes',nodes,'safe',safe_counts,'failures',len(failures),
          'frontiers',len(frontiers),flush=True)
    if frontiers: print('FRONTIERS',frontiers[:5],flush=True)
    if m<0:
        print('UNRESOLVED_SCALAR',failures,flush=True)
        return not failures and not frontiers
    feasible=[]
    for p in failures:
        w=literal_witness(m,p)
        if w is not None:feasible.append((p,w))
    print('LITERAL',m,R,'excluded',len(failures)-len(feasible),
          'witnesses',len(feasible),'max_depth',max(map(len,failures),default=0),flush=True)
    for p,w in feasible: print('WITNESS',p,w,flush=True)
    return not feasible and not frontiers
if __name__=='__main__':
    R=int(sys.argv[1]) if len(sys.argv)>1 else 3
    ms=list(map(int,sys.argv[2:])) or [0,1,2]
    results=[certificate(R,m) for m in ms]
    print('CERTIFICATE',dict(zip(ms,results)),flush=True)
    if not all(results):sys.exit(1)
