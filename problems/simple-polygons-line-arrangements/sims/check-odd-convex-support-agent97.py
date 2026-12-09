"""Check cyclic-pairing obstruction and explicit short cycles."""
from itertools import combinations, product

def mate(n,b,i,j):
    d=(j-i)%n
    assert 1<=d<n
    if b[i]==0:
        q=d+1 if d%2 else d-1
    else:
        q=(d-1 if d%2 else d+1)%(n-1) or n-1
    return (i+q)%n

def component_sizes(n,b):
    remaining=set(combinations(range(n),2)); out=[]
    while remaining:
        u=remaining.pop(); todo=[u]; count=1
        while todo:
            i,j=todo.pop()
            for v in [tuple(sorted((i,mate(n,b,i,j)))),
                      tuple(sorted((j,mate(n,b,j,i))))]:
                if v in remaining:
                    remaining.remove(v); todo.append(v); count+=1
        out.append(count)
    return out

def check_cycle(n,b,seq):
    seq=[tuple(sorted(s)) for s in seq]
    assert len(set(seq))==len(seq)<n*(n-1)//2
    for u,v in zip(seq,seq[1:]+seq[:1]):
        p=set(u)&set(v)
        assert len(p)==1
        i=p.pop()
        assert mate(n,b,i,next(j for j in u if j!=i))==next(j for j in v if j!=i)

def main():
    for n in range(7,16,2):
        m=min(len(component_sizes(n,b)) for b in product((0,1),repeat=n))
        assert m>=2
        print(n,"minimum components over unrestricted bit patterns",m)
    for n in range(7,102,2):
        for L in range(2,n,2):
            b=[1]*L+[0]*(n-L)
            if L==2:
                seq=[(0,2),(0,3),(3,n-1),(2,n-1),(2,n-2),(1,n-2),
                     (1,n-1),(0,n-1),(0,1),(1,2)]
            elif L==n-1:
                seq=[(0,n-3),(0,n-2),(1,n-2),(1,n-1),(0,n-1)]
                seq += [(i,i+1) for i in range(n-1)]+[(n-3,n-1)]
            else:
                seq=[(0,L-2),(0,L-1),(1,L-1),(1,L),(0,L),(0,L+1),
                     (L+1,n-1),(L,n-1),(L,n-2),(L-1,n-2),(L-1,n-1),(L-2,n-1)]
            check_cycle(n,b,seq)
    print("PASS")

if __name__=="__main__":main()
