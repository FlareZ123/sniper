from fractions import Fraction as F
from itertools import product, combinations
from math import prod

def strict(h): return all(x<y for x,y in zip(h,h[1:])) and all(x>=0 for x in h)

def paths(I,T,N,delayed):
    # Each record: (first active index, heights just after up, microstep outputs, R outputs).
    def go(t,b,h,rec):
        if b==len(I):
            yield tuple(rec); return
        up=tuple(x+1 for x in h)
        if delayed and t==1: up=(0,)+up[1:]
        def micros(v,M):
            if len(M)==N:
                yield v,tuple(M); return
            for d in product((0,1),repeat=len(v)):
                out=tuple(x-y for x,y in zip(v,d))
                if strict(out):yield from micros(out,M+[out])
        for k,M in micros(up,[]):
            for l in product(*(range(0 if j==0 else k[j-1]+1,x+1) for j,x in enumerate(k))):
                if T[b]==t and l[0]!=0:continue
                if delayed and t==1 and l[0]!=0:continue
                cut=int(T[b]==t)
                yield from go(t+1,b+cut,l[cut:],rec+[(b,up,M,l)])
    yield from go(1,0,I,[])

def weights(rec,N,c):
    dz=da=0; w=F(1)
    for b,up,M,l in rec:
        k=M[-1] if M else up
        dz+=sum(up)-sum(k); da+=sum(k)-sum(l)
        w*=prod(x+1 for x in k)
        for x,y in zip(k,l):
            for h in range(y+1,x+1): w*=F(h+c,h+1)
    return dz,da,w/N**dz

def lift(rec,T,N):
    token=0; result=[]; mark=None
    for t,(b,up,M,l) in enumerate(rec,1):
        if token is None:
            result.append((b,up,M,l));continue
        j=token-b; u=list(up);u[j]+=1; assert strict(u)
        newup=tuple(u); k=up; outM=[]
        for v in M:
            newv=list(v);newv[j]+=1
            while j+1<len(v) and newv[j]==v[j+1]:
                assert k[j+1]==v[j+1]+1
                newv[j]-=1;newv[j+1]+=1;j+=1;token+=1
            assert strict(newv) and all(x-y in (0,1) for x,y in zip(u,newv)), (rec,T,t,j,k,v,u,newv)
            u=newv;k=v;outM.append(tuple(u))
        out=list(l);out[j]+=1
        if j+1<len(l) and u[j]>=l[j+1]:
            assert u[j]==l[j+1] and u[j+1]>=l[j+1]+1
            out[j]-=1;out[j+1]+=1;j+=1;token+=1
        if T[token]==t:
            assert j==0 and l[0]==0 and out[0]==1
            out[0]=0;mark=token;token=None
        assert all(0<=y<=x for x,y in zip(u,out)) and all(x<y for x,y in zip(u,out[1:]))
        result.append((b,newup,tuple(outM),tuple(out)))
    assert token is None and mark is not None
    return tuple(result),mark

def test():
    count=0; cases=0; minratio=None
    for N in (1,2):
      for r in (1,2,3):
       for J in combinations(range(1,4),r-1):
        I=(0,)+J
        for T in combinations(range(1,5),r):
         # Keep the diagnostic bounded; all proof statements are independent of this scan.
         if r==3 and T[-1]>3:continue
         seen=set(); ordinary=set(paths(I,T,N,False));cases+=1
         for old in paths(I,T,N,True):
            new,mark=lift(old,T,N)
            assert new in ordinary and (new,mark) not in seen
            seen.add((new,mark));count+=1
            for c in (F(0),F(1,3),F(1)):
                z,a,w=weights(old,N,c);Z,A,W=weights(new,N,c)
                ratio=W/(w*F(1+c,2));assert (Z,A)==(z,a+1) and ratio>=2
                minratio=ratio if minratio is None else min(minratio,ratio)
    print('PASS',cases,'configurations,',count,'injective lifted ensembles; minimum normalized ratio',minratio)
if __name__=='__main__':test()
