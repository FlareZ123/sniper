"""Literal second-Weyr pairing identity and joint incidence checks."""
from itertools import product
from random import Random
from test_signed_binary_smith33 import rank,literal_nullity
from joint_rho33 import orth_pairs,rho_graph_bound

def transpose(rows,n):return [sum(((v>>i)&1)<<j for j,v in enumerate(rows)) for i in range(n)]
def dot(x,y):return (x&y).bit_count()%2
def image(rows,x):return sum(dot(row,x)<<i for i,row in enumerate(rows))
def basis(vs):
    p={}
    for x in vs:
        y=x
        while y:
            k=y.bit_length()-1
            if k in p:y^=p[k]
            else:p[k]=y;break
    return tuple(p.values())
def kernel(rows,n):return basis(x for x in range(1<<n) if image(rows,x)==0)

def check_pairing(h):
    d=len(h);ht=transpose(h,d);O=[x^y for x,y in zip(h,ht)]
    E=kernel(h,d);F=kernel(ht,d);a=len(E)
    rho=rank([sum(dot(f,image(O,e))<<i for i,e in enumerate(E)) for f in F])
    assert literal_nullity(d,h,O,2)-a==a-rho

def subspaces(n):
    seen={frozenset((0,))};front=list(seen)
    for S in front:
        for v in range(1<<n):
            if v not in S:
                T=S|frozenset(x^v for x in S)
                if T not in seen:seen.add(T);front.append(T)
    return front

def main():
    count=0
    for d in range(1,4):
        for b in range(1<<(d*d)):
            h=[(b>>(i*d))&((1<<d)-1) for i in range(d)];check_pairing(h);count+=1
    rng=Random(330045)
    for d in range(4,11):
        for _ in range(100):check_pairing([rng.getrandbits(d) for i in range(d)]);count+=1
    print('arbitrary bilinear pairing identities:',count)
    cells=0
    for z in range(5):
        S=subspaces(z);bydim={i:[s for s in S if len(s)==1<<i] for i in range(z+1)}
        for rho in range(z+1):
            mask=(1<<rho)-1
            for x,y in product(range(z+1),repeat=2):
                b=sum(all(dot(u&mask,v)==0 for u in P for v in Q) for P in bydim[x] for Q in bydim[y]);a=orth_pairs(z,rho,x,y)
                assert a==b
                if rho:assert a<=orth_pairs(z,rho-1,x,y)
                cells+=1
    print('literal cross-pair count cells:',cells)
    forms=graphs=0
    for n in range(1,4):
        d=2*n;J=[1<<((i+n)%d) for i in range(d)];m=d*(d+1)//2
        for bits in (range(1<<m) if n<=2 else (rng.getrandbits(m) for _ in range(300))):
            h=[0]*d
            for i in range(d):
                for j in range(i,d):
                    v=bits&1;bits>>=1;h[i]|=v<<j
                    if i!=j:h[j]|=(v^((J[i]>>j)&1))<<i
            E=kernel(h,d);F=kernel(transpose(h,d),d);a=len(E);rho=rank([sum(dot(f,image(J,e))<<i for i,e in enumerate(E)) for f in F]);counts=[0,0]
            for b in range(1<<(n*(n+1)//2)):
                A=[0]*n
                for i in range(n):
                    for j in range(i,n):
                        v=b&1;b>>=1;A[i]|=v<<j;A[j]|=v<<i
                K=[(1<<i)|(A[i]<<n) for i in range(n)]
                r=rank([sum(dot(u,image(h,v))<<i for i,u in enumerate(K)) for v in K])
                for g in (1,2):counts[g-1]+=r<=g-1
                graphs+=1
            for g,c in enumerate(counts,1):assert c<=rho_graph_bound(n,a,0,g,rho),(n,a,rho,g,c,rho_graph_bound(n,a,0,g,rho))
            forms+=1
    print('symplectic forms:',forms,'graph restrictions:',graphs)

if __name__=='__main__':main()
