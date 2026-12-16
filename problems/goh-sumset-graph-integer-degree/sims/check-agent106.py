from itertools import combinations

checks=0
for L in range(1,11):
    for mask in range(1<<(L-1)):
        A=(0,)+tuple(i for i in range(1,L) if mask>>(i-1)&1)+(L,)
        for bmask in range(1,(1<<len(A))-1):
            B=tuple(x for i,x in enumerate(A) if bmask>>i&1)
            C=tuple(x for i,x in enumerate(A) if not bmask>>i&1)
            S={x+y for x in A for y in B}
            delta=min(sum(x!=y and x+y not in S for y in C) for x in C)
            m,n=len(B),len(C)
            h=L+1-len(A)
            assert delta<=h+1
            assert delta<=len(S)-len(A) or len(S)>=3*m+n-2
            if n>=2*m-1:
                assert delta*(3*m+n-2)<=(n-1)*len(S)
            if len(A)<=8:
                assert m*delta<=len(S)
            checks+=1
print("exhaustive colored normalized sets, span <=10:", checks)
for h in range(50):
    for m in range(1,100):
        B=range(m)
        C=range(m+h,m+2*h+2)
        A=list(B)+list(C)
        S={x+y for x in A for y in B}
        d=min(sum(x!=y and x+y not in S for y in C) for x in C)
        assert d==h+1
        if m>=h+1:
            assert len(S)==2*m+2*h+1
print("sharp hole examples:",50*99)
