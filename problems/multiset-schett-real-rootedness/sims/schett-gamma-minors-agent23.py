"""Exact supported-diagonal gamma minors of orders 3, 4, 5."""
from pathlib import Path
from runpy import run_path
from itertools import combinations
import argparse

posmat=run_path(str(Path(__file__).with_name("schett-positive-gamma-agent23.py")))["posmat"]

def det(a):
    a=[list(r) for r in a];d=1;sgn=1
    for i in range(len(a)-1):
        if not a[i][i]:
            j=next((j for j in range(i+1,len(a)) if a[j][i]),None)
            if j is None:return 0
            a[i],a[j]=a[j],a[i];sgn=-sgn
        p=a[i][i]
        for j in range(i+1,len(a)):
            for k in range(i+1,len(a)):
                x=a[j][k]*p-a[j][i]*a[i][k]
                assert x%d==0
                a[j][k]=x//d
        d=p
    return a[-1][-1]*sgn

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--L",type=int,default=30)
    parser.add_argument("--K",type=int,default=20)
    args=parser.parse_args()
    count=0
    for L in range(1,args.L+1):
        for K in range(1,args.K+1):
            for j in range(1,(L+1)//2+1):
                for h in range(j,min(j+K,(L+K+1)//2)+1):
                    m=posmat(L,K,j,h)
                    if m is None:continue
                    for k in range(3,min(5,len(m),len(m[0]))+1):
                        for rs in combinations(range(len(m)),k):
                            for cs in combinations(range(len(m[0])),k):
                                if not all(m[r][c] for r,c in zip(rs,cs)):continue
                                d=det([[m[r][c] for c in cs] for r in rs])
                                count+=1
                                assert d>=0,(L,K,j,h,rs,cs,d,m)
        print(L,count,flush=True)
    if args.L==30 and args.K==20:assert count==39740768

if __name__=="__main__":main()
