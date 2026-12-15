"""All-gap C2 witnesses for multiplicity ratios 2*r:1 and 1:2*r.
Uses two independent one-hole matchings, one per parity of the low sums.
"""
from all_even_xray48 import check_middle, check_unit


def construct(r,g,t,reverse=False):
    assert r>0 and g>0 and g%2==1 and 0<=2*t<g
    n=(2*r+1)*g; m=r*g; h=(g-1)//2; d=h-t
    a=m+d; b=m+h+2*r*t
    LA=r*(3*g+2*t-1)//2; LB=LA+r
    assert LA>=m and LB+g<=n
    XA=check_middle(r,d+1,h+t)
    XB=check_middle(r,d,h+t+1)
    assert sorted(XA)==list(range(LA-m))+list(range(LA+g-m,n-m))
    assert sorted(XB)==list(range(LB-m))+list(range(LB+g-m,n-m))
    pairs=[]
    for j in range(m):
        pairs.extend([(m+XA[j],j),(j,m+XB[j])])
    pairs.extend((LA+i,LB+(i+h)%g) for i in range(g))
    if reverse:
        pairs=[(n-1-u,n-1-v) for u,v in pairs]
        scores=[n-1-b]*g+[n-1-a]*(2*r*g)
    else:
        scores=[a]*(2*r*g)+[b]*g
    pairs.sort(key=lambda uv:sum(uv))
    A,B=map(list,zip(*pairs))
    assert sorted(A)==sorted(B)==list(range(n))
    assert [u+v for u,v in pairs]==[i+s for i,s in enumerate(scores)]
    return A,B,scores


def main():
    count=literal=0
    for r in range(1,31):
        for g in range(1,36,2):
            for t in range((g+1)//2):
                for rev in (False,True):
                    A,B,s=construct(r,g,t,rev);count+=1
                    if len(s)<=120:check_unit(A,B,s);literal+=1
    for r,g in ((1,10001),(2,1001),(37,301),(100,101),(1000,21),(4095,3)):
        for t in sorted({0,1,(g-1)//4,(g-1)//2}):
            for rev in (False,True):construct(r,g,t,rev);count+=1
    print(f'PASS: {count} all-even-integer-ratio exact binary X-ray boards, {literal} literal unit profiles')
if __name__=='__main__':main()
