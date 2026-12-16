"""Symbolic independent review and wider elementary-3 prime complement.
Requires SymPy, Python 3, C++17 and the two A70 elementary3 files.
No sampling-based inference: all row identities are exact polynomials in a,b.
"""
from math import gcd,isqrt
from sympy.polys.rings import ring
from sympy import ZZ
import elementary3_cap_interpolation_agent70 as m
P=m.P;A=m.SAMPLE

def smooth(n):
    n=abs(n)
    if n==0:return True
    while (d:=gcd(n,210))!=1:n//=d
    return n==1

def bad(k):return k[1]=='f' and not smooth(k[2])

def cols(a,b,p,reps=None,aug=True):
    v=m.profiles(a,b,p);limit=20 if aug else 18
    if reps is None:
        reps=[r for L in range(1,5) for r in m.recipes(L)
              if all(k[1]!='f' or abs(k[2])<=limit for k in v(r))]
    out=[]
    for r in reps:
        if aug:
            # Exact safety for every base/pair proper child.
            for t in m.subs(r)[1:]:
                if not (isinstance(t,tuple) and len(m.subs(t))==5):
                    assert not any(bad(k) for k in v(t)),(a,b,r,t)
        else:
            for t in m.subs(r):
                for k in v(t):
                    if k[1]=='f' and k[2]:
                        j=abs(k[2])
                        while gcd(j,30030)>1:j//=gcd(j,30030)
                        assert j==1
        w={('out',*k):x for k,x in m.independent(v(r)).items()}
        if aug and isinstance(r,tuple) and isinstance(r[0],int) and len(m.subs(r[1]))==5:
            c,t=r
            for k,x in m.independent(v(t)).items():
                if bad(k):w['safe',c,*k]=x
        out.append((r,w))
    return out

def basis(cols,p):
    B={};reps=[]
    for r,w in cols:
        w=w.copy()
        while w:
            k=min(w)
            if k not in B:
                c=pow(w[k],-1,p);B[k]={j:x*c%p for j,x in w.items()};reps.append(r);break
            c=w[k]
            for j,x in B[k].items():
                z=(w.get(j,0)-c*x)%p
                if z:w[j]=z
                else:w.pop(j,None)
    return reps

def verify(aug):
    sample=cols(A,9,P,aug=aug);reps=basis(sample,P);wanted=152 if aug else 122
    assert len(sample)==(181 if aug else 122) and len(reps)==wanted
    selected=[w for r,w in sample if r in set(reps)]
    keys=set().union(*(set(w) for w in selected));classes={};rowmap={}
    for k in sorted(keys):
        sig=tuple(w.get(k,0) for w in selected);assert any(sig)
        rowmap[k]=classes.setdefault(sig,k)
    assert len(classes)==wanted and len(keys)==(244 if aug else 192)
    tar={('out',*k):x for k,x in m.independent(m.target(None)).items()}
    assert set(tar)<=keys and all(tar.get(k,0)==tar.get(rep,0)for k,rep in rowmap.items())
    R,a,b=ring('a,b',ZZ);D=max((3*m.size(r)-1)//2 for r in reps)
    actual=set();count=0
    for r,w in cols(a,b,None,reps,aug):
        assert set(w)<=keys and all(w.get(k,0)==w.get(rep,0)for k,rep in rowmap.items()),r
        assert all(max(x.degrees())<=D for x in w.values())
        actual|=set(w);count+=1
    assert actual==keys and count==wanted
    print('PASS exact bivariate', 'augmented' if aug else 'A70 review',count,'columns',len(keys),'rows',len(classes),'classes; D',D,'max cap',max(map(m.size,reps)),flush=True)
    expected={1:[4,5,7,8,9,10,11,12],3:[2,3,4,6,7,8,11,12],9:[1,2,4,5,7,8,11,12]} if aug else {1:[2,4,6,7,9,10,12],3:[2,3,4,5,10,11,12],9:[1,4,5,6,8,10,12]}
    assert pow(3,3,13)==1 and 3!=1
    for bb,good in expected.items():
        actual=[aa for aa in range(1,13)if len(basis(cols(aa,bb,13,reps,aug),13))==wanted]
        assert actual==good,(bb,actual,good)
        print('b mod 13',bb,'full-rank a residues',good,flush=True)
    assert 4 in set.intersection(*(set(g)for g in expected.values()))
    # Independent modular certificate, unnecessary for the theorem but checks
    # the same exact matrix in a different characteristic at every 3^r residue.
    p=1093;assert all(p%d for d in range(2,isqrt(p)+1)) and pow(3,7,p)==1
    assert all(len(basis(cols(A,pow(3,j,p),p,reps,aug),p))==wanted for j in range(7))
    print('PASS all elementary ranks, mod 13 and 1093',flush=True)

if __name__=='__main__':
    m.enumerate_terms();assert all(P%d for d in range(2,isqrt(P)+1))
    verify(False);verify(True)
