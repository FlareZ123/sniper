from itertools import combinations
p=13
chi=[0]+[1 if pow(x,6,p)==1 else -1 for x in range(1,p)]
D=[(1,t) for t in range(p)]+[(0,1)]
P=[(x,y) for x in range(p) for y in range(p)]
rows=[[sum(1<<i for i,(x,y) in enumerate(P) if (a*x+b*y)%p==t) for t in range(p)] for a,b in D]
patterns={}
for a in range(p):
 for b in range(p):
  if a==b:continue
  r=tuple(1+chi[(t+a)%p]-chi[(t+b)%p] for t in range(p))
  neg=tuple(t for t,x in enumerate(r) if x<0)
  assert len(neg)==3
  patterns.setdefault(neg,[]).append((a,b,r))
assert len(patterns)==156 and all(len(v)==1 for v in patterns.values())
print('negative row sets',len(patterns),'multiplicities',sorted(set(map(len,patterns.values()))))
# AGL(1,p) orbits of unordered triples on a line; every collinear affine
# triple is equivalent to one of these, and noncollinear triples are equivalent.
orbits=[];seen=set()
for c in range(2,p):
 A=(0,1,c)
 if A in seen:continue
 o={tuple(sorted((a*x+b)%p for x in A)) for a in range(1,p) for b in range(p)}
 seen|=o;orbits.append(c)
print('collinear representatives',orbits)

def analyze(N,u=5):
 negbits=sum(1<<P.index(n) for n in N); avail=((1<<(p*p))-1)^negbits
 opts=[]
 for d,(a,b) in enumerate(D):
  nr=tuple(sorted((a*x+b*y)%p for x,y in N))
  ds=[]
  if len(set(nr))==3:
   for A,B,r in patterns.get(nr,[]):
    pos=tuple(max(x,0) for x in r)
    allowed=0
    for t,x in enumerate(pos):
     if x:allowed|=rows[d][t]
    ds.append((A,B,pos,allowed))
  opts.append(ds)
 print('N',N,'options',[(i,len(o)) for i,o in enumerate(opts) if o])
 # choose u distinct unit directions with exact row count. No assumption on
 # remaining direction types. Intersect row support and check row capacity.
 found=set(); nodes=0; terminal=0; subsets=0; maxsites=0
 def dfs(d,need,S,chosen):
  nonlocal nodes,terminal,subsets,maxsites
  nodes+=1
  if S.bit_count()<16:return
  if any((S&rows[k][t]).bit_count()<v for k,_,_,r,_ in chosen for t,v in enumerate(r) if v):return
  if not need:
   terminal+=1; maxsites=max(maxsites,S.bit_count());
   # Enumerate P with row counts using smallest available row as branching groups.
   k,_,_,r,_=min(chosen,key=lambda z: sum((S&rows[z[0]][t]).bit_count() for t,v in enumerate(z[3]) if v))
   groups=[]
   for t,v in enumerate(r):
    if v:
     cells=[i for i in range(p*p) if ((S&rows[k][t])>>i)&1]
     groups.append([sum(1<<i for i in c) for c in combinations(cells,v)])
   groups.sort(key=len)
   def choose(j,T):
    nonlocal subsets
    if j==len(groups):
     subsets+=1
     if all((T&rows[k][t]).bit_count()==v for k,_,_,r,_ in chosen for t,v in enumerate(r)):
      found.add(T)
     return
    for x in groups[j]:
     U=T|x
     if any((U&rows[k][t]).bit_count()>v for k,_,_,r,_ in chosen for t,v in enumerate(r)):continue
     choose(j+1,U)
   choose(0,0);return
  if sum(bool(o) for o in opts[d:])<need:return
  for k in range(d,len(D)):
   if sum(bool(o) for o in opts[k:])<need:break
   for A,B,r,allowed in opts[k]:dfs(k+1,need-1,S&allowed,chosen+[(k,A,B,r,allowed)])
 dfs(0,u,avail,[])
 print('u',u,'nodes',nodes,'terminals',terminal,'maxsites',maxsites,'subsets',subsets,'positive sets',len(found))
 if not found:return []
 # Reconstruct the full character transform from P-N. For each quotient
 # direction d every slope is a possible half-ray, including unused slopes.
 # No false positives from merely matching the designated unit directions.
 valid=[]
 for T in sorted(found):
  X=[]
  for d,(a,b) in enumerate(D):
   r=[(T&rows[d][t]).bit_count()-(negbits&rows[d][t]).bit_count() for t in range(p)]
   z=[sum(r[t]*chi[(t+s)%p] for t in range(p)) for s in range(p)]
   if any(x not in (-p,0,p) for x in z) or sum(z):break
   X.append(z)
  else:
   nn=sum(sum(x!=0 for x in z) for z in X)
   assert nn==18
   units=sum(sum(x!=0 for x in z)==2 for z in X)
   valid.append((T,units,X))
 print('full integer inverse candidates',len(valid),'unit count distribution',sorted(set(v[1] for v in valid)))
 return valid
def check_witness(rays, central):
    F={(0,0,0):central}
    for v,e in rays:
        for s in range(1,p):
            if chi[s]==e:
                x=tuple(s*a%p for a in v)
                assert x not in F
                F[x]=1
    assert sum(F.values())==117
    assert sum(w*(w-1) for w in F.values())==6
    normals=[(a,b,1) for a,b in P]+[(a,b,0) for a,b in D]
    for u in normals:
        mass=[0]*p
        for x,w in F.items(): mass[sum(a*b for a,b in zip(u,x))%p]+=w
        assert len({w%p for w in mass})==1
    assert max(sum(sum(a*b for a,b in zip(u,v))%p==0 for v,e in rays) for u in normals)==7
    # Homogeneous degree-six evaluation rank over the original projective rays.
    A=[[pow(v[0],i,p)*pow(v[1],j,p)*pow(v[2],6-i-j,p)%p for v,e in rays]
       for i in range(7) for j in range(7-i)]
    r=0
    for c in range(len(rays)):
        pivot=next((k for k in range(r,len(A)) if A[k][c]),None)
        if pivot is None:continue
        A[r],A[pivot]=A[pivot],A[r]
        v=pow(A[r][c],-1,p);A[r]=[v*x%p for x in A[r]]
        for k in range(r+1,len(A)):
            if A[k][c]:
                v=A[k][c];A[k]=[(x-v*y)%p for x,y in zip(A[k],A[r])]
        r+=1
    assert r==18

def main():
    # Four or more unit directions; exact completeness for this scoped class.
    allvalid=[]
    for c in orbits:
        v=analyze([(0,0),(1,0),(c,0)],4)
        if c==3:assert len(v)==26;allvalid=v
        else:assert not v
    assert not analyze([(0,0),(1,0),(0,1)],4)
    assert all(v[1]==6 for v in allvalid)
    for _,_,X in allvalid:
        rays=[((a,b,z),x//p) for (a,b),vals in zip(D,X) for z,x in enumerate(vals) if x]
        rays.append(((0,0,1),1));check_witness(rays,3)
    # Affine stabilizer of the normalized negative triple: (x,y)->(x+a*y,b*y).
    # The 26 positive sets are exactly one orbit of the first witness.
    T=allvalid[0][0];pos=[P[i] for i in range(p*p) if T>>i&1]
    orbit={sum(1<<P.index(((x+a*y)%p,b*y%p)) for x,y in pos)
           for a in range(p) for b in range(1,p)}
    assert orbit=={v[0] for v in allvalid}
    # Explicit general-family witness with a=5,b=9, nonsquare unit slopes.
    rays=[((1,t,z),e) for t in range(1,p) if chi[t]==-1 for z,e in ((5,1),(9,-1))]
    rays += [((1,0,z),e) for z,e in ((5,1),(6,1),(8,1),(3,-1),(7,-1),(11,-1))]
    rays += [((0,0,1),1)];check_witness(rays,3)
    explicit=set(rays)
    assert any(explicit=={((a,b,z),x//p) for (a,b),vals in zip(D,X) for z,x in enumerate(vals) if x}|{((0,0,1),1)} for _,_,X in allvalid)
    print('PASS 26 valid inverse transforms, one affine orbit; all literal C and rank18')
if __name__=='__main__':main()
