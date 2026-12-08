#!/usr/bin/env python3
'''Independent arbitrary-integer verifier for the shifted-box certificates.'''
from pathlib import Path
import sys

def verify(h, path):
    lines=iter(Path(path).read_text().splitlines())
    assert next(lines)==f'H {h}'
    w=[1]; counts=[0,0,0]; upper_nodes=0
    def rep(w,P,N,z):
        nonlocal upper_nodes
        upper_nodes+=1
        if P<0 or N<0: return False
        if not w:return z==0
        # No quotient-derived coefficient interval: try all possible coefficients.
        if z>max(w)*P or z< -max(w)*N:return False
        return any(rep(w[1:],P-max(c,0),N-max(-c,0),z-c*w[0]) for c in range(-N,P+1))
    def cover(a,b,R,down):
        row=next(lines).split(); kind=row[0]
        if kind=='E':
            counts[0]+=1
            assert len(row)==1
            assert any(sum(x*y for x,y in zip(w[i:],a[i:]))>=w[i-1] for i in range(1,len(w))) or sum(x*y for x,y in zip(w[1:],a[1:]))>R
        elif kind=='W':
            counts[1]+=1
            q,*u=map(int,row[1:]); assert 1<=q<=h and len(u)==len(w)
            # Convert downward witness to a single box including ALL top digits 1..t.
            if down:
                u[0]-=q*(a[0]-1)
                a=[1]+a[1:]
            assert sum(x*y for x,y in zip(w,u))==q*sum(x*y for x,y in zip(w,a))
            assert sum(max(-x,0) for x in u)<=h-q
            assert sum(max(x+q*(y-z),0) for x,y,z in zip(u,b,a))<=h
        elif kind=='S':
            counts[2]+=1
            i,m=map(int,row[1:]); assert 1<=i<len(w) and a[i]<=m<b[i]
            aa,bb=a.copy(),b.copy(); bb[i]=m; aa[i]=m+1
            cover(a,bb,R,down); cover(aa,b,R,down)
        else: raise ValueError(row)
    while True:
        row=next(lines).split()
        if row==['END']: break
        k,x=map(int,row[1:]); assert row[0]=='K' and k==len(w)+1 and x>w[0]
        assert all(not rep(w,h,h-q,q*x) for q in range(1,min(h,h*w[0]//x)+1))
        t,r=divmod(x,w[0]); bounds=[(w[i-1]-1)//w[i] for i in range(1,len(w))]
        for top,R,down in [(t-1,w[0]-1,True)]*(t>1)+[(t,r-1,False)]*(r>0):
            assert next(lines)==f'L {top} {R} {int(down)}'
            cover([top]+[0]*len(bounds),[top]+bounds,R,down)
        w.insert(0,x)
    assert next(lines,None) is None and len(w)==7
    return w,counts,upper_nodes

if __name__=='__main__':
    v={}
    for h in map(int,sys.argv[1:] or [311,312]):
        w,c,n=verify(h,f'certificate-{h}.txt');v[h]=w[0];print(h,list(reversed(w)),c,n,flush=True)
    if 311 in v and 312 in v: assert v[311]>v[312]
    print('PASS')
