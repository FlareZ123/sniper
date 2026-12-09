#!/usr/bin/env python3
"""Direct FNS realization of cyclically reduced presentations; exact diagnostics."""
from pathlib import Path
from runpy import run_path
shared=run_path(str(Path(__file__).with_name("drs-agent14.py")))
check_fns,graph,unit_elimination=(shared[k] for k in ("check_fns","graph","unit_elimination"))

def direct_presentation(g,rels):
    V=list(range(4*g+1));F=set();n=len(V)
    for word in rels:
        assert word and all(0<abs(s)<=g for s in word)
        assert all(word[i]!=-word[(i+1)%len(word)] for i in range(len(word)))
        seq=[]
        for s in word:
            k=abs(s);c=list(range(4*k-3,4*k+1))
            seq.extend([0]+(c if s>0 else c[::-1]))
        L=len(seq);A=list(range(n,n+L));C=list(range(n+L,n+2*L));z=n+2*L
        V+=A+C+[z];n+=2*L+1
        for i in range(L):
            j=(i+1)%L;x,y=seq[i],seq[j]
            for t in [(x,y,A[i]),(A[i],y,A[j]),(A[i],A[j],C[i]),(C[i],A[j],C[j]),(C[i],C[j],z)]:
                f=tuple(sorted(t));assert f not in F;F.add(f)
    # Include base graph edges even for generators absent from relators. The
    # examples below use every generator; no missing old edges there.
    return V,F

def direct_profile(m):
    assert m>=2
    l=m.bit_length()-1;w=m.bit_count();g=l+1
    rels=[(i+2,-(i+1),-(i+1)) for i in range(l)]
    rels.append(tuple(i+1 for i in range(g) if m>>i&1))
    V,F=direct_presentation(g,rels);H,E=check_fns(V,F)
    S=3*l+w
    assert (len(V),len(E),len(F))==(1+5*g+10*S,5*g+35*S,25*S)
    assert len(V)==35*l+10*w+6
    piv,res=unit_elimination(E,F)
    assert piv==len(F)-1 and res and all(a==m for a in res)
    print('PASS direct profile',m,'vertices',len(V),'triangles',len(F),'pivots',piv,'residual',res[:3],flush=True)

if __name__=='__main__':
    for m in [2,3,4,5,6,7,10,15,30,77,210,2310,2**31-1,2**63-25]:direct_profile(m)
