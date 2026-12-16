"""Exact diagnostics for critical-root sparse-deficit classifications.
All computations use Python integers. The all-order proof is separate.
"""
from collections import Counter
from itertools import combinations_with_replacement

def gaps(V,L,end):
    """B=V/(1-z^L+(1-z)V); inclusive zero-based end."""
    v=Counter(V); b=[]
    for n in range(end+1):
        x=v[n]+(b[n-L] if L is not None and n>=L else 0)
        for i,k in v.items():
            if i<=n: x-=k*b[n-i]
            if i<n: x+=k*b[n-i-1]
        b.append(x)
    return b

def coefficients(V,L):
    v=Counter(V); r=[1+v[i] for i in range(L)]
    c=[2*r[i-1]-r[i] for i in range(1,L)]+[2*r[-1]]
    return c if c[0]==1 and min(c)>=0 else None

def literal(c,end):
    L=len(c); h=[]; b=[]; T=1
    for n in range(end+1):
        y=(1 if n<L else 0)+sum(c[i-1]*h[n-i] for i in range(1,min(n,L)+1))
        b.append(T-y); h.append(y); T+=y
    return b

def ap_complete(a,d,t,L):
    return (d==1 and t%(2*a)==0 and L==2*a+t) or (d==a and t%(a+1)==0 and L==a*(t+1)+1)

def check_ap():
    total=complete=0
    for a in range(2,11):
      for d in range(1,11):
       for t in range(1,19):
        V=tuple(a+j*d for j in range(t))
        Ls=set(range(V[-1]+1,V[-1]+8))
        if d==1:Ls.update((2*a+t,2*a+t+1))
        if d==a:Ls.update((a*(t+1),a*(t+1)+1,a*(t+1)+2))
        for L in sorted(Ls):
            if L<=V[-1]:continue
            b=gaps(V,L,2*L-2);expect=ap_complete(a,d,t,L)
            assert (min(b)>=0)==expect,(a,d,t,L,b)
            total+=1
            if expect:
                complete+=1; c=coefficients(V,L)
                B=gaps(V,L,4*L); assert B==literal(c,4*L)
                if d==1:
                    P=a+t; residues={a+2*a*j+i for j in range(t//(2*a)) for i in range(a)}
                else:
                    P=a*(t+1); residues={a+(a+1)*j for j in range(a*t//(a+1))}
                assert B==[int(n%P in residues) for n in range(len(B))]
    print('AP',total,'complete',complete)

def check_small():
    exceptions={(8,(2,3,4,5)),(9,(2,4,6)),(16,(3,6,9,12))};seen=set();total=0
    for L in range(2,25):
      for e in range(5):
       for V in combinations_with_replacement(range(2,L-1),e):
        c=coefficients(V,L)
        if c is None:continue
        total+=1; b=gaps(V,L,2*L-2);expect=not V or (L,V) in exceptions
        assert (min(b)>=0)==expect,(L,V,b)
        if V and expect:
            seen.add((L,V));assert gaps(V,L,4*L)==literal(c,4*L)
    assert seen==exceptions
    print('SMALL',total,'nonzero complete',len(seen))

if __name__=='__main__':
    check_ap();check_small()
