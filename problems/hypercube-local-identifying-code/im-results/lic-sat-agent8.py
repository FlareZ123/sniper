"""Generate necessary LIC CNF with parity cardinality and P3 symmetry."""
import sys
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
path=f"q{n}-{a}-{b}-{mode}.cnf"
with open(path,"w") as f:
    print("p cnf",nv,len(clauses),file=f)
    for c in clauses: print(*c,0,file=f)
print(path,nv,len(clauses))
