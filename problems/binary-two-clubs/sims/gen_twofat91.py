#!/usr/bin/env python3
"""Track exact GF(2) polynomial identities for the two-fat obstruction.
Requires SymPy 1.14.0. Output certificate is independently checked by
verify_twofat91.py, not by trusting Groebner-basis output.
"""
import json,sys
from sympy.polys.rings import ring
from sympy.polys.domains import GF
nodes=[]; ids={}
def key(p):return tuple(sorted(p.keys()))
def node(p,uses):
 k=key(p)
 if k in ids:return ids[k]
 i=len(nodes);ids[k]=i
 sums={}
 for j,q in uses:sums[j]=sums.get(j,p.ring.zero)+q
 nodes.append((k,[(j,key(q)) for j,q in sorted(sums.items()) if q]));return i
def basis(initial,R):
 order=R.order; mul=R.monomial_mul;div=R.monomial_div;lcm=R.monomial_lcm
 f=[];I={}
 def add(p,uses):
  if p in I:return I[p]
  i=len(f);I[p]=i;f.append((p,node(p,uses)));return i
 def P(i):return f[i][0]
 def ID(i):return f[i][1]
 def normal(g,uses,J):
  J=list(J); qs,h=g.div([P(j) for j in J])
  if not h:return None
  return add(h,uses+[(ID(j),q) for j,q in zip(J,qs) if q])
 def update(G,B,ih):
  mh=P(ih).LM;C=G.copy();D=set()
  while C:
   ig=C.pop();mg=P(ig).LM;LCM=lcm(mh,mg)
   def divides(ip):return div(LCM,lcm(mh,P(ip).LM))
   if mul(mh,mg)==LCM or (not any(divides(i) for i in C) and not any(divides(pr[1]) for pr in D)):D.add((ih,ig))
  E={(i,j) for i,j in D if mul(mh,P(j).LM)!=lcm(mh,P(j).LM)}
  Bnew=set()
  for i,j in B:
   a,b=P(i).LM,P(j).LM;LCM=lcm(a,b)
   if not div(LCM,mh) or lcm(a,mh)==LCM or lcm(b,mh)==LCM:Bnew.add((i,j))
  Bnew |= E
  return {i for i in G if not div(P(i).LM,mh)}|{ih},Bnew
 F=[add(p,[]) for p in initial if p]
 while True:
  new=[]
  for i,j in enumerate(F):
   h=normal(P(j),[(ID(j),R.one)],F[:i])
   if h is not None:new.append(h)
  if new==F:break
  F=new
 F=set(F);G=set();CP=set()
 while F:
  j=min(F,key=lambda j:order(P(j).LM));F.remove(j);G,CP=update(G,CP,j)
 while CP:
  i,j=min(CP,key=lambda pr:order(lcm(P(pr[0]).LM,P(pr[1]).LM)));CP.remove((i,j))
  L=lcm(P(i).LM,P(j).LM);a=R.term_new(div(L,P(i).LM),R.domain.one);b=R.term_new(div(L,P(j).LM),R.domain.one)
  h=normal(a*P(i)+b*P(j),[(ID(i),a),(ID(j),b)],sorted(G,key=lambda j:order(P(j).LM)))
  if h is not None:G,CP=update(G,CP,h)
 out=set()
 for i in G:
  j=normal(P(i),[(ID(i),R.one)],G-{i})
  if j is not None:out.add(j)
 return [P(i) for i in sorted(out,key=lambda j:order(P(j).LM),reverse=True)]
R,l,s,d=ring('l,s,d',GF(2),order='grevlex');r=d+s*s;z=r+l*s;c=l+s
h=[R.one,R.zero,R.zero,R.one]
for i in range(4,32):h.append((z if i==4 else R.zero)+sum(x*h[i-j] for j,x in [(2,l),(3,R.one),(4,z),(5,c)] if i>=j))
H,K,G=h[11],h[13],h[9];Fn=H+r*K
C=K**2*s+r*Fn*K+Fn**2+r**2*G*s
D=(1+s**3+G+s*r+(r**2+s)*K+h[15])*s+(1+r*s)*Fn
U=r**4+r*r*s+s*s;M=h[17];K4=h[25];Jn=s*h[19]+Fn*K4
L=Fn*h[21]*s*G+U*(r*K4*s*s*G+K*Jn*s)+r**3*Fn*Jn*s
Q=K4**2*s*s*G+Fn*Jn*K4+Jn**2+Fn**2*M*G
for p in [C,D,L,Q]:node(p,[])
B=basis([C,D],R)
rem=[]
for p in [L,Q]:
 qs,rr=p.div(B);node(rr,[(ids[key(p)],R.one)]+[(ids[key(b)],q) for b,q in zip(B,qs) if q]);rem.append(rr)
B=basis(B+rem,R)
S,ll,ss,dd=ring('l,s,d',GF(2),order=lambda m:(m[2],m[0],m[1]))
B=basis([S.from_dict(dict(b)) for b in B],S)
T=[ss**32+ss**29+ss**26+ss**23+ss**20+ss**14+ss**11+ss**8+ss**2,
 dd*ss**2+ss**28+ss**25+ss**19+ss**10+ss**7+ss**4,
 ll*ss**2+ss**30+ss**27+ss**21+ss**12]
for p in T:
 if key(p) not in ids:
  qs,rr=p.div(B);assert not rr;node(p,[(ids[key(b)],q) for b,q in zip(B,qs) if q])
targets=[ids[key(p)] for p in T];needed=set(targets)
for i in range(len(nodes)-1,-1,-1):
 if i in needed:needed.update(j for j,_ in nodes[i][1])
needed=sorted(needed);mapping={j:i for i,j in enumerate(needed)}
new=[(nodes[j][0],[(mapping[i],q) for i,q in nodes[j][1]]) for j in needed]
print('certificate nodes',len(new),'terms',sum(len(p) for p,_ in new),'cofactor terms',sum(len(q) for _,uses in new for _,q in uses))
with open(sys.argv[1] if len(sys.argv)>1 else 'twofat91-cert.json','w') as f:json.dump({'nodes':new,'targets':[mapping[i] for i in targets]},f,separators=(',',':'))
