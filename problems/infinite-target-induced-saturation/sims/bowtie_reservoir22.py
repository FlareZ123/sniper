"""Exact certificate: diamond obstruction in every homogeneous and ordered-branch bowtie chart."""
from itertools import permutations, product, combinations

N=5
CENTER=0
EDGES={frozenset(e) for e in [(0,1),(0,2),(1,2),(0,3),(0,4),(3,4)]}

def adj(a,b):
    return a!=b and frozenset((a,b)) in EDGES

def diamond(vertices, edge):
    deg=[sum(edge(x,y) for y in vertices if y!=x) for x in vertices]
    return sorted(deg)==[2,2,3,3]

def ordered_witness(order,colors):
    pos={x:i for i,x in enumerate(order)}
    def node(x,duplicate=False):
        p=[0]*(pos[x]+1)
        if duplicate:p[-1]=1
        return (x,tuple(p))
    def edge(a,b):
        if a==b:return False
        x,p=a;y,q=b
        for i,(u,v) in enumerate(zip(p,q)):
            if u!=v:return bool(colors[i])
        return adj(x,y)
    x=CENTER
    if colors[pos[x]]:
        w=[node(x),node(x,True),node(1),node(3)]
    else:
        last1=max((0,1,2),key=pos.get)
        last2=max((0,3,4),key=pos.get)
        for tri,last in [((0,1,2),last1),((0,3,4),last2)]:
            if not colors[pos[last]]:
                w=[node(last),node(last,True)]+[node(z) for z in tri if z!=last]
                assert diamond(w,edge)
                return w
        assert last1!=0 and last2!=0
        y,z=sorted((last1,last2),key=pos.get)
        w=[node(x),node(y),node(y,True),node(z)]
    assert diamond(w,edge)
    return w

def homogeneous_witness(colors):
    def edge(a,b):
        x,i=a;y,j=b
        return (bool(colors[x]) if i!=j else False) if x==y else adj(x,y)
    if 0 in colors:
        x=colors.index(0)
        tri=(0,1,2) if x in (0,1,2) else (0,3,4)
        w=[(x,0),(x,1)]+[(y,0) for y in tri if y!=x]
    else:w=[(0,0),(0,1),(1,0),(3,0)]
    assert diamond(w,edge)

assert all(not diamond(xs,adj) for xs in combinations(range(N),4))
ordered=0
for p in permutations(range(N)):
    for colors in product((0,1),repeat=N):
        ordered_witness(p,colors);ordered+=1
mixed=0
for c in product((0,1),repeat=N):
    homogeneous_witness(c);mixed+=1
print(f'PASS: {ordered} ordered charts, {mixed} homogeneous colorings; original bowtie diamond-free')
