#!/usr/bin/env python3
"""Exact coefficient-field ranks of the five known genuine Yoshiara branches.

This is a small rank diagnostic, not a DDF or compatibility census. The input
factor polynomials are from Agent6's yoshiara-cycle-spectrum-agent6.md and
sims/yoshiara_37_higher_agent6.py. Their irreducibility and closure completeness
are established separately by those certificates. All rank operations here are
exact and use only coefficient arithmetic and monomial reduction.
"""

FACTORS = [
    # (name, r, polynomial coefficients low to high, t=Z^b, x=Z^c,
    #  lambda=Z^ell, scalar a(t)). First row uses a factor in t, not z.
    ('2,8 / e=21', 3, [6,2,1,7,0,5,4,1], 1,85,255,2),
    ('3,7 / e=40', 4, [13,8,14,1,6,1,15,9,4,1,1], 7,127,889,2),
    ('3,7 / e=122', 2, [2,1,1,2,0,0,1,0,1,1,0,3,2,0,3,3,1,3,0,3,1,0,2,0,3,2,1,3,0,1,1,2,0,0,1,0,0,2,3,2,0,3,3,1,1,2,1,0,0,0,1,1,1,3,2,2,3,3,1,3,0,1], 7,127,889,2),
    ('3,7 / e=136', 4, [15,5,5,15,1,15,11,3,14,12,7,11,11,1,2,2,15,4,3,10,4,2,15,0,9,11,8,1,14,13,4,0,6,0,1], 7,127,889,2),
    ('3,7 / e=884', 4, [9,1,0,5,1,5,15,14,1,1,8,11,15,10,6,12,11,8,12,3,12,15,13,15,0,1,5,13,13,6,10,5,13,11,8,5,2,13,4,5,8,4,5,9,15,8,10,3,12,10,1,6,9,1,10,0,2,6,1,0,4,14,10,11,12,10,15,0,1,4,12,3,0,7,5,5,14,7,11,14,12,3,6,3,15,12,15,4,10,2,8,5,9,10,14,15,15,3,7,2,12,1,11,8,14,9,8,0,7,7,1,1,8,11,0,6,2,11,3,0,10,13,2,5,8,7,5,8,15,7,11,15,14,12,11,10,14,10,15,14,4,15,15,15,11,2,8,7,1,14,6,0,8,13,7,13,1,3,5,4,2,5,3,11,2,0,12,1,10,15,4,15,8,3,6,12,4,2,5,5,10,8,0,3,9,7,14,10,0,14,13,7,1,4,0,12,1,0,3,9,8,7,6,7,4,9,1,15,9,2,6,2,4,0,11,13,4,12,5,11,7,1], 7,127,889,2),
]


def diagnostic(name,r,p,b,c,ell,a):
    Q=1<<r; mod={2:0b111,3:0b1011,4:0b10011}[r]
    d=len(p)-1
    assert p[-1]==1 and p[0]
    def mul(x,y):
        z=0
        while y:
            if y&1:z^=x
            y>>=1; x<<=1
            if x&Q:x^=mod
        return z
    def pw(x,n):
        z=1
        while n:
            if n&1:z=mul(z,x)
            n>>=1; x=mul(x,x)
        return z
    table=[[mul(x,y) for y in range(Q)] for x in range(Q)]
    exps=[2*ell+b+c,ell+b,ell+c,0,ell+b+c,ell,b,c,ell+b,ell+c,ell+b+c]
    wanted=set(exps); vals={}
    v=[1]+[0]*(d-1)
    for i in range(max(exps)+1):
        if i in wanted:vals[i]=v[:]
        k=v[-1];v=[0]+v[:-1]
        if k:v=[x^y for x,y in zip(v,[table[k][z] for z in p[:-1]])]
    V=[vals[i] for i in exps[:6]]
    def rank(rows):
        piv={}
        for row in rows:
            v=row[:]
            for i in range(len(v)):
                z=v[i]
                if not z:continue
                if i not in piv:
                    piv[i]=[table[pw(z,Q-2)][x] for x in v]
                    break
                v=[x^y for x,y in zip(v,[table[z][q] for q in piv[i]])]
        return len(piv),sorted(piv)
    # sigma = 2^m, where m=2 in first row, 3 in the remaining four.
    D=pw(a,Q-2); Ds=pw(D,4 if b==1 else 8)
    coeff=[1^D,D^Ds,D^Ds,mul(1^D,Ds),1^Ds,mul(1^Ds,D)]
    out=[0]*d
    for row,k in zip(V,coeff):out=[x^table[k][y] for x,y in zip(out,row)]
    assert not any(out), (name,'known relation')
    rv,piv=rank(V)
    rc,pivc=rank([V[i] for i in (0,3,4,5)])
    assert (rv,rc)==(5,4), (name,rv,rc)
    rm,pivm=rank([vals[i] for i in [0,b,c,ell+b,ell+c,ell+b+c]])
    assert rm==6,(name,rm)
    print('Mobius rank',rm,'pivot columns',pivm)
    print(name, 'relative degree',d,'full rank',rv,'compressed rank',rc,
          'pivot columns',piv,'compressed pivots',pivc)

if __name__=='__main__':
    for row in FACTORS:diagnostic(*row)
