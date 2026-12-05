from itertools import combinations

def graph(n, edges):
    g=[0]*n
    for u,v in edges:
        g[u]|=1<<v;g[v]|=1<<u
    return g

def minimum(g, d):
    n=len(g); full=(1<<n)-1
    def closes(s):
        w=full^s
        while w:
            remove=0
            for i,adj in enumerate(g):
                k=adj&w
                if k and not (k&(k-1)): remove|=k
                if d and not k: remove|=1<<i
            new=w&~remove
            if new==w: return False
            w=new
        return True
    for k in range(n+1):
        for ss in combinations(range(n),k):
            if closes(sum(1<<i for i in ss)): return k
    raise AssertionError

def lift(p,q,edges,r):
    n=p+q; a,b,la,lb=range(n,n+4)
    ee=list(edges)+[(a,b),(a,la),(b,lb)]
    ee += [(a,j) for j in range(p,n)] + [(b,i) for i in range(p)]
    for i in range(r):
        x,y,u,v=range(n+4+4*i,n+8+4*i)
        ee += [(x,u),(x,v),(y,u),(y,v),(b,x),(b,y),(a,u),(a,v)]
    return graph(n+4+4*r,ee)

if __name__=='__main__':
    total=0
    for p,q in [(0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(1,3),(2,2),(2,3)]:
        possible=[(i,p+j) for i in range(p) for j in range(q)]
        for mask in range(1<<len(possible)):
            e=[x for i,x in enumerate(possible) if mask>>i&1]
            g=graph(p+q,e)
            for d in [False,True]:
                z=minimum(g,d)
                for r in [0,1]:
                    got=minimum(lift(p,q,e,r),d)
                    assert got==z+(1 if d else 2)*r,(p,q,e,d,r,z,got)
                    total+=1
    print('PASS',total,'exact optimum comparisons')
