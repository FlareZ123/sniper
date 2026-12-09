"""Exact schedule diagnostics for the enlarged two-phase PSD family."""
from itertools import combinations

def family(k):
    p=k-2
    assert p>=3
    A=[set() for _ in range(k)]
    def edge(a,b):
        A[a].add(b); A[b].add(a)
    def vertex(att):
        i=len(A); A.append(set())
        for a in att: edge(i,a)
        return i
    def block(att,cycle=False):
        vs=[vertex(a if isinstance(a,tuple) else (a,)) for a in att]
        for a,b in zip(vs,vs[1:]): edge(a,b)
        if cycle: edge(vs[-1],vs[0])
        return vs
    z,w=p,p+1
    for a,b in combinations(range(p),2): edge(a,b)
    edge(z,w)
    slow=[vertex((0,))]
    for i in range(p-1): slow.append(block([i,*range(i),i+1])[0])
    slow.append(block([p-1,*range(1,p-1),(0,z,w)])[0])
    block([0,*range(2,p),(1,z,w)])
    slow.append(block([(0,z,w),1,*range(3,p),(2,z,w)],True)[0])
    for i in range(2,p-1): block([i,*range(i+2,p),(i+1,z,w)])
    block([p-1,z]); vertex((w,))
    return A,list(range(k)),slow

def schedule(A,seed):
    W=set(range(len(A)))-set(seed); sizes=[]; hist=[]
    while W:
        todo=set(W); cs=[]; targ=set()
        while todo:
            q=[todo.pop()]; C=set(q)
            for v in q:
                for u in A[v]&todo: todo.remove(u); q.append(u); C.add(u)
            cs.append(C)
            for v in set().union(*(A[u] for u in C))-W:
                n=A[v]&C
                if len(n)==1: targ.update(n)
        if not targ: return None,hist
        sizes.append(len(targ)); hist.append((len(W),len(cs),sorted(targ))); W-=targ
    return sizes,hist

def connected(A):
    seen={0}; q=[0]
    for v in q:
        for u in A[v]-seen: seen.add(u); q.append(u)
    return len(seen)==len(A)

def scores(k):
    for a in range(k-2):
        for j in range(a+1):
            K=k-j
            A=lambda a,j: min(a,k-j-1)+1
            B=lambda a,j: min(a,k-j-2)+1
            if j<a:
                assert 2*B(a,j)>=A(a,j)+1
                assert A(a,j)+B(a+1,j)-B(a,j)-A(a,j+1)==int(a!=K-2)
    for R in range(2,k+1):
        loss=int(R<k)
        tail=4 if R==2 else 2*R-1
        assert 1+(R-R*R)//2-loss+R+tail<=5
        assert 1+(R-R*R)//2-loss+R+2<=3
    if k>=9:
        for j in range(4):
            ell=int(j>0)+max(0,j-2)
            prefix=k+(k-2)*(k-1)//2+j*(k-1)-j*(j-1)//2-ell
            assert prefix+3*(k-j)+1<=k*k-k+3

if __name__=='__main__':
    for k in range(5,41):
        A,S,T=family(k)
        assert len(A)==k*k-k+3 and connected(A)
        assert len(T)==k
        f,_=schedule(A,S); s,h=schedule(A,T)
        assert f==[len(A)-k]
        assert s==[1]*(len(A)-k)
        assert all(c==1 for _,c,_ in h)
        scores(k)
    for k in range(41,81): scores(k)
    print('PASS 36 connected schedules for k=5..40; score checks k=5..80')
