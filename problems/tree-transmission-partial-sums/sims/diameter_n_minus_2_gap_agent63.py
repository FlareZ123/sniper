#!/usr/bin/env python3
"""Integer audit of diameter-(n-2) transmission gap; finite check only."""
from argparse import ArgumentParser

def gaps(values):
    values = sorted(values)
    z = 0
    for k in range(1, len(values)//2+1):
        z += values[-k]-values[k-1]
        yield z

def spider_transmissions(arms):
    n = 1+sum(arms)
    root = sum(a*(a+1)//2 for a in arms)
    yield root
    for a in arms:
        t = root
        for j in range(1,a+1):
            t += n-2*(a-j+1)
            yield t

def target(n,k):
    r=k//2
    c=r*(r+1) if n%2==0 else (r*r if k%2==0 else r*(r+2))
    return c if k==2 else min(c,n-6)

def predicted(n,k,d):
    H=(n-1)//2
    nu=(n-1)%2
    r=k//2
    Q=lambda j:j*(j+nu)
    if nu and d==-1:
        T=Q(H-r+1) if k%2==0 else Q(H-r)
        return min(n-2,Q(r))-max(0,n-2-T)
    R=r if nu==0 and k%2 else r-1
    f=lambda j:Q(j)+2*max(j-d,0)
    L=Q(d)+n-2
    T=f(H-r) if k%2==0 else Q(H-r)
    if nu==0:
        B=Q(r) if k%2==0 else f(r)
    else:
        B=f(r-1) if k%2==0 else Q(r)
    top=sum(nu+1+2*min(j,d) for j in range(H-r,H))
    bot=max(R-d,0)*(max(R-d,0)+1)
    return top+bot-max(0,L-T)-max(0,B-L)

def main():
    p=ArgumentParser();p.add_argument('--max-n',type=int,default=150);a=p.parse_args()
    count=0;count_gaps=0
    for n in range(4,a.max_n+1):
        H=(n-1)//2
        path=list(gaps(spider_transmissions((n-1,))))
        best=[None]*(n//2)
        for short in range(1,(n-2)//2+1):
            d=H-1-short
            vals=list(gaps(spider_transmissions((1,short,n-2-short))))
            count+=1
            for k,(ref,v) in enumerate(zip(path,vals),1):
                delta=ref-v
                if k>=2:
                    assert delta==predicted(n,k,d),(n,k,short,delta,predicted(n,k,d))
                    if best[k-1] is None or delta<best[k-1]:best[k-1]=delta
                    count_gaps+=1
        for k in range(2,n//2+1):
            assert best[k-1]==target(n,k),(n,k,best[k-1],target(n,k))
    print(f'PASS n=4..{a.max_n}, {count} spiders, {count_gaps} gap identities')
if __name__=='__main__':main()
