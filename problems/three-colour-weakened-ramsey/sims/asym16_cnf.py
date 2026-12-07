import itertools,sys
n=16; E=list(itertools.combinations(range(n),2)); ids={e:3*i for i,e in enumerate(E)}; clauses=[]; nxt=3*len(E)
def var(i,j,c): return ids[min(i,j),max(i,j)]+c+1
def add(*ls): clauses.append(ls)
for i,j in E:
    vs=[var(i,j,c) for c in range(3)];add(*vs)
    for x,y in itertools.combinations(vs,2):add(-x,-y)
for c,k in enumerate([5,5,4]):
    for S in itertools.combinations(range(n),k):add(*(var(i,j,c) for i,j in itertools.combinations(S,2)))
# c=2 clique S, then two private a=0 neighbors per member of S.
S=list(range(4)); T=list(range(4,16))
for i,j in itertools.combinations(S,2):add(var(i,j,2))
for i in S:
    x,y=4+2*i,5+2*i
    add(var(i,x,0));add(var(i,y,0));add(var(x,y,0))
    for j in S:
        if j!=i:add(-var(j,x,0));add(-var(j,y,0))
for x in range(12,16):
    vs=[var(i,x,0) for i in S]
    for c in itertools.combinations(vs,3):add(*c);add(*[-a for a in c])
# double a incidence patterns lexicographically ordered by vertex 12..15.
for x in range(12,15):
    for A,B in itertools.product(itertools.combinations(S,2),repeat=2):
        if A>B:add(*[-var(i,x,0) for i in A],*[-var(i,x+1,0) for i in B])
with open(sys.argv[1] if len(sys.argv)>1 else 'asym16-minimal.cnf','w') as f:
    print('p cnf',nxt,len(clauses),file=f)
    for cl in clauses:print(*cl,0,file=f)
