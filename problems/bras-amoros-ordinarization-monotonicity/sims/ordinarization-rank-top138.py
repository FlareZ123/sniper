"""Rank-stratified component charges and chain-top moment loss bounds.
Python 3 stdlib. Run with r=7,...,11, or 'audit'. The preceding exact-moments
checker and A85 infinite-tail certificates are separate dependencies.
"""
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import runpy,sys
D=runpy.run_path(str(Path(__file__).with_name('ordinarization-exact-moments138.py')))
C,F,B,mean_numerator,lower_hull_value,nongeneric=(D[k] for k in
    ('C','F','B','mean_numerator','lower_hull_value','nongeneric'))

@lru_cache(None)
def Bvec(c,e):
    out=[0]*(e+1)
    if c==1:
        out[e]=e*C(e+1,2); return tuple(out)
    if c+e>11 or e>7:
        fac=(C(2*c-2,c-1)//c)*(e*(e-1))**(c-1)
        return tuple(j*C(j+1,2)*fac for j in range(e+1))
    for maxima in combinations(range(1,e),c-1):
        def visit(sets,last_size):
            i=len(sets)
            if i==c:
                if len(set.union(*sets))!=e:return
                reach={0}; todo=[0]
                while todo:
                    j=todo.pop()
                    for k,s in enumerate(sets):
                        if k not in reach and s&sets[j]:reach.add(k);todo.append(k)
                if len(reach)!=c:return
                for t in range(1,e+1):
                    J=max(len(s) for s in sets if t in s)
                    out[J]+=C(J+1,2)
                return
            m=(maxima+(e,))[i]
            for k in range(last_size,m+1):
                for subset in combinations(range(1,m),k-1):
                    visit(sets+[set(subset)|{m}],k)
        visit([],1)
    assert sum(out)==B(c,e)
    return tuple(out)

@lru_cache(None)
def Bk(c,e,k):
    return sum(Bvec(c,e)[k+1:])

@lru_cache(None)
def Hk(r,m,k):
    if r<1:return 0
    return C(m,r-1)-sum(Bk(c,e,k)*C(m+1-e,r-c-e)
        for c in range(1,r//2+1) for e in range(c,r-c+1))

@lru_cache(None)
def group_poly(edges,iso,q):
    return tuple(sum(C(edges,j)*2**j*C(iso,i-j) for j in range(min(i,edges)+1)) for i in range(q+1))

@lru_cache(None)
def avoid_vec(ll,hh,lh,il,ih,q):
    p=group_poly(ll,il,q); t=group_poly(hh,ih,q)
    out=[0]*(q+1)
    for u in range(min(lh,q)+1):
        cu=C(lh,u)
        for v in range(min(lh-u,q-u)+1):
            c=cu*C(lh-u,v)
            for k in range(u,q-v+1):out[k]+=c*p[k-u]*t[q-k-v]
    return tuple(out)

@lru_cache(None)
def cond_moment(h,l,q):
    N=[C(l,k)*C(h-l,q-k) for k in range(q+1)]
    T=[0]*(q+1)
    for s in range(2,h+1):
        e=(s-1)//2; loop=1-s%2
        ll=max(0,e-max(1,s-l)+1);hh=max(0,e-l);lh=e-ll-hh
        dl=int(s<=l);dh=1-dl
        bl=int(loop and s//2<=l);bh=loop-bl
        il=l-dl-bl-2*ll-lh;ih=h-l-dh-bh-2*hh-lh
        assert min(ll,hh,lh,il,ih)>=0
        av=avoid_vec(ll,hh,lh,il,ih,q)
        for k in range(q+1):
            x=C(l-dl,k)*C(h-l-dh,q-k)-av[k]
            assert x>=0
            T[k]+=x
    assert sum(N)==C(h,q) and sum(T)==mean_numerator(h,q)
    return tuple(N),tuple(T)

@lru_cache(None)
def per_A_lower(r,g,a,k,m):
    h=g-a;q=r-1
    if m<r: return -C(g-1,r)
    if Hk(r-2,m-1,k)>=0:return Hk(r,m,k)
    if Hk(r-4,m-2,k)>=0:
        val=Hk(r,m,k)
        for j in range(1,r-1):
            val+=(h-q+1)*min(0,Hk(r-1-j,m-j,k))
        return val
    val=Hk(r,m,k)
    for v in range(1,r//2+1):
        vals=[Hk(r-v-s,m-s,k) for s in range(v,r-v+1)]
        val+=C(h-1,v)*min(0,min(vals,default=0))
    return val

def generic_rank(r,g):
    ans=F(0); q=r-1; cap=C(r+1,2)
    for a in range(g//2+1,g-r+2):
        h=g-a;w=a-h+1;l=min(h,w-1)
        if w>=h:
            N=(0,)*q+(C(h,q),);T=(0,)*q+(mean_numerator(h,q),)
        else:N,T=cond_moment(h,l,q)
        for k,n in enumerate(N):
            if not n:continue
            mu=F((a-r)*n-T[k],n)
            m0=max(a-cap,a-h-1);m1=a-r
            assert m0<=mu<=m1
            points=[(m,F(per_A_lower(r,g,a,k,m))) for m in range(m0,m1+1)]
            ans+=2*n*lower_hull_value(points,mu)
    return ans

@lru_cache(None)
def top_moment(a,d,m,fixed):
    b=a-d;fs=set(fixed);f=len(fixed)
    assert 0<=d<a and b not in fs and all(1<=x<=a for x in fixed)
    N=C(a-1-f,m-f)
    if not N:return 0,0
    T=0
    for s in range(2,b+1):
        z=d+s
        if z==b or z in fs:continue
        total=C(a-2-f,m-f)
        if any(s-x in fs for x in fixed):T+=total;continue
        e=(s-1)//2;loop=1-s%2
        partners={s-x for x in fixed if 1<=s-x<=a and s-x!=x}
        assert not partners & (fs|{b,z})
        free=a-2-f-len(partners)-loop
        ep=e-len(partners);iso=free-2*ep
        assert min(ep,iso)>=0
        avoid=sum(C(ep,k)*2**k*C(iso,m-f-k) for k in range(min(ep,m-f)+1))
        assert total>=avoid
        T+=total-avoid
    return N,T

@lru_cache(None)
def witness_coeffs(a,d,fixed):
    b=a-d;fs=set(fixed);w0=0;single={};deg={};edges=0
    for x in range(1,b):
        for y in range(x,b-x+1):
            z=d+x+y
            if z==b or z in fs:continue
            free=set((x,y))-fs
            if not free:w0+=1
            elif len(free)==1:
                i=next(iter(free));single[i]=single.get(i,0)+1
            else:
                i,j=free;edges+=1;deg[i]=deg.get(i,0)+1;deg[j]=deg.get(j,0)+1
    S=sum(single.values());S2=sum(v*v for v in single.values())
    inside=sum(v*deg.get(i,0) for i,v in single.items())
    share=sum(v*(v-1) for v in deg.values())
    p=(w0,S,edges)
    p2=(w0*w0,2*w0*S+S2,
        2*w0*edges+S*S-S2+2*inside+edges,
        2*(S*edges-inside)+share,
        edges*(edges-1)-share)
    assert min(p2)>=0
    return p,p2

def witness_moments(a,d,m,fixed):
    p,p2=witness_coeffs(a,d,fixed);n=a-1-len(fixed);k=m-len(fixed)
    return (sum(v*C(n-i,k-i) for i,v in enumerate(p)),sum(v*C(n-i,k-i) for i,v in enumerate(p2)))

def upper_hull_value(points,x):
    return -lower_hull_value([(z,-v) for z,v in points],x)

@lru_cache(None)
def top_upper(a,d,m,fixed,r,k,second):
    N,T=top_moment(a,d,m,fixed)
    M=a-m-1;limit=min(M,m*(m+1)//2,a-d-1);f0=C(M+r-2,k)
    if not T:return F(N*f0)
    assert 0<T<=N*limit
    chord=N*f0-F(T*(f0-C(M-limit+r-2,k)),limit)
    if not second:return chord
    P,P2=witness_moments(a,d,m,fixed)
    beta=min(F(limit),F(P2-P+T,T))
    assert 1<=beta<=limit and P>=T
    val=N*f0+T*upper_hull_value([(x,F(C(M-x+r-2,k)-f0,x)) for x in range(1,limit+1)],beta)
    assert val<=chord
    return val

def nongeneric_top(r,g,second):
    ans=F(0)
    for a in range(g//(r+1)+1,g//2+1):
        t=g//a;n=r-t
        for m in range(n+1):
            w=1 if n==m==0 else C(n-1,m-1);w1=C(n-2,m-1)
            if not w:continue
            M=a-m-1;T=C(a-1,m)*w;Ug=C(M+r-2,r-1);Delta=C(M+r-2,r)
            R=2*T if (g+1)%a==0 else 2*C(a-2,m-1)*(w+2*w1)+2*(a-1)*C(a-3,m-2)*w1
            base=2*T*Ug+min(R,2*T)*Delta
            if t!=2:ans+=base;continue
            d=g-2*a;b=a-d
            ug=2*w*top_upper(a,d,m,(),r,r-1,second)
            full=2*w*top_upper(a,d,m,(),r,r,second)
            if (g+1)%a==0:bad=full
            else:
                bad=2*w*top_upper(a,d,m,(1,),r,r,second)
                if w1:
                    for y in range(1,a+1):
                        if y!=b and (2*y+d-1)%a==0:
                            bad+=2*w1*top_upper(a,d,m,(y,),r,r,second)
                        z=(1-d-y-1)%a+1
                        if y<z and y!=b and z!=b:
                            bad+=4*w1*top_upper(a,d,m,(y,z),r,r,second)
                bad=min(bad,full)
            val=ug+bad
            assert val<=base
            ans+=val
    return ans

def audit_cond():
    total=0
    for h in range(1,11):
        for q in range(h+1):
            vals=[(u,len({x+y for x in u for y in u if x+y<=h}-set(u)))
                for u in combinations(range(1,h+1),q)]
            for l in range(h+1):
                N=[0]*(q+1);T=N.copy()
                for u,X in vals:
                    k=sum(x<=l for x in u);N[k]+=1;T[k]+=X
                assert cond_moment(h,l,q)==(tuple(N),tuple(T))
                total+=len(vals)
    assert total==20480
    print('PASS conditional generic moment subset/split checks',total,flush=True)

def audit_top():
    checks=0
    for a in range(2,10):
        for d in range(a):
            b=a-d;domain=[x for x in range(1,a+1) if x!=b]
            for m in range(a):
                rows=[]
                for Y in combinations(domain,m):
                    X=len({d+x+y for x in Y for y in Y if d+x+y<=a}-(set(Y)|{b}))
                    rows.append((set(Y),X))
                for f in range(min(m,2)+1):
                    for fixed in combinations(domain,f):
                        Y=[x for u,x in rows if set(fixed)<=u]
                        assert top_moment(a,d,m,fixed)==(len(Y),sum(Y))
                        checks+=len(Y)
    assert checks==42753
    print('PASS literal chain-top moment conditional checks',checks,flush=True)

def audit_witness():
    checks=0
    for a in range(2,9):
        for d in range(a):
            b=a-d;domain=[x for x in range(1,a+1) if x!=b]
            for m in range(a):
                for f in range(min(m,2)+1):
                    for fixed in combinations(domain,f):
                        vals=[];Xvals=[]
                        for Y in combinations(domain,m):
                            if not set(fixed)<=set(Y):continue
                            P=sum(1 for x,y in combinations(Y,2) if d+x+y<=a and d+x+y!=b and d+x+y not in fixed)
                            P+=sum(1 for x in Y if d+2*x<=a and d+2*x!=b and d+2*x not in fixed)
                            X=len({d+x+y for x in Y for y in Y if d+x+y<=a}-(set(Y)|{b}))
                            vals.append(P);Xvals.append(X)
                        assert witness_moments(a,d,m,fixed)==(sum(vals),sum(v*v for v in vals))
                        assert sum(x*x for x in Xvals)<=sum(v*v-v for v in vals)+sum(Xvals)
                        checks+=len(vals)
    assert checks==15105
    print('PASS witness-pair moment subset checks',checks,flush=True)

def verify(r):
    # (new threshold, chord-only threshold, rank-only threshold, old threshold).
    lo,t1,rank,hi={7:(75,79,89,103),8:(99,105,117,123),
                  9:(127,137,153,159),10:(159,173,193,205),
                  11:(197,215,241,253)}[r]
    gaps=[]
    for g in range(lo,hi):
        upper=nongeneric(r,g) if g>=rank else nongeneric_top(r,g,g<t1)
        gap=generic_rank(r,g)-upper
        assert gap>0,(r,g,gap)
        gaps.append(gap)
        print(f'r={r} g={g} doubled gap floor {gap.numerator//gap.denominator}',flush=True)
        if (g-lo)%8==7:
            # Bounds are exact without cache persistence; bound memory in long replay.
            for f in (per_A_lower,cond_moment,avoid_vec,group_poly,top_moment,
                      top_upper,witness_coeffs):
                f.cache_clear()
    gap=min(gaps)
    print(f'PASS r={r} g={lo}..{hi-1}, minimum doubled gap floor {gap.numerator//gap.denominator}',flush=True)

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='audit':
        audit_cond();audit_top();audit_witness()
    elif len(sys.argv)>1:
        verify(int(sys.argv[1]))
    else:
        audit_cond();audit_top();audit_witness()
        for r in range(7,12):verify(r)
