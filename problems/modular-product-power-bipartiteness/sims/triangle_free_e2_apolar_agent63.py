from itertools import combinations, product

def bilinear(a,b,m):
 return sum(((a>>i&1)&(b>>i&1))<<i for i in range(m)) | sum((((a>>i&1)&(b>>j&1))^((a>>j&1)&(b>>i&1)))<<(m+k) for k,(i,j) in enumerate(combinations(range(m),2)))

def subspaces(n):
 # enumerate reduced row echelon bases with highest pivot index as leading pivot
 for d in range(n+1):
  for piv in combinations(range(n),d):
   free=[(i,j) for i in piv for j in range(i) if j not in piv]
   for code in range(1<<len(free)):
    rows={i:1<<i for i in piv}
    for k,(i,j) in enumerate(free):
     if code>>k&1: rows[i]|=1<<j
    s=[0]
    for x in rows.values():s += [y^x for y in s]
    yield rows,s

def isbad(adj):
 for i,x in enumerate(adj):
  while x:
   b=x&-x;j=b.bit_length()-1;x^=b
   if adj[i]&adj[j]:return False
 seen=0; color=0
 for i in range(len(adj)):
  if seen>>i&1:continue
  seen|=1<<i;stk=[i]
  while stk:
   j=stk.pop();x=adj[j]
   while x:
    b=x&-x;k=b.bit_length()-1;x^=b
    if seen&b:
     if (color>>j&1)==(color>>k&1):return True
    else:
     seen|=b;stk.append(k)
     if not color>>j&1:color|=b
 return False


# Complete graph classification on the seven nonzero linear labels.
def graph_cases():
    pairs=list(combinations(range(1,8),2))
    edge={};diag=[bilinear(a,a,3) for a in range(1,8)]
    for a,b in pairs:edge.setdefault(bilinear(a,b,3),[]).append((a-1,b-1))
    cases=set();spaces=cosets=0
    for rows,s in subspaces(6):
        spaces+=1;d=6-len(rows)
        if d<2:continue
        for rep in range(1,64):
            if any(rep>>i&1 for i in rows):continue
            cs=frozenset(rep^x for x in s)
            if any(x in cs for x in diag):continue
            cosets+=1
            adj=[0]*7
            for c in cs:
                for a,b in edge.get(c,[]):adj[a]|=1<<b;adj[b]|=1<<a
            if isbad(adj):
                assert d==2
                cases.add((frozenset(s),cs))
    assert (spaces,cosets,len(cases))==(2825,11774,84)
    # Chosen representative with even quartic images 0,0,1,2,1,0.
    s={0}
    for row in [1,2,20,32]:s|={x^row for x in s}
    cs={12^x for x in s}
    assert (frozenset(s),frozenset(cs)) in cases
    orb=set();gl=0
    for a,b,c in product(range(1,8),repeat=3):
        if len({0,a,b,c,a^b,a^c,b^c,a^b^c})!=8:continue
        gl+=1;vs=[a,b,c]
        cols=[bilinear(x,x,3) for x in vs]+[bilinear(vs[i],vs[j],3) for i,j in combinations(range(3),2)]
        table=[0]*64
        for x in range(1,64):
            z=x&-x;table[x]=table[x^z]^cols[z.bit_length()-1]
        orb.add((frozenset(table[x] for x in s),frozenset(table[x] for x in cs)))
    assert gl==168 and orb==cases
    print('bilinear classification',spaces,cosets,len(cases),'one orbit')

def mon(d):return [(a,b,d-a-b) for a in range(d+1) for b in range(d-a+1)]
def rank(rows):
 b={}
 for c in rows:
  while c:
   i=c.bit_length()-1
   if i in b:c^=b[i]
   else:b[i]=c;break
 return len(b)
def apolar_search():
    M=mon(4)
    fixed={(4,0,0):0,(0,4,0):0,(0,0,4):1,(2,2,0):2,(2,0,2):1,(0,2,2):0}
    free=[m for m in M if m not in fixed]
    v=[fixed.get(m,0) for m in M]
    mats=[[[M.index(tuple(x+y for x,y in zip(a,b))) for b in mon(4-j)] for a in mon(j)] for j in [1,2,3]]
    best=100;freq={};examples={}
    for vals in product(range(4),repeat=len(free)):
     for m,x in zip(free,vals):v[M.index(m)]=x
     r=[rank([sum(v[k]<<(2*i) for i,k in enumerate(row)) for row in mat]) for mat in mats]
     l=3+sum(r)
     freq[l]=freq.get(l,0)+1
     if l<best:
      best=l;examples[l]=[(m,x) for m,x in zip(M,v) if x];print('best',l,'r',r,'witness',examples[l],flush=True)
    assert best==14 and freq=={14:20,15:78,16:978,17:15532,18:245536}
    print('freq',freq,'best',best,'witness',examples[best],flush=True)
    # Directly evaluate the witness on all seven nonzero linear classes.
    vals=[0,0,1,2,1,0]
    def image(x):return _xor(vals[i] for i in range(6) if x>>i&1)
    def _xor(xs):
     r=0
     for x in xs:r^=x
     return r
    edges=[(a,b) for a,b in combinations(range(1,8),2) if image(bilinear(a,b,3))==3]
    assert edges==[(1,6),(1,7),(3,5),(3,6),(5,7)]
    assert all(image(bilinear(a,a,3))!=3 for a in range(1,8))
    print('witness edges',edges)

if __name__=='__main__':
    graph_cases()
    apolar_search()
