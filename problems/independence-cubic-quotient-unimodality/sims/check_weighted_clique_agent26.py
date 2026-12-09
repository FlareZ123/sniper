#!/usr/bin/env python3
"""Exact scalar checker for weighted clique-envelope cubic capacity; stdlib only."""
from fractions import Fraction as Q
from math import factorial, log
from functools import lru_cache
A0=Q(215,1000); A1=Q(22784,100000); D0=Q(4,100); D1=Q(125,1000)
E=sum(Q(2**j,factorial(j)) for j in range(31)); C0=E-3; C1=C0+Q(2**31,factorial(31))/(1-Q(2,32)); q=Q(238,1000)
assert 1/C0<A1 and 1-A0*C0<q*q
assert D0<(1-q)**2*(C0+2-2*q)/C1**3
assert (1+q)**2*(C1+2+2*q)/C0**3<D1
T=list(map(Q,'0.15 0.25 0.3 0.4 0.5 0.65 0.75 1 1.25 1.5 2 2.5 3 3.25 3.5 3.75 4 4.2 4.3 4.4 4.5 4.6 4.75 5 5.25 5.5 6 7 8 9 10 12 15 20 25 30 40 50 60'.split()))
SCALE=10**9; FX=10**15
def add(a,b):return a[0]+b[0],a[1]+b[1]
def mul(c,a):return (c*a[0],c*a[1]) if c>=0 else (c*a[1],c*a[0])
def prod(a,b):return min(x*y for x in a for y in b),max(x*y for x in a for y in b)
def ab(a):return max(abs(a[0]),abs(a[1]))
def floor(a):return a.numerator//a.denominator
@lru_cache(maxsize=32768)
def log12(x):
    assert 1<=x<=2
    u=(x-1)/(x+1); p=u; s=Q(0)
    for k in range(16):s+=2*p/(2*k+1);p*=u*u
    return s,s+2*p/(33*(1-u*u))
@lru_cache(maxsize=32768)
def logs(x):
    assert x>0
    k=0
    while x>2:x/=2;k+=1
    while x<1:x*=2;k-=1
    return add(log12(x),mul(k,log12(Q(2))))
@lru_cache(maxsize=32768)
def exps(x):
    assert x>=0
    if x>=36:return Q(0),Q(1,10**15)
    k=0
    while x>1:x/=2;k+=1
    p=v=Q(1)
    for j in range(1,19):p*=(-x)/j;v+=p
    l=floor((v-p*x/19)*FX);u=-floor(-v*FX)
    for _ in range(k):l=l*l//FX;u=(u*u+FX-1)//FX
    return Q(l,FX),Q(u,FX)
assert sum(Q(3**j,factorial(j)) for j in range(12))>20
@lru_cache(None)
def tangent(u):
    if u==0:return Q(1),Q(1)
    l,h=logs(1+u)
    return 2*l/u-1/(1+u),2*(h-u/(1+u))/(u*u)
@lru_cache(None)
def loss(t):
    return min(t/6,Q(1,2)-(2-(2+2*t+t*t/2)*exps(t)[1])/(t*t))
@lru_cache(None)
def budget(j,t,u):
    if j==0:return tangent(u)[1]*t,Q(0)
    if j==1:return Q(0),t-1+exps(t)[1]
    if j==2:return Q(0),loss(t)
    if j==3:return 2*exps(Q(1))[1],min(t,Q(2))
    return Q(0),Q(0)
def phi(j,t,u,l,h):
    if j==4:
        k=int(t);return (l**k/factorial(k),h**k/factorial(k)),(l**(k-1)/factorial(k-1),h**(k-1)/factorial(k-1))
    e=(exps(t*h)[0],exps(t*l)[1]);de=mul(-t,e)
    if j==0:return mul(tangent(u)[0],e),mul(tangent(u)[0],de)
    if j==1:return mul(-1,e),mul(-1,de)
    return prod((l,h),e),prod((1-t*h,1-t*l),e)
def decode(raw):
    a,b,rr=raw
    return Q(a,SCALE),Q(b,SCALE),[(j,Q(t),Q(u),Q(w,SCALE)) for j,t,u,w in rr]
def verify_dual(dual):
    alpha,beta,rows=dual
    assert all(w>=0 for j,t,u,w in rows)
    bc=beta+sum(w*budget(j,t,u)[0] for j,t,u,w in rows)
    bi=sum(w*budget(j,t,u)[1] for j,t,u,w in rows)
    assert bc<=1 and bi<=1,(bc,bi)
    X=Q(16); ne=sum(w for j,t,u,w in rows if j==1)
    highest=max([(int(t),w) for j,t,u,w in rows if j==4],default=None)
    if highest is None:
        assert beta<=0 and -alpha-beta*X>=ne
    else:
        k,w=highest;assert w*X**(k-1)/factorial(k)>=max(0,beta)+(max(0,alpha)+ne)/X
    stack=[(Q(0),X,0)];n=0;deep=0
    while stack:
        l,h,dep=stack.pop();n+=1;deep=max(deep,dep);m=(l+h)/2
        v=-alpha-beta*m;der=(-beta,-beta)
        for j,t,u,w in rows:
            v+=w*phi(j,t,u,m,m)[0][0];der=add(der,mul(w,phi(j,t,u,l,h)[1]))
        if v>(h-l)/2*ab(der):continue
        assert dep<30,('dual positivity',l,h,v)
        stack.extend([(l,m,dep+1),(m,h,dep+1)])
    return n,deep
def F(a,d,t):return 1+t-a*t*t+d*t**3
def Fp(a,d,t):return 1-2*a*t+3*d*t*t
@lru_cache(maxsize=16384)
def moments(a,d,n):
    p=[Q(3),Q(1),1+2*a,1+3*a+3*d];pa=[Q(0),Q(0),Q(2),Q(3)];pd=[Q(0),Q(0),Q(0),Q(3)]
    for r in range(4,n+1):
        p.append(p[-1]+a*p[-2]+d*p[-3]);pa.append(pa[-1]+a*pa[-2]+d*pa[-3]+p[-3]);pd.append(pd[-1]+a*pd[-2]+d*pd[-3]+p[-4])
    return p[n]/n,pa[n]/n,pd[n]/n
def verify_box(box,duals,rank_only=False):
    al,ah,dl,dh=box;a=(al+ah)/2;d=(dl+dh)/2;da=(ah-al)/2;dd=(dh-dl)/2
    if ah<=A0:return 'trivial'
    # Floating ranks only; all accepting decisions below are rational.
    times=set(T+[t for _,_,rows in duals for j,t,u,w in rows if j<4]);fs={t:float(F(a,d,t)) for t in times}
    if min(fs.values())<=0:
        return 'positive' if any(F(al,dh,t)<1 for t in times) else None
    gs={t:log(fs[t])/float(t) for t in times};ns={t:fs[t]*log(fs[t])-float(t*Fp(a,d,t)) for t in times}
    def approx(j,t):
        if j==0:return gs[t]
        if j==1:return -gs[t]
        if j==2:return ns[t]/float(t*t)
        if j==3:return ns[t]/(fs[t]*float(t*t))
        return float(moments(a,d,int(t)+1)[0])
    cand=[(-ns[t]/float(t*t),'growth',t) for t in T]
    cand.extend((float(alpha+beta*(Q(1,2)+a)-a+A0)-sum(float(w)*approx(j,t) for j,t,u,w in rows),'dual',i) for i,(alpha,beta,rows) in enumerate(duals))
    cand.sort(reverse=True,key=lambda v:v[0])
    if rank_only:return cand[0]
    cache={}
    def data(t):
        if t not in cache:
            fl,fu=F(ah,dl,t),F(al,dh,t);fc=F(a,d,t)
            if fl<=0:return None
            ll,lu=logs(fl)[0],logs(fu)[1];lc=logs(fc)
            cache[t]=((fl,fu),(ll,lu),fc,lc,(Fp(ah,dl,t),Fp(al,dh,t)),Fp(a,d,t))
        return cache[t]
    def b_data(j,t):
        if j==4:
            n=int(t)+1;v=moments(a,d,n)[0];_,pa0,pd0=moments(al,dl,n);_,pa1,pd1=moments(ah,dh,n)
            return v,(pa0,pa1),(pd0,pd1)
        z=data(t)
        if z is None:return None
        (fl,fu),(ll,lu),fc,lc,fp,fpc=z;inv=(1/fu,1/fl)
        if j==0:return lc[1]/t,mul(-t,inv),mul(t*t,inv)
        if j==1:return -lc[0]/t,mul(t,inv),mul(-t*t,inv)
        Nup=fc*lc[1]-t*fpc
        if j==2:return Nup/t**2,(1-lu,1-ll),mul(t,(ll-2,lu-2))
        tmp=prod(fp,(inv[0]**2,inv[1]**2))
        return Nup/(fc*t*t),add(inv,mul(-t,tmp)),add(mul(-2*t,inv),mul(t*t,tmp))
    for _,kind,i in cand[:6]:
        if kind=='growth':
            info=data(i)
            if info is None:continue
            _,(ll,lu),fc,lc,_,fpc=info;t=i
            nup=fc*lc[1]-t*fpc+da*t*t*ab((1-lu,1-ll))+dd*t**3*ab((ll-2,lu-2))
            if nup<0:return 'growth'
        else:
            alpha,beta,rows=duals[i];v=alpha+beta*(Q(1,2)+a)-a+A0;pa=(beta-1,beta-1);pd=(Q(0),Q(0));ok=True
            for j,t,u,w in rows:
                z=b_data(j,t)
                if z is None:ok=False;break
                b,ba,bd=z;v-=w*b;pa=add(pa,mul(-w,ba));pd=add(pd,mul(-w,bd))
            if ok and v>da*ab(pa)+dd*ab(pd):return 'dual'+str(i)
    if any(F(al,dh,t)<1 for t in T):return 'positive'
    return None
RAW=[[-209067415,33704874,[[1,'0.4','0.0',300825984],[0,'2.0','0.1',4659488],[2,'4.0','0.0',1879165538],[0,'25.0','1.0',99207495],[4,'5.0','0.0',334961]]],[-182437802,38645481,[[1,'0.5','0.0',260167069],[2,'5.0','0.0',2279106809],[0,'30.0','1.0',45328084],[0,'40.0','2.0',50474527],[4,'4.0','0.0',1243137]]],[-233630487,39807820,[[1,'0.4','0.0',321419003],[0,'2.5','0.1',10246811],[2,'4.5','0.0',2367567749],[0,'30.0','1.0',28887334],[0,'40.0','2.0',69784617],[4,'5.0','0.0',531077]]],[-196376930,34626168,[[1,'0.5','0.0',322096845],[0,'2.0','0.1',48525823],[2,'4.2','0.0',2396458038],[0,'25.0','1.0',20540565],[0,'40.0','2.0',78895305],[4,'5.0','0.0',430567]]],[-196085825,40259856,[[1,'0.5','0.0',287684686],[0,'2.5','0.1',15698256],[2,'4.75','0.0',2307448477],[0,'30.0','1.0',34749531],[0,'40.0','2.0',60479719],[4,'4.0','0.0',1148452]]],[-154153532,29257289,[[1,'0.5','0.0',237596842],[2,'4.4','0.0',1881408646],[0,'25.0','1.0',68121280],[0,'30.0','1.0',26996774],[4,'5.0','0.0',526712]]],[-143721362,27126917,[[1,'0.5','0.0',225399955],[0,'2.0','0.1',10510593],[3,'3.75','0.0',228609442],[2,'4.3','0.0',1276485728],[0,'25.0','1.0',81405116],[4,'5.0','0.0',478193]]],[-194220471,37553666,[[1,'0.5','0.0',294400415],[0,'2.5','0.1',25147697],[2,'4.6','0.0',2329391945],[0,'30.0','1.0',29053719],[0,'40.0','2.0',66026723],[4,'5.0','0.0',743319]]],[-157242772,32365798,[[1,'0.5','0.0',233591210],[0,'2.5','0.1',20957925],[3,'4.0','0.0',249581674],[2,'4.5','0.0',1152894474],[0,'30.0','1.0',63671084],[4,'4.0','0.0',938800]]],[-162367517,34115441,[[1,'0.5','0.0',237632789],[0,'2.5','0.1',20122092],[3,'4.0','0.0',252223469],[2,'4.6','0.0',1130821951],[0,'30.0','1.0',63511096],[4,'4.0','0.0',1073773]]],[-65905589,-17026439,[[1,'0.3','0.0',175728501],[2,'3.5','0.0',2654454709],[0,'25.0','1.0',33978595],[0,'30.0','2.0',106320936]]],[-236455821,44155196,[[1,'0.4','0.0',327235412],[0,'2.0','0.0',150857014],[3,'3.5','0.0',314445763],[1,'5.0','0.0',86875475],[0,'25.0','0.5',29305013],[4,'4.0','0.0',1122061]]],[-96524765,23598518,[[1,'0.65','0.0',161689974],[0,'2.5','0.0',24545861],[3,'4.2','0.0',390487136],[2,'4.75','0.0',455131815],[0,'25.0','0.5',43512201],[4,'4.0','0.0',1083875]]],[-154681326,33705466,[[1,'0.5','0.0',224507266],[0,'2.0','0.0',30841641],[3,'4.0','0.0',406930490],[2,'4.5','0.0',392933252],[0,'25.0','0.5',41950897],[4,'4.0','0.0',1244107]]],[-121518217,29873305,[[1,'0.65','0.0',192710480],[2,'5.5','0.0',2208979575],[0,'30.0','1.0',52408657],[0,'50.0','2.0',33593269],[4,'4.0','0.0',1377009]]]]
def main():
    duals=[decode(r) for r in RAW]
    for i,d in enumerate(duals):print('dual',i,'PASS',verify_dual(d),flush=True)
    stack=[((A0,A1,D0,D1),0)];counts={};nodes=0;deep=0
    while stack:
        b,dep=stack.pop();nodes+=1;deep=max(deep,dep);res=verify_box(b,duals)
        if res:counts[res]=counts.get(res,0)+1;continue
        assert dep<42,('unresolved',b)
        al,ah,dl,dh=b
        if (ah-al)/(A1-A0)>=(dh-dl)/(D1-D0):
            m=(al+ah)/2;parts=[(al,m,dl,dh),(m,ah,dl,dh)]
        else:
            m=(dl+dh)/2;parts=[(al,ah,dl,m),(al,ah,m,dh)]
        stack.extend((p,dep+1) for p in parts)
    print('PASS',nodes,'nodes',deep,'depth',counts)
if __name__=='__main__':main()
