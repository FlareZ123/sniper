"""Exact integer dual certificates for fixed slices and one-edit variants.
Run from sims directory:
  ./fixed_slice_canon < ../im-results/near-covers.txt > fixed_slice_canon.log
  python fixed_slice_neighborhood.py
Only integer operations are used to verify exclusion.
"""
import argparse
X=range(243)
P=[3**j for j in range(5)]
B=[sum(1<<y for y in {x,*[x+(d-x//p%3)*p for p in P for d in range(3)]}) for x in X]
ALL=(1<<243)-1

def mask(S):return sum(1<<x for x in S)
def points(a):
 while a:
  b=a&-a;yield b.bit_length()-1;a^=b

def cover(a):
 c=0
 for x in points(a):c|=B[x]
 return c

def check(a,u,w):
 s=72-a.bit_count()-u.bit_count()
 if s<0:return True
 val=0;cap=[0]*243
 for x,v in w:
  if ((a|u)>>x)&1:continue
  d=2-(B[x]&u).bit_count()
  if d<=0:continue
  val+=d*v
  for y in points(B[x]):cap[y]+=v
  cap[x]+=v
 if val>s*max(cap):return True
 # At a baseline point at most one extra; elsewhere at most two.
 return val>sum(sorted(cap+[cap[y] for y in X if not (u>>y&1)],reverse=True)[:s])

def variants(a):
 yield a
 for y in points(ALL^a):yield a|(1<<y)
 for x in points(a):
  b=a^(1<<x);yield b
  for y in points(ALL^a):yield b|(1<<y)

def load_classes(path):
 classes=[]
 for l in open(path):
  if l.startswith('size='):
   ids=l.split(' class=')[1].split(' canonical=')[0]
   a=mask(map(int,l.split('canonical=')[1].strip().strip(',').split(',')))
   classes.append((ids,a))
 return classes

def load_weights(path,classes):
 C={ids.split(',')[0]:a for ids,a in classes};cert=[]
 for l in open(path):
  if l.startswith('#') or not l.strip():continue
  i,s,cap,val,*w=l.split();a=C[i];u=ALL^cover(a)
  w=[tuple(map(int,p.split(':'))) for p in w]
  assert all(0<=x<243 and v>=0 and not (a|u)>>x&1 for x,v in w)
  mx=max(sum(v*(bool(B[x]>>y&1)+(x==y)) for x,v in w) for y in X)
  d=sum(v*max(0,2-(B[x]&u).bit_count()) for x,v in w)
  assert (72-a.bit_count()-u.bit_count(),mx,d)==(int(s),int(cap),int(val)) and d>int(s)*mx
  cert.append((a,w))
 return cert

def main():
 p=argparse.ArgumentParser();p.add_argument('--classes',default='fixed_slice_canon.log');p.add_argument('--weights',default='fixed_slice_duals.txt');args=p.parse_args()
 classes=load_classes(args.classes);cert=load_weights(args.weights,classes);W=[w for a,w in cert]
 print('Verified',len(cert),'integer certificates',flush=True)
 seen=set();excluded=set();whole=0
 for ids,a in classes:
  n=0;k=0;own=[w for b,w in cert if b==a];ww=own+[w for w in W if w not in own]
  for b in variants(a):
   n+=1
   if b in seen:
    k+=b in excluded;continue
   seen.add(b);u=ALL^cover(b)
   if any(check(b,u,w) for w in ww):excluded.add(b);k+=1
  whole+=k==n;print(ids,n,k,flush=True)
 print('distinct',len(seen),'excluded',len(excluded),'whole neighborhoods',whole,flush=True)
if __name__=='__main__':main()
