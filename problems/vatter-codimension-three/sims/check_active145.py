from itertools import product
from math import comb,factorial
from collections import Counter

def parts(n):
    def go(a,blocks):
        if len(a)==n:
            yield tuple(a),len(blocks),__import__('math').prod(factorial(b-1) for b in blocks);return
        for i in range(len(blocks)):
            blocks[i]+=1;yield from go(a+[i],blocks);blocks[i]-=1
        yield from go(a+[len(blocks)],blocks+[1])
    return list(go([],[]))

def poly_hom(R,C,edges):
    N=R+C;ans=[0]*(N+1)
    for opts in product((-1,0,1),repeat=len(edges)):
        G=[[] for _ in range(N)];upper=[0]*N;sign=1
        for (i,j),q in zip(edges,opts):
            if q>=0:
                sign=-sign;upper[i]=1;G[i].append((j,q));G[j].append((i,-q))
        d={};p=[sign]
        for start in range(N):
            if start in d:continue
            d[start]=0;todo=[start];l=u=0;ok=True
            while todo:
                i=todo.pop();di=d[i];l=max(l,-di);u=max(u,di+upper[i])
                for j,q in G[i]:
                    if j in d:
                        if d[j]!=di+q:ok=False
                    else:d[j]=di+q;todo.append(j)
            if not ok:p=[];break
            c=1-l-u
            p=[c*(p[i] if i<len(p) else 0)+(p[i-1] if i else 0) for i in range(len(p)+1)]
        for i,v in enumerate(p):ans[i]+=v
    return ans

def active_polynomial(k):
    ps=parts(k);types=Counter();out=[0]*(2*k+1)
    for a,R,wa in ps:
        for b,C,wb in ps:
            es=tuple(sorted(set(zip(a,(R+j for j in b)))))
            types[R,C,es]+=wa*wb
    for (R,C,es),w in types.items():
        for i,v in enumerate(poly_hom(R,C,es)):out[i]+=w*v
    return out

def pred(k):
    C=lambda n:comb(k,n) if n<=k else 0
    a=C(2);b=2*C(3)+3*C(4);c=6*C(4)+20*C(5)+15*C(6);d=24*C(5)+130*C(6)+210*C(7)+105*C(8)
    N2=a*a+2*b;N3=2*c+2*a*b;N4=2*d+2*a*c+b*b;J3=12*(C(3)+C(4))
    return [1,2*a,k-2*a+N2,(2*k+4)*a-2*N2+N3,(1-2*k)*a+(k+3)*N2-3*N3+2*J3+N4]
for k in range(2,6):
    p=active_polynomial(k);assert p[::-1][:5]==pred(k),(k,p,pred(k));print('k',k,'numerator coefficients',p[::-1],flush=True)
