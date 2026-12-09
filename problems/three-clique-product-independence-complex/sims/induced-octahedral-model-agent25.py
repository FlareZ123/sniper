from itertools import combinations, product
from random import Random

def rank(columns,p):
    piv={}
    for col in columns:
        v={i:x%p for i,x in col.items() if x%p}
        while v:
            j=max(v)
            if j not in piv:
                inv=pow(v[j],-1,p);piv[j]={i:x*inv%p for i,x in v.items()};break
            f=v[j]
            for i,x in piv[j].items():
                y=(v.get(i,0)-f*x)%p
                if y:v[i]=y
                elif i in v:del v[i]
    return len(piv)

def simplicial_boundaries(F):
    # F lists sorted tuples of vertices by dimension, with empty face at index 0.
    D=[]
    for d in range(1,len(F)):
        index={f:i for i,f in enumerate(F[d-1])}
        D.append([{index[f[:i]+f[i+1:]]:(-1)**i for i in range(len(f))} for f in F[d]])
    return D

def betti(F,D,p):
    r=[0]+[rank(cols,p) for cols in D]+[0]
    b=[len(f)-r[i]-r[i+1] for i,f in enumerate(F)]
    while b and b[-1]==0:b.pop()
    return b

def literal(S):
    S=sorted(S); F=[[()]]
    def rec(face,can):
        for i,v in enumerate(can):
            f=face+(v,)
            if len(F)<=len(f):F.append([])
            F[len(f)].append(f)
            rec(f,[w for w in can[i+1:] if any(a==b for a,b in zip(w,v))])
    rec((),S)
    return F,simplicial_boundaries(F)

def model(S):
    S=set(S)
    labels=[sorted({w[i] for w in S}) for i in range(3)]
    V=[((i,a),) for i in range(3) for a in labels[i]]
    E=sorted({tuple((i,w[i]) for i in ij) for ij in combinations(range(3),2) for w in S});Es=set(E)
    T=sorted(tuple(enumerate(w)) for w in product(*labels) if all(tuple((i,w[i]) for i in ij) in Es for ij in combinations(range(3),2)))
    F=[[()],V,E,T]; D=simplicial_boundaries(F); Ti={f:i for i,f in enumerate(T)}; tets=[]; C=[]
    for q in product(*(list(combinations(a,2)) for a in labels)):
        bits=list(product(range(2),repeat=3))
        for parity in range(2):
            if all(tuple(q[i][b[i]] for i in range(3)) in S for b in bits if sum(b)%2==parity):
                tets.append((q,parity)); C.append({Ti[tuple((i,q[i][b[i]]) for i in range(3))]:(-1)**sum(b) for b in bits})
    F.append(tets);D.append(C)
    # Explicit d2*d3 = 0 over Z.
    for col in C:
        v={}
        for i,a in col.items():
            for j,b in D[-2][i].items():v[j]=v.get(j,0)+a*b
        assert all(x==0 for x in v.values())
    return F,D

def check(S):
    a,da=literal(S);b,db=model(S)
    for p in (2,3,5):assert betti(a,da,p)==betti(b,db,p),(S,p,betti(a,da,p),betti(b,db,p))
    return sum(map(len,a)),sum(map(len,b))

def main():
    W=list(product(range(2),repeat=3)); count=0; cells=[0,0]
    def add(S):
        nonlocal count
        v=check(S);count+=1
        for i in range(2):cells[i]+=v[i]
    for mask in range(1,1<<len(W)):add([w for i,w in enumerate(W) if mask>>i&1])
    rng=Random(25); W=list(product(range(3),repeat=3))
    for i in range(500):add(rng.sample(W,rng.randint(1,18)))
    for dims in [(1,3,3),(2,3,3),(3,3,3),(2,2,4),(2,3,4)]:add(list(product(*(range(n) for n in dims))))
    # Minimal 6-vertex RP2 triangulation; barycentric flag-triangle realization.
    facets=[(0,1,2),(0,1,3),(0,2,4),(0,3,5),(0,4,5),(1,2,5),(1,3,4),(1,4,5),(2,3,4),(2,3,5)]
    S={(v,e,t) for t in facets for e in combinations(t,2) for v in e}
    F,D=model(S); assert not F[-1];assert betti(F,D,2)==[0,0,1,1];assert betti(F,D,3)==[]
    add(S)
    print(f'{count} literal/model instances, {3*count} field comparisons, {cells[0]} literal and {cells[1]} model cells, PASS; RP2 mod2 H1/H2=1, mod3 acyclic')
if __name__=='__main__':main()
