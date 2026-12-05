import itertools as it, collections as co, json, time, sys

def gap_graphs(v):
    if not v:
        yield ()
        return
    a,*w=v
    for k in range(1,len(w)+1):
        for b in it.combinations(w,k):
            rest=tuple(x for x in w if x not in b)
            if k==1:
                for r in gap_graphs(rest):
                    yield ((a,b[0]),(a,b[0]))+r
            else:
                for seq in it.permutations(b):
                    if seq[0]>seq[-1]:continue
                    cyc=(a,)+seq
                    edges=tuple(tuple(sorted((x,y))) for x,y in zip(cyc,cyc[1:]+cyc[:1]))
                    for r in gap_graphs(rest):yield edges+r

def canonical(n,E):
    E=tuple(sorted(E))
    for sign in (-1,1):
        for sh in range(n):
            if sign==1 and sh==0:continue
            F=tuple(sorted(tuple(sorted(((sign*x+sh)%n,(sign*y+sh)%n))) for x,y in E))
            if F<E:return False
    return True

def matrix(n,E):
    masks=[0]*n
    for k,(a,b) in enumerate(E):
        masks[a]^=1<<k;masks[b]^=1<<k
    B=[0]*n
    for i in range(1,n):B[i]=B[i-1]^masks[i-1]
    return [[(x^y).bit_count()//2 for y in B] for x in B]

def cross(p,q):
    a,b=p;c,d=q
    return len({a,b,c,d})==4 and ((a<c<b)!=(a<d<b))

def classify(D):
    n=len(D)
    if any(D[i][j]==0 for i in range(n) for j in range(i)):return 'zero',None
    pairs=list(it.combinations(range(n),2))
    H=[p for p in pairs if D[p[0]][p[1]]==1]
    if any(cross(p,q) for p,q in it.combinations(H,2)):return 'H-cross',None
    for a,b in H:
        for x in range(a+1,b):
            for y in it.chain(range(a),range(b+1,n)):
                if D[x][y]!=min(D[x][a]+D[a][y],D[x][b]+D[b][y]):return 'H-sep',None
    irr=[p for p in pairs if all(D[p[0]][x]+D[x][p[1]]>D[p[0]][p[1]] for x in range(n) if x not in p)]
    F=[p for p in irr if D[p[0]][p[1]]==2]
    L=[p for p in irr if D[p[0]][p[1]]>=3]
    if any(cross(p,q) for p in H for q in F):return 'H-F-cross',None
    comps=[]
    seen=set()
    for p in F:
        if p in seen:continue
        seen.add(p);front=[p];U=set(p);component=[p]
        while front:
            q=front.pop()
            for s in F:
                if s not in seen and cross(q,s):
                    seen.add(s);front.append(s);U.update(s);component.append(s)
        if any(D[a][b]>2 for a,b in it.combinations(U,2)):return 'F-component',None
        comps.append((tuple(sorted(U)),tuple(component)))
    if not L:return 'short-yes',(H,comps,L)
    for p,q in it.combinations(irr,2):
        if not cross(p,q):continue
        a,c=p;b,d=q
        A,B=D[a][c],D[b][d]
        if not any(D[a][b]<=x+y<=A+B-D[c][d] and D[a][d]-B<=x-y<=A-D[b][c] for x in range(1,A) for y in range(1,B)):
            return 'integer-cross',None
    return 'long-open',(H,comps,L)

def main():
    for n in range(3,int(sys.argv[1])+1):
        t=time.time();counts=co.Counter();cases=[];slots=co.Counter();total=0
        for E in gap_graphs(tuple(range(n))):
            total+=1
            if not canonical(n,E):continue
            D=matrix(n,E)
            kind,data=classify(D);counts[kind]+=1
            if kind=='long-open':
                H,comps,L=data
                k=sum(D[a][b]-1 for a,b in L)
                slots[(len(comps),k)]+=1
                cases.append({'E':E,'D':D,'H':H,'comps':comps,'long':L})
        print(n,total,dict(counts), 'long distribution',sorted(slots.items()), 'time',time.time()-t,flush=True)
        with open(f'/tmp/a78/cases{n}.json','w') as f:json.dump(cases,f)
if __name__=='__main__':main()
