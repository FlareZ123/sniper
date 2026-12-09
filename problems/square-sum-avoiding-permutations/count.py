from math import isqrt, factorial
from collections import defaultdict
from itertools import combinations, permutations
ORDER=(6,19,30,17,8,1,28,21,3,10,15,4,24,26,23,12,13,2,5,22,25,11,14,7,20,27,9,16,29,18)

def count(n,order=None):
    E={i:set(j for j in range(1,n+1) if i!=j and isqrt(i+j)**2==i+j) for i in range(1,n+1)}
    if order is None: order=tuple(range(1,n+1))
    assert sorted(order)==list(range(1,n+1))
    dp={((),()):[1]}; active=[]; future=set(order)
    peak=1; maxwidth=0
    for v in order:
        future.remove(v); allactive=active+[v]; ix=[i for i,a in enumerate(active) if a in E[v]]
        keep=[i for i,a in enumerate(allactive) if E[a]&future]
        nex={}; maxwidth=max(maxwidth,len(allactive))
        for (deg,lab),coeff in dp.items():
            good=[i for i in ix if deg[i]<2]
            for k in range(min(2,len(good))+1):
                for choices in combinations(good,k):
                    if k==2 and lab[choices[0]] and lab[choices[0]]==lab[choices[1]]: continue
                    d=list(deg)+[k]; l=list(lab)+[0]
                    if k:
                        c=max(l)+1; l[-1]=c
                        for i in choices:
                            d[i]+=1
                            old=l[i]
                            if old:l=[c if x==old else x for x in l]
                            else:l[i]=c
                    gone=set(l)-({l[i] for i in keep}|{0})
                    factor=1<<len(gone)
                    ren={0:0}; labels=[]
                    for i in keep:
                        a=l[i]
                        if a not in ren:ren[a]=len(ren)
                        labels.append(ren[a])
                    state=(tuple(d[i] for i in keep),tuple(labels))
                    arr=nex.setdefault(state,[0]*(len(coeff)+k))
                    if len(arr)<len(coeff)+k:arr.extend([0]*(len(coeff)+k-len(arr)))
                    for j,z in enumerate(coeff): arr[j+k]+=factor*z
        active=[allactive[i] for i in keep];dp=nex;peak=max(peak,len(dp))
    assert list(dp)==[((),())]
    coeff=dp[((),())]
    val=sum((-1)**k*c*factorial(n-k) for k,c in enumerate(coeff))
    return val,coeff,peak,maxwidth

if __name__=='__main__':
    for n in range(1,10):
        val,_,_,_=count(n)
        brute=sum(all(isqrt(a+b)**2!=a+b for a,b in zip(p,p[1:])) for p in permutations(range(1,n+1)))
        assert val==brute,(n,val,brute)
    print('Brute checks n=1..9 passed')
    val,coeff,peak,w=count(30,ORDER)
    print('value:',val,'peak:',peak,'width:',w)
    print('coeff:',coeff)
    val2,c2,peak2,w2=count(30,tuple(reversed(ORDER)))
    assert val2==val and c2==coeff
    print('Reverse order exact agreement, peak:',peak2,'width:',w2)
