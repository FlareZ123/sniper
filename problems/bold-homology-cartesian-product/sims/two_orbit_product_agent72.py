from itertools import combinations_with_replacement

def graph(n, edges):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return a

def product(g,h):
    m=len(h);a=[]
    for i,ng in enumerate(g):
        for j,nh in enumerate(h):
            v=nh<<(i*m)
            for k in range(len(g)):
                if ng>>k&1:v|=1<<(k*m+j)
            a.append(v)
    return a

def cds(a,s):
    if not s:return False
    seen=s&-s;todo=seen;dom=seen
    while todo:
        v=todo&-todo;todo-=v
        nb=a[v.bit_length()-1];dom|=nb
        nxt=nb&s&~seen;seen|=nxt;todo|=nxt
    return seen==s and dom==(1<<len(a))-1

def union(mask, blocks):
    out=0
    while mask:
        b=mask&-mask;mask-=b;out|=blocks[b.bit_length()-1]
    return out

def is_connected(a,s):
    seen=s&-s;todo=seen
    while todo:
        v=todo&-todo;todo-=v
        nxt=a[v.bit_length()-1]&s&~seen;seen|=nxt;todo|=nxt
    return seen==s

def face_set(g):return {s for s in range(1<<len(g)) if not cds(g,s)}

def fixed(faces, blocks):return {s for s in range(1<<len(blocks)) if union(s,blocks) in faces}

def betti(faces):
    n=max(faces).bit_length() if faces else 0
    # augmented boundary, including the empty face
    bysize=[[s for s in faces if s.bit_count()==k] for k in range(n+1)]
    ranks=[0]*(n+2)
    for k in range(1,n+1):
        row={s:i for i,s in enumerate(bysize[k-1])};basis={}
        for s in bysize[k]:
            v=sum(1<<row[s^(1<<j)] for j in range(n) if s>>j&1)
            while v:
                i=v.bit_length()-1
                if i in basis:v^=basis[i]
                else:basis[i]=v;break
        ranks[k]=len(basis)
    return sum(len(bysize[k])-ranks[k]-ranks[k+1] for k in range(n+1))

K2=graph(2,[(0,1)])
P3=graph(3,[(0,1),(0,2)]) # center, then endpoints
Q=product(K2,K2)
# Each listed block is an orbit of a 2-group; the last two examples use simultaneous C4 shifts.
factors=[(K2,[[0],[1]]),(P3,[[0],[1,2]]),
         (graph(4,[(i,j) for i in [0,1] for j in [2,3]]),[[0,1],[2,3]]),
         (graph(6,[(0,1)]+[(i%2,2+i) for i in range(4)]),[[0,1],list(range(2,6))]),
         (graph(8,[(i,(i+1)%4) for i in range(4)]+[(i,4+i) for i in range(4)]+[((i+1)%4,4+i) for i in range(4)]),[list(range(4)),list(range(4,8))])]
gs=[graph(1,[]),K2,P3,graph(3,[(0,1),(1,2),(0,2)])]
count=0
for (h,hs),(j,js) in combinations_with_replacement(factors,2):
    hd=[not is_connected(h,sum(1<<v for v in b)) for b in hs]
    jd=[not is_connected(j,sum(1<<v for v in b)) for b in js]
    hj=product(h,j);m=len(hj)
    for g in gs:
        up=product(g,hj);down=product(g,Q);n=len(g)
        blocks=[sum(1<<(a*m+x*len(j)+y) for x in hs[b] for y in js[c])
                for a in range(n) for b in range(2) for c in range(2)]
        attached={sum(1<<(4*a+2*b+c) for a in range(n) for b in range(2) for c in range(2) if b==i) for i in range(2) if hd[i]}
        attached|={sum(1<<(4*a+2*b+c) for a in range(n) for b in range(2) for c in range(2) if c==i) for i in range(2) if jd[i]}
        X=face_set(down)|attached
        for s in range(1<<(4*n)):
            assert (s in X)==(not cds(up,union(s,blocks)))
            count+=1
        if hd==jd==[False,True]:
            # First swap two K2 axes, then swap endpoints of the quotient P3.
            swapblocks=[sum(1<<(4*a+i) for i in b) for a in range(n) for b in [[0],[1,2],[3]]]
            X1=fixed(X,swapblocks)
            path=graph(3,[(0,1),(1,2)])
            assert X1==face_set(product(g,path))|{sum(1<<(3*a+1) for a in range(n))}
            reflectblocks=[sum(1<<(3*a+i) for i in b) for a in range(n) for b in [[1],[0,2]]]
            X2=fixed(X1,reflectblocks)
            assert X2==face_set(product(g,K2))|{sum(1<<(2*a+i) for a in range(n)) for i in range(2)}
            assert betti(X)>=betti(X1)>=betti(X2)>=max(1,betti(face_set(g)))
print(count,'invariant masks; all exact fixed-complex and paired Smith checks PASS')
