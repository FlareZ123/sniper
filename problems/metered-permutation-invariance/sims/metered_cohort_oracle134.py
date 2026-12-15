from subprocess import check_output
import re, os
def park(q,a,n):
    return next((z for z in range(a,n) if z not in q), n)
def step(q,a,n,t):
    z=park(q,a,n)
    return None if z==n else (q+(z,))[-t:]
def check_fiber():
    n,t=18,10
    x=tuple(z-1 for z in (14,7,18,11,8,4,6,12,17,10,13,14,9,15,18,11,16,2,1,5,7,10,17))
    s=t+1; S=x[:s]; r=x[0]; y=park(S,r,n)
    assert x[s]==r and y<n
    a=step(S[1:],r,n,t);d=step(S,r,n,s)
    D={d:1};L=1
    for z in x[s+1:]:
        P=[p for p in range(n) if park(a,p,n)==z]
        assert P
        L*=len(P);a=step(a,P[0],n,t)
        nxt={}
        for q,w in D.items():
            for p in P:
                u=step(q,p,n,s)
                if u is not None:nxt[u]=nxt.get(u,0)+w
        D=nxt
    L*=sum(step(a,p,n,t) is not None for p in range(n))
    U=sum(w*sum(step(q,p,n,s) is not None for p in range(n)) for q,w in D.items())
    assert (L,U)==(64512,66960),(L,U)
    print('FIBER PASS',L,U)
def small_literal(n,t):
    s=t+1;m=2*t+4;states={((),(),-1,-1):1}
    forward=reverse=upper_event=0
    for j in range(1,m+1):
        nxt={}
        for (a,d,r,y),w in states.items():
            for p in range(n):
                b=step(a,p,n,t) if a is not None else None
                e=step(d,p,n,s) if d is not None else None
                if b is None and e is None:continue
                rr,yy=r,y
                if j==1:rr=p
                if j==t+2 and b is not None and e is not None and b[-1]==rr and e[-1]!=rr:yy=e[-1]
                if j<m and b is None and e is not None:raise AssertionError(('early reverse',n,t,j))
                if j==m:
                    if b is None and e is not None:
                        reverse+=w
                        assert rr<p<=yy and e[-1]==yy and p>=n-t
                        assert all(z==yy or z in d for z in range(p,n))
                    if e is not None and yy>=0 and rr<p<=yy and p>=n-t and e[-1]==yy and all(z==yy or z in d for z in range(p,n)):upper_event+=w
                    if b is not None and e is None:forward+=w
                else:
                    key=b,e,rr,yy;nxt[key]=nxt.get(key,0)+w
        states=nxt
    return forward,reverse,upper_event
def read(n,t,k):
    lo=check_output(['/tmp/cohort-forward134',str(n),str(t),str(k)],text=True)
    hi=check_output(['/tmp/cohort-upper134',str(n),str(t)],text=True)
    print(lo,hi,flush=True)
    L=int(re.search(r'^total lower (\d+)$',lo,re.M)[1])
    U=int(re.search(r'^reverse upper (\d+)$',hi,re.M)[1])
    return L,U
if __name__=='__main__':
    check_fiber()
    for n,t in ((4,2),(5,2),(5,3),(6,2),(6,3),(7,2),(7,3),(8,3)):
        f,r,e=small_literal(n,t);L,U=read(n,t,min(3,t))
        assert L<=f and r<=e<=U,(n,t,L,f,r,e,U)
        print('LITERAL PASS',n,t,'forward',f,'reverse',r,'event',e,'bounds',L,U,flush=True)
    L,U=read(18,10,3)
    assert (L,U)==(4312122042584819597373562987,3824439807291605471874155797)
    assert L>U
    print('N18 M24 PASS',L,U,L-U)
