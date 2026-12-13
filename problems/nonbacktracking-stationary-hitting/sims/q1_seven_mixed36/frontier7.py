"""Seven-spoke d=14..16 replay with exact saturated-row and length gates.
Uses existing q1_seven_mixed36 boundary/star/cover/shorting implementation.
Every added rejection is based on rational necessary conditions.
"""
from fractions import Fraction as F
from math import gcd
from collections import Counter, defaultdict
from boundary import boundary, inv, h, phi
from stars import Problem, caps_filter
from pairfilter import filterpairs
from structcover_fast import search
from cubiccover import cover, shapes
from deepedges import DeepGate
from structgate import matrix
from layer3 import solve
from refine import cubic_g

def label_assignments(P, g, types):
    """Restore all possible common cubic signatures after label-forgetting cover."""
    assert P.b == (3,)*7 and not any(map(sum,P.w))
    k=len(g);by=defaultdict(list)
    for t in types:by[t[:2]].append(t)
    ns=[[] for _ in g]
    for i in range(7):
        z,w=[j for j,(r,n) in enumerate(g) if n[i]]
        assert g[z][1][i]==g[w][1][i]==1
        ns[z].append(w);ns[w].append(z)
    opts=[]
    for z,(r,n) in enumerate(g):
        o=set()
        for t in by[r,n]:
            es={t[2][i] for i,v in enumerate(n) if v}
            assert len(es)==1
            e=next(iter(es));s,f=t[3]
            if any(g[w][0]!=s for w in ns[z]):continue
            g0,g1=cubic_g(P.d,r,e,s,f)
            o.add((e,s,f,t[5][0],t[5][1],g0,g1))
        opts.append(sorted(o))
    step=P.d//gcd(P.d,7)
    vals=[None]*k;out=set()
    def walk(left,lo,hi):
        if hi<=0 or lo>hi:return
        if P.M is not None and not any(lo<=F(1,m)<=hi for m in P.M):return
        if lo>0:
            first=((1/hi).__ceil__()+step-1)//step*step
            if first>(1/lo).__floor__():return
        if not left:
            out.add((tuple(v[0] for v in vals),tuple(v[5] for v in vals),tuple(v[6] for v in vals),lo,hi));return
        z=min(left,key=lambda j:(-sum(vals[w] is not None for w in ns[j]),len(opts[j]),j))
        for v in opts[z]:
            e,s,f,a,b,*_=v
            if any(vals[w] is not None and (vals[w][0]!=f or vals[w][1]!=g[z][0] or vals[w][2]!=e) for w in ns[z]):continue
            vals[z]=v;walk(tuple(w for w in left if w!=z),max(lo,a),min(hi,b));vals[z]=None
    walk(tuple(range(k)),F(0),P.ehi)
    return sorted(out)

def length_bounds(r,s,k):
    if r!=s:return k,k
    return (2*k if k>1 else 1),2*k

def candidates(P,g,chosen,rem,labels,leaf=False,enum_limit=128):
    """Return (assignment, possible integer m set or None) for each valid label choice.
    None is a deliberately optimistic unbounded/large interval, not a proof.
    All complete retained rows obey H*Gzz-sum c*Gww-1+sum 1/bw-eps*sum ell=0.
    """
    step=P.d//gcd(P.d,7)
    adj=[[] for _ in g]
    for z,w,k in chosen:adj[z].append((w,k));adj[w].append((z,k))
    extra=sum(length_bounds(g[z][0],g[w][0],k)[0] for z,w,k in chosen)
    out=[]
    for ass in labels:
        es,g0,g1,lo,hi=ass
        length=P.base+extra+sum((e-1)*sum(n) for e,(r,n) in zip(es,g))+(sum(rem) if leaf else (sum(rem)+1)//2)
        hi=min(hi,F(7,P.d*length))
        if hi<=0 or lo>hi:continue
        M=set(P.M) if P.M is not None else None
        fail=False
        for z,(r,n) in enumerate(g):
            if rem[z]:continue
            H=F(0);C=F(-1);S=F(0);ell0=ell1=es[z]*sum(n)
            for i,k in enumerate(n):
                if not k:continue
                w=k*h(r,P.b[i]);H+=w
                C-=w*P.g[i][0];S+=w*P.R[i];C+=F(k,P.b[i])
            for w,k in adj[z]:
                s=g[w][0];v=k*h(r,s);H+=v
                C-=v*g0[w];S+=v*g1[w];C+=F(k,s)
                a,b=length_bounds(r,s,k);ell0+=a;ell1+=b
            C+=H*g0[z];S-=H*g1[z]
            if C==0:
                if S.denominator!=1 or not ell0<=S<=ell1:fail=True;break
                continue
            possible=set()
            for ell in range(ell0,ell1+1):
                m=(ell-S)/C
                if m.denominator==1 and m>0 and int(m)%step==0 and lo<=1/m<=hi:possible.add(int(m))
            M=possible if M is None else M&possible
            if not M:fail=True;break
        if fail:continue
        first=((1/hi).__ceil__()+step-1)//step*step
        last=(1/lo).__floor__() if lo>0 else None
        if last is not None and first>last:continue
        if M is None and last is not None and (last-first)//step+1<=enum_limit:
            M=set(range(first,last+1,step))
        if M is not None:
            M={m for m in M if m>=first and (last is None or m<=last) and all(0<g0[z]-g1[z]/m and (1-F(14,P.d)+F(7,m))*(g0[z]-g1[z]/m)<=phi(r)-phi(P.d) for z,(r,n) in enumerate(g))}
            if not M:continue
        out.append((ass,M))
    return out

def exact_leaf(P,g,ed,rem,opts):
    """Exact shorted covariance PSD tests at finite m candidates.
    Leaves without a small finite m set are conservatively retained.
    """
    if not opts:return False
    if any(M is None for ass,M in opts):return True
    A,rr=matrix(P,g,ed);assert rr==rem
    Q=inv(A);N=len(Q)
    for (es,g0,g1,lo,hi),M in opts:
        for m in sorted(M):
            ep=F(1,m);v=[P.g[i][0]-P.R[i]*ep for i in range(7)]+[a-b*ep for a,b in zip(g0,g1)]
            diag=[v[i]-Q[i][i] for i in range(N)]
            if min(diag)<0:continue
            def pair(i,j,r,s,labels):
                R=1/h(r,s);qr=Q[i][i]+Q[j][j]-2*Q[i][j]
                for ell in labels:
                    t=R*(1-R-ep*ell)
                    u=(v[i]+v[j]-t)/2-Q[i][j]
                    if qr<=t and u*u<=diag[i]*diag[j]:return True
                return False
            if any(not pair(i,z+7,P.b[i],r,(es[z],)) for z,(r,n) in enumerate(g) for i,k in enumerate(n) if k):continue
            if any(not pair(z+7,w+7,g[z][0],g[w][0],range(length_bounds(g[z][0],g[w][0],k)[0]//k,length_bounds(g[z][0],g[w][0],k)[1]//k+1)) for z,w,k in ed):continue
            if not any(rem) and any(diag):continue
            return True
    return False

class SatDeepGate(DeepGate):
    def __init__(self,P,g,types):
        super().__init__(P,g);self.labels=label_assignments(P,g,types)
    def capgate(self,chosen,rem,available):
        if not self.labels or (0 in rem and not candidates(self.P,self.g,chosen,rem,self.labels)):
            self.stats['saturated_arithmetic']+=1;return False
        return super().capgate(chosen,rem,available)

def deep_new(P,gs,types,independent):
    rem=[];ct=Counter();bad=Counter()
    for j,g in enumerate(gs):
        D=SatDeepGate(P,g,types) if independent else DeepGate(P,g)
        oo,st=D.search();ct+=st
        for e in oo:
            A,r=matrix(P,g,e)
            if independent:
                opts=candidates(P,g,e,r,D.labels,leaf=True)
                if not exact_leaf(P,g,e,r,opts):bad['sat_or_psd']+=1;continue
            if any(r):rem.append((g,e));bad['open']+=1;continue
            Q=inv(A);ep=[(P.g[i][0]-Q[i][i])/P.R[i] for i in range(7)]
            if len(set(ep))!=1 or ep[0]<=0 or (1/ep[0]).denominator!=1 or (F(7,P.d)/ep[0]).denominator!=1:bad['bad_exact']+=1
            else:rem.append((g,e));bad['unresolved']+=1
        if j%25==0 or j+1==len(gs):print('DEEP7',P.d,j+1,len(gs),dict(ct),dict(bad),flush=True)
    return rem,ct,bad

def replay(d):
    res=boundary(d);counts=Counter();unresolved=[]
    for i,x in enumerate(res):
        P=Problem(d,*x);ts,_=P.types();cap=caps_filter(P,ts)
        counts['star']+=bool(cap)
        types=filterpairs(P,cap) if cap else []
        counts['pair']+=bool(types)
        if not types:continue
        independent=P.b==(3,)*7 and not any(map(sum,P.w))
        gs,sc=(cover if independent else search)(P,types)
        counts['covers']+=len(gs)
        rem,ct,bad=deep_new(P,gs,types,independent)
        print('FRONTIER7',d,i,len(types),len(gs),dict(sc),dict(ct),dict(bad),flush=True)
        supported=[];other=[]
        for g,e in rem:
            _,rr=matrix(P,g,e)
            if independent and any(rr) and all(t<=1 for t in rr) and all(r==3 for r,n in g):supported.append((g,e))
            else:other.append((g,e))
        if supported:
            left,lc=solve(P,supported);counts['layer3_states']+=lc['partial_states'];counts['layer3_leaves']+=lc['leaf']
            if left:other.extend(('layer3',supported[j],ps,rs,ex,rr) for j,ps,rs,ex,rr in left)
        if other:
            for q in other:print('RESIDUAL',d,i,repr(q),flush=True)
            unresolved.append((i,x,other))
    print('FRONTIER7 TOTAL',d,len(res),dict(counts),'unresolved',len(unresolved),flush=True)
    return unresolved

if __name__=='__main__':
    import sys
    assert [len(shapes(i)) for i in range(1,8)]==[1,2,5,12,33,103,333]
    for d in map(int,sys.argv[1:] or (16,15,14)):replay(d)
