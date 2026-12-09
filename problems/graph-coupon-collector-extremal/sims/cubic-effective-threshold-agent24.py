"""Exact local class bounds and effective global cubic mean thresholds."""
from collections import defaultdict, Counter
from fractions import Fraction as Q
from math import factorial
from pathlib import Path
from runpy import run_path
helpers=run_path(str(Path(__file__).with_name("cubic-residual-certificate-agent24.py")))
P,mult,ipow,step_exp,product_bound,floorq,ceilq,distribution=(helpers[k] for k in ("P","mult","ipow","step_exp","product_bound","floorq","ceilq","distribution"))

def patterns():
    # Restricted-growth encoding of six neighbor slots, two per clock.
    def rec(s,k):
        if len(s)==6:
            if all(s[i]!=s[i+1] for i in (0,2,4)) and list(Counter(s).values()).count(3)<=1:
                yield tuple(s)
            return
        for v in range(k+1):
            if len(s)%2==1 and v==s[-1]: continue
            yield from rec(s+[v],max(k,v+1))
    yield from rec([],0)

def target_survival(A,C):
    # Full three internal clocks and independent external first-entry rates.
    n=max(max(a) for a in A)+1
    mults=[sum(u in a for a in A) for u in range(n)]
    masks=[sum(1<<u for u in a) for a in A]
    C=sum(1<<u for u in C)
    ext=[Q(3-m,3) for m in mults]
    F=[{(Q(0),0):Q(1)}]
    for U in range(1,1<<n):
        if U&C==0: F.append(F[0]); continue
        cnt=[(a&U).bit_count() for a in masks]
        lam=Q(sum(x>0 for x in cnt))+sum(ext[u] for u in range(n) if U>>u&1)
        H=defaultdict(Q)
        for u in range(n):
            if U>>u&1==0: continue
            a=ext[u]+sum(Q(1,cnt[i]) for i in range(len(A)) if masks[i]>>u&1)
            for (j,k),c in F[U^(1<<u)].items():
                c*=a
                if j==lam: H[j,k+1]+=c/(k+1)
                else:
                    r=lam-j
                    for ell in range(k+1):
                        b=c*Q((-1)**(k-ell)*factorial(k),factorial(ell))/r**(k-ell+1)
                        H[j,ell]+=b
                        if ell==0: H[lam,0]-=b
        F.append({p:v for p,v in H.items() if v})
        assert F[-1][0,0]==1 and sum(v for (j,k),v in F[-1].items() if k==0)==0
    return {p:-v for p,v in F[-1].items() if p!=(0,0)}

def polynomials():
    data=defaultdict(set); counts=Counter()
    for p in patterns():
        A=[{0,p[i]+1,p[i+1]+1} for i in (0,2,4)]
        n=max(max(a) for a in A)+1
        C=[u for u in range(n) if all(u in a for a in A)]
        counts[len(C)]+=1
        data[len(C)].add(tuple(sorted(target_survival(A,C).items())))
    assert counts=={1:51,2:32} and {k:len(v) for k,v in data.items()}=={1:5,2:2}
    return data

def H(t): return 1+3*t+Q(9,2)*t*t

def tail_check(data):
    # For t>=11 all positive normalized terms decrease.
    T=11; bounds={}
    for k,L in data.items():
        assert all(j>=3 and (c<=0 or a<=1) for s in L for (j,a),c in s)
        bounds[k]=max(sum(c*T**a/Q(2**int(T*(j-3))) for (j,a),c in s if c>0)/H(T) for s in L)
    assert bounds=={1:Q(681,9256),2:Q(24383,91136)}
    assert bounds[1]<Q(27,200) and bounds[2]<Q(27,100)
    assert H(T)/2**(3*T)<Q(1,100)
    print('uniform tail ratio bounds:',bounds,flush=True)

def powers(x):
    e=[(P,P),x]
    for j in range(2,25): e.append(mult(e[-1],x))
    return e

def q_interval(t,e):
    return (max(0,P-ceilq(e[9][1]*H(t))),min(P,P-floorq(e[9][0]*H(t))))

def norm_interval(s,a,z,e,f):
    # Enclose e^(3t) S(t) in units P^(-1), for t in [a,z].
    l=u=Q(0)
    for (j,k),c in s:
        m=3*(j-3); assert m==int(m) and 0<=m<=24; m=int(m)
        v,w=c*a**k,c*z**k
        b,c=product_bound((min(v,w),max(v,w)),(f[m][0],e[m][1]))
        l+=b;u+=c
    return l/P,u/P

def ratio(t): return H(t)/(Q(27,2)*t*t) # h/q'

def integral_certificate(data,r,b,cut,L=200):
    # Exact lower bound on (2b+1)*(mean candidate - mean G).
    # Candidate residual is K4 (r=4) or 2K4 (r=8).
    g=(14,13,11,7) if r==4 else (14,13,11,7,224,208,176,112)
    S=tuple(distribution(g).items());p=2*b+1
    step=step_exp(3*L); x=ipow(step,L); e=powers(x); a=Q(1)
    qa=q_interval(a,e); old=ipow(qa,p)
    ans=-Q(r,3)*p*Q(ipow(qa,p-1)[1],P) # [0,1]
    minpos=None; positive=negative=0
    for i in range(L,11*L):
        z=Q(i+1,L); y=mult(x,step); f=powers(y); qb=q_interval(z,f); new=ipow(qb,p)
        sl=max(Q(0),norm_interval(S,a,z,e,f)[0]/H(z))
        c=-Q(r,3)+sl
        if a>=3:
            a1=max(norm_interval(s,a,z,e,f)[1]/H(a) for s in data[1])
            a2=max(norm_interval(s,a,z,e,f)[1]/H(a) for s in data[2])
            if 0<=a1<=Q(1,3) and 0<=a2 and a1+a2<=1:
                beta=max(a1,(a1+a2)/3); h=Q(P-qa[0],P)
                v=2-(r+6)*beta-h
                v=min(v,v/(1-h)**2)
                c=max(c,v+sl)
        if z<=cut: c=min(c,0)
        else:
            assert a>=cut and c>0, (r,a,z,float(c))
            minpos=c if minpos is None else min(minpos,c)
        if c>=0:
            ans+=c*ratio(z)*Q(max(0,new[0]-old[1]),P);positive+=1
        else:
            ans+=c*ratio(a)*Q(max(0,new[1]-old[0]),P);negative+=1
        a,x,e,qa,old=z,y,f,qb,new
    ans+=Q(1,30)*Q(P-old[1],P) # [11,infinity): c>=1/10
    print('r,b:',r,b,'lower scaled integral:',float(ans),'min positive coefficient:',float(minpos),'cells:',positive,negative,flush=True)
    assert ans>0
    return ans

if __name__=='__main__':
    data=polynomials();tail_check(data)
    integral_certificate(data,4,2000,5)
    integral_certificate(data,8,600000,7)
    print('all exact effective-threshold checks passed')
