#!/usr/bin/env python3
"""Exact certificates for the split-surplus dual theorem. Python stdlib only."""
from fractions import Fraction as Q
from math import factorial,log,exp
from functools import lru_cache
from check_entropy_cubic_agent26 import Clo,Chi,logs,F,Fp,add,mul,absmax,T,V,H

A0=Q(218,1000); A1=Q(22784,100000); D0=Q(4,100); D1=Q(13,100)
q=Q(21,100)
assert 1/Clo<A1 and 1-A0*Clo<q*q
assert D0<(1-q)**2*(Clo+2-2*q)/Chi**3
assert (1+q)**2*(Chi+2+2*q)/Clo**3<D1
# Duals: constant and [type, time (decimal string), weight], all weights / 10^9.
RAW=[
(137695839,[(0,'2',34701875),(0,'20',45100132),(1,'.5',217472847),(2,'4.3',1358836010),(5,'0',25593604),(9,'0',415516)]),
(107168404,[(0,'2.5',6141566),(0,'25',38343275),(1,'.5',151628245),(2,'5',1177016332),(5,'0',23064204),(8,'0',792077)]),
(443218879,[(0,'2',105219162),(0,'20',36376753),(1,'.3',584759794),(2,'3.5',1668224821),(5,'0',59026609),(10,'0',255097)]),
(78477436,[(0,'20',49144122),(1,'.5',127576539),(2,'4',911177666),(5,'0',14117567),(9,'0',194675)]),
(126694860,[(0,'2',35807926),(0,'20',8597984),(0,'25',14658485),(1,'.5',185541746),(3,'4',488617058),(5,'0',27458002),(8,'0',994082)]),
(134550618,[(0,'2.5',15349266),(0,'20',46527642),(1,'.5',196402526),(2,'4.6',1273144056),(5,'0',28074002),(8,'0',855800)]),
(106183777,[(0,'20',48733105),(1,'.5',154891103),(2,'4.4',915350235),(5,'0',22337908),(8,'0',705642)]),
(95521902,[(0,'2.5',1666136),(0,'25',38892357),(1,'.5',136055165),(2,'4.75',926306280),(5,'0',20525733),(8,'0',702816)]),
(87389529,[(0,'20',48896759),(1,'.5',98756511),(1,'.75',37500260),(2,'4.5',909425543),(5,'0',19064816),(8,'0',652496)])]
DUALS=[(Q(c,10**9),[(j,Q(t),Q(w,10**9)) for j,t,w in rows]) for c,rows in RAW]
D=10**14

def floorq(x):return x.numerator//x.denominator
@lru_cache(maxsize=16384)
def exps(x):
    assert x>=0
    # e^30>20^10>10^12 by positive Taylor lower bound at 3.
    if x>=30:return Q(0),Q(1,10**12)
    k=0
    while x>1:x/=2;k+=1
    p=Q(1);v=Q(1)
    for i in range(1,17):p*=(-x)/i;v+=p
    up=v;lo=v-p*x/17
    l=floorq(lo*D);u=-floorq(-up*D)
    for _ in range(k):l=l*l//D;u=(u*u+D-1)//D
    return Q(l,D),Q(u,D)
assert sum(Q(3**i,factorial(i)) for i in range(12))>20

def prod(A,B):
    x=[a*b for a in A for b in B];return min(x),max(x)

def phi_interval(j,t,l,u):
    if j<4:
        e=(exps(t*u)[0],exps(t*l)[1]);de=mul(-t,e)
        if j==0:return e,de
        if j==1:return mul(-1,e),mul(-1,de)
        return prod((l,u),e),prod((1-t*u,1-t*l),e)
    if j==4:return (l,u),(Q(1),Q(1))
    if j==5:return (-u,-l),(Q(-1),Q(-1))
    n=j-4;return (l**n/factorial(n),u**n/factorial(n)),(l**(n-1)/factorial(n-1),u**(n-1)/factorial(n-1))

def verify_dual(c,rows):
    # All coefficients are nonnegative and both surplus budgets are <=1.
    assert all(w>=0 for _,_,w in rows)
    bc=bi=Q(0)
    for j,t,w in rows:
        if j==0:bc+=w*t
        if j==1:bi+=w*(t-1+exps(t)[1])
        if j==2:bi+=w*min(Q(1),t/6)
        if j==3:bc+=w*2*exps(Q(1))[1];bi+=w*min(t,Q(2))
        if j==4:bc-=w
        if j==5:bc+=w
    assert bc<=1 and bi<=1,(bc,bi)
    # For x>=X retain only the highest positive polynomial term.
    X=Q(16);negexp=sum(w for j,t,w in rows if j==1);neglinear=sum(w for j,t,w in rows if j==5)
    n,w=max((j-4,w) for j,t,w in rows if j>=6)
    assert c>=0 and w*X**(n-1)/factorial(n)>=neglinear+negexp/X
    stack=[(Q(0),X,0)];nbox=0;deep=0
    while stack:
        l,u,dep=stack.pop();nbox+=1;deep=max(deep,dep);m=(l+u)/2
        val=c;der=(Q(0),Q(0))
        for j,t,w in rows:
            val+=w*phi_interval(j,t,m,m)[0][0]
            der=add(der,mul(w,phi_interval(j,t,l,u)[1]))
        if val>(u-l)/2*absmax(*der):continue
        assert dep<30,('dual positivity unresolved',c,l,u,val)
        stack.extend([(l,m,dep+1),(m,u,dep+1)])
    return nbox,deep,bc,bi

# Newton power sums and derivatives at positive a,d; all coefficients nonnegative.
def moments(a,d,n):
    p=[Q(3),Q(1),1+2*a,1+3*a+3*d];pa=[Q(0),Q(0),Q(2),Q(3)];pd=[Q(0),Q(0),Q(0),Q(3)]
    for r in range(4,n+1):
        p.append(p[-1]+a*p[-2]+d*p[-3]);pa.append(pa[-1]+a*pa[-2]+d*pa[-3]+p[-3]);pd.append(pd[-1]+a*pd[-2]+d*pd[-3]+p[-4])
    return p[n]/n,pa[n]/n,pd[n]/n

def verify_box(box):
    al,ah,dl,dh=box;a=(al+ah)/2;d=(dl+dh)/2;da=(ah-al)/2;dd=(dh-dl)/2
    if ah<=A0:return 'trivial'
    # Floating point only ranks candidate certificates.
    af,df=float(a),float(d)
    times=set(T+[t for c,rows in DUALS for j,t,w in rows if j<4]);fs={t:1+float(t)-af*float(t)**2+df*float(t)**3 for t in times}
    if min(fs.values())<=0:
        if any(F(al,dh,t)<1 for t in times):return 'positive'
        return None
    gs={t:log(fs[t])/float(t) for t in times};ns={t:fs[t]*log(fs[t])-float(t)*(1-2*af*float(t)+3*df*float(t)**2) for t in times}
    def approx(j,t):
        if j==0:return gs[t]
        if j==1:return -gs[t]
        if j==2:return ns[t]/float(t)**2
        if j==3:return ns[t]/(fs[t]*float(t)**2)
        if j==4:return .5+af
        if j==5:return -.5-af
        return float(moments(a,d,j-3)[0])
    cand=[(-ns[t]/float(t)**2,'growth',t) for t in T]
    cand.extend((-float(c)-sum(float(w)*approx(j,t) for j,t,w in rows)-af+float(A0),'dual',i) for i,(c,rows) in enumerate(DUALS))
    cand.sort(key=lambda x:x[0],reverse=True)
    cache={}
    def data(t):
        if t not in cache:
            fl,fu=F(ah,dl,t),F(al,dh,t);fc=F(a,d,t)
            if fl<=0:return None
            ll,lu=logs(fl)[0],logs(fu)[1];lc=logs(fc)
            cache[t]=((fl,fu),(ll,lu),fc,lc,(Fp(ah,dl,t),Fp(al,dh,t)),Fp(a,d,t))
        return cache[t]
    def b_data(j,t):
        if j>=6:
            r=j-3;c= moments(a,d,r)[0];_,pa0,pd0=moments(al,dl,r);_,pa1,pd1=moments(ah,dh,r)
            return c,(pa0,pa1),(pd0,pd1)
        if j==4:return Q(1,2)+a,(Q(1),Q(1)),(Q(0),Q(0))
        if j==5:return -Q(1,2)-a,(Q(-1),Q(-1)),(Q(0),Q(0))
        x=data(t)
        if x is None:return None
        (fl,fu),(ll,lu),fc,lc,fp,fpc=x;inv=(1/fu,1/fl)
        if j==0:return lc[1]/t,mul(-t,inv),mul(t*t,inv)
        if j==1:return -lc[0]/t,mul(t,inv),mul(-t*t,inv)
        Nup=fc*lc[1]-t*fpc
        if j==2:return Nup/t**2,(1-lu,1-ll),mul(t,(ll-2,lu-2))
        fp_over_f2=prod(fp,(inv[0]**2,inv[1]**2))
        return Nup/(fc*t*t),add(inv,mul(-t,fp_over_f2)),add(mul(-2*t,inv),mul(t*t,fp_over_f2))
    for _,kind,i in cand[:4]:
        if kind=='growth':
            info=data(i)
            if info is None:continue
            _,(ll,lu),fc,lc,_,fpc=info;t=i
            nup=fc*lc[1]-t*fpc+da*t*t*absmax(1-lu,1-ll)+dd*t**3*absmax(ll-2,lu-2)
            if nup<0:return 'growth'
        else:
            c,rows=DUALS[i];val=-c-a+A0;pa=(Q(-1),Q(-1));pd=(Q(0),Q(0));ok=True
            for j,t,w in rows:
                x=b_data(j,t)
                if x is None:ok=False;break
                b,ba,bd=x;val-=w*b;pa=add(pa,mul(-w,ba));pd=add(pd,mul(-w,bd))
            if ok and val>da*absmax(*pa)+dd*absmax(*pd):return 'dual'+str(i)
    return None

def main():
    for i,(c,rows) in enumerate(DUALS):
        n,dep,bc,bi=verify_dual(c,rows);print('dual',i,'PASS',n,dep,'budgets',float(bc),float(bi),flush=True)
    stack=[((A0,A1,D0,D1),0)];counts={};nodes=0;deep=0
    while stack:
        box,dep=stack.pop();nodes+=1;deep=max(deep,dep);res=verify_box(box)
        if res:counts[res]=counts.get(res,0)+1;continue
        assert dep<42,('unresolved',box)
        al,ah,dl,dh=box
        if (ah-al)/(A1-A0)>=(dh-dl)/(D1-D0):
            m=(al+ah)/2;parts=[(al,m,dl,dh),(m,ah,dl,dh)]
        else:
            m=(dl+dh)/2;parts=[(al,ah,dl,m),(al,ah,m,dh)]
        stack.extend((p,dep+1) for p in parts)
        if nodes%1000==0:print(nodes,len(stack),deep,counts,flush=True)
    print('PASS',nodes,'nodes',deep,'depth',counts)
if __name__=='__main__':main()
