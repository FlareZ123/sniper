from math import gcd
from itertools import combinations
from collections import Counter, defaultdict
from carousel_small_prime_lift50 import W, check, rep

CERT = {7: [([10, 5, 15, 17, 13, 16, 8], [7, 14, 2, 1, 6]),
     ([10, 5, 15, 17, 13, 16, 8], [7, 14, 12, 1, 11]),
     ([1, 4, 12, 15, 16, 10, 5], [7, 14, 8, 9, 2]),
     ([12, 6, 11, 5, 10, 15, 4], [7, 14, 13, 9, 17]),
     ([12, 6, 11, 5, 10, 15, 4], [7, 14, 13, 9, 2])],
 11: [([25, 24, 15, 12, 5, 3, 17, 10, 18, 20, 27], [11, 22, 4, 7, 21]),
      ([25, 24, 15, 12, 5, 3, 17, 10, 18, 20, 27], [11, 22, 4, 2, 21]),
      ([25, 24, 15, 12, 5, 3, 17, 10, 18, 20, 27], [11, 22, 4, 7, 6])],
 13: [([15, 20, 10, 25, 5, 30, 28, 22, 8, 1, 29, 19, 9], [13, 26, 27, 31, 23]),
      ([15, 20, 10, 25, 5, 30, 28, 22, 8, 1, 29, 19, 9], [13, 26, 27, 21, 23]),
      ([12, 29, 8, 20, 30, 24, 25, 15, 9, 32, 5, 10, 2], [13, 26, 22, 31, 3])],
 17: [([6, 33, 30, 9, 20, 36, 10, 29, 40, 22, 24, 15, 31, 25, 38, 35, 5], [17, 34, 3, 39, 12])],
 19: [([25, 20, 30, 15, 35, 10, 40, 5, 45, 44, 31, 14, 36, 47, 3, 42, 8, 37, 26], [19, 38, 34, 22, 12])],
 23: [([32, 42, 45, 52, 35, 39, 25, 26, 15, 13, 5, 55, 18, 10, 54, 20, 44, 30, 34, 40, 1, 50, 28], [23, 46, 43, 29, 14])],
 29: [([7, 8, 35, 38, 5, 10, 4, 40, 61, 70, 60, 71, 30, 14, 65, 44, 28, 45, 27, 17, 55, 18, 25, 19, 53, 20, 23, 50, 15],
       [29, 58, 16, 3, 69])],
 31: [([70, 69, 40, 68, 10, 5, 11, 35, 43, 65, 75, 2, 45, 32, 15, 8, 16, 30, 17, 60, 49, 59, 50, 27, 20, 26, 52, 25, 22, 55, 46],
       [31, 62, 34, 37, 56])],
 37: [([20,
        14,
        26,
        45,
        32,
        76,
        75,
        70,
        81,
        64,
        50,
        21,
        19,
        15,
        25,
        46,
        31,
        40,
        57,
        34,
        80,
        65,
        49,
        59,
        55,
        90,
        24,
        10,
        30,
        41,
        36,
        35,
        5,
        66,
        85,
        60,
        71],
       [37, 74, 47, 6, 16])]}

def angle(m,u,c,mode):
    x=rep(u*pow(c,-1,m),m)
    if mode=='nine':return 25*x>=7*m and 18*x<7*m
    if mode=='eleven':return 22*x>7*m and 22*x<9*m
    return 25*x>=7*m and 50*x<=21*m

def pairs(m,free):
    return [(u,rep(2*u,m)) for u in sorted(free) if rep(2*u,m) in free]

def finite(q,c,mode='full',need_spare=True):
    m=5*q
    for blocks in CERT[q]:
        ps=pairs(m,check(m,blocks))
        for a,b in ps:
            if not angle(m,a,c,mode):continue
            v=next((x for x,y in ps if not {a,b}&{x,y}),None)
            if need_spare and v is None:continue
            return blocks,(a,b),v
    raise ValueError((q,c,mode,need_spare))

def base(b,q,c,mode='full'):
    m=5*b;units={d for d in range(1,(m+1)//2) if gcd(d,m)==1}
    a,z=next((u,v) for u,v in pairs(m,units) if angle(m,u,c,mode))
    v,w=next((u,v) for u,v in pairs(m,units) if len({rep(x,b) for x in (a,z,u,v)})==4)
    hold={a,z,v,w};h=(b-1)//2;M=(b//q+1)//2
    rows=defaultdict(list)
    for d in range(1,(m+1)//2):rows[d%b].append(d)
    pat=W(b,5);counts=Counter(pat);pool={};filler={};load=Counter()
    for y,k in counts.items():
        forced=[d for d in rows[y] if d%5==0];pool[y]=forced[:]
        if k>len(forced):
            assert k==len(forced)+1
            filler[y]=[d for d in rows[y] if d%5 and d not in hold]
    fixed={}
    for y in sorted(filler,key=lambda y:(len(filler[y])>1,y)):
        d=min(filler[y],key=lambda d:(load[d%5],d));fixed[y]=d;load[d%5]+=1
    if sum(fixed.values())%5==0:
        y=next(y for y,L in filler.items() if len(L)>1);fixed[y]=next(d for d in filler[y] if d!=fixed[y])
    for y,d in fixed.items():pool[y].append(d)
    A=[pool[y].pop() for y in pat];blocks=[A];rem=set(range(1,(m+1)//2))-set(A)-hold
    for a0 in range(1,5):
        row=sorted(d for d in rem if d%5==a0);nu=[d for d in row if d%q==0];us=[d for d in row if d%q]
        while len(nu)>=4:blocks.append(nu[:4]+[us.pop()]);nu=nu[4:]
        if nu:
            l=5-len(nu);B=next(x for x in combinations(us[:l+1],l) if sum(x)%q);blocks.append(nu+list(B))
    free=check(m,blocks);assert hold<=free
    return blocks,hold

if __name__=='__main__':
    tests=0;certs=0
    for q,bs in CERT.items():
        m=5*q
        for B in bs:check(m,B);certs+=1
        for c in range(1,m):
            if gcd(c,m)==1:finite(q,c);tests+=1
        finite(q,9,'nine',False);tests+=1
    finite(7,11,'eleven');tests+=1
    print('PASS',certs,'literal partitions',tests,'finite reserve requirements')
    from carousel_small_prime_lift50 import lift
    total=0
    for q in (7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        for b in (q,q*q,q*q*q):
            if b<41 or b>3000:continue
            for c in (9,13,17,19,25,27,41,49,81,121):
                if gcd(5*b,c)>1:continue
                if c==9:mode='nine'
                else:mode='full'
                B,hold=base(b,q,c,mode);total+=1
                if b*c<100000:
                    r=next(r for r in (3,7,11,13,17,19,41) if c%r==0)
                    lift(5*b,B,c,r)
    print('PASS',total,'large-base reserve constructions')
