from math import comb
from itertools import combinations

def deficit(C,swap=False):
    n=max((i+j for i,j in C),default=0);q=[1]+[0]*n
    for i,j in C:
        if swap:i,j=j,i
        for k in range(j+1):q[i+k]-=(-1)**k*comb(j,k)
    return next((x>=0 for x in q if x),True)

def check(C):
    n=max((i+j for i,j in C),default=0);C=set(C);U={}
    for k in range(n+1):
        for i in range(k+1):
            j=k-i;U[i,j]=int(k==0)+U.get((i-1,j),0)+U.get((i,j-1),0)-int((i,j) in C)
            if U[i,j]<0:return False,(i,j)
    return True,None

pts=[(i,j) for i in range(4) for j in range(4) if i+j];n=len(pts);ct=0;both=0
for mask in range(1<<n):
    C=[v for i,v in enumerate(pts) if mask>>i&1]
    if deficit(C) and deficit(C,True):
        ct+=1;both+=int(any(i==0 for i,j in C) and any(j==0 for i,j in C));ok,bad=check(C)
        assert ok,(C,bad)
print('all endpoint-feasible sparse histograms',ct,'including both markers',both,'PASS')
