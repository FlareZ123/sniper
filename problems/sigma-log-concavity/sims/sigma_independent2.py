#!/usr/bin/env python3
"""Independent exact calculations for A45 and weighted ten-type blow-ups."""
from math import comb, factorial, prod
from itertools import product

def stirling(n,k):
    row=[1]+[0]*k
    for _ in range(n): row=[0]+[j*row[j]+row[j-1] for j in range(1,k+1)]
    return row[k]

def sun(n,q):
    ans=0
    for a,b,c in product(range(1,q+1),repeat=3):
        d=q-a-b-c
        if d<0: continue
        ans+=factorial(q)//factorial(d)*stirling(n,a)*stirling(n,b)*stirling(n,c)*((a+d)*(b+d)*(c+d))**n
    return ans

def coefficients(p,k):
    return sum((-1)**(k-j)*comb(k,j)*p(j) for j in range(k+1))//factorial(k)

def profiles(q):
    """One canonical ordered triangle palette per size triple, with orbit size."""
    full=(1<<q)-1
    sub=[[] for _ in range(full+1)]
    for m in range(1,full+1):
        x=m
        while x:
            sub[m].append(x)
            x=(x-1)&m
    for i in range(1,q-1):
        a=(1<<i)-1
        for j in range(1,q-i):
            b=((1<<j)-1)<<i
            for k in range(1,q-i-j+1):
                c=((1<<k)-1)<<(i+j)
                mult=comb(q,i)*comb(q-i,j)*comb(q-i-j,k)
                for d in sub[full^(b|c)]:
                    for e in sub[full^(c|d)]:
                        for f in sub[full^d]:
                            for x in sub[full^(a|f)]:
                                for y in sub[full^(a|x)]:
                                    for z in sub[full^(e|y)]:
                                        for w in sub[full^(b|f|z)]:
                                            yield mult,(a,b,c,d,e,f,x,y,z,w)

def surj(n,k):return sum((-1)**i*comb(k,i)*(k-i)**n for i in range(k+1))
def pin_eval(q,sizes):
    if q<3:return 0
    val={(n,k):surj(n,k) for n in set(sizes) for k in range(1,q+1)}
    ans=0
    for mult,p in profiles(q):
        w=1
        for m,n in zip(p,sizes):w*=val[n,m.bit_count()]
        ans+=mult*w
    return ans

def main():
    a,b,c=[coefficients(lambda q:sun(29,q),k) for k in (5,6,7)]
    print('sun:',a,b,c,'gap:',a*c-b*b)
    assert (a,b,c)==(177559071972417302317422878465438388244791,1100272544016268775992383662820804268903344868958132596,6871318207717052783675226990417335935662711112512284197500511656525)
    def pure(q):
        from itertools import product
        return sum((q-sum(word.count(i)>=2 for i in range(q)))**34 for word in product(range(q),repeat=5))
    s=[coefficients(pure,k) for k in (3,4,5)]
    print('pure:',s,'gap:',s[0]*s[2]-s[1]**2)
    assert s==[266287972371,378016195835186870,586761856987232899479915]
    for q in (3,4,5):
        count=0;best=0;hist={}
        for mult,p in profiles(q):
            count+=mult
            u=prod(x.bit_count() for x in p[:6]);v=prod(x.bit_count() for x in p[6:])
            hist[v]=max(hist.get(v,0),u);best=max(best,u*v**4)
        print(q,'profiles:',count,'max:',best,'conditional maxima:',sorted(hist.items()),flush=True)
        assert best=={3:1,4:512,5:331776}[q]
    assert 512**2<331776
    sizes=(1,1,1,1,1,1,15,15,16,16)
    p={q:pin_eval(q,sizes) for q in (3,4,5)}
    s=[coefficients(lambda q:p.get(q,0),k) for k in (3,4,5)]
    print('68:',s,'gap:',s[0]*s[2]-s[1]**2)
    assert s==[2,169906768753,15767157865981751648500]
if __name__=='__main__':main()
