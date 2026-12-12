#!/usr/bin/env python3
"""Generate every local target pair pattern for the split deficit-two local theorem.
Destinations 0,1 are the two source slack row targets, 2 is unconstrained.
Normalize within the L and O labels of a row and permute the tight rows.
"""
from itertools import combinations_with_replacement
from pathlib import Path
import argparse

def choices(nl,no):
    out=[]
    for ls in combinations_with_replacement(range(3),nl):
        for os in combinations_with_replacement(range(3),no):
            c=(ls.count(0),ls.count(1),os.count(0),os.count(1))
            out.append((ls,os,c))
    return out
S=choices(1,2); T=choices(2,1)

def patterns(k,u):
    # target counts at the source slack indices: first u are also target slack
    ll=(1 if u>=1 else 2,1 if u>=2 else 2)
    goal=(ll[0],ll[1],3-ll[0],3-ll[1])
    tc={}
    for ids in combinations_with_replacement(range(len(T)),k-2):
        c=tuple(sum(T[i][2][d] for i in ids) for d in range(4))
        if any(c[d]>goal[d] for d in range(4)):continue
        tc.setdefault(c,[]).append(ids)
    for i,sp in enumerate(S):
        for j,sq in enumerate(S):
            need=tuple(goal[d]-sp[2][d]-sq[2][d] for d in range(4))
            if min(need)<0:continue
            for ts in tc.get(need,[]):
                yield i,j,ts

def encode(k,u,i,j,ts):
    rows=[S[i],S[j]]+[T[t] for t in ts]
    L=0; A=0;B=0;v=0
    for ls,os,_ in rows:
        for l in ls:
            L|=1<<v
            if l==0:A|=1<<v
            elif l==1:B|=1<<v
            v+=1
        for o in os:
            if o==0:A|=1<<v
            elif o==1:B|=1<<v
            v+=1
    assert v==3*k and A.bit_count()==B.bit_count()==3 and not A&B
    return L,A,B

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',type=Path);args=p.parse_args()
    f=args.out.open('w') if args.out else None
    n=0
    for k in range(4,9):
        for u in range(3):
            c=0
            for i,j,ts in patterns(k,u):
                if f:
                    L,A,B=encode(k,u,i,j,ts)
                    print(k,u,L,A,B,i,j,*ts,file=f)
                c+=1
            print(k,u,c);n+=c
    print('TOTAL',n)
    if f:f.close()
if __name__=='__main__':main()
