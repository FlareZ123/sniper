"""All-gap C2 witnesses for multiplicity ratios 4*k:1 and 1:4*k.
Constructive one-hole matching by subtraction and reflection.
"""

def middle(k,e,f):
    assert k>=0 and e>=0 and f>=0
    g=e+f; H=k*g; A=k*f; B=k*e
    if not H:
        return [],[]
    if not e:
        return list(range(H)),list(range(H))
    if not f:
        return list(range(g,H+g)),list(range(H))
    if e<f:
        Y,S=middle(k,f,e)
        return [H+g-1-y for y in reversed(Y)],[H-1-s for s in reversed(S)]
    Y0,S0=middle(k-1,e-f,f)
    Y=(list(range(e+2*A,e+2*A+e)) + list(range(A))
       + [A+g+y for y in Y0])
    S=(list(range(A,A+e)) + list(range(A))
       + [A+e+s for s in S0])
    return Y,S


def check_middle(k,e,f):
    H=k*(e+f); A=k*f; g=e+f
    Y,S=middle(k,e,f)
    assert len(Y)==len(S)==H
    assert sorted(Y)==list(range(A))+list(range(A+g,H+g))
    assert sorted(S)==list(range(H))
    assert all(j+y==e+2*s for j,(y,s) in enumerate(zip(Y,S)))
    return Y


def construct(k,g,t,reverse=False):
    assert k>0 and g>0 and g%2==1 and 0<=2*t<g
    n=(4*k+1)*g; H=k*g; m=2*H; e=g-2*t; f=2*t; d=(e-1)//2; h=(g-1)//2
    a=m+d; b=m+h+4*k*t; L=3*k*g+2*k*t
    X=(list(range(d+1,H)) + [H+y for y in check_middle(k,e,f)]
       + list(range(d)) + [d])
    assert len(X)==m and sorted(X)==list(range(L-m))+list(range(L+g-m,n-m))
    pairs=[]
    for i,x in enumerate(X):
        y=m+x
        pairs.extend([(y,i),((i+1)%m,y)])
    pairs.extend((L+i,L+(i+h)%g) for i in range(g))
    if reverse:
        pairs=[(n-1-u,n-1-v) for u,v in pairs]
        scores=[n-1-b]*g+[n-1-a]*(4*k*g)
    else:
        scores=[a]*(4*k*g)+[b]*g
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
    count=literal=midcount=0
    for k in range(0,16):
        for e in range(0,18):
            for f in range(0,18):
                check_middle(k,e,f);midcount+=1
    for k in range(1,21):
        for g in range(1,26,2):
            for t in range((g+1)//2):
                for rev in (False,True):
                    A,B,s=construct(k,g,t,rev);count+=1
                    if len(s)<=120:check_unit(A,B,s);literal+=1
    for k,g in ((1,10001),(2,1001),(37,301),(100,101),(1000,21),(4095,3)):
        for t in sorted({0,1,(g-1)//4,(g-1)//2}):
            for rev in (False,True):construct(k,g,t,rev);count+=1
    print(f'PASS: {midcount} one-hole matchings, {count} all-even-r exact binary X-ray boards, {literal} literal unit profiles')
if __name__=='__main__':main()
