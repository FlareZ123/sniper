"""Independent numerical audit of three distinct omega stabilization cutoffs.
All arithmetic exact. Python 3, no dependencies. Tested small numerical monoids.
"""
from itertools import combinations
from math import gcd, lcm

NEG = -10**12

def membership_and_apery(A):
    m, B = A[0], A[-1]
    # Stop at m consecutive members: all subsequent integers are members.
    s = [True]
    run = 1
    while run < m:
        n = len(s)
        s.append(any(n >= a and s[n-a] for a in A))
        run = run+1 if s[-1] else 0
    F = len(s)-m-1
    def member(n):
        return n >= 0 and (n > F or s[n])
    Ap = {a: [y for y in range(F+a+1) if member(y) and not member(y-a)] for a in A}
    Y = sorted(set().union(*map(set, Ap.values())))
    J = {y: tuple(a for a in A if y in Ap[a]) for y in Y}
    return F, member, Ap, J

def rays(A, J):
    # A35 length/residue DP, not A90's weight-indexed DP.
    R = set()
    for y,K in J.items():
        a=K[0]
        p=a
        for b in K: p=gcd(p,b)
        p=a//p
        dp={0:0}
        for L in range(p):
            for W in dp.values(): R.add((a,W-y,y-W+a*L))
            nxt={}
            for W in dp.values():
                for b in K[1:]:
                    v=W+b
                    nxt[v%a]=min(nxt.get(v%a,v),v)
            dp=nxt
    return sorted(R)

def endpoints(A, member, Ap, R):
    m=A[0]
    w={v%m:v for v in Ap[m]}
    C={r:max(c for a,t,c in R if a==m and t%m==r) for r in range(m)}
    O=[(t,c) for a,t,c in R if a==m and c==C[t%m]]
    T={r:min(t for t,c in O if t%m==r) for r in range(m)}
    E={r:set() for r in range(m)}
    strict=[]; weak=[]
    for a,t,c in R:
        if a==m: continue
        for r in range(m):
            g=gcd(m,a)
            if (t-r)%g: continue
            p=lcm(m,a)
            # Congruence solved directly; no target enumeration.
            k=0 if a//g==1 else ((t-r)//g)*pow(m//g,-1,a//g)%(a//g)
            z=(r+m*k)%p
            H=m*c-a*C[r]
            lo=max(1,w[r],t)
            for u, out in (((H-1)//(a-m),strict),(H//(a-m),weak)):
                x=u-(u-z)%p
                if x>=lo: out.append(x)
            if H%(a-m)==0:
                x=H//(a-m)
                if x>=lo and x%p==z: E[r].add(x)
    early=[]
    for r in range(m):
        x=T[r]-m
        while x in E[r]: x-=m
        if x>=max(1,w[r]): early.append(x)
    starts=[t for t,c in O if t>0 and member(t)]
    inactive=[t-m for t,c in O if t-m>0 and member(t-m)]
    return C,T,max(strict+early,default=None),max(weak+inactive,default=None),max(weak+starts,default=None),max(weak,default=None),max(starts,default=None)

def direct(A,F,member,J):
    # Independent longest-factorization DP on ALL allowed atoms (no tail
    # restriction). Also compute the best bullet omitting m directly.
    m,B=A[0],A[-1]
    if len(A)==1: return {0:0},None,None,None
    cap=max(F+m+1,m*(F+B)//(A[1]-m))
    hi=cap+2*m
    dp={}
    for K in set(J.values()) | {tuple(a for a in K if a!=m) for K in J.values()}:
        f=[0]+[NEG]*(hi+F+B)
        for n in range(1,len(f)):
            f[n]=max((f[n-a]+1 for a in K if n>=a and f[n-a]>=0),default=NEG)
        dp[K]=f
    def values(x):
        return (max(dp[K][x+y] for y,K in J.items()),
                max(dp[tuple(a for a in K if a!=m)][x+y] for y,K in J.items()))
    C={r:m*values(hi-(hi-r)%m)[0]-(hi-(hi-r)%m) for r in range(m)}
    val=no=None
    for x in range(1,hi+1):
        if not member(x): continue
        v,n=values(x)
        if m*v!=x+C[x%m]: val=x
        if n==v: no=x
    return C,val,no,cap

def check(A,show=False):
    F,mem,Ap,J=membership_and_apery(A)
    R=rays(A,J)
    C,T,dval,dfam,dno,W,Ts=endpoints(A,mem,Ap,R)
    C2,v2,n2,cap=direct(A,F,mem,J)
    assert C==C2 and dval==v2 and dno==n2,(A,(C,dval,dno),(C2,v2,n2))
    if show: print(A,'F',F,'rays',len(R),'C',list(C.values()),'T_min',list(T.values()),'value',dval,'family',dfam,'no-m',dno,'W',W,'start',Ts,'direct bound',cap)
    return dval,dfam,dno

if __name__=='__main__':
    for A in [(11,13,15),(10,12,15,16,17),(10,12,13,14,15,16,17,18,19,21),(6,7,11),(10,11,15),(6,9,20),(4,13,19),(1,)]: check(A,True)
    tested=0; ex=None
    for k in (2,3,4):
        for A in combinations(range(2,17),k):
            g=0
            for a in A: g=gcd(g,a)
            if g!=1: continue
            # Distinct atoms: reject any generator reachable using earlier ones.
            s=[True]+[False]*A[-1]
            minimal=True
            for a in A:
                if s[a]: minimal=False; break
                for n in range(a,len(s)): s[n]|=s[n-a]
            if not minimal: continue
            dv,df,dn=check(A)
            if ex is None and dn is not None and (df is None or dn>df): ex=A
            tested+=1
    print('Independent exhaustive comparisons:',tested,'minimal generating sets in [2,16], 2-4 atoms: PASS')
    if ex: print('Family/no-m distinct example:');check(ex,True)
