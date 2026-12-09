"""Exact rational-function certificate: H=A x C3, gcd(|A|,6)=1.
Requires SymPy, C++17 and the original A70 cyclic profile source.
Runtime several minutes with pure-Python SymPy. All identities are over ZZ[a].
"""
from collections import defaultdict
from fractions import Fraction
from math import gcd,isqrt
from pathlib import Path
from time import monotonic
import subprocess,tempfile
from sympy.polys.rings import ring
from sympy import ZZ
import primary3_cap_interpolation_agent70 as m
P=m.P;A=m.SAMPLE
R,a=ring('a',ZZ);zero=R.zero;one=R.one

def smooth(n):
    n=abs(Fraction(n).numerator)
    if n==0:return True
    while (d:=gcd(n,6))!=1:n//=d
    return n==1

def bad(k):
    if k[1]!='f':return False
    assert smooth(Fraction(k[2]).denominator)
    return not smooth(k[2])

def extra_terms():
    m.enumerate_terms()
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'cap')
        src=Path(__file__).with_name('primary3_extra_caps_agent106.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        lines=subprocess.check_output([exe],text=True).splitlines()
    for l in lines:
        if l.startswith('CAP'):
            assert int(l.split()[1])+4==len(m.TERMS);m.TERMS.append([])
        else:m.TERMS[-1].append(tuple(map(int,l.split())))
    assert len(m.TERMS)==6

def attach(W):
    # A70's attachment rule, with slopes in Z[1/6] instead of just Z.
    out=defaultdict(int)
    for i,(u,e) in enumerate(m.T):
        b=(u-e)%3;s0=s1=0
        for (k,c,d,ee,bb),v in W.items():
            if ee!=e:continue
            if k==0:s0+=a*v
            elif k==1:
                if d:s0+=v
                else:s1+=a*v
            else:s1+=v
            if bb!=b:continue
            if k==0:out[i,'g',0]-=v;out[i,'z',0]-=v
            elif k==1:
                if c==d:out[i,'z',0]-=v
                else:
                    j=Fraction(2*d,d-c);assert smooth(j.denominator)
                    out[i,'f',j]-=v;out[i,'v',0]-=v
            else:out[i,'v',0]-=v
        out[i,'g',0]+=s0;out[i,'z',0]+=s0;out[i,'f',0]+=s1;out[i,'v',0]+=s1
    return m.clamp(out,None)

def norm(w):
    if not w:return w
    vals=sorted(w.values(),key=lambda x:x.degree());d=vals[0]
    for q in vals[1:]:
        if d==one:break
        d=d.gcd(q)
    if d!=one:w={k:x.exquo(d) for k,x in w.items()}
    if w[min(w)].LC<0:w={k:-x for k,x in w.items()}
    return w

def ev(x):return sum(int(c)%P*pow(A,t[0],P)for t,c in x.items())%P

def key(k):return (not bad(k),k)

def verify():
    assert all(P%d for d in range(2,isqrt(P)+1));extra_terms()
    # B stores formal UNSAFE raw combinations, not actual attachment profiles.
    # S stores exact SAFE virtual profiles, with a bound on physical leaf count.
    B={};S=[];t0=monotonic();nred=0
    def add(w,l):
        nonlocal nred
        w=norm({k:R(x)for k,x in m.independent(w).items()})
        while w:
            ks=[k for k in w if bad(k)]
            if not ks:
                S.append((m.clamp(w.copy(),None),l));return
            k=min(ks)
            if k not in B:B[k]=w;return
            c=w[k];d=B[k][k];g=c.gcd(d);c=c.exquo(g);d=d.exquo(g)
            w={j:x*d for j,x in w.items()}
            for j,x in B[k].items():
                z=w.get(j,zero)-c*x
                if z:w[j]=z
                else:w.pop(j,None)
            w=norm(w);nred+=1
    for W in m.load(a,None):
        w=attach(W);assert not any(bad(k) for k in w);add(w,1)
    assert len(S)==6 and not B
    for l in (2,3):
        ss=S.copy();n=0
        for i,(w,lev) in enumerate(ss):
            for j,(w2,lev2) in enumerate(ss[i:],i):
                if lev+lev2!=l:continue
                n+=1;add(m.join(w,w2,a,None),l)
        assert (n,len(B),len(S))==((21,13,14)if l==2 else(48,41,34))
        assert all(not any(bad(k)for k in w)for w,_ in S)
        print('exact safe level',l,'joins',n,'bad pivots',len(B),'safe',len(S),'degree',max(x.degree()for w,_ in S for x in w.values()),'sec',round(monotonic()-t0,1),flush=True)
    assert nred==920
    raw=[m.independent(w)for w,l in S]+list(B.values());n=0
    for i,(w,l) in enumerate(S):
        for w2,l2 in S[i:]:
            if l+l2!=4:continue
            raw.append(m.independent(m.join(w,w2,a,None)));n+=1
    assert n==156 and len(raw)==231
    # Discard ALL columns with a fractional output coordinate. Fractional
    # safe child indices remain legitimate: their denominators are units.
    raw=[w for w in raw if not any(k[1]=='f'and Fraction(k[2]).denominator!=1 for k in w)]
    assert len(raw)==186
    B={};sel=[];vals=[]
    for col,w in enumerate(raw):
        v={k:z for k,x in w.items()if (z:=ev(x))};vals.append(v);v=v.copy()
        while v:
            k=min(v,key=key)
            if k not in B:
                t=pow(v[k],-1,P);B[k]={j:x*t%P for j,x in v.items()};sel.append(col);break
            c=v[k]
            for j,x in B[k].items():
                z=(v.get(j,0)-c*x)%P
                if z:v[j]=z
                else:v.pop(j,None)
    assert len(sel)==159
    raw=[raw[j]for j in sel];vals=[vals[j]for j in sel]
    keys=set().union(*(set(w)for w in raw));assert keys==set().union(*(set(w)for w in vals)) and len(keys)==214
    cls=defaultdict(list)
    for k in sorted(keys,key=key):cls[tuple(w.get(k,0)for w in vals)].append(k)
    assert len(cls)==160
    for ks in cls.values():
        for k in ks[1:]:assert all(w.get(k,zero)==w.get(ks[0],zero)for w in raw),(k,ks[0])
    tar=m.independent(m.target(None));assert set(tar)<=keys
    assert all(tar.get(k,0)==tar.get(ks[0],0)for ks in cls.values()for k in ks)
    # Exact additional row relation, obtained from the five-row subsystem.
    p=612*a*a-420*a-680
    rel={(0,'f',22):p,(0,'f',23):2187*a**4-10773*a**3+19359*a*a-14715*a+3822,
         (0,'f',26):-1458*a*a+1854*a+372,(1,'f',20):1458*a**4-6804*a**3+12150*a*a-10836*a+4464,
         (4,'f',22):-p}
    reps={ks[0]for ks in cls.values()};assert set(rel)<=reps and len(rel)==5 and all(rel.values())
    assert all(not tar.get(k,0)for k in rel)
    for w in raw:assert not sum((c*w.get(k,zero)for k,c in rel.items()),zero)
    print('PASS 159 independent columns, 214 exact rows, 160 equality classes, exact five-row relation; generic rank 159 contains target; max cap 39',flush=True)

if __name__=='__main__':verify()
