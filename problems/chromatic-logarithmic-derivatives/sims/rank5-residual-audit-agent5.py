#!/usr/bin/env python3
"""Independent Burnside checks of marked profiles and residual orbit counts."""
import collections,glob,itertools,json,re,sys
C=json.load(open('cores.json')); ids=(24,36,37,53,54,63)
def cycles(a):
 seen=set();out=[]
 for i in range(len(a)):
  if i not in seen:
   x=i;v=[]
   while x not in seen:seen.add(x);v.append(x);x=a[x]
   out.append(v)
 return out
def marks(c):
 s=set();out=[]
 for i in range(len(c['S'])):
  if i not in s:out.append(i);s.update(a[i] for a in c['aut'])
 return out
def count_profile(c,m,P,L,A,M):
 B=len(c['S'])-len(P); G=[]
 for a in c['aut']:
  if a[m]==m and set(a[i] for i in P)==set(P):G.append([P.index(a[i]) for i in P])
 count=0
 for a in G:
  v={0:1}
  for cy in cycles(a):
   n=len(cy);r=collections.Counter()
   for s,k in v.items():
    for l in ([L] if 0 in cy else range(1,L+1)):r[s+n*l]+=k
   v=r
  count+=sum(k*max(0,min(B*(L-1),M-s-B)-max(0,A-s-B)+1) for s,k in v.items())
 assert count%len(G)==0
 return count//len(G)
def residual(c,A,M):
 p=len(c['S']);n=0
 for a in c['aut']:
  v={(0,0,False):1}
  for cy in cycles(a):
   h=len(cy);r=collections.Counter()
   for (s,k,b),w in v.items():
    for l in range(1,13):
     if s+h*l<=M:r[s+h*l,min(2,k+h*(l<=3)),b or l>=6]+=w
   v=r
  n+=sum(w for (s,k,b),w in v.items() if A<=s<=M and b and k>=(2 if p==12 else 1))
 assert n%len(c['aut'])==0
 return n//len(c['aut'])
def audit(logdir,A,M):
 seen=set(); totals=collections.defaultdict(collections.Counter)
 keys=('prefixes','profiles','dominated','prior','axis','pack','cert','fail','nodes','cheap','affine','quad','conditional','splitZ','splitX')
 for f in glob.glob(logdir+'/*.log'):
  t=open(f).read().strip();assert t.startswith('core '),f
  c,m,b,l,h=map(int,re.match(r'core (\d+) mark (\d+) B (\d+) L (\d+) (\d+)',t).groups());assert l==h and l in range(6,13) and c in ids and m in marks(C[c]);assert (c,m,l) not in seen;seen.add((c,m,l))
  P=list(map(int,re.search(r'prefix ([\d,]+)',t).group(1).rstrip(',').split(',')));assert P[0]==m and len(P)==len(C[c]['S'])-b
  d={k:int(re.search(r'\b'+k+r' (\d+)',t).group(1)) for k in keys};assert d['fail']==0;assert d['profiles']==sum(d[k] for k in ('dominated','prior','axis','pack','cert'));assert d['profiles']==count_profile(C[c],m,P,l,A,M),(f,d['profiles'],count_profile(C[c],m,P,l,A,M))
  totals[c].update(d)
 assert seen=={(c,m,L) for c in ids for m in marks(C[c]) for L in range(6,13)}
 print('band',A,M,'jobs',len(seen))
 for c,d in sorted(totals.items()):print(c,'residual_orbits',residual(C[c],A,M),dict(d))
 print('TOTAL',sum(residual(C[c],A,M) for c in ids),dict(sum(totals.values(),collections.Counter())))
if __name__=='__main__':audit(sys.argv[1],int(sys.argv[2]),int(sys.argv[3]))
