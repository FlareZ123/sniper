#!/usr/bin/env python3
"""Exact shortest rank-sharp dice cycle, using a monotone rational line hull."""
from bisect import bisect_left
import argparse

def budget(m):
    r=(m+1)//2
    return r,r*(m-r+1)

def losses(m,x,y):
    a,h=x;b,k=y
    return a*(m-b)+(m-a-h)*k

def next_layer(m,L,H,parents=False):
    lines=[];pure=None;highest=-1
    def crossing(a,b):
        na,ba,da,_=a;nb,bb,db,_=b
        num=ba*db-bb*da;den=nb*da-na*db
        assert den>0
        return num,den
    def leq(p,q):return p[0]*q[1]<=q[0]*p[1]
    for a,h in enumerate(H):
        if h<=highest:continue
        highest=h
        c=m-a-h
        if c==0:
            pure=(max(0,m-L//a) if a else 0,a)
            break
        z=(a,L-a*m,c,a)
        while len(lines)>=2 and leq(crossing(lines[-1],z),crossing(lines[-2],lines[-1])):
            lines.pop()
        lines.append(z)
    out=[-1]*(m+1);par=[-1]*(m+1) if parents else None
    j=0
    for a in range(m+1):
        if pure is not None and a>=pure[0]:
            out[a]=m-a
            if parents:par[a]=pure[1]
            continue
        if not lines:continue
        while j+1<len(lines):
            x,y=lines[j],lines[j+1]
            if (y[0]*a+y[1])*x[2]<(x[0]*a+x[1])*y[2]:break
            j+=1
        na,ba,da,source=lines[j];v=(na*a+ba)//da
        if v>=0:
            out[a]=min(m-a,v)
            if parents:par[a]=source
    return out,par

def naive_layer(m,L,H):
    out=[-1]*(m+1)
    for a,h in enumerate(H):
        if h<0:continue
        for b in range(m+1):
            rem=L-a*(m-b)
            if rem<0:continue
            c=m-a-h
            out[b]=max(out[b],min(m-b,rem//c) if c else m-b)
    return out

def shortest(m,witness=False,check=False):
    assert m>=1
    r,L=budget(m)
    H=[-1]*(m+1);H[r-1]=0
    layers=[H] if witness else None;pars=[] if witness else None
    d=0
    while True:
        d+=1
        NH,P=next_layer(m,L,H,witness)
        if check:assert NH==naive_layer(m,L,H)
        if witness:layers.append(NH);pars.append(P)
        if NH[0]>=m-r:break
        assert NH!=H
        H=NH
    if not witness:return d+1
    a=0;path=[(0,m-r)]
    for i in range(d-1,-1,-1):
        a=pars[i][a];assert a>=0
        path.append((a,layers[i][a]))
    path.reverse()
    assert path[0]==(r-1,0) and path[-1]==(0,m-r)
    assert all(losses(m,x,y)<=L for x,y in zip(path,path[1:]))
    return d+1,path

def dice_from_path(m,path):
    r,L=budget(m);d=len(path)-1
    assert path[0]==(r-1,0) and path[-1]==(0,m-r)
    low=[];mid=[];high=[]
    for i in range(d-1,0,-1):
        a,h=path[i]
        low += [i]*a;mid += [i]*(m-a-h);high += [i]*h
    word=low+[0]*(r-1)+[d]*r+mid+[0]*(m-r+1)+[d]*(m-r)+high
    dice=[[] for _ in path]
    for v,i in enumerate(word,1):dice[i].append(v)
    assert all(len(d)==m for d in dice)
    wins=[sum(bisect_left(dice[(i+1)%len(dice)],a) for a in dice[i]) for i in range(len(dice))]
    assert min(wins)==m*m-L,(m,path,wins)
    return dice,wins

def greedy(m):
    _,L=budget(m);q=L//m;p=m-q;t=q;n=2
    while t<p:
        t=min(p,L//(m-t));n+=1
    return n

def prefix_original():
    N=M=6;L=11
    R={((0,)*N,(0,)*N)};sizes=[1]
    for d in range(N*M):
        S=set()
        for x,s in R:
            for i in ((0,) if d==0 else range(N)):
                j=(i-1)%N
                if x[i]>=M or s[j]+x[j]>L:continue
                a=list(x);b=list(s);a[i]+=1;b[j]+=x[j]
                if any(b[k]+a[k]*(M-a[(k+1)%N])>L for k in range(N)):continue
                S.add((tuple(a),tuple(b)))
        R=S;sizes.append(len(R))
        if not R:break
    assert sizes==[1,1,5,16,45,116,272,579,1113,1898,2682,2667,1292,0],sizes
    print('P2694 exact prefix state counts:',sizes,'total',sum(sizes))
    dice=[[3,4,5,32,33,34],[1,2,28,29,30,31],[22,23,24,25,26,27],[16,17,18,19,20,21],[10,11,12,13,14,15],[6,7,8,9,35,36]]
    assert sorted(sum(dice,[]))==list(range(1,37))
    assert [sum(a>b for a in dice[i] for b in dice[(i+1)%6]) for i in range(6)]==[24,24,36,36,24,24]

def test(max_m=500):
    prefix_original()
    diffs={};samples={}
    for m in range(1,max_m+1):
        n,path=shortest(m,True,check=m<=80)
        dice,wins=dice_from_path(m,path)
        g=greedy(m) if m>=2 else 2
        diffs[g-n]=diffs.get(g-n,0)+1
        if m in (1,2,3,4,5,6,9,13,20,50,100,200,500,1000):samples[m]=n
    print(f'PASS m=1..{max_m}; all label witnesses and naive-layer checks through 80; greedy gaps',diffs,'samples',samples)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--test',type=int);p.add_argument('--m',type=int);a=p.parse_args()
    if a.test:test(a.test)
    if a.m:
        n,path=shortest(a.m,True);dice,wins=dice_from_path(a.m,path)
        print('m',a.m,'minimum sharp cycle',n,'greedy',greedy(a.m) if a.m>=2 else 2,'wins',wins)
        print('path',path)
        if a.m<=20:print('dice',dice)
