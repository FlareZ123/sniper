"""Exact relaxed distance-profile certificates for h=4,5,6; stdlib only."""
from itertools import combinations, permutations, product
from fractions import Fraction as F

def metric_ok(D,simps):
    n=len(D)
    for i,j,k in combinations(range(n),3):
        a,b,c=D[i][j],D[i][k],D[j][k]
        if a>b+c-(k in simps) or b>a+c-(j in simps) or c>a+b-(i in simps):
            return False
    for i,j,k,l in combinations(range(n),4):
        ss=sorted((D[i][j]+D[k][l],D[i][k]+D[j][l],D[i][l]+D[j][k]))
        if ss[2]-ss[1]>2:
            return False
    for x,b in permutations(range(n),2):
        q=D[x][b]
        for u,v in combinations([u for u in range(n) if u not in (x,b)],2):
            k,l=D[x][u],D[x][v]
            if min(k,l)>=q and D[u][v]<=k+l-2*q and abs((D[b][u]-k)-(D[b][v]-l))>1:
                return False
    return True

def build_dist(n,pairs):
    D=[[0]*n for _ in range(n)]
    for (i,j),v in pairs.items():
        D[i][j]=D[j][i]=v
    return D

def anchor_matrices(h):
    for p in (h-2,h-1):
        if p<max(3,h//2+1):
            continue
        for r in range(2,p+1):
            if p+r<h+1:
                continue
            for st in range(p,min(h,p+1)+1):
                for tb in range(r,min(h,r+1)+1):
                    D=build_dist(4,{(0,1):p,(0,2):2,(0,3):r,(1,2):st,(1,3):h,(2,3):tb})
                    if metric_ok(D,{1,2,3}):
                        yield D
        for a in range(2,p):
            for b in range(2,a+1):
                if a+b<h+1:
                    continue
                for st in range(p,min(h,p+1)+1):
                    for ta in range(a,min(h,a+1)+1):
                        for tb in range(b,min(h,b+1)+1):
                            for sa in range(max(1,p-a+1),min(h,p+a-1)+1):
                                for sb in range(max(1,p-b+1),min(h,p+b-1)+1):
                                    D=build_dist(5,{(0,1):p,(0,2):2,(0,3):a,(0,4):b,(1,2):st,(2,3):ta,(2,4):tb,(1,3):sa,(1,4):sb,(3,4):h})
                                    if metric_ok(D,{1,2,3,4}):
                                        yield D

def profiles(D,h):
    n=len(D)
    p=D[0][1]
    out={tuple(row) for row in D}
    # category 0: B; 1: H; 2: outside H and B
    for cat in range(3):
        for k in ([1] if cat==0 else range(2,p+1) if cat==1 else [1,2]):
            for bd in ([0] if cat==0 else [k-1] if cat==1 else range(max(1,k-1),k+2)):
                ranges=[]
                for j in range(1,n):
                    r=D[0][j]
                    lo=max(1,k-r+1,r-k)
                    hi=min(h,k+r)
                    if j==2:
                        hi=min(hi,bd+2)
                        if cat==1:
                            lo=max(lo,bd+1)
                    else:
                        hi=min(hi,bd+r)
                        if cat!=1:
                            lo=max(lo,bd+r-1)
                    ranges.append(range(lo,hi+1))
                for v in product(*ranges):
                    row=(k,*v)
                    E=[list(D[i])+[row[i]] for i in range(n)]+[list(row)+[0]]
                    if metric_ok(E,set(range(1,n))):
                        out.add(row)
    return sorted(out)

# Integer numerators with common denominator, no LP solver required.
CERTS={
 4:{
 (3,2,2):(49,(12,28,18)),
 (3,2,3):(59,(12,44,12)),
 },
 5:{
 (3,2,3):(7,(3,0,4)),
 (4,2,2):(217,(24,124,90)),
 (4,2,3):(75,(8,60,14)),
 (4,2,3,3):(7,(0,0,3,4)),
 (4,2,4):(217,(24,196,18)),
 },
 6:{
 (4,2,3):(31,(8,0,15)),
 (4,2,4):(15,(7,0,8)),
 (5,2,2):(889,(48,508,378)),
 (5,2,3):(721,(48,628,90)),
 (5,2,4):(721,(48,676,42)),
 (5,2,4,3):(31,(0,0,8,15)),
 (5,2,4,4):(61,(0,52,6,6)),
 (5,2,5):(315,(14,300,16)),
 }}
EXPECT={4:(8,488,2),5:(69,11541,5),6:(144,39213,8)}
for h in (4,5,6):
    count=checks=0
    groups={}
    bound=F(2**h+8,2**h+4) if h<6 else F(766,721)
    for D in anchor_matrices(h):
        key=tuple(D[0][1:])
        den,num=CERTS[h][key]
        assert F(sum(num),den)<=bound and min(num)>=0
        rows=profiles(D,h)
        count+=1
        checks+=len(rows)
        groups.setdefault(key,set()).update(rows)
        for row in rows:
            assert sum(a*2**d for a,d in zip(num,row[1:]))>=den*2**row[0],(h,D,row)
    assert set(groups)==set(CERTS[h])
    assert (count,checks,len(groups))==EXPECT[h]
    print(h,count,checks,{k:len(v) for k,v in sorted(groups.items())},'upper',bound)
