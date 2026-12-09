"""Exact min-root interval DP for arbitrary fixed positive integer edge products."""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
from math import prod

@lru_cache(None)
def det(d,w):
    p,q=1,0
    for i,a in enumerate(d):p,q=a*p-(w[i-1] if i else 0)*q,p
    return p

@lru_cache(None)
def intervals(edges):
    """word -> (determinant, first/last-deletion cofactors, feasible u/(u+v) interval)."""
    k=len(edges)-1
    if k==0:return {():(1,0,0,Q(0),Q(1))}
    out={}
    for j in range(1,k+1):
        le,re=edges[:j],edges[j:];X=prod(le)
        for left,(a,alf,alr,lo,hi) in intervals(le).items():
            if lo>Q(1,2):continue
            ul=lo/(1-lo);u0=min(hi,Q(1,2));uh=u0/(1-u0)
            for right,(c,crf,crr,lo,hi) in intervals(re).items():
                if hi<Q(1,2):continue
                vl=(1-hi)/hi;v0=max(lo,Q(1,2));vh=(1-v0)/v0
                bmin=max(1,(X*c*ul+a*vl).__ceil__());bmax=(X*c*uh+a*vh).__floor__()
                t=le[-1]*alr*c+re[0]*crf*a
                dl=Q(bmin+t,a*c).__ceil__();dh=Q(bmax+t,a*c).__floor__()
                for d in range(dl,dh+1):
                    b=a*c*d-t
                    if b<bmin or b>bmax:continue
                    uu=max(ul,Q(b-a*vh,X*c));vv=min(uh,Q(b-a*vl,X*c))
                    if uu>vv:continue
                    def ratio(u):
                        v=(b-X*c*u)/a
                        return u/(u+v)
                    ql,qh=ratio(uu),ratio(vv)
                    w=left+(d,)+right
                    if w in out:
                        old=out[w];ql=min(ql,old[3]);qh=max(qh,old[4])
                    out[w]=(b,det(w[1:],edges[2:-1]),det(w[:-1],edges[1:-2]),ql,qh)
    return out

def singular(weights):
    """All positive integer PSD-singular paths for given edge products."""
    if not weights:return {(0,)}
    out=set()
    for a,(D,cf,cl,lo,hi) in intervals(weights+(1,)).items():
        if hi!=1:continue
        x=Q(weights[0]*cf,D)
        if x.denominator==1:out.add((int(x),)+a)
    return out

@lru_cache(None)
def interior(weights):
    if not weights:return {(1,)}
    return {(1+weights[0]*det(d[1:],weights[2:]),)+d for d in interior(weights[1:])}|{d+(1+weights[-1]*det(d[:-1],weights[:-2]),) for d in interior(weights[:-1])}

def conjectured(weights):
    if len(weights)==1:return sum(weights)+1
    return max(sum(d)+weights[0]*det(d[1:],weights[2:-1])+weights[-1]*det(d[:-1],weights[1:-2])+1+prod(weights) for d in interior(weights[1:-1]))

def pd_minimal(weights):
    """All minimal PD paths, via first contact and admissible harmonic gaps."""
    L=len(weights)+1
    if L==1:return {(1,)}
    out=set()
    for mask in range(1<<(L-1)):
        contacts=[0]+[i for i in range(1,L) if mask>>(i-1)&1]
        gaps=[]
        for u,v in zip(contacts,contacts[1:]):
            seq=weights[u:v]
            opts=[(w,D,cf,cl) for w,(D,cf,cl,lo,hi) in intervals(seq).items() if lo<=Q(1,2)<=hi]
            gaps.append((u,v,opts))
        end=contacts[-1]
        if end<L-1:
            seq=weights[end:]+(1,)
            opts=[(w,D,cf,cl) for w,(D,cf,cl,lo,hi) in intervals(seq).items() if hi==1]
            gaps.append((end,L,opts))
        for chosen in product(*(g[2] for g in gaps)):
            raw=[0]*L;base={i:Q(0) for i in contacts}
            for (u,v,opts),(word,D,cf,cl) in zip(gaps,chosen):
                raw[u+1:v]=word
                base[u]+=Q(weights[u]*cf,D)
                if v<L:
                    base[v]+=Q(weights[v-1]*cl,D)
                    base[u]+=Q(1,D);base[v]+=Q(prod(weights[u:v]),D)
            choices=[range(max(1,base[i].__ceil__()),(base[i]+1).__floor__()+1) for i in contacts]
            for diag in product(*choices):
                for i,x in zip(contacts,diag):raw[i]=x
                d=tuple(raw);D=det(d,weights)
                if D<=0 or any(det(d[:i],weights[:i-1])<=0 for i in range(1,L)):continue
                if all(det(d[:i],weights[:max(i-1,0)])*det(d[i+1:],weights[i+1:])>=D for i in range(L)):out.add(d)
    return out

def independent_box(weights,positive=False):
    """Independent exact enumeration using the known weighted coordinate caps."""
    L=len(weights)+1
    caps=[int(positive)+sum(prod(weights[j:i]) for j in range(i))+sum(prod(weights[i:j]) for j in range(i+1,L)) for i in range(L)]
    out=set()
    def rec(d,p,q):
        i=len(d)
        if i==L-1:
            x,r=divmod(weights[-1]*p,q)
            if positive:x+=1
            if not positive and r:return
            if not 1<=x<=caps[i]:return
            e=d+(x,);D=x*q-weights[-1]*p
            if positive and any(D>det(e[:j],weights[:max(j-1,0)])*det(e[j+1:],weights[j+1:]) for j in range(L)):return
            out.add(e);return
        b=weights[i-1] if i else 0
        for x in range(max(1,b*p//q+1),caps[i]+1):rec(d+(x,),q,x*q-b*p)
    rec((),0,1)
    return out

if __name__=='__main__':
    for L,weights in [(2,range(1,7)),(3,range(1,5)),(4,range(1,4)),(5,range(1,3))]:
        n=0
        for w in product(weights,repeat=L-1):
            a=singular(w);b=pd_minimal(w);assert a and b
            assert a==independent_box(w) and b==independent_box(w,True),(w,len(a),len(b))
            c,d=max(map(sum,a)),max(map(sum,b))
            assert c==conjectured(w) and d==c+1,(w,c,d,conjectured(w))
            n+=len(a)+len(b)
        print('L',L,'all exact words vs box PASS',n,flush=True)
    for w in [(2,)*5,(2,)*6,(1,3,2,1,3,2),(3,1,3,1,3,1),(4,1,2,1,5,1)]:
        a=singular(w);b=pd_minimal(w);c=max(map(sum,a));d=max(map(sum,b))
        print('w',w,'singular count/max',len(a),c,'minimal-PD count/max',len(b),d,flush=True)
        assert c==conjectured(w) and d==c+1
    print('all diagnostics PASS')
