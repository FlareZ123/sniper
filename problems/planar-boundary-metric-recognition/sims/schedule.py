import json,itertools as it,sys,collections as co,time
from census import cross
from exact import solve

def one_path(case,p):
    D=case['D'];n=len(D);a,b=p;ell=D[a][b]
    A=set(range(a+1,b));B=set(range(b+1,n))|set(range(a))
    # Order both boundary arcs from a to b.
    rkA={u:u-a for u in A};rkB={u:(a-u)%n for u in B}
    active=[]
    for i,(U,F) in enumerate(case['comps']):
        Q=[q for q in F if cross(p,q)]
        if bool(Q)!=bool(A.intersection(U) and B.intersection(U)):
            raise AssertionError((p,U,F,Q))
        if not Q:continue
        x,y=Q[0]
        if x not in A:x,y=y,x
        active.append((rkA[x],rkB[y],i,U,Q))
    active.sort()
    # All choices of representative have the same ordering across components.
    for ii,K in enumerate(active):
        for J in active[ii+1:]:
            for x,y in K[4]:
                if x not in A:x,y=y,x
                for u,v in J[4]:
                    if u not in A:u,v=v,u
                    assert (rkA[x],rkB[y])<(rkA[u],rkB[v])
    pos=[]
    for i,(_,__,idx,U,Q) in enumerate(active):
        low=max(1,max(D[a][u]-1 for u in U))
        high=min(ell-1,min(ell+1-D[b][u] for u in U))
        for j in range(i):
            V=active[j][3]
            low=max(low,pos[j]+max(0,max(D[u][v]-2 for u in U for v in V)))
        if low>high:return False,None
        pos.append(low)
    return True,{K[2]:x for K,x in zip(active,pos)}

def check(case):
    return all(one_path(case,p)[0] for p in case['long'])
if __name__=='__main__':
 for n in range(8,int(sys.argv[1])+1):
    C=json.load(open(f'/tmp/a78/cases{n}.json'));cnt=co.Counter();t=time.time();no=[]
    for c in C:
        s=check(c);e=solve(c)[0];assert s or not e
        if len(c['long'])==1:assert s==e
        cnt[(s,e)]+=1
        if s and not e:no.append(c)
    print(n,dict(cnt),'remaining no',len(no),'time',time.time()-t)
    json.dump(no,open(f'/tmp/a78/no_sched{n}.json','w'))
