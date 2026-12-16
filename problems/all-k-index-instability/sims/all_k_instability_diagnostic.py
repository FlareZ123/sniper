"""Independent small group checks of the all-k-instability theorem."""
from itertools import product,combinations
from math import prod
from functools import lru_cache

@lru_cache(None)
def types(n,low=2):
    if n==1:return ((),)
    out=[]
    for d in range(low,n+1):
        if n%d==0:
            out.extend((d,)+tail for tail in types(n//d,d) if not tail or tail[0]%d==0)
    return tuple(out)

def graph_ops(T):
    V=list(product(*(range(d) for d in T)));n=len(V);ind={v:i for i,v in enumerate(V)}
    add=[[ind[tuple((a+b)%d for a,b,d in zip(x,y,T))] for y in V] for x in V]
    neg=[ind[tuple(-a%d for a,d in zip(x,T))] for x in V]
    sub=[[add[i][neg[j]] for j in range(n)] for i in range(n)]
    def difference(A):return frozenset(sub[a][b] for a in A for b in A)
    def neighborhoods(D):return [sum(1<<add[i][d] for d in D) for i in range(n)]
    return n,difference,neighborhoods

def sizes(N):
    n=len(N);F=(1<<n)-1;C=[F^v for v in N];out=set()
    def visit(R,P,X):
        if not (P|X):
            out.add(R.bit_count());return len(out)>1
        U=P|X;u=max((i for i in range(n) if U>>i&1),key=lambda j:(P&C[j]).bit_count())
        V=P&~C[u]
        while V:
            v=V&-V;j=v.bit_length()-1
            if visit(R|v,P&C[j],X&C[j]):return True
            V^=v;P^=v;X|=v
        return False
    visit(1,C[0],0);return out

def exists_pack(N,k):
    n=len(N);F=(1<<n)-1;C=[F^v for v in N]
    def visit(P,r):
        if r==0:return True
        while P.bit_count()>=r:
            v=P&-P;j=v.bit_length()-1;P^=v
            if visit(P&C[j],r-1):return True
        return False
    return visit(C[0],k-1)

def predicts(T):
    n=prod(T)
    if n<=5:return True
    if n%3==0:return T[-1]>3
    if len(T)==1:return n not in (7,11)
    return len(T)==2 and T[0]==2 and T[1]>=10 and T[1]%3==1

def check(T):
    n,diff,neigh=graph_ops(T)
    yes=predicts(T)
    if yes:
        cache={}
        for k in range(2,n//3+1):
            for A in combinations(range(1,n),k-1):
                D=diff((0,)+A)
                if D not in cache:cache[D]=len(sizes(neigh(D)))>1
                if cache[D]:break
            else:raise AssertionError((T,k,'expected unstable'))
    elif T[-1] in (2,3,4,5,7):
        assert all(len(sizes(neigh(diff((0,a)))))==1 for a in range(1,n))
    elif T==(11,):
        assert all(len(sizes(neigh(diff((0,)+A))))==1 for A in combinations(range(1,n),2))
    else:
        assert all(not exists_pack(neigh(diff((0,)+A)),n//3) for A in combinations(range(1,n),2)),T
    return yes

if __name__=='__main__':
    total=positive=0
    for n in range(1,31):
        for T in types(n):
            z=check(T);total+=1;positive+=z
            print(T,z,flush=True)
    print('PASS',total,'abelian group types;',positive,'qualify')
