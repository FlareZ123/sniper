#!/usr/bin/env python3
"""Exact bounded-witness diagnostics for A146 rank-five interpolation.

This checks the explicit construction, not the general hardness theorem.
The grid search uses seeded trial assignments with exact acceptance; the
manuscript supplies the deterministic all-instance conditional-expectation
algorithm. No claim that these diagnostics independently prove hardness.
"""
from fractions import Fraction as F
from dataclasses import dataclass
from random import Random
from collections import Counter
import argparse
import json

ZERO, ONE = F(0), F(1)

@dataclass(frozen=True)
class Val:
    b: F
    a: F
    variable: bool

def val(b, a=None, variable=False):
    return Val(F(b), F(b if a is None else a), variable)

def addv(x, y):
    return Val(x.b+y.b, x.a+y.a, x.variable or y.variable)

def mulv(x, y):
    return Val(x.b*y.b, x.a*y.a, x.variable or y.variable)

def scalev(x, s):
    return Val(x.b*s, x.a*s, x.variable)

def invv(x):
    return Val(1/x.b, 1/x.a, x.variable)

def vec(*xs):
    return tuple(x if isinstance(x, Val) else val(x) for x in xs)

def bases(xs):
    return tuple(x.b for x in xs)

def actuals(xs):
    return tuple(x.a for x in xs)

def dot(x, y):
    return sum((a*b for a,b in zip(x,y) if a and b), ZERO)

def unit(n, k):
    return vec(*(1 if i==k else 0 for i in range(n)))

def floor(x):
    return x.numerator//x.denominator

def distance(x):
    r=x-floor(x)
    return min(r,1-r)

class Circuit:
    def __init__(self):
        self.v=[]
        self.gates=[]
        self.constants={}
    def new(self, x, constant=None):
        k=len(self.v); self.v.append(x)
        if constant is not None:
            self.constants[k]=F(constant)
        return k
    def fixed(self,c):
        return self.new(val(c),c)
    def op(self,kind,x,y,z=None):
        value=(addv if kind=="+" else mulv)(self.v[x],self.v[y])
        if z is None:
            z=self.new(value)
        else:
            assert self.v[z].a==value.a, (kind,x,y,z)
        self.gates.append((kind,x,y,z))
        return z
    def eqsums(self, left, right):
        z=self.op("+",left[0],left[1])
        for x in left[2:]: z=self.op("+",z,x)
        if len(right)==2:
            self.op("+",right[0],right[1],z)
        else:
            w=self.op("+",right[0],right[1])
            for x in right[2:-1]: w=self.op("+",w,x)
            self.op("+",w,right[-1],z)
        return z

def fixture(R,s):
    M=64*R; b=32*M
    c=Circuit()
    two=c.fixed(2); B=c.fixed(b); bm=c.fixed(b-1)
    E=c.fixed(F(3,2)); delta=F(1,2)
    for i in range(s):
        P=c.op("*",E,E); T=c.op("+",E,E); L=c.op("+",P,two)
        delta*=delta
        Enew=c.new(val(1+delta))
        c.op("+",Enew,T,L); E=Enew
    epsilon=delta
    Fv=c.op("+",E,bm)
    assert c.v[Fv].a==b+epsilon
    def raw(x):
        return c.new(val(b,b+epsilon*F(x),True))
    X,Y,Z,O,H,Q=map(raw,[F(-1,2),F(3,2),F(-3,4),1,F(1,2),F(1,4)])
    c.eqsums([O,B],[Fv,B])
    c.eqsums([H,H],[Fv,B])
    c.eqsums([X,Y],[O,B])
    def mult(x,y,z):
        XY=c.op("*",x,y); BZ=c.op("*",B,z); BF=c.op("*",B,Fv)
        BX=c.op("*",B,x); BY=c.op("*",B,y); FZ=c.op("*",Fv,z)
        c.eqsums([XY,BZ,BF],[BX,BY,FZ])
    mult(X,Y,Z)
    mult(X,X,Q)  # repeated operand
    for v in c.v:
        assert F(1,2)<=v.b<=16*b*b and F(1,2)<=v.a<=16*b*b
    return c,M,b,epsilon

def core(c):
    rows=[]; types=[]; cols=[]; obs={}
    def row(v,t):
        i=len(rows); rows.append(v); types.append(t); return i
    def col(v):
        j=len(cols); cols.append(v); return j
    def put(i,j,a):
        a=F(a)
        assert a.denominator==1
        assert (i,j) not in obs or obs[i,j]==a
        obs[i,j]=a
    e1=row(vec(2,0),0); e2=row(vec(0,2),1)
    j1=col(vec(1,0)); j2=col(vec(0,1))
    for i in range(2):
        for j in range(2):
            put(i,j,2 if i==j else 0)
    d=row(vec(2,-2),2); put(d,j1,2); put(d,j2,-2)
    U=[]; V=[]
    for v in c.v:
        u=row(vec(scalev(invv(v),2),0),3)
        w=row(vec(0,scalev(invv(v),2)),4)
        U.append(u);V.append(w)
        put(u,j2,0);put(w,j1,0)
        j=col(vec(v,v))
        put(d,j,0);put(u,j,2);put(w,j,2)
    def P(v,extra,a=2):
        j=col(vec(c.v[v],0));put(e2,j,0);put(U[v],j,2);put(extra,j,a)
    def Q(v,extra):
        j=col(vec(0,c.v[v]));put(e1,j,0);put(V[v],j,2);put(extra,j,2)
    for v,a in c.constants.items():P(v,e1,2*a)
    for kind,x,y,z in c.gates:
        if kind=="+":
            w=scalev(invv(c.v[z]),2)
            i=row(vec(w,w),5);j=col(vec(c.v[x],c.v[y]))
            put(U[x],j,2);put(V[y],j,2);put(i,j,2)
            P(z,i);Q(z,i)
        else:
            i=row(vec(scalev(invv(c.v[x]),2),-2),5)
            j=col(vec(c.v[z],c.v[y]))
            put(U[z],j,2);put(V[y],j,2);put(i,j,0)
            P(x,i);put(i,j2,-2)
    for (i,j),a in obs.items():
        assert dot(actuals(rows[i]),actuals(cols[j]))==a
    S={j:tuple(sorted(i for i,k in obs if k==j)) for j in range(2,len(cols))}
    assert all(len(s)==3 and len({types[i] for i in s})==3 for s in S.values())
    assert len(set(S.values()))==len(S)
    return rows,types,cols,obs,S

def bern(z):
    return ((1-z)**2,2*z*(1-z),z*z)

def interp(points):
    # monomial coefficients then Bernstein basis
    out=[ZERO,ZERO,ZERO]
    for i,(x,y) in enumerate(points):
        a,b=[z for k,(z,_) in enumerate(points) if k!=i]
        t=y/((x-a)*(x-b))
        out[0]+=t*a*b;out[1]-=t*(a+b);out[2]+=t
    return (out[0],out[0]+out[1]/2,sum(out))

def grid_lemma_checks():
    rng=Random(47146); G=31; h=F(1,192*(G-1)); count=0
    grid=lambda t:[F(12+2*t,192)+k*h for k in range(G)]
    for _ in range(150):
        t,a_type,b_type=rng.sample(range(6),3)
        a=rng.choice(grid(a_type)); b=rng.choice(grid(b_type))
        S=F(b_type-a_type)/(b-a)
        vals=[(F(t-a_type)-S*(x-a))/((x-a)*(x-b)) for x in grid(t)]
        for y in vals[::5]+[F(rng.randrange(-1000,1001),13)]:
            assert sum(abs(v-y)<h*h/48 for v in vals)<=2
            count+=1
        V=interp([(a,ZERO),(b,ZERO),(grid(t)[0],(grid(t)[0]-a)*(grid(t)[0]-b))])
        assert V==(a*b,a*b-(a+b)/2,(1-a)*(1-b))
        assert V[0]>0 and V[1]>=-F(1,8) and V[2]>=F(49,64)
        for q0 in [1,2,6]:
            for q1 in [1,2,6]:
                for q2 in [6,12,100]:
                    assert q0*V[0]+q1*V[1]+q2*V[2]>0
                    count+=1
    return count

def build(R,rows,types,cols,coreobs,S,labels,lam,T,K,M):
    A={j:interp([(labels[i],F(K+types[i])) for i in S[j]]) for j in S}
    assert all(1<=x<=2*K for a in A.values() for x in a)
    for j,s in S.items():
        for i in s: assert dot(bern(labels[i]),A[j])==K+types[i]
    rr=[];cc=[];obs={}; rkind=[]; ckind=[]; owners={}; pairs={}; private=[]
    def row(v,k):
        i=len(rr);rr.append(v);rkind.append(k);return i
    def col(v,k):
        j=len(cc);cc.append(v);ckind.append(k);return j
    def put(i,j,a):
        a=F(a);assert a.denominator==1
        assert (i,j) not in obs or obs[i,j]==a
        obs[i,j]=a
    for i in range(R):row(unit(R,i),("anchor",i))
    for j in range(R):col(unit(R,j),("anchor",j))
    for i in range(R):
        for j in range(R):put(i,j,1 if i==j else 0)
    for i,y in enumerate(rows):
        v=tuple(scalev(t,T*lam) for t in y)+vec(*(T*x for x in bern(labels[i])))+vec(*([0]*(R-5)))
        ii=row(v,("original",i))
        for l in range(5,R):put(ii,l,0)
    corecols={}
    for j,u in enumerate(cols):
        us=tuple(scalev(t,1/(T*lam)) for t in u)
        if j<2:
            jj=col(us+vec(*([0]*(R-2))),("core-anchor",j))
            corecols[j]=jj
            for l in range(2,R):put(l,jj,0)
        else:
            off=vec(*(x/T for x in A[j]))
            jj=col(us+off+vec(*([0]*(R-5))),("mixed",j))
            kk=col(vec(0,0)+off+vec(*([0]*(R-5))),("offset",j))
            pairs[jj]=kk;pairs[kk]=jj;corecols[j]=jj
            for l in range(5,R):put(l,jj,0);put(l,kk,0)
            put(0,kk,0);put(1,kk,0)
            for l in range(3):
                v=[val(0) for _ in range(R)];v[l+2]=val(T/A[j][l])
                ii=row(tuple(v),("tie",j,l))
                for k in range(R):
                    if k!=l+2:put(ii,k,0)
                put(ii,jj,1);put(ii,kk,1)
    for (i,j),v in coreobs.items():
        jj=corecols[j];ii=R+i
        if j<2:put(ii,jj,v)
        else:
            p=K+types[i]
            put(ii,jj,v+p);put(ii,pairs[jj],p)
    for j,u in enumerate(cc):
        if j>=R:
            assert sum(bases(u))<=F(1,8*M*(R+1)) and sum(actuals(u))<=F(1,8*M*(R+1))
        if j<R:
            pivot=None;basis=list(range(R))
        else:
            pivot=ckind[j][1] if ckind[j][0]=="core-anchor" else 4
            basis=[j]+[k for k in range(R) if k!=pivot]
        for t in range(R+1):
            q=[R+1]*R if t==R else [1+(k==t) for k in range(R)]
            if pivot is None:
                v=vec(*q)
            else:
                v=[None]*R
                for l,k in enumerate(basis[1:],1):v[k]=val(q[l])
                ub,ua=bases(u),actuals(u)
                sb=sum(q[l]*ub[k] for l,k in enumerate(basis[1:],1))
                sa=sum(q[l]*ua[k] for l,k in enumerate(basis[1:],1))
                assert q[0]/2<=q[0]-sb<=q[0] and q[0]/2<=q[0]-sa<=q[0]
                v[pivot]=val((q[0]-sb)/ub[pivot],(q[0]-sa)/ua[pivot],
                             any(t.variable for t in u))
                v=tuple(v)
            ii=row(v,("private",j,t,pivot,q[0]));private.append(ii)
            for k,a in zip(basis,q):put(ii,k,a)
    return rr,cc,obs,rkind,ckind,pairs,private

def check(R,s,attempts=8):
    c,M,b,epsilon=fixture(R,s)
    rows,types,cols,co,S=core(c)
    K=10**7
    T=64*M*(R+1)*(32*b*b+6*K)
    rng=Random(146+R)
    # Lambda: exact rejection on variable, nonzero original-row exposures.
    for _ in range(50):
        lam=1+F(rng.randrange(1,10**7),10**7)
        if all(distance(M*T*lam*v.b)>abs(M*T*lam*(v.a-v.b))
               for row in rows for v in row if v.variable and v.b):
            break
    else: raise AssertionError("lambda diagnostic failed")
    for trial in range(attempts):
        labels=[F(12+2*t,192)+F(rng.randrange(1,10**7),192*10**7) for t in types]
        rr,cc,obs,rkind,ckind,pairs,private=build(R,rows,types,cols,co,S,labels,lam,T,K,M)
        rb=[bases(v) for v in rr];ra=[actuals(v) for v in rr]
        cb=[bases(v) for v in cc];ca=[actuals(v) for v in cc]
        counters=Counter(); max_endpoint=0; minmargin=F(1); maxerror=ZERO
        failure=None
        for i,rb_i in enumerate(rb):
            kind=rkind[i]
            for j,cb_j in enumerate(cb):
                ck=ckind[j]
                base=M*dot(rb_i,cb_j)
                actual=M*dot(ra[i],ca[j])
                err=abs(actual-base)
                maxerror=max(maxerror,err)
                if (i,j) in obs:
                    a=M*obs[i,j]
                    assert actual==a and a.denominator==1
                    # Both opposed intervals meet precisely at a.
                    assert max(a,a-1)==min(a+1,a)==actual
                    lo=int(a)-1; counters["observed"]+=1
                else:
                    regime="exact"
                    if kind[0]=="private":
                        owner,t,pivot,qstar=kind[1:]
                        ok=ckind[owner][0]
                        if owner<R and j>=R:
                            lo=0;regime="small"
                        elif owner>=R and ok in ("mixed","offset") and pairs.get(owner)==j:
                            lo=M*qstar-(1 if ok=="mixed" else 0);regime="mate"
                        elif owner>=R and ck[0]=="core-anchor" and j!=owner:
                            lo=0;regime="small"
                        elif owner>=R and ok=="core-anchor" and ck[0]=="anchor":
                            lo=floor(base);regime="exact"
                        elif owner>=R and (ck[0] in ("mixed","offset") or
                                (ok in ("mixed","offset") and j==pivot)):
                            lo=floor(base);regime="grid-private"
                        else:
                            lo=floor(base)
                    elif kind[0]=="original":
                        oi=kind[1]
                        if ck[0]=="mixed":
                            lo=floor(base);regime="grid-original"
                        elif ck[0]=="core-anchor" and rows[oi][ck[1]].variable and rows[oi][ck[1]].b>0:
                            lo=0;regime="small"
                        elif ck[0]=="anchor" and ck[1]<2 and rows[oi][ck[1]].variable and rows[oi][ck[1]].b:
                            lo=floor(base);regime="grid-lambda"
                        else:lo=floor(base)
                    elif kind[0]=="anchor" and j>=R:
                        lo=0;regime="small"
                    else:lo=floor(base)
                    if regime=="exact":
                        assert actual==base, ("not exact",i,j,kind,ck)
                    if regime.startswith("grid"):
                        margin=distance(base)
                        minmargin=min(minmargin,margin)
                        if margin<=err:
                            failure=(regime,i,j,str(margin),str(err));break
                    if not lo<=actual<=lo+1:
                        failure=(regime,i,j,str(actual),lo);break
                    counters[regime]+=1
                max_endpoint=max(max_endpoint,abs(lo),abs(lo+1))
            if failure:break
        if failure is None:
            return dict(rank=R,stages=s,epsilon_exponent=2**(s+1),variables=len(c.v),
                gates=len(c.gates),core_rows=len(rows),core_cols=len(cols),
                rows=len(rr),cols_before_duplication=len(cc),checked_cells=sum(counters.values()),
                classes=dict(counters),max_endpoint=max_endpoint,
                minimum_grid_margin_float=float(minmargin),maximum_actual_error_float=float(maxerror),
                trial=trial+1,grid_lemma_checks=grid_lemma_checks(),status="PASS")
        print("rejected trial",trial+1,failure,flush=True)
    raise AssertionError("all finite diagnostic trials rejected")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--rank",type=int,default=5)
    p.add_argument("--stages",type=int,default=7)
    a=p.parse_args()
    print(json.dumps(check(a.rank,a.stages),indent=2,sort_keys=True))
