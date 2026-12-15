#!/usr/bin/env python3
"""Exact finite and periodic block certificate for the n18, t10/t11 count comparison.
All arithmetic deciding a mathematical claim is rational/integer.
"""
import re,sys,math
from dataclasses import dataclass
from fractions import Fraction as F
@dataclass
class Witness:
    base:int
    period:int
    growth:F
    residues:list
    tag:str
    def at(self,m):
        assert m>=self.base
        q,r=divmod(m-self.base,self.period)
        return self.residues[r]*self.growth**q
def parse(path,sgn,t):
    s=open(path).read()
    p=re.search(r"PARAM n=(\d+) t=(\d+) L=(\d+) G=(\d+) sign=(-?\d+) CAP=(\d+) D=(\d+)",s)
    assert p and int(p[1])==18 and int(p[2])==t and int(p[5])==sgn
    cap,D=map(int,(p[6],p[7]));assert cap>0 and D>0
    pre={int(h):int(v) for h,v in re.findall(r"^PREFIX h=(\d+) E=(\d+)$",s,re.M)}
    steps={int(h):(F(int(p),int(q)),int(d)) for h,p,q,d in re.findall(r"^STEP h=(\d+) rate=(\d+)/(\d+) divisor=(\d+)",s,re.M)}
    assert pre[0]==cap*cap*(19-t)*19**(t-1)
    scale=[F(1,cap*cap)]
    for h in range(max(steps,default=-1)+1):
        assert h in steps
        r,d=steps[h];assert r>0 and d>0
        scale.append(scale[-1]*F(d,D))
    direct={t+h:scale[h]*v for h,v in pre.items() if h<len(scale)}
    assert all(v>0 for v in direct.values())
    w=[Witness(t+h,1,steps[h][0],[direct[t+h]],f"{path}:h{h}") for h in pre if h in steps]
    for aa,bb,p,q in re.findall(r"^BLOCK a=(\d+) b=(\d+) ratio=(\d+)/(\d+)$",s,re.M):
        a,b=map(int,(aa,bb));rr=F(int(p),int(q));assert 0<=a<b<len(scale) and rr>0 and a in pre
        k=b-a;C=scale[b]/scale[a]*rr
        vals=[]
        for r in range(k):
            options=[]
            if t+a+r in direct:options.append(direct[t+a+r])
            if a in steps:options.append(direct[t+a]*steps[a][0]**r)
            assert options,"missing periodic residue"
            vals.append((max if sgn==1 else min)(options))
        w.append(Witness(t+a,k,C,vals,f"{path}:block{a}-{b}"))
    assert w
    return direct,w
def bound(d,w,m,lower):
    vals=[a.at(m) for a in w if a.base<=m]
    if m in d:vals.append(d[m])
    assert vals
    return (max if lower else min)(vals)
def tail(l,u,limit=700):
    period=math.lcm(l.period,u.period);p=l.growth**(period//l.period);q=u.growth**(period//u.period)
    if p<q:return None
    start=max(24,l.base,u.base)
    if start>limit:return None
    M=start
    for m in range(start,start+period):
        a,b=l.at(m),u.at(m)
        if a>b:continue
        if p==q:return None
        hi=max(0,(limit+period-1-m)//period)
        if a*p**hi<=b*q**hi:return None
        lo=0
        while hi-lo>1:
            j=(lo+hi)//2
            if a*p**j>b*q**j:hi=j
            else:lo=j
        M=max(M,m+period*hi-period+1)
        if M>limit:return None
    return M
def main():
    assert len(sys.argv)==3,"usage: check_overlap_blocks132.py lower.log upper.log"
    dl,wl=parse(sys.argv[1],1,10);du,wu=parse(sys.argv[2],-1,11)
    print("witness counts",len(wl),len(wu))
    def approx(w):return math.exp((math.log(w.growth.numerator)-math.log(w.growth.denominator))/w.period)
    lbest=max(wl,key=approx);ubest=min(wu,key=approx)
    print("diagnostic growth",lbest.tag,approx(lbest),ubest.tag,approx(ubest))
    for m in range(24,min(45,max(max(dl),max(du)))+1):print("finite",m,"ratio",float(bound(dl,wl,m,True)/bound(du,wu,m,False)))
    best=None
    for l in wl:
        for u in wu:
            M=tail(l,u,700 if best is None else best[0])
            if M is not None and (best is None or M<best[0]):best=(M,l,u)
    if best is None:print("INCONCLUSIVE: no separated permanent block pair through 700");return
    M,l,u=best
    period=math.lcm(l.period,u.period)
    print("PERMANENT",M,l.tag,u.tag,"period",period)
    print("exact lower block",l.growth,"exact upper block",u.growth)
    assert all(l.at(m)>u.at(m) for m in range(M,M+period))
    assert l.growth**(period//l.period)>=u.growth**(period//u.period)
    gaps=[m for m in range(24,M) if bound(dl,wl,m,True)<=bound(du,wu,m,False)]
    print("finite gaps",gaps)
    if not gaps:print("ALL LENGTHS >=24 STRICT; combine established short containment")
    else:print("PARTIAL: permanent tail proved, listed finite bridge gaps remain")
if __name__=="__main__":main()
