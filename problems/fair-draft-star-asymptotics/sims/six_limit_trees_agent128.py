#!/usr/bin/env python3
"""Replay the exact connected-tree six-limit construction (no solver)."""
import argparse

def construct(k,g):
    assert k>=20 and g>=20
    t=7*(g+2)+k
    L=[('L',i) for i in range(1,k+1)]
    H={i:[('H',i,j) for j in range(1,g+1)] for i in range(1,k+1)}
    C={i:('C',i) for i in range(1,k)}
    B=[('B',i) for i in range(1,t+1)]
    c=('c',); u=('u',); v=('v',)
    W=[c]+B+[c]+[u]*3+[v]*4
    E=[(c,b) for b in B]+[(c,u),(u,v),(v,L[0])]
    for i in range(1,k+1):
        E.extend((L[i-1],h) for h in H[i])
        if i<k:E.extend([(L[i-1],C[i]),(L[i],C[i])])
    for d in range(1,k+4):
        for i in range(k,0,-1):
            r=d-i+1
            if 1<=r<=4:
                W += [L[i-1]]+H[i]
                if i>1:W.append(C[i-1])
    for i in range(k,0,-1):
        W.append(L[i-1])
        for h in H[i]+([C[i]] if i<k else []):W += [h,h]
    W += B+B[::-1]
    n=k*(g+2)-1+t+3
    assert len(set(W))==n and len(W)==6*n-(k+3*t+9)
    assert len(E)==n-1
    return W,E

def defect(w,a,b):
    last=max(i for i,x in enumerate(w) if x==b)
    h=0;hs=[]
    for i,x in enumerate(w):
        h+=(-1 if x==a else int(x==b and i!=last));hs.append(h)
    j=-10**10; ans=0
    for x,h in zip(reversed(w),reversed(hs)):
        j=max(j,h);ans+=h if x==a or x==b else j
    return ans

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--sizes',nargs='+',type=int,default=[20,30,50])
    a=p.parse_args()
    for d in a.sizes:
        w,e=construct(d,d)
        v=max(defect(w,x,y) for x,y in e for x,y in [(x,y),(y,x)])
        assert v<=0
        print(f'd={d} n={len(set(w))} m={len(w)} max_defect={v}')
