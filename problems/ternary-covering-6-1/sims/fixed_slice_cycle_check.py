"""Integer-only verifier for weighted deficit and odd-cycle certificates."""
from fixed_slice_neighborhood import X,B,ALL,mask,points,cover,load_classes

def row(a,u,kind):
 T=ALL^(a|u)
 if kind[0]=='d':
  x=int(kind[1:]);assert T>>x&1
  d=2-(B[x]&u).bit_count();assert d>0
  return B[x],x,d
 assert kind[0]=='c';ws=list(map(int,kind[1:].split(',')))
 assert len(ws)>=3 and len(ws)%2 and len(set(ws))==len(ws)
 assert all(T>>x&1 and (B[x]&u).bit_count()==2 for x in ws)
 E=[B[x]&u for x in ws];V=[e&E[(i+1)%len(E)] for i,e in enumerate(E)]
 assert all(v.bit_count()==1 for v in V) and len(set(V))==len(V)
 assert all(E[i]==(V[i-1]|V[i]) for i in range(len(E)))
 q=0
 for x in ws:q|=B[x]
 return q,-1,1

def verify(a,s,cap,val,terms):
 u=ALL^cover(a);assert s==72-a.bit_count()-u.bit_count()
 c=[0]*243;d=0
 for kind,w in terms:
  assert w>=0;q,x,k=row(a,u,kind);d+=k*w
  for y in points(q):c[y]+=w
  if x>=0:c[x]+=w
 assert max(c)==cap and d==val and d>s*cap

if __name__=='__main__':
 import argparse
 p=argparse.ArgumentParser();p.add_argument('--classes',default='fixed_slice_canon.log');p.add_argument('--weights',default='fixed_slice_cycle_duals.txt');args=p.parse_args()
 C={ids.split(',')[0]:a for ids,a in load_classes(args.classes)};n=0
 for l in open(args.weights):
  if l.startswith('#') or not l.strip():continue
  i,s,cap,val,*w=l.split();terms=[(k,int(v)) for k,v in (x.split(':') for x in w)]
  verify(C[i],int(s),int(cap),int(val),terms);n+=1;print(i,'verified')
 print('verified',n,'certificates')
