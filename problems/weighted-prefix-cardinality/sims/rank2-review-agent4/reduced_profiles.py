#!/usr/bin/env python3
"""Exact exceptional-window census; weak Kraft only, no convolution or rank-one total cap."""
from fractions import Fraction
import json, sys
from pathlib import Path
WINDOWS=[(e,S) for e in range(1,5) for S in range(2*e,9) if 1+2**(S-e-1)<=S+3]
PROBS=sorted({Fraction(a,b) for b in range(2,17) for a in range(1,b)})
def profiles(e,S,m,r):
    ds=[p.denominator**(S+2) for p in PROBS]
    wt=[[[p.numerator**s*(p.denominator-p.numerator)**i*p.denominator**(S+2-s-i) for p in PROBS] for i in range(3)] for s in range(S+1)]
    init=[d-w for d,w in zip(ds,wt[0][r])]
    if m: init=[d-w for d,w in zip(init,wt[m][0])]
    if min(init)<0:return []
    ans=[];x0=int(r==1);y0=int(r==2)
    def future(q):
        if m==0:return S+3-q
        return m-q # m<=S by construction
    def rec(s,u,h,q,hs,P,rem):
        occupied=int(m>0 and s%m==0)
        xcap=s+r-1-occupied;cap=s*(s+1)//2+(r-1)*s-occupied
        for x in range(xcap+1):
            u1=u+int(m==0 or s<m)-x
            rx=[a-x*b for a,b in zip(rem,wt[s][1])]
            if min(rx)<0:break
            for y in range(min((s+2)*(s+1)//2,cap-x)+1):
                h1=3*h+u1-y
                if s<e and h1!=0:continue
                if s==e and h1<1:continue
                if e<s<S and h1<0:continue
                if s==S and h1>=0:continue
                ry=[a-y*b for a,b in zip(rx,wt[s][2])]
                if min(ry)<0:break
                q1=q+x;p1=P+[(x,y)]
                stock=sum(2**(S-j-1)*v for j,v in enumerate(hs))
                if s==S:
                    if h1-stock+future(q1)<0:continue
                    ans.append(p1)
                else:
                    stock+=2**(S-s-1)*h1
                    if 1+stock>future(q1):continue
                    rec(s+1,u1,h1,q1,hs+[h1],p1,ry)
    rec(1,1-x0,0,x0,[0],[(x0,y0)],init)
    return ans
if __name__=='__main__':
    print('windows',WINDOWS,'rational laws',len(PROBS),flush=True)
    out=[]
    for e,S in WINDOWS:
        for r in (1,2):
            for m in range(S+1):
                P=profiles(e,S,m,r)
                if P:out.append([e,S,m,r,P]);print(e,S,m,r,len(P),flush=True)
        print('window completed',e,S,flush=True)
    Path(__file__).with_name('profiles.json').write_text(json.dumps(out))
    print('TOTAL',sum(len(p[-1]) for p in out),'nonempty cases',len(out))
