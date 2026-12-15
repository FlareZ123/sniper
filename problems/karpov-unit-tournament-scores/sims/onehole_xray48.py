"""Exact all-gap binary X-ray construction for score multiplicity ratio 4:1.
No optimization or floating point. Python 3 standard library only.
"""

def construct(g,t,reverse=False):
    assert g>0 and g%2==1 and 0<=2*t<g
    n=5*g; m=2*g; e=g-2*t; d=(e-1)//2; h=(g-1)//2
    a=m+d; b=m+h+4*t; L=3*g+2*t
    # Assign all m row labels to adjacent pairs of low columns on a cycle.
    X=(list(range(d+1,g)) + list(range(2*g+2*t,3*g))
       + list(range(g,g+2*t)) + list(range(d)) + [d])
    assert len(X)==m and sorted(X)==list(range(g+2*t))+list(range(2*g+2*t,3*g))
    pairs=[]
    for i,x in enumerate(X):
        y=m+x
        pairs.extend([(y,i),((i+1)%m,y)])
    # High class: regular odd-order board on the reserved interval.
    pairs.extend((L+i,L+(i+h)%g) for i in range(g))
    if reverse:
        pairs=[(n-1-u,n-1-v) for u,v in pairs]
        scores=[n-1-b]*g+[n-1-a]*(4*g)
    else:
        scores=[a]*(4*g)+[b]*g
    pairs.sort(key=lambda uv:sum(uv))
    A,B=map(list,zip(*pairs))
    assert sorted(A)==sorted(B)==list(range(n))
    assert [u+v for u,v in pairs]==[i+s for i,s in enumerate(scores)]
    return A,B,scores


def check_unit(A,B,scores):
    n=len(scores); C=list(range(n-1,-1,-1));d=[0]*n
    for i in range(n):
        for j in range(i+1,n):
            v=(A[i]>A[j])+(B[i]>B[j])+(C[i]>C[j])
            assert v in (1,2)
            if v==2:d[i]+=1
            else:d[j]+=1
    assert d==scores


def main():
    count=literal=0
    for g in range(1,102,2):
        for t in range((g+1)//2):
            for rev in (False,True):
                A,B,s=construct(g,t,rev);count+=1
                if g<=15:check_unit(A,B,s);literal+=1
    for g in (103,201,999,1001,10001):
        for t in (0,1,(g-1)//4,(g-1)//2):
            for rev in (False,True):construct(g,t,rev);count+=1
    print(f'PASS: {count} exact binary X-ray boards, {literal} literal unit profiles')
if __name__=='__main__':main()
