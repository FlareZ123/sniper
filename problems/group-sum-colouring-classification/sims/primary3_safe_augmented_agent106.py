"""Exact polynomial-rank proof for the C3-primary transfer with gcd(a,210)=1.
Uses the four base cap profiles and formal bilinear join of Agent70.
The final system includes zero constraints for each unsafe triple child.
The modular sample selects columns only; exact integer evaluations certify
all support/equality assertions and the rank witness then works generically.
"""
from math import gcd,isqrt
import primary3_cap_interpolation_agent70 as m

P=m.P
A=m.SAMPLE
LIMIT=20

def smooth(n):
    n=abs(n)
    if n==0:return True
    while (d:=gcd(n,210))!=1:n//=d
    return n==1

def bad(k):return k[1]=='f' and not smooth(k[2])

def rawcols(a,p,reps=None):
    v=m.profiles(a,p)
    if reps is None:
        reps=[r for L in range(1,5) for r in m.recipes(L)
              if all(k[1]!='f' or abs(k[2])<=LIMIT for k in v(r))]
    out=[]
    for r in reps:
        # Every proper nontriple child is a base or a pair. This needs
        # exact support checking, including children omitted from the basis.
        for t in m.subs(r)[1:]:
            if not (isinstance(t,tuple) and len(m.subs(t))==5):
                assert not any(bad(k) for k in v(t)),(a,r,t)
        w={('out',*k):x for k,x in m.independent(v(r)).items()}
        # Only a four-leaf base+triple shape has an unsafe child.  Fix
        # the outer base c: the coefficient-weighted triple profile
        # must have zero entries on every unsafe spike row.
        if isinstance(r,tuple) and isinstance(r[0],int) and len(m.subs(r[1]))==5:
            c,b=r
            for k,x in m.independent(v(b)).items():
                if bad(k):w['safe',c,*k]=x
        out.append((r,w))
    return out

def verify():
    m.enumerate_terms()
    assert all(P%d for d in range(2,isqrt(P)+1))
    cols=rawcols(A,P)
    B={};reps=[]
    for r,w in cols:
        w=w.copy()
        while w:
            k=min(w)
            if k not in B:break
            c=w[k]
            for j,x in B[k].items():
                z=(w.get(j,0)-c*x)%P
                if z:w[j]=z
                else:w.pop(j,None)
        if w:
            k=min(w);c=pow(w[k],-1,P)
            B[k]={j:x*c%P for j,x in w.items()};reps.append(r)
    assert len(cols)==181 and len(reps)==149
    sel=[w for r,w in cols if r in set(reps)]
    keys=set().union(*(set(w) for w in sel));classes={};rowmap={}
    for k in sorted(keys):
        sig=tuple(w.get(k,0) for w in sel)
        assert any(sig)
        rowmap[k]=classes.setdefault(sig,k)
    assert len(classes)==len(reps)==149
    tar={('out',*k):x for k,x in m.independent(m.target(None)).items()}
    assert set(tar)<=keys
    assert all(tar.get(k,0)==tar.get(rep,0) for k,rep in rowmap.items())
    D=max((3*m.size(r)-1)//2 for r in reps)
    count=0;badrows=set();child_indices=set();actual=set()
    for a in range(D+1):
        for r,w in rawcols(a,None,reps):
            assert set(w)<=keys,(a,r,set(w)-keys)
            assert all(w.get(k,0)==w.get(rep,0) for k,rep in rowmap.items()),(a,r)
            actual|=set(w);count+=1
        # Collect the safe-child supports separately for reporting.
        v=m.profiles(a,None)
        for r in reps:
            for t in m.subs(r)[1:]:
                if not (isinstance(t,tuple) and len(m.subs(t))==5):
                    child_indices|={k[2] for k in v(t) if k[1]=='f' and k[2]}
            badrows|={k for k in keys if k[0]=='safe'}
    assert actual==keys
    print('candidate columns',len(cols),'rank',len(reps),'rows',len(keys),'classes',len(classes),'child safety rows',len(badrows))
    print('max physical cap order',max(map(m.size,reps)),'degree',D,'child indices',sorted(child_indices))
    print('PASS',count,'exact row-identity/support checks; target includes all child safety constraints')

if __name__=='__main__':verify()
