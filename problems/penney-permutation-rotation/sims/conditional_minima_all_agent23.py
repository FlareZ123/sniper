"""All-length conditional rotation minimizers, Agent23. Exact integer/Fraction replay.
Optional --cpp path runs the separately supplied C++17 k=4 profile implementation.
Default runs independent Python rank insertion. No external dependencies.
"""
import argparse, subprocess, time
from itertools import permutations
from collections import defaultdict
from fractions import Fraction as F
from math import factorial as fac, comb
from functools import lru_cache

# Exact independent signed-poset cluster recurrence. Zero-based ranks.
def rot(a): return a[-1:]+a[:-1]
def reps(k):
    return [a for a in permutations(range(k)) if a<tuple(k-1-x for x in a)]
def mono(k): return tuple(range(1,k))+(0,)
def alt(k):
    m=(k-1)//2
    return tuple(i for j in range(m) for i in (j,m+1+j))+(m,)
def std(a):
    r={x:i for i,x in enumerate(sorted(a))}
    return tuple(r[x] for x in a)
def overlap(a,b,d):
    k=len(a)
    if std(a[d:]) != std(b[:-d]): return 0
    u=[sum(y<x for y in a[d:]) for x in a[:d]]
    v=[sum(y<x for y in b[:-d]) for x in b[-d:]]
    p=1
    for g in range(k-d+1):p*=comb(u.count(g)+v.count(g),u.count(g))
    return p

def append_poset(pred,start,pattern):
    n=start+len(pattern)
    p=list(pred)+[0]*(n-len(pred))
    # Add the chain's strict precedences; close with Warshall.
    chain=sorted(range(len(pattern)),key=pattern.__getitem__)
    prior=0
    for v in chain:
        v+=start
        p[v]|=prior
        prior|=1<<v
    for i in range(n):
        bit=1<<i
        for j in range(n):
            if p[j]&bit:p[j]|=p[i]
    if any((x>>i)&1 for i,x in enumerate(p)):return None
    return tuple(p)

def extensions(p):
    full=(1<<len(p))-1
    @lru_cache(None)
    def go(used):
        if used==full:return 1
        rem=full^used;tot=0
        while rem:
            b=rem&-rem;rem^=b;i=b.bit_length()-1
            if not (p[i]&~used):tot+=go(used|b)
        return tot
    return go(0)

def profile(a,D,h=None):
    k=len(a);b=rot(a);pats=(a,b)
    arcs=[[(j,g) for j in range(2) for g in range(1,k) if std(pats[i][g:])==std(pats[j][:-g])] for i in range(2)]
    states=[defaultdict(int) for _ in range(D+1)]
    for i in range(2):states[0][(append_poset((),0,pats[i]),i)]=-1
    C=[];U=[]
    for d,st in enumerate(states):
        cc=uu=0
        for (pr,i),w in st.items():
            if not w:continue
            v=w*extensions(pr)
            cc+=v*(1 if i==0 else -1);uu+=v
            for j,g in arcs[i]:
                if d+g>D:continue
                q=append_poset(pr,d+g,pats[j])
                if q is not None:states[d+g][(q,j)]-=w
        C.append(F(fac(k)*cc,fac(k+d)));U.append(F(fac(k)*uu,fac(k+d)))
        states[d].clear()
    reach=None
    if h is not None:
        S=[set() for _ in range(h+k-1)]
        for i in range(2):S[0].add((append_poset((),0,pats[i]),i))
        for d in range(h):
            for pr,i in S[d]:
                for j,g in arcs[i]:
                    q=append_poset(pr,d+g,pats[j])
                    if q is not None:S[d+g].add((q,j))
        reach=sum(F(extensions(pr),fac(k+d)) for d in range(h,h+k-1) for pr,i in S[d])
    return C,U,reach

def delta(C,U,N,k):
    # Exact finite-prefix convolution: s_m recurrence, all arithmetic rational.
    s=[F(1)]*k
    for m in range(k,N+1):
        s.append(s[-1]+sum(U[d]*s[m-k-d] for d in range(m-k+1))/fac(k))
    D=sum(C[d]*s[N-d] for d in range(1,N+1))
    V=2*s[N]-sum(U[d]*s[N-d] for d in range(1,N+1))
    return D/V

def base(k):
    p=F(2,fac(k));q=(k-1)*p;lam=F(8,7) if k==4 else 1/(1-2*p);L=2*k-2
    return p,q,lam,L

def tail(k,J,reach=None,h=None):
    p,q,l,L=base(k)
    # Sum from J>=k, or J>=h+L using first-crossing probability upper bound.
    R=k if h is None else h+L
    a=p*p if reach is None else reach*p
    b,r=divmod(J-R,L);assert b>=0
    return fac(k)*a*q**b*l**J*(sum(l**i for i in range(L-r))+q*l**(L-r)*sum(l**i for i in range(L))/(1-q*l**L))

def bounds(C,U,k,eps,lower=None,upper=None):
    if lower is None:lower=1/base(k)[2]
    if upper is None:upper=F(1)
    Dlo=Dhi=F(0);Vlo=Vhi=F(2)
    for d in range(1,len(C)):
        l,u=upper**(-d),lower**(-d)
        Dlo+=min(C[d]*l,C[d]*u);Dhi+=max(C[d]*l,C[d]*u)
        Vlo-=max(U[d]*l,U[d]*u);Vhi-=min(U[d]*l,U[d]*u)
    Dlo-=eps;Dhi+=eps;Vlo-=eps;Vhi+=eps
    if Vlo<=0 or Dlo<=0:return F(-1),F(1)
    return Dlo/Vhi,Dhi/Vlo

def insertion_profile(a,h):
    k=len(a);b=rot(a);D=h+2*k-3
    state={(a[1:],0,1):1,(b[1:],0,1):1}
    C=[F(0)];U=[F(-2)];reach=F(0)
    mask=(1<<k)-1
    for d in range(1,D+1):
        n=k+d-1
        @lru_cache(None)
        def trans(suf):
            out=[]
            for r in range(n+1):
                values=tuple(x+(x>=r) for x in suf)+(r,)
                order=std(values);tag=1 if order==a else -1 if order==b else 0
                out.append((values[1:],tag))
            return out
        nxt=defaultdict(int);cc=uu=rr=0
        for (suf,gap,bits),count in state.items():
            old=bits&1;reset=(bits>>(k-1))&1;shift=(bits<<1)&mask
            for ns,tag in trans(suf):
                if tag:
                    w=old-reset;cc+=tag*w*count;uu+=w*count
                    if d>=h and d-1-gap<h:rr+=count
                    nxt[(ns,0,shift|reset)]+=count
                elif gap<k-2:
                    nxt[(ns,gap+1,shift|old)]+=count
        C.append(F(cc*fac(k),fac(k+d)));U.append(F(uu*fac(k),fac(k+d)))
        reach+=F(rr,fac(k+d));state=nxt
    return C,U,reach

def outward(l,u,scale=10**14):
    return F(l.numerator*scale//l.denominator,scale),F(-((-u.numerator*scale)//u.denominator),scale)

def improve(U,k,eps,l,u):
    J=len(U);lo=hi=F(1);lam=base(k)[2]
    for d,c in enumerate(U):
        x,y=c*u**(-(k+d-1))/fac(k),c*l**(-(k+d-1))/fac(k)
        lo+=min(x,y);hi+=max(x,y)
    e=eps*lam**(k-1)/fac(k)
    lo,hi=outward(lo-e,hi+e)
    return max(l,lo),min(u,hi)

def invariant(C,U,k,eps,steps):
    l,u=1/base(k)[2],F(1)
    for _ in range(steps):
        l,u=improve(U,k,eps,l,u)
        assert 0<l<=u<=1
    threshold=1+steps*(k+len(U)-2)+len(U)-2
    return threshold,bounds(C,U,k,eps,l,u),(l,u)

def ratio_sequence(U,k,eps,max_n):
    J=len(U);lam=base(k)[2]
    l=[F(1)]*k;u=l.copy()
    err=eps*lam**(k-1)/fac(k)
    for m in range(k,max_n+1):
        lo=hi=F(1);pl=pu=F(1)
        for i in range(m-k+1,m):pl/=u[i];pu/=l[i]
        for d in range(min(m-k,J-1)+1):
            c=U[d]/fac(k)
            lo+=min(c*pl,c*pu);hi+=max(c*pl,c*pu)
            if d<min(m-k,J-1):pl/=u[m-k-d];pu/=l[m-k-d]
        if m-k>=J:lo-=err;hi+=err
        lo,hi=outward(lo,hi)
        lo=max(lo,1/lam);hi=min(hi,F(1));assert 0<lo<=hi
        l.append(lo);u.append(hi)
    return l,u

def ratio_at(C,U,k,eps,l,u,N):
    Dlo=Dhi=F(0);Vlo=Vhi=F(2);pl=pu=F(1)
    for d in range(1,min(N,len(C)-1)+1):
        pl/=u[N-d+1];pu/=l[N-d+1]
        Dlo+=min(C[d]*pl,C[d]*pu);Dhi+=max(C[d]*pl,C[d]*pu)
        Vlo-=max(U[d]*pl,U[d]*pu);Vhi-=min(U[d]*pl,U[d]*pu)
    if N>=len(C):Dlo-=eps;Dhi+=eps;Vlo-=eps;Vhi+=eps
    if Vlo<=0 or Dlo<=0:return F(-1),F(1)
    return Dlo/Vhi,Dhi/Vlo


def early(k,profiles,D,expect_alt=False):
    gap=F(1);m=mono(k);a0=alt(k) if k%2 else None
    for N in range(1,D+1):
        vals={a:delta(C,U,N,k) for a,(C,U,e) in profiles.items()}
        win=vals[m];ties={m} | ({a0} if expect_alt and N<=2 else set())
        assert all(vals[a]==win for a in ties)
        non=[x-win for a,x in vals.items() if a not in ties]
        if non:assert min(non)>0,(k,N,min(non));gap=min(gap,min(non))
    return gap

def make(a,D,h=None):
    k=len(a);C,U,r=profile(a,D,h)
    e=tail(k,D+1)
    if h is not None:e=min(e,tail(k,D+1,r,h))
    return C,U,e

def solve5():
    k=5;t=time.monotonic();z={a:make(a,12,3) for a in reps(k)}
    gap=early(k,z,12,True)
    m,a0=mono(k),alt(k)
    upper=bounds(*z[m][:2],k,z[m][2])[1]
    lower=min(bounds(*w[:2],k,w[2])[0] for a,w in z.items() if a not in {m,a0})
    assert lower>upper
    gap=min(gap,lower-upper)
    zz={a:make(a,20,8) for a in [m,a0]}
    gap=min(gap,early(k,zz,20,True))
    for j in range(8):
        b={a:invariant(C,U,k,e,j) for a,(C,U,e) in zz.items()}
        M=b[m][0];margin=b[a0][1][0]-b[m][1][1]
        print('k5 j',j,'M',M,'margin',float(margin),flush=True)
        if margin>0:break
    else:raise ValueError('not separated')
    gap=min(gap,margin)
    s={a:ratio_sequence(U,k,e,M) for a,(C,U,e) in zz.items()}
    for N in range(21,M):
        v={a:ratio_at(C,U,k,e,*s[a],N) for a,(C,U,e) in zz.items()}
        mar=v[a0][0]-v[m][1];assert mar>0,(k,N,mar);gap=min(gap,mar)
    print('k5 all N, margin',float(gap),'seconds',time.monotonic()-t,flush=True)

def solve6():
    k=6;t=time.monotonic();z={a:make(a,10,1) for a in reps(k)}
    gap=early(k,z,10)
    m=mono(k);upper=bounds(*z[m][:2],k,z[m][2])[1]
    lower=min(bounds(*w[:2],k,w[2])[0] for a,w in z.items() if a!=m)
    assert lower>upper
    gap=min(gap,lower-upper)
    print('k6 all N, margin',float(gap),'seconds',time.monotonic()-t,flush=True)

def neg_lower(a):
    k=len(a);b=rot(a);p,q,lam,L=base(k);H=tail(k,k)
    first=overlap(a,a,1)+overlap(b,a,1)-overlap(a,b,1)-overlap(b,b,1)
    neg=sum(F(fac(k)*(overlap(a,b,d)+overlap(b,b,d)),fac(k+d))*lam**d for d in range(2,k))
    return (F(first,k+1)-neg-H)/(2+H),first

def solve7():
    k=7;t=time.monotonic();m,a0=mono(k),alt(k)
    z={a:make(a,18) for a in [m,a0]}
    gap=early(k,z,18,True)
    lo=min(neg_lower(a)[0] for a in reps(k) if a not in {m,a0})
    assert all(neg_lower(a)[1]>=2 for a in reps(k) if a not in {m,a0})
    upper=max(bounds(*z[m][:2],k,z[m][2])[1],max(delta(*z[m][:2],N,k) for N in range(1,19)))
    assert lo>upper,(lo,upper)
    gap=min(gap,lo-upper)
    for j in range(8):
        b={a:invariant(C,U,k,e,j) for a,(C,U,e) in z.items()}
        M=b[m][0];margin=b[a0][1][0]-b[m][1][1]
        print('k7 j',j,'M',M,'margin',float(margin),flush=True)
        if margin>0:break
    else:raise ValueError('not separated')
    gap=min(gap,margin)
    s={a:ratio_sequence(U,k,e,M) for a,(C,U,e) in z.items()}
    for N in range(19,M):
        v={a:ratio_at(C,U,k,e,*s[a],N) for a,(C,U,e) in z.items()}
        mar=v[a0][0]-v[m][1];assert mar>0,(k,N,mar);gap=min(gap,mar)
    print('k7 all N, margin',float(gap),'seconds',time.monotonic()-t,flush=True)

PATS=[[(2,3,1),(1,3,2),(1,2,3)],[(3,2,1),(3,1,2),(2,1,3)]]
E=[(1,0,0),(0,1,0),(0,0,1)]
def init(a,wA,wB):
    b=rot(a)
    return [{i:(wA if p==a else wB) for i,p in zip(E,row) if p in (a,b)} for row in PATS]
def step(a,f):
    b=rot(a);out=[defaultdict(int),defaultdict(int)]
    for o in range(2):
        for g in range(3):
            if PATS[o][g] in (a,b):continue
            src=[(1,1,0),(1,0,0)][o][g]
            for (i,j,l),v in f[src].items():
                if v==0:continue
                if o==0 and g==0:inds=((i+x+1,j-x,l) for x in range(j+1))
                elif o==0 and g==1:inds=((i-x,x+j+1,l) for x in range(i+1))
                elif o==0 and g==2:inds=((x,i-x,j+l+1) for x in range(i+1))
                elif o==1 and g==0:inds=((i+j+1,x,l-x) for x in range(l+1))
                elif o==1 and g==1:inds=((i,j+x+1,l-x) for x in range(l+1))
                else:inds=((i,j-x,x+l+1) for x in range(j+1))
                for idx in inds:out[o][idx]+=v
    return out
def total(f):return sum(sum(x.values()) for x in f)
def elevate(f):
    out=[defaultdict(int),defaultdict(int)]
    for s in range(2):
        for m,v in f[s].items():
            for j in range(3):
                n=list(m);n[j]+=1;out[s][tuple(n)]+=v*n[j]
    return out

def cone(a,wA,wB,start,maxd=50,maxe=12):
    f=init(a,wA,wB)
    for d in range(1,maxd+1):
        if d>=start:
            if total(f)<=0:return ('FAIL',d,total(f))
            q=f
            for e in range(maxe+1):
                if all(all(v>=0 for v in x.values()) for x in q) and all(any(v>0 for v in x.values()) for x in q):return d,e,tuple(sum(v>0 for v in x.values()) for x in q)
                q=elevate(q)
        f=step(a,f)
    return 'no cone'


def large_bounds(k):
    p,q,l,L=base(k);H=F(8*(k-1),fac(k)-2*(k-1));Hw=tail(k,k)
    f=lambda d:F(comb(2*d,d)*fac(k),fac(k+d))
    S=sum(f(d)*l**d for d in range(2,k-1))+F(3,2)*f(k-1)*l**(k-1)
    R=4*f(k-1)+H;Rw=4*f(k-1)*l**(k-1)+Hw
    upper=(l/F(k+1)+Rw)/(2-3*l/F(k+1)-Rw)
    return l,H,Hw,S,R,Rw,upper

def solve_large():
    k=8;m=mono(k);l,H,Hw,S,R,Rw,upper=large_bounds(k)
    lows=[]
    for a in reps(k):
        if a==m:continue
        b=rot(a);c1=overlap(a,a,1)+overlap(b,a,1)-overlap(a,b,1)-overlap(b,b,1)
        assert c1>=2
        neg=sum(F(fac(k)*(overlap(a,b,d)+overlap(b,b,d)),fac(k+d))*l**d for d in range(2,k))
        lows.append((F(c1,k+1)-neg-Hw)/(2+Hw))
    assert len(lows)==20159
    gap=min(lows)-upper;assert gap>F(29,1000);print('k8 comparison margin',float(gap))
    k=9;l,H,Hw,S,R,Rw,upper=large_bounds(k)
    gap=(F(2,k+1)-S-Hw)/(2+Hw)-upper;assert gap>0;print('k9 actual delta comparison margin',float(gap))
    k=10;l,H,Hw,S,R,Rw,upper=large_bounds(k)
    U=F(6*(k+3),(k+2)*(k-1))+F(3,k+2)*F(4,k+3)**(k-3)+(k+1)*H
    eta=F(51,50);gap=(2-eta*U)/(2+eta*H)-(l+eta*(k+1)*R)/(2-3*l/F(k+1)-eta*R)
    assert gap>F(52,1000);print('k10 coarse scaled margin',float(gap))
    k=9;l,H,Hw,S,R,Rw,upper=large_bounds(k)
    gap=1-3*(l-1)*(k+2)*(k+3)-2*eta*R*(k+1)*(k+2)*(k+3)
    assert gap>F(3,8);print('odd alternating scaled margin',float(gap))


def solve3():
    p=[(1,2,3),(1,3,2),(2,1,3)]
    f={a:(init(a,1,0),init(a,0,1)) for a in p}
    for N in range(3):
        vals={a:F(total(y),total(x)+total(y)) for a,(x,y) in f.items()}
        want=[{a for a in p},{p[1],p[2]},{p[1]}][N]
        assert {a for a in p if vals[a]==min(vals.values())}==want
        f={a:tuple(step(a,x) for x in pair) for a,pair in f.items()}
    for a,wA,wB,want in [(p[1],11,-9,(8,0,(44,43))),
                         (p[2],-11,9,(9,0,(55,45))),
                         (p[0],-11,9,(6,0,(27,27)))]:
        assert cone(a,wA,wB,4)==want
    print('k3 all N: exact early ratios and three positive transfer cones')


def solve4(cpp=None):
    k=4;data={}
    if cpp:
        raw=subprocess.check_output([cpp],text=True)
        for line in raw.splitlines():
            a,c,u,r=line.split();a=tuple(map(int,a));c,u,r=map(int,(c,u,r))
            if a not in data:data[a]=([],[],F(0))
            C,U,R=data[a];d=len(C)
            C.append(F(24*c,fac(4+d)));U.append(F(24*u,fac(4+d)))
            data[a]=(C,U,R+F(r,fac(4+d)))
    else:
        for a in reps(k):data[a]=insertion_profile(a,20)
    assert set(data)==set(reps(k)) and all(len(C)==len(U)==26 for C,U,r in data.values())
    for a,(C,U,r) in data.items():
        c,u,_=profile(a,8);assert C[:9]==c and U[:9]==u
    z={a:(C,U,tail(k,len(C),r,20)) for a,(C,U,r) in data.items()}
    b={a:invariant(C,U,k,e,3) for a,(C,U,e) in z.items()}
    m=b[mono(k)][1][1];r=min(x[1][0] for a,x in b.items() if a!=mono(k))
    assert r>m
    M=b[mono(k)][0];gap=r-m
    seq={a:ratio_sequence(U,k,e,M) for a,(C,U,e) in z.items()}
    for N in range(1,M):
        vals={a:ratio_at(C,U,k,e,*seq[a],N) for a,(C,U,e) in z.items()}
        margin=min(x[0] for a,x in vals.items() if a!=mono(k))-vals[mono(k)][1]
        assert margin>0,(N,margin)
        gap=min(gap,margin)
    assert gap>F(497,100000)
    print('k4 all N, threshold',M,'min gap',float(gap))

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--cpp');args=parser.parse_args()
    solve3();solve4(args.cpp);solve5();solve6();solve7();solve_large()
    print('ALL CONDITIONAL-MINIMIZER CERTIFICATES PASS')
