"""Exact arithmetic and sampled frozen Euler restriction diagnostics (not exhaustive)."""
from ear_transfer34 import *
from fractions import Fraction as F

def clean(c):
    return {p:m for p,m in c.items() if m}

def arithmetic():
    for m in range(3,101):
        r=[F(2*j-1,2)**2 for j in range(1,m+1)]
        mu=F(4*m*m-1,12)
        assert sum(r)==m*mu
        assert sum(x*x for x in r)==F(m*(2*m-1)*(2*m+1)*(12*m*m-7),240)
        assert sum(x**3 for x in r)==F(m*(2*m-1)*(2*m+1)*(48*m**4-72*m*m+31),1344)
        assert sum((x-mu)**3 for x in r)==F(4*m*(m-2)*(m-1)*(m+1)*(m+2)*(2*m-1)*(2*m+1),945)>0
        assert sum((x-mu)**2 for x in r)>0
    p=lambda t:(t-F(1,4))*(t-F(9,4))*(t-F(25,4))
    mu=F(35,12)
    assert p(mu)==F(-160,27) and p(0)==F(-225,64)
    assert -2*p(mu)/720==F(4,243)
    for j in range(-20,21):
        t=F(j,7)
        assert p(mu+t)+p(mu-t)==2*p(mu)
    print("Exact rational coefficient and exceptional-level checks PASS",flush=True)

def group_counter(Fan,z,h,T,adj,e,i,j):
    r,p,q,_,_=e
    flat=[x for w in z for x in w]
    pair=[(i,1),(j,-1)]
    C=Counter()
    for v in (r,p,q):
        C[coeff_on(coeff(Fan,(v,),z),pair)]+=1
    j0=0
    for v in (p,q):
        f=coeff(Fan,(v,r),z)
        if dot(f,flat)<=h:
            C[coeff_on(f,pair)]-=1
            j0+=1
    root=next(t for t,x in enumerate(T) if canonical(r) in x)
    stack=[(root,-1)]
    imb=[]
    while stack:
        t,parent=stack.pop()
        for nxt in adj[t]:
            if nxt!=parent:
                stack.append((nxt,t))
        if parent<0:
            continue
        incoming=T[t]&T[parent]
        s,v=sorted(incoming)
        if dot(s,z[i])<0:s=neg(s)
        if dot(v,z[i])<0:v=neg(v)
        rnew=add(s,v)
        assert canonical(rnew)==next(iter(T[t]-incoming))
        d=int(wt(dot(s,w) for w in z)+wt(dot(v,w) for w in z)<=h)
        js=sum(dot(coeff(Fan,(a,rnew),z),flat)<=h for a in (s,v))
        assert not d or js==2
        b=1+d-js
        C[rnew]+=b
        if b:imb.append(b)
    return clean(C),j0,imb,coeff_on(coeff(Fan,(r,),z),pair)==(0,0)

def check(k,num):
    rng=Random(601215+k)
    stat=Counter()
    examples={}
    for _ in range(500000):
        h=rng.randrange(20,250)
        s=sample(k,h,rng)
        if s is None:continue
        z,P=s
        Fan=minimum_fan(P,0)
        if len(Fan)<4:continue
        T,adj=triangle_graph(Fan)
        E=ears(Fan,z)
        tt=terms(Fan,z,h)
        shortest=min(wt(d) for d in P.values())
        nonhor=all(any(abs(det(u,r))>=2 for r in Fan) for u,d in P.items() if wt(d)==shortest)
        nonstar=not set.intersection(*(set(t) for t in T))
        stat['profiles']+=1
        stat['nonhorizontal']+=nonhor
        stat['nonstar']+=nonstar
        matched=False
        for e in E:
            for i,j in product(e[3],e[4]):
                c,j0,imb,straddle=group_counter(Fan,z,h,T,adj,e,i,j)
                literal=Counter()
                for sgn,a,v in tt:
                    literal[coeff_on(v,[(i,1),(j,-1)])]+=sgn
                assert c==clean(literal),(c,literal,z,Fan)
                stat['restriction_checks']+=1
                nz=[(p,m) for p,m in c.items() if p!=(0,0)]
                expected=(straddle and 2-j0+len(imb)==2) or (not straddle and j0==1 and not imb)
                if expected:
                    assert len(nz)==2 and det(nz[0][0],nz[1][0]) and all(abs(m)==1 for _,m in nz)
                    assert c.get((0,0),0)==int(straddle)
                    stat['theorem_checks']+=1
                    cat=(straddle,j0,tuple(sorted(imb)))
                    stat['category_'+str(cat)]+=1
                    if nonhor:
                        stat['nonhorizontal_theorem_checks']+=1
                        examples.setdefault(str(cat),(h,z,sorted(Fan),i,j,c,nonstar))
                    if nonstar:stat['nonstar_theorem_checks']+=1
                    matched=True
        stat['eligible_profiles']+=matched
        if stat['profiles']>=num:break
    assert stat['profiles']==num
    assert stat['nonhorizontal_theorem_checks']>0 and stat['nonstar_theorem_checks']>0
    print(k,dict(stat),flush=True)
    for c,e in examples.items():print(c,e,flush=True)
    return stat

if __name__=='__main__':
    arithmetic()
    total=Counter()
    for k in (6,7,8,9):total.update(check(k,300))
    print("TOTAL",dict(total),flush=True)
    assert total['profiles']==1200
    assert total['restriction_checks']==6572
    assert total['theorem_checks']==1051
    assert total['nonhorizontal_theorem_checks']==73
