#!/usr/bin/env python3
"""Independent literal FIFO oracle and exact integer finite-bridge gate."""
from collections import defaultdict
from subprocess import check_output
import re,sys

def step(q,p,n,t):
    z=next((x for x in range(p,-1,-1) if x not in q),-1)
    if z<0:return None
    return (q+(z,))[-t:]

def literal(n,t):
    s=t+1;m=2*t+4
    D={((),(),-1,-1,0):1}
    forward=[0]*(m+1);reverse=0
    for j in range(1,m+1):
        E=defaultdict(int)
        for (a,d,r,y,k),w in D.items():
            for p in range(n):
                b=step(a,p,n,t) if a is not None else None
                e=step(d,p,n,s) if d is not None else None
                if b is None and e is None:continue
                rr=p if j==1 else r;yy=y;kk=k
                if j==t+2 and b is not None and e is not None and b[-1]==rr and e[-1]!=rr:yy=e[-1]
                if d is not None and e is None:kk=j-s
                if b is None and e is not None:
                    assert j==m and 0<=yy<=p<rr and p<t and e[-1]==yy
                    assert all(z==yy or z in d for z in range(p+1))
                if j==m:
                    if b is not None and e is None:forward[kk]+=w
                    if b is None and e is not None:reverse+=w
                else:E[b,e,rr,yy,kk]+=w
        D=E
    return forward,reverse

def native(n,t,L,k):
    out=check_output([sys.argv[1],str(n),str(t),str(L),str(k),'both'],text=True)
    f={int(a):int(b) for a,b in re.findall(r'^forward k (\d+) (\d+)$',out,re.M)}
    R=int(re.search(r'^reverse total (\d+)$',out,re.M)[1]);return f,R

EXPECTED={
    (19,10,10):([5303623985252098334456318173,4060860250705463781812209527,3142440002151424528234144594],9021818923467110574175157265),
    (20,10,10):([19457619329148029436945412735,14941573163848515536208398875,11601492650692809859424719082],23645716621595053251415383858),
    (20,10,11):([20250065638841710321267372403,16044721739982496305401224186,12904968132233616346038870983],21281462320831361673878514353),
}
if __name__=='__main__':
    if len(sys.argv)<3 or sys.argv[2]!='large-only':
        for n,t in ((4,2),(5,2),(5,3),(6,2),(6,3),(7,2),(7,3)):
            f,r=literal(n,t)
            for L in range(t,min(n,t+2)+1):
                b,R=native(n,t,L,min(3,t))
                assert all(v<=f[k] for k,v in b.items()),(n,t,L,b,f)
                assert r<=R,(n,t,L,r,R)
                print('literal PASS',n,t,L,'forward',sum(f),'reverse',r,'bounds',sum(b.values()),R,flush=True)
    for (n,t,L),(f0,R0) in EXPECTED.items():
        f,R=native(n,t,L,3); assert list(f.values())==f0 and R==R0
        assert sum(f.values())>R
        print('exact gate PASS',n,t,L,sum(f.values()),R,sum(f.values())-R,flush=True)
