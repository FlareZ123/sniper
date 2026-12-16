"""Exact diagnostics for v=1 signed-injection and zero-arm moment identities."""
from overlap107 import *

def signed(p,q,r,s,t,u):
    # p=(1,-1), q=(-1,1), r=(1,0), s=(0,1), t=(-1,0), u=(0,-1)
    ans=0
    for a,c,d,e,f,g in product(*[range(x+1) for x in (p,q,r,s,t,u)]):
        if a-c+d-f>=0 and c-a+e-g>=0:
            ans+=(-1)**(a+c+d+e+f+g)*comb(p,a)*comb(q,c)*comb(r,d)*comb(s,e)*comb(t,f)*comb(u,g)
    return ans

def one_negative(p,q,r,s,t,u):
    assert t+u==1
    if u:return one_negative(q,p,s,r,1,0)
    if s:return 0
    return sum(comb(p,a)*comb(r,d)*comb(q,a+d) for a in range(p+1) for d in range(r+1) if a+d<=q)

def zeroarm(v,w,s,b,z):
    const=F(comb(s+z+b-1,b)*factorial(s+v+w-1)*factorial(b)*factorial(s+z-1),factorial(s-1)*factorial(s+v+z+w+b))
    return const*sum((-1)**l*comb(w,l)*comb(b+w-l,w)*F(factorial(s+v+l+z-1)*factorial(s+l-1),factorial(s+v+l-1)*factorial(s+l+z-1)) for l in range(min(w,b)+1))

if __name__=='__main__':
    n=0
    for p,q,r,s in product(range(7),repeat=4):
        for t,u in [(0,0),(1,0),(0,1)]:
            x=signed(p,q,r,s,t,u);assert x>=0
            if t+u:assert x==one_negative(p,q,r,s,t,u)
            n+=1
    print('signed cases:',n)
    n=0
    for v,w,s,b,z in product(range(1,5),range(7),range(1,5),range(7),range(1,5)):
        x=zeroarm(v,w,s,b,z)
        assert x==alt(terms(0,v,w,s,b,z))==direct(0,v,w,s,b,z) and x>0
        n+=1
    print('zero-arm exact three-way cases:',n)
    print('v=2 pointwise obstruction:',signed(1,0,0,1,2,0));assert signed(1,0,0,1,2,0)==-1
