#!/usr/bin/env python3
"""Exact finite necessary-condition search for a connected 4-T component.
Standard library only. Definitions and proof: nearhalf-four-branch-agent42.md.
"""
import itertools as I, collections as C, functools as F
P=list(I.permutations(range(3)))
def parity(p):return sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))%2
TYPES=list(I.product(P,range(2)))
Q=[(0,0,0)]+[tuple(r if j==i else -r for j in range(3)) for r in (1,2) for i in range(3)]
def mate(x):return tuple(2-v if v>=0 else -3-v for v in x)
rows=set(tuple(zip(*a)) for a in I.product(Q,repeat=3))
trans=C.defaultdict(set)
for row in rows:
 if sorted(map(lambda z:len(set(z)),row))==[2,3,3]:
  a,b=[z for z in row if len(set(z))==3];z=next(z for z in row if len(set(z))==2)
  trans[a].add((mate(b),z));trans[b].add((mate(a),z))
def trow(p,mode):
 def r(s,t):
  x=[0]*3;x[p[1]]=s;x[p[2]]=2*t;return tuple(x)
 return (r(-1,-1),r(-1,-1),r(1,1)) if mode==0 else (r(-1,-1),r(1,-1),r(-1,1))
def typ(z):
 c=next(i for i in range(3) if z[(i+1)%3]==z[(i+2)%3]);a=z[(c+1)%3];b=z[c];return ('ABCDEF'[[(-2,-1),(-2,0),(-2,1),(-1,-2),(-1,0),(-1,2)].index((a,b))],c)
@F.lru_cache(None)
def paths(a,b,L):
 out=[]
 def rec(x,zs):
  if x==b:out.append(tuple(typ(z) for z in zs));return
  if len(zs)==L:return
  for y,z in trans[x]:rec(y,zs+[z])
 rec(mate(a),[])
 return tuple(sorted(set(out)))
def matchings(rows,L=5):
 ports=[(v,i) for v in range(len(rows)) for i in range(3)];opts={}
 for a,b in I.combinations(ports,2):
  if a[0]==b[0]:continue
  pp=paths(rows[a[0]][a[1]],rows[b[0]][b[1]],L)
  if pp:opts[a,b]=pp
 mates={a:[b for b in ports if tuple(sorted((a,b))) in opts] for a in ports}
 def rec(left,es):
  if not left:yield tuple(sorted(es));return
  a=min(left,key=lambda a:sum(b in left for b in mates[a]));
  for b in mates[a]:
   if b in left:
    e=tuple(sorted((a,b)));yield from rec(left-{a,b},es+[e])
 yield from rec(set(ports),[])
def connected(es,n):
 a={0}
 while 1:
  b=a|{v for e in es for v,w in [(e[0][0],e[1][0]),(e[1][0],e[0][0])] if w in a}
  if a==b:return len(a)==n
  a=b

def facewalks(es,n,mask):
 pair={a:b for e in es for a,b in [e,e[::-1]]};seen=set();fs=[];mp={}
 for a in pair:
  if a in seen:continue
  w=[];b=a
  while b not in seen:
   seen.add(b);w.append(b);v,j=pair[b];b=(v,(j+(-1 if mask>>v&1 else 1))%3)
  assert b==a
  for x in w:mp[x]=len(fs)
  fs.append(tuple(w))
 return fs,mp

def skeletons(n=4):
 for ii in I.combinations_with_replacement(range(len(TYPES)),n):
  if ii[0]>1:continue # global assignment relabeling makes a T permutation identity
  if sum(parity(TYPES[i][0]) for i in ii)*2!=n:continue
  p=sum(TYPES[i][1]==0 for i in ii)
  if sum(parity(TYPES[i][0]) for i in ii if TYPES[i][1]==0)*2!=p:continue
  rows=[trow(*TYPES[i]) for i in ii]
  seen=set()
  for es in matchings(rows):
   key=tuple(sorted(tuple(sorted((u,0 if TYPES[ii[u]][1]==0 and i<2 else i) for u,i in e)) for e in es))
   if key in seen:continue
   seen.add(key)
   if not connected(es,n):continue
   for mask in range(0,1<<n,2):
    fs,mp=facewalks(es,n,mask)
    if n-len(es)+len(fs)!=2:continue
    assert all(mp[a]!=mp[b] for a,b in es)
    eopts=[]
    for a,b in es:
     x,y=rows[a[0]][a[1]],rows[b[0]][b[1]]
     z=paths(x,y,5);assert len(z)>=1
     eopts.append((x,y,z[0]))
    for side in I.product(range(2),repeat=n-1):
     side=(0,)+side
     if any(not any(t=='D' for t,c in z) and (len(z)+1)%2 != side[a[0]]^side[b[0]] for (a,b),(_,_,z) in zip(es,eopts)):continue
     yield ii,es,fs,mp,side,eopts

AB={'A':(-2,-1),'B':(-2,0),'C':(-2,1),'D':(-1,-2),'E':(-1,0),'F':(-1,2)}
weights={'A':1,'B':7,'C':4,'D':5,'E':4,'F':-1}
def vlabel(t,c):
 a,b=AB[t];return tuple(b if i==c else a for i in range(3))
def inv(t,c,s):
 z=vlabel(t,c);out=[0]*18
 for i,x in enumerate(z):
  if x<0:out[2*i+((-x if s==0 else 3+x)-1)]=1
 for k,(i,j) in enumerate(I.combinations(range(3),2)):
  x,y=z[i],z[j]
  if (x<0)!=(y<0):
   h=abs(x)+abs(y);h=h if s==0 else 5-h
   assert 1<=h<=4
   out[6+k*4+h-1]=1
 return sum(x<<i for i,x in enumerate(out))
INV={(t,c,s):inv(t,c,s) for t,c,s in I.product(AB,range(3),range(2))}
def facevalid(w):
 cnt=C.Counter(t for t,c,s in w)
 if sum(weights[t]*v for t,v in cnt.items())<0:return False
 if sum(1-2*s for t,c,s in w)%3:return False
 b=0
 for t,c,s in w:b^=INV[t,c,s]
 return not b

def testcounts(skeleton_iter=None, expected=None):
 stats=C.Counter();sur=[]
 for ii,es,fs,mp,side,eopts in (skeletons() if skeleton_iter is None else skeleton_iter):
  bi=[i for i,(x,y,z) in enumerate(eopts) if any(t=='D' for t,c in z)]
  weight=sum(weights[t] for x,y,z in eopts for t,c in z if t!='F')
  choices=[]
  for i,((a,b),(x,y,z)) in enumerate(zip(es,eopts)):
   if i not in bi:choices.append((z,));continue
   choices.append(tuple(w for w in paths(x,y,weight+2) if (len(w)+1)%2==side[a[0]]^side[b[0]]))
  for ps in I.product(*choices):
   if sum(t=='F' for w in ps for t,c in w)>weight:continue
   stats['lengths']+=1
   fixed=[];fg=[]
   for e,(a,b) in enumerate(es):
    g=C.Counter()
    for j,(t,c) in enumerate(ps[e]):
     s=side[a[0]]^((j+1)%2)
     if t=='F':g[c,s]+=1
     else:fixed.append((e,j,t,c,s))
    if e in bi:fg.append((e,g))
   maps=[]
   for c in range(3):
    d=C.defaultdict(list)
    for vals in I.product(*(range(g[c,0]+g[c,1]+1) for e,g in fg)):
     v=[0]*len(fs)
     for (e,g),k in zip(fg,vals):
      a,b=es[e];v[mp[a]]+=k;v[mp[b]]+=g[c,0]+g[c,1]-k
     d[tuple(v)].append(vals)
    maps.append(d)
   for bits in I.product(range(2),repeat=len(fixed)):
    w=[[] for _ in fs]
    for bit,(e,j,t,c,s) in zip(bits,fixed):w[mp[es[e][bit]]].append((t,c,s))
    b0=[[0]*3 for _ in fs];b1=[[0]*3 for _ in fs];ws=[0]*len(fs)
    for i,W in enumerate(w):
     for t,c,s in W:
      b0[i][c]+={'B':1,'C':-1}.get(t,0)
      b1[i][c]+={'A':1,'E':1,'C':-1,'D':-1}.get(t,0)
      ws[i]+=weights[t]
    if any(len(set(v))!=1 for v in b1):continue
    stats['secondflux']+=1
    for v0,opts0 in maps[0].items():
     vs=[v0]+[tuple(v0[i]+b0[i][c]-b0[i][0] for i in range(len(fs))) for c in (1,2)]
     if any(v not in d for v,d in zip(vs,maps)):continue
     if any(sum(v[i] for v in vs)>ws[i] for i in range(len(fs))):continue
     bad=False
     for i in range(len(fs)):
      u=vs[0][i]-b0[i][0];v=u+b1[i][0]
      rr=max(0,-u,-v);rr+=(rr%2)
      if (u or v or rr) and 6*rr+sum(x[i] for x in vs)+12>ws[i]:bad=True;break
     if bad:continue
     stats['fluxbudget']+=1
     for vals in I.product(*(d[v] for d,v in zip(maps,vs))):
      groups=[]
      for j,(e,g) in enumerate(fg):
       for c in range(3):groups.append((e,c,g[c,0],g[c,1],vals[c][j]))
      rng=[range(max(0,k-n1),min(k,n0)+1) for e,c,n0,n1,k in groups]
      for ks in I.product(*rng):
       w2=[z.copy() for z in w]
       for k0,(e,c,n0,n1,k) in zip(ks,groups):
        k1=k-k0;a,b=es[e]
        w2[mp[a]] += [('F',c,0)]*k0+[('F',c,1)]*k1
        w2[mp[b]] += [('F',c,0)]*(n0-k0)+[('F',c,1)]*(n1-k1)
       if not all(facevalid(z) for z in w2):continue
       stats['parityside']+=1
       sur.append((ii,es,fs,mp,side,ps,tuple(bits),tuple(groups),tuple(ks),tuple(tuple(z) for z in w2)))
  print('processed',ii,'stats',stats,flush=True)
 print('stats',stats,'survivors',len(sur),flush=True)
 if expected is not None:assert stats==expected
 return sur

def seqword(w,k):
 if k<3:
  return tuple((-x if s==0 else 3+x) for t,c,s in w for x in [vlabel(t,c)[k]] if x<0)
 i,j=list(I.combinations(range(3),2))[k-3]
 out=[]
 for t,c,s in w:
  z=vlabel(t,c);x,y=z[i],z[j]
  if (x<0)!=(y<0):
   h=abs(x)+abs(y);out.append(h if s==0 else 5-h)
 return tuple(out)
def emptyword(w):
 stack=[]
 for a in w:
  if stack and stack[-1]==a:stack.pop()
  else:stack.append(a)
 return not stack
@F.lru_cache(None)
def allwords(w):return all(emptyword(seqword(w,k)) for k in range(6))

def alloc_words(x):
 ii,es,fs,mp,side,ps,bits,groups,ks,w2=x
 fixed=[];Fidx=C.defaultdict(list);label={}
 for e,(a,b) in enumerate(es):
  for j,(t,c) in enumerate(ps[e]):
   s=side[a[0]]^((j+1)%2);label[e,j]=(t,c,s)
   if t=='F':Fidx[e,c,s].append((e,j))
   else:fixed.append((e,j))
 assign={v:mp[es[v[0]][bit]] for v,bit in zip(fixed,bits)}
 rs=[];gs=[]
 for k0,(e,c,n0,n1,k) in zip(ks,groups):
  for s,a in [(0,k0),(1,k-k0)]:
   li=Fidx[e,c,s];rs.append(tuple(I.combinations(li,a)));gs.append((e,li))
 eidx={a:(i,0) for i,(a,b) in enumerate(es)}|{b:(i,1) for i,(a,b) in enumerate(es)}
 for subsets in I.product(*rs):
  a=assign.copy()
  for ss,(e,li) in zip(subsets,gs):
   for v in li:a[v]=mp[es[e][0 if v in ss else 1]]
  out=[]
  for k,face in enumerate(fs):
   w=[]
   for dart in face:
    e,rev=eidx[dart];js=range(len(ps[e])) if rev==0 else range(len(ps[e])-1,-1,-1)
    w.extend(label[e,j] for j in js if a[e,j]==k)
   out.append(tuple(w))
  yield tuple(out)

def block_score(w):
 a,b,c,d,e,f=[sum(t==x for t,i,s in w) for x in AB]
 r=max(0,b-c-f,b+d-a-e-f);r+=(r+a+b+d+f)%2
 u=r+f+c-b;v=r+f+a+e-d-b
 if r==u==v==0:
  i=w[0][1];j=(i+1)%3;k=list(I.combinations(range(3),2)).index(tuple(sorted((i,j))))+3
  if emptyword(seqword(w,k)):return 0,True
  return -1,False
 return 1-r,False

@F.lru_cache(maxsize=500000)
def partition_score(w):
 if not w:return 0,True
 pos=[i for i in range(1,len(w)) if w[i][1]==w[0][1]]
 best=-1000000;iso=False
 for mask in range(1<<len(pos)):
  inds=[0]+[p for i,p in enumerate(pos) if mask>>i&1]
  ww=tuple(w[i] for i in inds)
  s,j=block_score(ww)
  for a,b in zip(inds,inds[1:]+[len(w)]):
   t,k=partition_score(w[a+1:b]);s+=t;j &= k
  best=max(best,s);iso |= j
 return best,iso
@F.lru_cache(None)
def partition_valid(w):
 if not w:return True
 a,b,c,d,e,f=[sum(t==x for t,i,s in w) for x in AB]
 K=2*f+c+a+e-d-2*b
 assert K%3==0
 by=C.Counter(t for t,i,s in w if i==0)
 u=by['F']+by['C']-by['B'];v=by['F']+by['A']+by['E']-by['D']-by['B']
 rr=max(0,-u,-v);rr+=rr%2
 score,iso=partition_score(w)
 if u==v==0 and iso:return True
 return 3*score>=3*rr+K+6

def testwords(s):
 stats=C.Counter();sur=[]
 for x in s:
  for ws in alloc_words(x):
   stats['alloc']+=1
   if not all(allwords(w) for w in ws):continue
   stats['words']+=1
   if not all(partition_valid(w) for w in ws):continue
   stats['partition']+=1;sur.append((x,ws))
 print('word stats',stats,'survivors',len(sur),flush=True)
 assert stats==C.Counter(alloc=55960,words=6254,partition=8)
 return sur

def heights():
 def rec(a):
  if len(a)==9:
   yield tuple(a);return
  i=len(a);prev=([a[i-1]] if i%3 else [])+([a[i-3]] if i>=3 else [])
  for v in range(max(prev),min(prev)+2):yield from rec(a+[v])
 yield from rec([0])
H=tuple(heights());assert len(H)==82

def heightword(w,pair,h):
 out=[]
 for t,c,s in w:
  x=vlabel(t,c);x=mate(x) if s else x
  a,b=[x[i] for i in pair];u=abs(a);v=abs(b);k=h[u+3*v]
  b1=(a<0 and h[u-1+3*v]!=k);b2=(b<0 and h[u+3*(v-1)]!=k)
  if b1!=b2:out.append(k)
 return tuple(out)

def testheights(s):
 sur=[]
 for x,ws in s:
  if all(emptyword(heightword(w,p,h)) for w in ws for p in I.combinations(range(3),2) for h in H):sur.append((x,ws))
 print('height-word survivors',len(sur));return sur

def hletter(x,y,h):
 u,v=abs(x),abs(y);z=h[u+3*v]
 return z if ((x<0 and h[u-1+3*v]!=z) != (y<0 and h[u+3*(v-1)]!=z)) else None

def check_height_laws():
 for h in H:
  for a,b in I.product(Q,repeat=2):
   for s in range(2):
    x,y=(a,b) if s==0 else (mate(a),mate(b))
    w=tuple(z for u,v in zip(x,y) for z in [hletter(u,v,h)] if z is not None)
    assert len(w)==0 or len(w)==2 and w[0]==w[1]
 print('height local checks',82*49*2)

@F.lru_cache(None)
def matching_score(w):
 if not w:return 0
 a,c=w[0];best=(a=='C')+matching_score(w[1:])
 if a not in 'DF':return best
 for i,(b,d) in enumerate(w[1:],1):
  if c==d and b in 'DF' and (a=='F' or b=='F'):
   best=max(best,1+matching_score(w[1:i])+matching_score(w[i+1:]))
 return best

def theta_scores():
 for j in (2,3,4):
  b=[('D',0,1)]+[('F',(i+1)%3,i%2) for i in range(6*j-3)]+[('D',1,1)]
  w=[(('C',2),)+tuple((t,c) for t,c,s in b[:k]+b[k+1:]) for k,z in enumerate(b) if z==('F',2,0)]
  assert len(w)==j-1 and all(matching_score(x)==2*j for x in w)
  print('theta',j,'words',len(w),'score',2*j)

if __name__=='__main__':
 check_height_laws();theta_scores()
 assert sum(1 for _ in skeletons())==28
 s=testcounts(expected=C.Counter(lengths=708,secondflux=6232,fluxbudget=444,parityside=3978));assert len(s)==3978
 a=testwords(s);assert len(a)==8
 assert not testheights(a)
 print('PASS: no connected 4-T component with all faces T-free')
