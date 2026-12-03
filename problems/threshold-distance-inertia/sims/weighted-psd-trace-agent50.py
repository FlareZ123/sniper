"""Exact checks for weighted-psd-trace-agent50.md."""
from fractions import Fraction as Q
from itertools import product

def det(d,w):
    p,q=0,1
    for x in d: p,q=q,x*q-w*p
    return q

def interior(k,w):
    if k==0: return {()}
    if k==1: return {(1,)}
    prev=interior(k-1,w)
    return {(1+w*det(d[1:],w),)+d for d in prev} | {d+(1+w*det(d[:-1],w),) for d in prev}

def target(L,w): return (w**L-w)//(w-1)+(w+1)*(L-1)-w

def extremizers(L,w,positive=False):
    out=set()
    for C in interior(L-2,w):
        a=w*det(C[1:],w) if C else 0
        c=w*det(C[:-1],w) if C else 0
        W=w**(L-1)+int(positive)
        for x,y in [(1,W),(W,1)]: out.add((a+x,)+C+(c+y,))
    if positive and L==w==2: out.add((2,2))
    return out

def exhaustive(L,w,positive=False):
    caps=[int(positive)+sum(w**j for j in range(1,i+1))+sum(w**j for j in range(1,L-i)) for i in range(L)]
    out=set(); count=0
    def rec(d,p,q,t):
        nonlocal count
        i=len(d)
        if i==L-1:
            y,r=divmod(w*p,q)
            if positive: y+=1
            if (positive or r==0) and 1<=y<=caps[i]:
                e=d+(y,)
                D=y*q-w*p
                if positive and any(D>det(e[:j],w)*det(e[j+1:],w) for j in range(L)): return
                count+=1
                assert t+y<=target(L,w)+int(positive),(w,d,y,t+y,target(L,w))
                if t+y==target(L,w)+int(positive): out.add(e)
            return
        for x in range(max(1,w*p//q+1),caps[i]+1):
            rec(d+(x,),q,x*q-w*p,t+x)
    rec((),0,1,0)
    return count,out

def g(X,a,w): return max(Q(0), Q(w*a-X-w-1)+Q(X+1,a))

if __name__ == "__main__":
    for w in range(2,7):
        for L in range(2,5):
            for positive in (False,True):
                count,actual=exhaustive(L,w,positive)
                assert extremizers(L,w,positive)==actual
                print(w,L,positive,count,len(actual),target(L,w)+int(positive),flush=True)
        for L in range(2,11):
            for positive in (False,True):
                es=extremizers(L,w,positive)
                assert len(es)==(3 if positive and L==w==2 else (2 if L==2 else 2**(L-2)))
                for d in es:
                    D=det(d,w)
                    assert (D>0 if positive else D==0) and sum(d)==target(L,w)+int(positive)
                    assert all(det(d[:i],w)>0 for i in range(1,L))
                    if positive: assert all(D<=det(d[:i],w)*det(d[i+1:],w) for i in range(L))
        for X,Y in product([w,w*w,w**3],repeat=2):
            K=(X-1)*(Y-1)//(w-1)+w+2
            for a,c in product(range(1,(X-1)//(w-1)+1),range(1,(Y-1)//(w-1)+1)):
                M=X*c+a
                for b in (1,M):
                    f=Q(b,a*c)+Q(X*c,a*b)+Q(Y*a,c*b)+g(X*Y,b,w)
                    assert f<=K+g(X,a,w)+g(Y,c,w),(w,X,Y,a,c,b)
    print("all weighted tests passed")
