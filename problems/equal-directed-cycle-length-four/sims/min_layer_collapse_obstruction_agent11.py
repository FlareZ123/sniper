from itertools import product, permutations, combinations
from positive_subdivision_agent11 import cycles,strong

def layers(sizes):
    p=0;A=[]
    for s in sizes:A.append(list(range(p,p+s)));p+=s
    return A

def ring_cycles(A,k):
    for a0 in permutations(A[0],k):
        if a0[0]!=min(a0):continue
        for a1 in permutations(A[1],k):
            for a2 in permutations(A[2],k):
                for a3 in permutations(A[3],k):
                    yield tuple(t for tup in zip(a0,a1,a2,a3) for t in tup)

def arcs(C):return tuple(zip(C,C[1:]+C[:1]))

def formula(sizes):
    A=layers(sizes);n=sum(sizes);E=[(u,v) for i in range(4) for u in A[i] for v in A[(i+1)%4]]
    x={e:i+1 for i,e in enumerate(E)};C=list(ring_cycles(A,1));y={c:len(E)+i+1 for i,c in enumerate(C)}
    Q=[]
    for c in C:
        a=[x[e] for e in arcs(c)]
        Q.extend([[-y[c],t] for t in a]);Q.append([y[c]]+[-t for t in a])
    for e in E:Q.append([-x[e]]+[y[c] for c in C if e in arcs(c)])
    for v in range(n):
        z=[x[e] for e in E if v in e]
        for ex in combinations(z,2):Q.append([a for a in z if a not in ex])
    for layer in A:
        h=layer[0]
        for v in range(n):
            if v!=h:Q.append([y[c] for c in C if h in c and v not in c])
    for k in range(2,min(sizes)+1):
        for c in ring_cycles(A,k):Q.append([-x[e] for e in arcs(c)])
    return len(x)+len(y),Q

def exact_dpll(Q):
    clauses=[]
    for c in Q:
        P=N=0
        for a in c:
            if a>0:P|=1<<(a-1)
            else:N|=1<<(-a-1)
        if not P&N:clauses.append((P,N))
    nodes=0
    def go(T,F,cls):
        nonlocal nodes;nodes+=1
        while True:
            remain=[];pt=pf=0;assigned=T|F
            for P,N in cls:
                if P&T or N&F:continue
                P&=~assigned;N&=~assigned;U=P|N
                if not U:return False
                if U&(U-1)==0:pt|=P;pf|=N
                else:remain.append((P,N))
            if pt&pf:return False
            T|=pt;F|=pf;cls=remain
            if not (pt|pf):break
        if not cls:return True
        P=N=0;score={}
        for p,q in cls:
            P|=p;N|=q;U=p|q;w=1<<(max(0,8-U.bit_count()))
            while U:
                b=U&-U;U-=b;score[b]=score.get(b,0)+w
        if P&~N or N&~P:return go(T|(P&~N),F|(N&~P),cls)
        b=max(score,key=score.get)
        return go(T|b,F,cls) or go(T,F|b,cls)
    sat=go(0,0,clauses)
    return sat,nodes

def witness():
    A=layers((2,2,4,4));n=12
    E=[(0,2),(0,3),(1,2),(2,4),(2,5),(3,4),(3,6),(3,7),(4,8),(4,10),(4,11),(5,10),(5,11),(6,8),(6,9),(7,8),(7,9),(8,0),(8,1),(9,0),(10,1),(11,1)]
    assert strong(n,E)
    C=cycles(n,E);assert all(len(c)==4 for c in C)
    pets=[]
    for layer in A:
        h=layer[0];P=[{E[i][0] for i in c}-{h} for c in C if h in {E[i][0] for i in c}]
        pair=next((a,b) for a,b in combinations(P,2) if not a&b);pets.append((h,sorted(pair[0]),sorted(pair[1])))
    U=[set() for _ in range(n)]
    for u,v in E:U[u].add(v);U[v].add(u)
    for rem in combinations(range(n),2):
        allowed=set(range(n))-set(rem);seen={min(allowed)};st=list(seen)
        while st:
            for t in U[st.pop()]&allowed-seen:seen.add(t);st.append(t)
        assert seen==allowed,rem
    for layer in A:
        deleted=set(layer);remain=[v for v in range(n) if v not in deleted];mp={v:i for i,v in enumerate(remain)}
        F={(u,v) for u,v in E if u not in deleted and v not in deleted}
        F|={(u,w) for u,v in E if v in deleted for t,w in E if t==v}
        F=[(mp[u],mp[v]) for u,v in F]
        assert any(len(c)==6 for c in cycles(len(remain),F))
    print('WITNESS 12 vertices,',len(E),'arcs,',len(C),'directed 4-cycles, all 66 two-deletions connected, petals:',pets)

def run():
    total=0;types=0
    for n in range(8,12):
        for a in product(range(2,n-5),repeat=4):
            if sum(a)!=n:continue
            orbit=[a[i:]+a[:i] for i in range(4)]+[a[::-1][i:]+a[::-1][:i] for i in range(4)]
            if a!=min(orbit):continue
            nv,Q=formula(a);sat,nodes=exact_dpll(Q);assert not sat,a
            print(a,'vars',nv,'clauses',len(Q),'nodes',nodes);total+=nodes;types+=1
    witness();print('PASS',types,'size types,',total,'exact DPLL nodes')
if __name__=='__main__':run()
