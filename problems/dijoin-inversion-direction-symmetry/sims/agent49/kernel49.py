"""One-sided kernel-witness incidence, using two-kernel necessary condition."""
from functools import lru_cache as cache
from tight import G,SG,base_graph,intersect_tail,iso
from update143 import restriction

@cache(None)
def quotient_bound(n,d,r,g,a,q,j):
    nn=n-q;dd=d-2*q+j;rr=r-j;gg=g+j
    assert 0<=rr<=min(dd,2*nn-dd),(n,d,r,g,a,q,j,nn,dd,rr)
    cap=2*n-d+g-1
    lo=max(0,a-q);hi=min(a-j,(dd+rr)//2,nn)
    if lo>hi:return 0
    k=(dd-gg+2)//2
    v=SG(nn)
    if k>0:v=min(v,base_graph(nn,dd,rr,gg))
    if v and cap<nn:v=min(v,restriction(nn,cap,lo,hi))
    return v

@cache(None)
def kernel_fixed(n,d,r,g,a,s):
    m=(d-r)//2
    if not 0<=s<=min(a,r) or not 0<=a-s<=m:return 0
    h=max(0,(a-g+2)//2)
    if not h:return SG(n)
    best=SG(n)
    for q in range(h,0,-1):
        num=0
        for j in range(max(0,q-a+s),min(q,s)+1):
            c=G(s,j)*G(a-s,q-j)*(1<<((q-j)*(s-j)))
            if c:num+=c*quotient_bound(n,d,r,g,a,q,j)
        best=min(best,2*num//G(h,q))
    return best

@cache(None)
def kernel_range(n,d,r,g,lo,hi,slo,shi):
    m=(d-r)//2
    return max((kernel_fixed(n,d,r,g,a,s) for a in range(max(lo,0),min(hi,m+r)+1) for s in range(max(0,a-m,slo),min(a,r,shi)+1)),default=0)

if __name__=='__main__':
    for n,d,r,a,s,g in [(47,49,45,23,20,2),(47,50,44,23,20,2),(47,61,33,23,10,2),(47,76,18,18,3,2),(47,85,9,17,3,2),(45,76,14,17,2,1)]:
        print(n,d,r,a,s,g,'old',base_graph(n,d,r,g).bit_length(),'new',kernel_fixed(n,d,r,g,a,s).bit_length(),flush=True)
