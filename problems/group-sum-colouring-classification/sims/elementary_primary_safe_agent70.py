"""Augmented child-safety certificate for elementary primary p=2 or p=3.
Requires sibling elementary{2,3}_cap_interpolation_agent70 modules.
Usage: python3 elementary_primary_safe_agent70.py 2   (or 3)
"""
import sys
from math import gcd,isqrt
from collections import defaultdict
q=int(sys.argv[1])
assert q in (2,3)
if q==2:import elementary2_cap_interpolation_agent70 as m
else:import elementary3_cap_interpolation_agent70 as m
P=m.P;A=m.SAMPLE;B=q*q;LIMIT=20
def smooth(n):
    n=abs(n)
    if n==0:return True
    while (d:=gcd(n,210))!=1:n//=d
    return n==1
def bad(k):return k[1]=='f'and not smooth(k[2])
def rawcols(a,b,p,reps=None):
    v=m.profiles(a,b,p)
    if reps is None:reps=[r for L in range(1,5)for r in m.recipes(L)if all(k[1]!='f'or abs(k[2])<=LIMIT for k in v(r))]
    out=[]
    for r in reps:
        for t in m.subs(r)[1:]:
            if not (isinstance(t,tuple)and len(m.subs(t))==5):assert not any(bad(k)for k in v(t)),(a,b,r,t)
        w={('out',*k):x for k,x in m.independent(v(r)).items()}
        if isinstance(r,tuple)and isinstance(r[0],int)and len(m.subs(r[1]))==5:
            x,y=r
            for k,z in m.independent(v(y)).items():
                if bad(k):w['safe',x,*k]=z
        out.append((r,w))
    return out
class Span:
    def __init__(self,p):self.B={};self.reps=[];self.p=p
    def reduce(self,v):
        v=v.copy()
        while v:
            k=min(v)
            if k not in self.B:break
            a=v[k]
            for j,x in self.B[k].items():
                y=(v.get(j,0)-a*x)%self.p
                if y:v[j]=y
                elif j in v:del v[j]
        return v
    def add(self,v,rep):
        w=self.reduce(v)
        if not w:return False
        k=min(w);c=pow(w[k],-1,self.p)
        self.B[k]={j:x*c%self.p for j,x in w.items()};self.reps.append(rep);return True
def verify():
    m.enumerate_terms()
    assert all(P%d for d in range(2,isqrt(P)+1))
    cols=rawcols(A,B,P);s=Span(P)
    for r,w in cols:s.add(w,r)
    reps=s.reps;sel=[w for r,w in cols if r in set(reps)]
    keys=set().union(*(set(w)for w in sel))
    classes={};rowmap={}
    for k in sorted(keys):
        sig=tuple(w.get(k,0)for w in sel);assert any(sig)
        rowmap[k]=classes.setdefault(sig,k)
    exp={2:(117,170,24,258453),3:(152,244,28,335768)}[q]
    rank,nkeys,nsafe,ntests=exp
    assert len(cols)==181 and len(classes)==len(reps)==rank and len(keys)==nkeys
    assert sum(k[0]=='safe'for k in keys)==nsafe
    tar={('out',*k):x for k,x in m.independent(m.target(None)).items()}
    assert set(tar)<=keys and all(tar.get(k,0)==tar.get(rep,0)for k,rep in rowmap.items())
    D=max((3*m.size(r)-1)//2 for r in reps)
    assert D==46 and max(map(m.size,reps))==31
    count=0;actual=set()
    for b in range(D+1):
        for a in range(D+1):
            for r,w in rawcols(a,b,None,reps):
                assert set(w)<=keys,(a,b,r,set(w)-keys)
                assert all(w.get(k,0)==w.get(rep,0)for k,rep in rowmap.items()),(a,b,r)
                actual.update(w);count+=1
    assert actual==keys and count==ntests
    print('PASS q',q,'rank',rank,'rows',nkeys,'safety',nsafe,'exact checks',count,flush=True)
    p=7 if q==2 else 13
    expected={1:[2,3],2:[3,5],4:[4,5]} if q==2 else {1:[4,5,7,8,9,10,11,12],3:[2,3,4,6,7,8,11,12],9:[1,2,4,5,7,8,11,12]}
    assert q**3%p==1
    for b,good in expected.items():
        actual=[]
        for a in range(1,p):
            s=Span(p)
            for r,w in rawcols(a,b,p,reps):s.add(w,r)
            if len(s.B)==rank:actual.append(a)
        assert actual==good and good
        print('b mod',p,b,'full-rank a residues',good,flush=True)
    if q==2:
        assert 2**5%31==1
        for b in (1,2,4,8,16):
            s=Span(31)
            for r,w in rawcols(3,b,31,reps):s.add(w,r)
            assert len(s.B)==rank
        print('PASS absolute rank-uniform a=3 mod 31 for all b=2^r',flush=True)
    print('PASS every elementary rank specialization has nonzero determinant polynomial in a')

if __name__=='__main__':verify()
