from fractions import Fraction as R
from itertools import combinations, permutations

# Exceptional graphs: edge list and tangent point on the matching vertices.
EXCEPTIONS=[
(4,[(0,3),(1,2),(1,3),(2,3)],[R(5,14),R(1,2),R(1,2),R(5,8)]),
(4,[(0,1),(0,2),(0,3),(1,2),(2,3)],[R(11,20),R(9,20),R(11,20),R(9,20)]),
(5,[(0,4),(1,4),(2,4),(3,4)],[R(7,13)]*4+[R(8,13)]),
(5,[(0,4),(1,3),(2,3),(3,4)],[R(7,17),R(9,20),R(9,20),R(11,20),R(10,17)]),
(5,[(0,4),(1,4),(2,3),(2,4),(3,4)],[R(7,17),R(7,17),R(1,2),R(1,2),R(10,17)]),
(5,[(0,1),(0,2),(0,4),(1,2),(2,3)],[R(11,20),R(9,20),R(11,20),R(9,20),R(9,20)]),
(5,[(0,1),(1,2),(1,3),(1,4),(2,3),(2,4)],[R(5,11),R(6,11),R(6,11),R(5,11),R(5,11)]),
(5,[(0,3),(0,4),(1,3),(1,4),(2,3),(2,4),(3,4)],[R(6,13),R(6,13),R(6,13),R(7,13),R(7,13)]),
]

def all_tangents():
    by_graph={}
    for n,E,a in EXCEPTIONS:
        for p in permutations(range(n)):
            F=tuple(sorted(tuple(sorted((p[u],p[v]))) for u,v in E))
            b=[None]*n
            for u in range(n): b[p[u]]=a[u]
            by_graph[n,F]=b
    return by_graph

def verify():
    special=all_tangents(); c=R(2,9); max_penalty=R(0); witness=None; counts=[]
    for n in range(2,6):
        pairs=list(combinations(range(n),2)); count=uniform=exceptional=0
        for mask in range(1<<len(pairs)):
            E=tuple(f for i,f in enumerate(pairs) if mask>>i&1); m=len(E)
            if m<2: continue
            d=[sum(v in f for f in E) for v in range(n)]
            if not all(d): continue
            count+=1
            subsets=[tuple(v for v in range(n) if s>>v&1) for s in range(1<<n)]
            h=[sum(u in S and v in S for u,v in E) if len(S)>=3 else 0 for S in subsets]
            M=max(sum(d[v] for v in S) for S,hh in zip(subsets,h) if hh==0)
            if 8*m*m>=9*(m-1)*M:
                a=[R(M,2*m)]*n;uniform+=1
            else:
                a=special[n,E];exceptional+=1
            constant=c*2*sum(R(d[v])/a[v] for v in range(n))
            w=[c*R(d[v])/a[v]**2 for v in range(n)]
            for S,hh in zip(subsets,h):
                gap=R(m-1)-constant+sum(w[v] for v in S)
                if hh==0: assert gap<=0,(n,E,S,a,gap)
                elif gap/hh>max_penalty:
                    max_penalty=gap/hh; witness=(n,E,S,a)
        counts.append((n,count,uniform,exceptional))
    print('n, labeled active graphs, uniform, exceptional: ',counts)
    print('maximum required penalty',max_penalty,'=',float(max_penalty),'witness',witness)
    assert max_penalty<=R(3,2)
    print('PASS: c=2/9, penalty 3/2')

if __name__=='__main__': verify()
