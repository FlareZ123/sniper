import sys,math,itertools
def H(k,r):return (-1)**(k-1-r)*k*math.comb(k-1,r)
def crossing(k,r,l,s):
    A,B=k-1-r,l-1-s
    if s>=r:return None,False
    def D(x):return math.comb(x+s,l)-math.comb(x+r,k)
    lo=B+1
    assert D(lo)<0
    hi=B+l+(r-s)*(B+r)//(l-k)+1
    assert D(hi)>0
    while hi-lo>1:
        mid=(hi+lo)//2
        if D(mid)<0:lo=mid
        else:hi=mid
    return hi,D(hi)==0
mode,path=sys.argv[1:]
abs_count=bad=0;coll=[];positive=[];zero=[]
for line in open(path):
    k,r,l,s=map(int,line.split())
    if mode=='fixed':
        assert H(k,r)==H(l,s)
        x,ok=crossing(k,r,l,s)
        print(k,r,l,s,x,ok)
        continue
    if abs(H(k,r))!=abs(H(l,s)):
        bad+=1;continue
    abs_count+=1
    for a,b in itertools.product(sorted({r,k-1-r}),sorted({s,l-1-s})):
        if H(k,a)==H(l,b):
            coll.append((k,a,l,b))
            if min(k-1-a,l-1-b)>=1:zero.append((k,a,l,b))
            x,ok=crossing(k,a,l,b)
            if ok:positive.append((k,a,l,b,x))
if mode=='modular':
    print('abs_collision_pairs',abs_count,'modular_false_hits',bad,'signed_collision_pairs',len(coll),'zero_anchor_pairs',len(zero))
    print('positive_anchor_pairs',len(positive))
    for p in sorted(positive):print(*p)
