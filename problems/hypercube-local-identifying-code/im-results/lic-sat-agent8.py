"""Generate necessary LIC CNF with parity cardinality and P3 symmetry."""
import sys,itertools
n=int(sys.argv[1]); a=int(sys.argv[2]); b=int(sys.argv[3])
mode=sys.argv[4] if len(sys.argv)>4 else "p3"
N=1<<n
clauses=[]; nv=N
def new():
    global nv
    nv+=1
    return nv
def add(*ls): clauses.append(tuple(ls))

def totalize(xs,k):
    """Output j is forced true if >=j+1 inputs are true, j<k."""
    if len(xs)==1: return xs
    h=len(xs)//2
    A=totalize(xs[:h],k); B=totalize(xs[h:],k)
    C=[new() for _ in range(min(k,len(A)+len(B)))]
    for i,u in enumerate(A):
        if i<len(C): add(-u,C[i])
    for j,v in enumerate(B):
        if j<len(C): add(-v,C[j])
    for i,u in enumerate(A):
        for j,v in enumerate(B):
            if i+j+1<len(C): add(-u,-v,C[i+j+1])
    return C
def atmost(xs,k):
    if k<len(xs): add(-totalize(xs,k+1)[k])

p=[v+1 for v in range(N) if v.bit_count()%2==0]
q=[v+1 for v in range(N) if v.bit_count()%2]
atmost(p,a); atmost(q,b)
nb=[{v}|{v^(1<<j) for j in range(n)} for v in range(N)]
for v in range(N):
    add(*[u+1 for u in sorted(nb[v])])
    for j in range(n):
        w=v^(1<<j)
        if v<w: add(*[u+1 for u in sorted(nb[v]^nb[w])])
for v in [0,1,2]: add(v+1)
if mode in ("p3","clean","clean-min-ends","clean-min-centre"):
    for v in set.union(*(nb[u] for u in [0,1,2]))-{0,1,2}: add(-(v+1))
if mode=="clean":
    for v in set.union(*(nb[u] for u in set.union(*(nb[u] for u in [0,1,2]))))-{0,1,2}: add(-(v+1))
    add(4+8+16+1)
if mode=="clean-min-ends":
    for u in [1,2]:
        for v in set.union(*(nb[w] for w in nb[u]))-{0,1,2}:
            if v.bit_count()%2==1: add(-(v+1))
    add(4+8+16+1)
if mode=="clean-min-centre":
    for v in set.union(*(nb[w] for w in nb[0]))-{0,1,2}:
        if v.bit_count()%2==0: add(-(v+1))
if n==8 and a+b==36:
    for v in range(N): add(-(v+1),*[u+1 for u in sorted(nb[v]-{v})])
# Strengthening for the exhaustive 37-word cases in Q8.
# The additional constraints are all justified in q8-37-exclusion-agent8.md.
if n==8 and a+b==37 and len(sys.argv)>5 and sys.argv[5]=="strong":
    atmost([-u for u in p],len(p)-a); atmost([-u for u in q],len(q)-b)
    minority=p if a==18 else q; majority=q if a==18 else p
    for u in minority: add(-u,*[v+1 for v in nb[u-1]-{u-1}])
    iso=[]
    for u in majority:
        z=new(); iso.append(z); add(-u,z,*[v+1 for v in nb[u-1]-{u-1}])
    atmost(iso,1)
    p3=[]
    for v in range(N):
        z=new(); p3.append(z); add(-z,v+1)
        ns=sorted(nb[v]-{v})
        for w in ns: add(-z,*[u+1 for u in ns if u!=w])
        for us in itertools.combinations(ns,3): add(-z,*[-(u+1) for u in us])
        for w in ns:
            for u in nb[w]-{v,w}: add(-z,-(w+1),-(u+1))
    atmost([-z for z in p3],N-3)
    swaps=[(0,1)]
    groups=[[2,3,4],[5,6,7]] if mode=="clean-min-ends" else [[2,3,4,5,6,7]]
    for grp in groups: swaps+=list(zip(grp,grp[1:]))
    for i,j in swaps:
        pairs=[]
        for v in range(N):
            if (v>>i&1)!=(v>>j&1):
                w=v^(1<<i)^(1<<j)
                if v<w: pairs.append((v+1,w+1))
        pre=new(); add(pre)
        for u,v in pairs:
            add(-pre,-u,v); nex=new(); add(-pre,u,v,nex); add(-pre,-u,-v,nex); pre=nex
path=f"q{n}-{a}-{b}-{mode}.cnf"
with open(path,"w") as f:
    print("p cnf",nv,len(clauses),file=f)
    for c in clauses: print(*c,0,file=f)
print(path,nv,len(clauses))
