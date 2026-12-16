#!/usr/bin/env python3
"""Independent exact marked-prefix Burnside counts and residual full-vector orbit counts."""
import collections,itertools,json,sys,math,pathlib
C=json.load(open('cores.json')); B=7

def cycles(a,indices):
 seen=set();sizes=[]
 for i in indices:
  if i in seen:continue
  j=i;n=0
  while j not in seen:
   assert j in indices;seen.add(j);n+=1;j=a[j]
  assert j==i;sizes.append(n)
 return sizes

def fixed_poly(sizes,L,M):
 p=[1]+[0]*M
 for c in sizes:
  q=[0]*(M+1)
  for i,v in enumerate(p):
   if v:
    for t in range(1,min(L,(M-i)//c)+1):q[i+t*c]+=v
  p=q
 return p

def profile_count(c,mark,L,M,free):
 pref=set(range(len(c['S'])))-set(free);assert mark in pref and len(free)==B
 # Stabilizer of mark preserving the entire prefix set; induced action may have kernel.
 a=[g for g in c['aut'] if g[mark]==mark and {g[i] for i in pref}==pref]
 total=0
 for g in a:
  p=fixed_poly(cycles(g,pref-{mark}),L,M-L-B)
  total+=sum(v for s,v in enumerate(p) if 0<=M-L-B-s<=B*(L-1))
 assert total%len(a)==0
 return total//len(a)

def full_orbits(c,M):
 p=len(c['S']);short=1 if p==11 else 2
 def count(a,L):
  dp={(0,0):1}
  for size in cycles(a,set(range(p))):
   nxt=collections.defaultdict(int)
   for (m,s),v in dp.items():
    for l in range(1,min(L,(M-m)//size)+1):nxt[m+l*size,min(short,s+(size if l<4 else 0))]+=v
   dp=nxt
  return dp.get((M,short),0)
 x=sum(count(a,12)-count(a,5) for a in c['aut']);assert x%len(c['aut'])==0;return x//len(c['aut'])

def main():
 M=int(sys.argv[1]) if len(sys.argv)>1 else 41;logs=pathlib.Path('logs'+str(M));expected={};sums=collections.Counter();marks=collections.defaultdict(list)
 for line in open('jobs.txt'):
  i,m,b,free=line.split();i,m,b=int(i),int(m),int(b);assert b==B;free=list(map(int,free.split(',')));marks[i].append(m)
  for L in range(6,13):
   n=profile_count(C[i],m,L,M,free);expected[i,m,L]=n;sums[i]+=n
 for i,ms in marks.items():
  seen=set()
  for m in ms:
   orb={a[m] for a in C[i]['aut']};assert not (orb&seen);seen|=orb
  assert seen==set(range(len(C[i]['S'])))
  print('CORE',i,'profiles',sums[i],'residual orbits',full_orbits(C[i],M))
 print('TOTAL',sum(sums.values()),sum(full_orbits(C[i],M) for i in marks))
 if logs.exists():
  good=0;bad=[];agg=collections.Counter()
  for key,want in expected.items():
   i,m,L=key;f=logs/f'c{i}-m{m}-L{L}.log'
   if not f.exists() or not f.read_text().startswith('core '):continue
   a=f.read_text().split();d={a[j]:int(a[j+1]) for j in range(a.index('stab'),len(a),2)}
   if d['profiles']!=want or d['fail']!=0 or sum(d[k] for k in ['dominated','prior','axis','cert'])!=want:bad.append((key,want,d));continue
   good+=1;agg.update(d)
  print('COMPLETED',good,'/',len(expected),'bad',bad,'aggregate',dict(agg))
if __name__=='__main__':main()
