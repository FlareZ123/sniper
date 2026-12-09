from math import isqrt, prod
from itertools import combinations_with_replacement, permutations
from functools import lru_cache

def sc3(q): return 2*q+1+isqrt(12*q+4)

def obstruction(a,c):
    # Two-branch prefix tree: k shared colors in rows 1,2.
    l,m,n,o,p=a
    for k in range(1,l+1):
        for priority in (0,1):
            x,y=k,l-k
            for depth,b in enumerate(c[:5],1):
                if depth==5 and x: break
                if priority==0:
                    use=min(x,b);x-=use;b-=use;y=max(0,y-b)
                else:
                    use=min(y,b);y-=use;b-=use;x=max(0,x-b)
                if not x and not y: return True
                if depth==4 and x: break
                if depth<4: x*=a[depth+1]
                if depth<5: y*= (m-k if depth==1 else a[depth])
    return False

@lru_cache(None)
def block4(a):
    z=max(a);best=10**9
    for A,B,C,D in set(permutations(a)):
        if A!=min(a):continue
        for x in range(z+1):
            for y in range(x,z+1):
                u=max(0,A-x,C-y);v=max(0,B-x,D-y)
                best=min(best,x*y+u*v)
    return best

def balanced_bound(q,D,w):
    if q*w[0]<D: return q
    for k in range(1,6):
        if q*w[k]<D:
            return k*q+(q*w[k-1]-D)//(w[k-1]-w[k])+1
    raise AssertionError("w(6)=0")

def lower(q, stronger=True):
    s=sc3(q);best=s+q+3
    for a in combinations_with_replacement(range(2,q+2),5):
        if s+a[3]+a[4]>=best: continue
        A=sum(a); D=prod(a); w=[D//prod(a[:k]) for k in range(1,6)]+[0]
        B=balanced_bound(q,D,w)
        if not stronger:
            best=min(best,max(s+a[3]+a[4],A+B))
            continue
        if A+B>=best: continue
        def rec(c,left,cost,W):
            nonlocal best
            i=len(c); size=i+1
            if A+cost+size*left>=best or W>=D: return
            if i==5:
                c=c+[left]; cost+=6*left
                if A+cost>=best: return
                if cost+sum(a[:3])<s: return
                u=c[0]; l,m,n=(v-u for v in a[:3])
                if l<=0 or c[1]>=l*m-max(0,l+m-n)**2//4: return
                if c[1]>=block4(tuple(v-u for v in a[:4])):return
                if obstruction(a,c): return
                best=A+cost
                return
            for count in range(left,-1,-1):
                if A+cost+count*size+(left-count)*(size+1)>=best: break
                rec(c+[count],left-count,cost+count*size,W+count*w[i])
        rec([],q,0,0)
    return best

def upper(q): return q+min(5*t+16*q//(3*t) for t in range(1,q+1))
if __name__=='__main__':
    expected=[25,29,32,35,38,41,44,47,51,54,57,60,63,66,69,72,75,
              71,73,76,78,80,83,85,89,92,94,96,99,101,103,105]
    budgets=[22,24,27,30,34,37,40,43]
    for q,want in zip(range(5,37),expected):
        a,b=lower(q,q<=21),upper(q)
        assert a==want,(q,a,want)
        assert (budgets[q-5] if q<=12 else b)<a
        print(q,a,b,"PASS",flush=True)
