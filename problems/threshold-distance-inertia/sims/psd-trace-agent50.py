"""Exact checks for psd-trace-agent50.md; no third-party dependencies."""
from fractions import Fraction as Q
from itertools import product

def det(d):
    p,q=0,1
    for x in d: p,q=q,x*q-2*p
    return q

def interior(k):
    if k==0: return {()}
    if k==1: return {(1,)}
    prev=interior(k-1)
    return {(1+2*det(d[1:]),)+d for d in prev} | {d+(1+2*det(d[:-1]),) for d in prev}

def extremizers(L):
    out=set()
    for C in interior(L-2):
        a=2*det(C[1:]) if C else 0
        c=2*det(C[:-1]) if C else 0
        for x,y in [(1,2**(L-1)),(2**(L-1),1)]: out.add((a+x,)+C+(c+y,))
    return out

def exhaustive(L):
    # The coordinate caps are from the preceding Agent51 theorem.
    caps=[2**(i+1)+2**(L-i)-4 for i in range(L)]
    target=2**L+3*L-7
    out=set(); count=0
    def rec(d,p,q,t):
        nonlocal count
        i=len(d)
        if i==L-1:
            y,r=divmod(2*p,q)
            if r==0 and 1<=y<=caps[i]:
                count+=1
                assert t+y<=target,(d,y,t+y,target)
                if t+y==target: out.add(d+(y,))
            return
        for x in range(max(1,2*p//q+1),caps[i]+1):
            rec(d+(x,),q,x*q-2*p,t+x)
    rec((),0,1,0)
    return count,out

def g(X,a): return max(Q(0), Q(2*a-X-3)+Q(X+1,a))

if __name__ == "__main__":
    for L in range(2,7):
        es=extremizers(L)
        count,actual=exhaustive(L)
        assert es==actual,(L,es^actual)
        print(L,count,len(es),2**L+3*L-7,flush=True)
    for L in range(2,15):
        es=extremizers(L)
        assert len(es)==(2 if L==2 else 2**(L-2))
        for d in es:
            assert det(d)==0 and sum(d)==2**L+3*L-7 and all(det(d[:i])>0 for i in range(1,L))
    print("all constructive tests through L=14 passed")
    for X,Y in product([2,4,8,16,32,64],repeat=2):
        K=X*Y-X-Y+5
        for a,c in product(range(1,X),range(1,Y)):
            M=X*c+a
            for b in (1,M):
                f=Q(b,a*c)+Q(X*c,a*b)+Q(Y*a,c*b)+g(X*Y,b)
                assert f<=K+g(X,a)+g(Y,c),(X,Y,a,c,b)
    print("all algebraic endpoint tests through X,Y=64 passed")
