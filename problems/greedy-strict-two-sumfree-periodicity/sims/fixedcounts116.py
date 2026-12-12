#!/usr/bin/env python3
"""Independent exact check of fixed-small-f prefix counts and all finite minima."""
from tailcounts116 import *
# A60 exact companion table, affine Q coefficients
PRE={'f1 even':(1,3),'f2 g0':(5,6),'f2 g1':(2,3),'f2 g2':(2,4),
     'f2 g3':(5,11),'f3 g0':(10,9),'f3 g1':(9,5),'f3 g3':(3,2),
     'f3 g4':(7,13),'f3 g5':(6,13),'f4 g0':(32,8)}

def check_prefix(name,f,G,D,A,B,H,J):
    K=2*f; table=independent_table(f,G,D,A,B,H,J)
    jj,rr,pa,pb=FIXED[name]
    par='h';base=f'h>={H}'
    assert jj<J
    m=f'({A}*h+{B})';P0=rd(par,'j,r','1=0');seen=rd(par,'j,r','1=0');PA=0;PB=0
    for j,k,a,c,b,d in table:
        raw=rd(par,'u',conj(base,f'{a}*h+{c}<=u',f'u<={b}*h+{d}'))
        empty(inter(cp(raw),rd(par,'u',disj('u<0',f'{K}*u+{k}>={m}'))),name+' range')
        img=apply(cp(raw),mp(par,'u','j,r',f'j={j} and r={K}*u+{k}'))
        empty(inter(cp(seen),cp(img)),name+' disjoint')
        seen=union(seen,img)
        if j>jj:dispose(raw);continue
        # Instead of assuming which affine endpoint wins, independently use
        # exact lexicographic extrema of the actual truncated integer set.
        if j==jj:raw=inter(raw,rd(par,'u',f'{K}*u+{k}<=({rr})'))
        if lib.isl_set_is_empty(raw)==1:dispose(raw);continue
        mn=lexmin(cp(raw));mx=lexmax(cp(raw))
        # Recover an affine form by exact samples H,H+1, then assert equality
        # for every h>=H. No interpolation used as proof.
        def fit(s):
            v=[]
            for h in (H,H+1):
                ss=inter(cp(s),rd(par,'u',f'h={h}'))
                txt=show(ss);import re
                u=re.search(r'\[u = (-?\d+)\]',txt)
                if u is None:raise AssertionError((name,txt))
                v.append(int(u.group(1)));dispose(ss)
            p=v[1]-v[0];q=v[0]-p*H
            equal(s,rd(par,'u',conj(base,f'u={p}*h+{q}')),name+' affine extrema')
            return p,q
        aa,cc=fit(mn);bb,dd=fit(mx)
        equal(raw,rd(par,'u',conj(base,f'{aa}*h+{cc}<=u',f'u<={bb}*h+{dd}')),name+' truncated interval')
        PA+=bb-aa;PB+=dd-cc+1
        dispose(raw,mn,mx)
    assert (PA,PB)==PRE[name],(name,PA,PB)
    print(name,'PASS exact prefix',PA,PB,flush=True)
    dispose(P0,seen)

if __name__=='__main__':
    for args in small.CASES:check_prefix(*args)
    for f,g,m,t in small.EXCEPTIONS:
        S=literal_greedy(f,g,t+m)
        print(f,g,m,t,sum(S[t:t+m]),sum(S[:t]),flush=True)
