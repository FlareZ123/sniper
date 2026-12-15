"""Independently compare exact census against literal small subsets."""
import itertools,subprocess,sys,math
binary=sys.argv[1]
def check(r,Q,t0,k,u):
    n=3*r+1;T=1<<Q
    sets=list(itertools.combinations(range(1,n+1),r));paths=[]
    for a in sets:paths.append(tuple(sum(x<=t for x in a) for t in range(n+1)))
    allowed=[i for i,p in enumerate(paths) if any(3*x>t for t,x in enumerate(p))]
    H3={i for i in allowed if paths[i][t0]>=k}
    def adjacent(i,j):
        p,q=paths[i],paths[j]
        P=all(2*x+y<=t for t,(x,y) in enumerate(zip(p,q))) or all(x+2*y<=t for t,(x,y) in enumerate(zip(p,q)))
        M=any(all(x+y+z<=t for t,(x,y,z) in enumerate(zip(p,q,paths[h]))) for h in H3)
        return P or M
    adj={i:{j for j in allowed if adjacent(i,j)} for i in allowed}
    Z=set().union(*(adj[i] for i in H3));E=set(allowed)-Z
    assert not Z&H3
    def typ(i):
        p=paths[i];m=sum((p[t]-p[t-1])<<(t-1) for t in range(1,Q+1));h=all(2*u[t]+p[t]>t for t in range(n+1)) and any(p[t]>=u[t] for t in range(n+1));return m+T*h
    w={}
    for i in E:w[typ(i)]=w.get(typ(i),0)+1
    # Compare partner-union losses by checking every monotone type
    # selection generated from a single minimal type and random unions.
    z=subprocess.check_output([binary,"data"],input=f"{r} {Q} {t0} {k}\n"+" ".join(map(str,u))+"\n",text=True)
    hh={};ll={}
    for line in z.splitlines():
        p=line.split()
        if p[0]=="base":assert tuple(map(int,p[1:]))==(len(sets),len(allowed),len(Z),len(H3))
        elif p[0]=="w":hh[int(p[1])]=int(p[2])
        elif p[0]=="l":ll[tuple(map(int,p[1:4]))]=int(p[4])
    assert hh==w
    def dom(i,j):
        mi,mj=i%T,j%T
        return i//T>=j//T and all((mi&((1<<t)-1)).bit_count()>=(mj&((1<<t)-1)).bit_count() for t in range(1,Q+1))
    for j in range(2*T):
        B={i for i in E if dom(typ(i),j)}
        literal=sum(bool(adj[i]&B) for i in E)
        compressed=sum(wt for ls,wt in ll.items() if any(x>=0 and dom(x,j) for x in ls))
        assert literal==compressed,(r,Q,t0,k,j,literal,compressed)
    print("EXACT literal closure census PASS",r,Q,t0,k,flush=True)
for r in [1,2,3]:
    n=3*r+1;Q=min(4,n)
    for t0 in range(1,min(Q,3*r-1)+1):
        k=t0//3+1
        if k<=r:
            check(r,Q,t0,k,[t//3+1 for t in range(n+1)])
