from itertools import combinations

def base(t):
    n=4*t
    rows=list(combinations(range(n),2))
    index={r:i for i,r in enumerate(rows)}
    return n,rows,index,{(i,j) for i,r in enumerate(rows) for j in r}

def original(t,rows,index):
    e=[]
    def cell(u,v,w): return (index[tuple(sorted((u,v)))],w)
    for i in range(t):
        a=4*i
        e.extend([(cell(a,a+1,a+2),cell(a,a+2,a+3)),(cell(a+1,a+3,a),cell(a+2,a+3,a+1))])
    for i,j in combinations(range(t),2):
        for a,b in [(4*i,4*j),(4*j,4*i)]:
            for k in range(4):
                e.append((cell(a+k,b+(k+1)%4,b+(k+2)%4),cell(a+(k+1)%4,b+(k+2)%4,a+(k+3)%4)))
    return e

PATCH=[(((0,4),3),((1,5),7)),(((1,7),4),((3,5),2)),(((0,6),5),((1,7),0)),(((0,4),6),((1,5),2)),(((0,6),3),((2,4),7)),(((1,4),0),((3,7),6)),(((2,6),5),((3,7),1)),(((0,6),4),((2,4),1)),(((0,7),2),((2,6),4)),(((1,7),2),((3,5),6))]

def extended(t,rows,index):
    e=original(t,rows,index)
    for i,j in combinations(range(t),2):
        def q(x): return 4*(i if x<4 else j)+x%4
        def lift(r,c): return (index[tuple(sorted(q(x) for x in r))],q(c))
        e.extend(tuple(lift(r,c) for r,c in p) for p in PATCH)
    return e

def row_perfect(t,rows):
    n=4*t; m=len(rows)
    d,k=divmod(n,3)
    groups=[list(range(sum(d+(j<k) for j in range(i)),sum(d+(j<k) for j in range(i+1)))) for i in range(3)]
    g={x:i for i,b in enumerate(groups) for x in b}
    classes=[[] for i in range(3)]
    for i,(u,v) in enumerate(rows):
        a,b=g[u],g[v]
        miss=3-a-b if a!=b else (a+2)%3
        classes[miss].append(i)
    if t==2:
        classes[1].sort(key=lambda i:g[rows[i][0]]==g[rows[i][1]]==2)
    N=list(map(len,classes)); e=[]
    for a,b in combinations(range(3),2):
        c=3-a-b
        for _ in range(m//2-N[c]):
            r=classes[a].pop(); s=classes[b].pop()
            j=next(j for j in groups[b] if j not in rows[r])
            q=next(q for q in groups[a] if q not in rows[s])
            e.append(((r,j),(s,q)))
    assert not any(classes)
    return e

def check(n,rows,B,E):
    m=len(rows)
    S=[p for e in E for p in e]
    assert len(S)==len(set(S)) and not set(S)&B
    O=B|set(S)
    for (r,j),(s,q) in E:
        assert r!=s and j!=q
        assert not {(r,q),(s,j)}<=O
        for k in range(m):
            if k in (r,s): continue
            for l in range(n):
                if l not in (j,q):
                    assert not {(k,l),(k,j),(k,q),(r,l),(s,l)}<=O

if __name__=="__main__":
    for t in range(2,7):
        n,R,I,B=base(t)
        A=row_perfect(t,R)
        check(n,R,B,A)
        assert len(A)==4*t*t-t and len({r for p in A for r,c in p})==len(R)
        E=extended(t,R,I)
        check(n,R,B,E)
        assert len(E)==9*t*t-7*t and E[:len(original(t,R,I))]==original(t,R,I)
        print(t,len(A),len(E),"PASS")
