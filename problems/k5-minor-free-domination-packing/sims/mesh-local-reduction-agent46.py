"""Exact local-reduction enumeration for the m=4 cubical mesh, Python 3."""
import itertools as I

def mesh(m):
    V=sorted(v for v in I.product(range(m+1),repeat=3) if 0 in v or m in v)
    idx={v:i for i,v in enumerate(V)}
    N=[0]*len(V); L=0
    for i,v in enumerate(V):
        if sum(v)%2==0: L|=1<<i
        for d in range(3):
            if v[d]<m:
                w=v[:d]+(v[d]+1,)+v[d+1:]
                if w in idx and any(v[j] in (0,m) for j in range(3) if j!=d):
                    j=idx[w]; N[i]|=1<<j; N[j]|=1<<i
    return V,N,L

def bits(s):
    while s:
        b=s&-s; s-=b
        yield b.bit_length()-1

def matching(N,L,R):
    match={}
    def aug(i,seen):
        for j in bits(N[i]&R):
            if j in seen: continue
            seen.add(j)
            if j not in match or aug(match[j],seen):
                match[j]=i
                return True
        return False
    return sum(aug(i,set()) for i in bits(L))

def check(m,k,stop=False):
    V,N,L=mesh(m); n=len(V); R=((1<<n)-1)^L
    count=candidates=0; best=witness=None; reducible=False
    def dfs(start,remaining,A,B,labels):
        nonlocal count,candidates,best,witness,reducible
        if remaining==0:
            count+=1
            left=B&L; right=B&R
            if max(left.bit_count(),right.bit_count())>2*k: return False
            candidates+=1
            cost=B.bit_count()-matching(N,left,right)
            if best is None or cost<best:
                best=cost; witness=tuple(V[i] for i in labels)
            if cost<=2*k:
                reducible=True
                return stop
            return False
        for i in range(start,n-remaining+1):
            if A&N[i]: continue
            if dfs(i+1,remaining-1,A|1<<i,B|N[i]|1<<i,labels+[i]): return True
        return False
    dfs(0,k,0,0,[])
    return count,candidates,best,witness,reducible

if __name__=="__main__":
    for k,expected in [(1,(98,0)),(2,(4561,0)),(3,(134228,1032))]:
        ans=check(4,k)
        print(k,ans)
        assert ans[:2]==expected and not ans[-1]
        if k==3: assert ans[2]==7
    ans=check(4,4,True)
    print(4,ans)
    assert ans[-1] and ans[2]==8
