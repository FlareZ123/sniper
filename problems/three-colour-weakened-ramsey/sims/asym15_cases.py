"""Generate every normalized 15-vertex F(5,5,4) exclusion CNF.
The 18 small graph types are listed explicitly; small_graphs.py independently
checks their exhaustiveness by all vertex extensions, up to exact isomorphism.
"""
import itertools,json,pathlib,sys
n=15; E=list(itertools.combinations(range(n),2)); ids={e:3*i for i,e in enumerate(E)}; nxt=3*len(E)
ROOT=pathlib.Path(sys.argv[1]) if len(sys.argv)>1 else pathlib.Path('.')
ROOT.mkdir(parents=True,exist_ok=True)
GRAPHS=json.loads(pathlib.Path(__file__).with_name('glue15-graphs.json').read_text())
def var(i,j,c): return ids[min(i,j),max(i,j)]+c+1
def base():
    clauses=[]
    for i,j in E:
        vs=[var(i,j,c) for c in range(3)];clauses.append(tuple(vs))
        for x,y in itertools.combinations(vs,2):clauses.append((-x,-y))
    for c,k in enumerate([5,5,4]):
        for S in itertools.combinations(range(n),k):clauses.append(tuple(var(i,j,c) for i,j in itertools.combinations(S,2)))
    return clauses

def write(name,clauses):
    with (ROOT/name).open('w') as f:
        print('p cnf',nxt,len(clauses),file=f)
        for cl in clauses:print(*cl,0,file=f)

def clique(p,t):
    clauses=base();S=list(range(4))
    def add(*ls):clauses.append(ls)
    for i,j in itertools.combinations(S,2):add(var(i,j,2))
    x=4
    for i,d in enumerate(p):
        for y in range(x,x+d):
            for j in S:add(var(j,y,0) if j==i else -var(j,y,0))
        for y,z in itertools.combinations(range(x,x+d),2):add(var(y,z,0))
        x+=d
    for k,Y in [(2,list(range(x,n-t))),(3,list(range(n-t,n)))]:
        for y in Y:
            vs=[var(i,y,0) for i in S]
            for a in itertools.combinations(vs,5-k):add(*a)
            for a in itertools.combinations(vs,k+1):add(*[-a0 for a0 in a])
        for y,z in zip(Y,Y[1:]):
            for A,B in itertools.product(itertools.combinations(S,k),repeat=2):
                if A>B:add(*[-var(i,y,0) for i in A],*[-var(i,z,0) for i in B])
    for i in S:
        for T in itertools.combinations(range(4,n),9):add(*(var(i,j,2) for j in T))
    write('lite15-'+''.join(map(str,p))+'-'+str(t)+'.cnf',clauses)

def glue():
    clauses=base()
    def add(*ls):clauses.append(ls)
    for S in itertools.combinations(range(n),4):add(*[-var(i,j,2) for i,j in itertools.combinations(S,2)])
    for i in range(1,7):add(var(0,i,2))
    for i in range(7,15):add(-var(0,i,2))
    for T in itertools.combinations(range(7,15),5):add(*(var(0,i,0) for i in T))
    initial=clauses[:]
    for i,g in enumerate(GRAPHS['X']):
        ge={tuple(e) for e in g}
        for j,h in enumerate(GRAPHS['Y']):
            he={tuple(e) for e in h};clauses=initial[:]
            for a,b in itertools.combinations(range(6),2):add(var(a+1,b+1,2) if (a,b) in ge else -var(a+1,b+1,2))
            for a,b in itertools.combinations(range(8),2):add(-var(a+7,b+7,2) if (a,b) in he else var(a+7,b+7,2))
            write(f'glue15-{i}-{j}.cnf',clauses)

for p,ts in [([2,2,2,2],range(3)),([2,2,2,1],range(2)),([2,2,2,0],range(1)),([2,2,1,1],range(1))]:
    for t in ts:clique(p,t)
glue()
