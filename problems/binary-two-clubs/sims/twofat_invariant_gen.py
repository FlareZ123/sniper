# Independent GF(2) elimination in residual-cube invariants (Agent 3).
# Build certificate from the source recurrence; no imported A91 generator.
import sys, json, heapq, time
from sympy.polys.rings import ring
from sympy.polys.domains import GF
R,l,s,d=ring('l,s,d',GF(2),order='grevlex');r=d+s*s;z=r+l*s;c=l+s
h=[R.one,R.zero,R.zero,R.one]
for i in range(4,32):h.append((z if i==4 else R.zero)+sum(x*h[i-j] for j,x in [(2,l),(3,R.one),(4,z),(5,c)] if i>=j))
G,H,K,M,N,T,Rr=[h[i] for i in [9,11,13,17,19,21,25]];Fn=H+r*K;Jn=s*N+Fn*Rr;U=r**4+r*r*s+s*s
C=K*K*s+r*Fn*K+Fn*Fn+r*r*G*s
D=(1+s**3+G+s*r+(r*r+s)*K+h[15])*s+(1+r*s)*Fn
L=Fn*T*s*G+U*(r*Rr*s*s*G+K*Jn*s)+r**3*Fn*Jn*s
Q=Rr**2*s*s*G+Fn*Jn*Rr+Jn**2+Fn**2*M*G
V,u,v,t=ring('u,v,t',GF(2),order='grevlex')
def convert(p):
 m=[(i,k,i+j+2*k) for (i,j,k) in p.keys()];mn=min(e for _,_,e in m);assert all((e-mn)%3==0 for _,_,e in m)
 return V.from_dict({(i,k,(e-mn)//3):GF(2).one for i,k,e in m}),mn
P=[convert(p)[0] for p in (C,D,L,Q)]
print('inputs', [(len(p), max(map(sum,p.keys()))) for p in P], flush=True)
# Track equations p_i=0; each new node is a polynomial linear combination of prior nodes.
ns=[]; idmap={}
def add(p,uses):
 if not p: return None
 k=tuple(sorted(p.keys()))
 if k in idmap: return idmap[k]
 q={}
 for i,a in uses:
  q[i]=q.get(i,V.zero)+a
 n=len(ns);idmap[k]=n;ns.append((p,[(i,a) for i,a in sorted(q.items()) if a]));return n
ini=[add(p,[]) for p in P]
def reduce(p,uses,B):
 B=sorted(B,key=lambda j:V.order(ns[j][0].LM),reverse=True)
 qs,f=p.div([ns[j][0] for j in B]);return add(f, uses+[(j,q) for j,q in zip(B,qs) if q])
def term(m):return V.term_new(m,GF(2).one)
def divmon(a,b):return tuple(x-y for x,y in zip(a,b))
def divides(a,b):return all(x<=y for x,y in zip(a,b))
def lcm(a,b):return tuple(max(x,y) for x,y in zip(a,b))
def mulmon(a,b):return tuple(x+y for x,y in zip(a,b))
def basis(initial):
 B=[]; queue=[]; done=set();pairs=0
 def insert(j):
  if j is None or j in B:return
  p=ns[j][0];a=p.LM
  for i in B:
   b=ns[i][0].LM;m=lcm(a,b);ij=tuple(sorted((i,j)))
   if mulmon(a,b)==m:done.add(ij)
   else:heapq.heappush(queue,(V.order(m),sum(m),ij,m))
  B.append(j)
 for i in initial:
  j=reduce(ns[i][0],[(i,V.one)],B);insert(j)
 while queue:
  _,_,ij,m=heapq.heappop(queue);i,j=ij
  if ij in done:continue
  if any(k not in ij and divides(ns[k][0].LM,m) and tuple(sorted((i,k))) in done and tuple(sorted((j,k))) in done for k in B):done.add(ij);continue
  a,b=ns[i][0],ns[j][0];u1,u2=term(divmon(m,a.LM)),term(divmon(m,b.LM))
  out=reduce(u1*a+u2*b,[(i,u1),(j,u2)],B);done.add(ij);pairs+=1
  if out is not None:insert(out)
  if pairs%100==0:print('pairs',pairs,'basis',len(B),'queue',len(queue),'nodes',len(ns),flush=True)
 selected=[]
 for i in B:
  a=ns[i][0].LM
  if any(k!=i and divides(ns[k][0].LM,a) and (ns[k][0].LM!=a or k<i) for k in B):continue
  selected.append(i)
 out=[]
 for i in selected:
  j=reduce(ns[i][0],[(i,V.one)],[k for k in selected if k!=i]);assert j is not None;out.append(j)
 print('basis result',len(out),'nodes',len(ns),'pairs',pairs,flush=True)
 return out
st=time.time();B=basis(ini[:2]);lq=[reduce(ns[i][0],[(i,V.one)],B) for i in ini[2:]];B=basis(B+lq)
print('elapsed',time.time()-st,flush=True)
for i in B:print(i,ns[i][0],flush=True)
T=[u+t**9+t**8+t**6+t**3,v+t**8+t**7+t**5+t*t+t+1,t**10+t**9+t**8+t**7+t**6+t**4+t**3+t*t+1]
target=[]
for p in T:
 qs,rem=p.div([ns[i][0] for i in B]);assert not rem
 target.append(add(p,[(i,q) for i,q in zip(B,qs) if q]))
need=set(target)
for i in range(len(ns)-1,-1,-1):
 if i in need:need.update(j for j,_ in ns[i][1])
need=sorted(need); remap={i:j for j,i in enumerate(need)}
def mons(p):return sorted(p.keys())
data=[(mons(ns[i][0]),[(remap[j],mons(a)) for j,a in ns[i][1]]) for i in need]
print('cert nodes',len(data),'terms',sum(len(p) for p,_ in data),'coeffterms',sum(len(a) for _,xs in data for _,a in xs),flush=True)
with open(sys.argv[1] if len(sys.argv)>1 else 'twofat_invariant_cert.json','w') as f:json.dump({'nodes':data,'targets':[remap[i] for i in target],'inputs':[mons(p) for p in P]},f,separators=(',',':'))
