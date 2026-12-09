"""Finite arithmetic certificate of the all-k envelope for Delta <= 12.
Only low-final phases with r>=6 need inspection. No graph enumeration.
"""
from itertools import combinations

def maxC(D,r,seq,T):
    E0=sum(r-i for i in seq)
    dp={(D+1,E0):0}
    for j,i in enumerate(seq):
        u=r-i; prev=set(seq[:j]); nd={}
        for (a,E),v in dp.items():
            for b in range(3,min(D,a-1)+1):
                for c in range(1,b-u+1):
                    L=min(i-1,c,b-3)
                    badhits=len(set(range(i-L,i))-prev)
                    if b+j+badhits>D or E+badhits>=T:continue
                    key=(b,E+badhits)
                    nd[key]=max(nd.get(key,0),v+c)
        dp=nd
        if not dp:return 0
    return max(dp.values(),default=0)

def check(D,r):
    T=(r-1)*(r-2)//2; threshold=D+2*r-1
    worst=0; profiles=0
    for g in range(1,min(r,D-2)+1):
        if g*(g-1)//2>=T or g*(D-g+1)<=threshold:continue
        for seq in combinations(range(1,r+1),g):
            if sum(r-i for i in seq)>=T:continue
            profiles+=1
            worst=max(worst,maxC(D,r,seq,T))
    assert worst<=threshold,(D,r,worst,threshold)
    return profiles,worst

cases=profiles=0
for D in range(3,13):
    rmax=((D+1)**2//4-D)//2
    row=[]
    for r in range(6,rmax+1):
        p,w=check(D,r);cases+=1;profiles+=p
        row.append((r,p,w,D+2*r-1))
    print(D,rmax,row)
print('PASS',cases,'integer (Delta,r) cases,',profiles,'nontrivial good-step profiles')
