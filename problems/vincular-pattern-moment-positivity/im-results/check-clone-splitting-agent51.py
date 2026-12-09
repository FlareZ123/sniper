from itertools import permutations
def all_marks(p, cls):
    return [(i,j) for j in range(len(p)-1)
            if ((p[j]<p[j+1])==(cls==1))
            for i in range(j) if p[i]<min(p[j],p[j+1])]
def selected(M):
    return {i for w,j in M for i in (w,j,j+1)}
def clone(p,M,s,mask,reverse):
    r=p[s]
    pair=(r+1,r) if reverse else (r,r+1)
    p2=tuple(x+(x>r) for x in p[:s])+pair+tuple(x+(x>r) for x in p[s+1:])
    M2=[];b=0
    for w,j in M:
        if w==s:
            w=s+((mask>>b)&1);b+=1
        elif w>s:w+=1
        if j>=s:j+=1
        M2.append((w,j))
    return p2,tuple(sorted(M2))
def inverse_clone(p,M,s):
    if abs(p[s+1]-p[s])!=1:return None
    r=min(p[s],p[s+1])
    p1=tuple(x-(x>r+1) for x in p[:s])+(r,)+tuple(x-(x>r+1) for x in p[s+2:])
    M1=[]
    for w,j in M:
        if j==s:return None
        if j>s:j-=1
        if w>s:w-=1
        M1.append((w,j))
    return p1,tuple(sorted(M1))
checks=patterns=0
for cls in (1,2):
    for v in range(3,7):
        for p in permutations(range(1,v+1)):
            poss=all_marks(p,cls)
            for mask in range(1,1<<len(poss)):
                M=tuple(sorted(poss[j] for j in range(len(poss)) if mask>>j&1))
                if len(selected(M))<v:continue
                patterns+=1
                e=len({j for w,j in M});k=len(M)
                for s in range(v):
                    r=sum(w==s for w,j in M);outcount=0
                    for t in range(1<<r):
                        for reverse in (False,True):
                            pp,MM=clone(p,M,s,t,reverse)
                            if len(selected(MM))!=v+1:continue
                            assert set(MM)<=set(all_marks(pp,cls))
                            assert len(MM)==k and len({j for w,j in MM})==e
                            assert inverse_clone(pp,MM,s)==(p,M)
                            outcount+=1;checks+=1
                    assert outcount>=2*max(0,(1<<r)-2)
assert (patterns,checks)==(3066,35920)
print('exhaustive compressed patterns, clone operations:',patterns,checks)
def threshold(e):
    def ok(k):
        return all((1<<(k//(e+d)))*(e+d+k%(e+d)) >=
                   (e+d)*(2+((e-d)//2)*(e+d+1)) for d in range(2,e-1))
    lo,hi=0,(2*e-2)*(2+((e-2)//2)*(2*e-1)).bit_length()
    while lo<hi:
        m=(lo+hi)//2
        if ok(m):hi=m
        else:lo=m+1
    assert ok(lo) and (lo==0 or not ok(lo-1))
    return lo
expected={8:57,16:165,24:295,29:381,32:437,64:1096,100:1945,1000:31600}
for e,k in expected.items():
    assert threshold(e)==k
    print(e,k)
