#!/usr/bin/env python3
"""Necessary actual-tag scalar ledgers for the four remaining 3-site K6 profiles.
A122: Hall witnesses, pathless cycle parity, light-normal-form allocations.
See im-results/agent122-k6-three-site-ledger.md. No host-order cutoff.
"""
from itertools import product, permutations, combinations_with_replacement
from collections import defaultdict, Counter
import argparse, json
from pathlib import Path
I=range(3)
ARCS=tuple((a,b) for a in I for b in I if a!=b)
PROFILES=(((4,8,7),(1,2,3)),((4,8,12),(1,2,3)),((3,8,8),(2,2,2)),((8,8,8),(2,2,2)))

def canonical(mask,q,k):
 return min(sum(1<<ARCS.index((p[i],p[j])) for b,(i,j) in enumerate(ARCS) if mask>>b&1) for p in permutations(I) if all((q[i],k[i])==(q[p[i]],k[p[i]]) for i in I))

def ledger(q,k):
 Q=sum(q);K=sum(k);h=[(q[i]+k[i])//5 for i in I];kap=[1 if x==1 else 2 for x in h]
 d=[10*k[i]-2*q[i] for i in I]
 Z=[min(4*k[i],d[i],2*q[i]-q[i]*(q[i]-1)//2 if h[i]==1 else 2*q[i]) for i in I]
 for mask in range(64):
  if canonical(mask,q,k)!=mask:continue
  R=[[0]*3 for i in I]
  for bit,(i,j) in enumerate(ARCS):R[i][j]=(mask>>bit)&1
  M=[tuple(j for j in I if R[i][j] and R[j][i]) for i in I];m=list(map(len,M));B=sum(m)//2
  b=list(map(sum,R));inc=[sum(R[j][i] for j in I) for i in I];a=[inc[i]-m[i] for i in I]
  g=[q[i]-m[i] for i in I];sz=[q[i]-b[i] for i in I]
  zcap=[min(1 if h[i]==1 else g[i],(d[i]+12*m[i])//14) for i in I]
  dummy=[x//14 for x in d]
  ub=[sum(min(g[j]-int(R[j][i] and not R[i][j]),q[j]-1 if R[j][i] else Z[j]) for j in I if i!=j)//2 for i in I]
  def pathless(i,odd):
   if a[i]:return False
   for mixed in range(g[i]//5+1):
    if (h[i]+mixed)%2!=odd:continue
    rem=g[i]-5*mixed
    if not rem:return True
    if h[i]==1:continue
    if q[i]==8:
     if rem==6:return True
    elif rem>=6:return True
   return False
  def lb(i,odd):
   if q[i]==4:return 2 if odd else 1
   if q[i]==3:return 1
   return int(not pathless(i,odd))
  for odd in product(range(2),repeat=3):
   D=sum(odd)
   for p in product(*(range(lb(i,odd[i]),ub[i]+1) for i in I)):
    H=sum(p)
    for S in range(K+2-D,Q+1,2):
     if 2*S+H>Q-2*B:break
     for L in range(min(S,sum(zcap))+1):
      if L and min(p)==0:continue
      if any(L>(2*kap[i]+1)*p[i] for i in I):continue
      for n in range(max(S,max(sz),(sum(sz)+2)//3),Q-2*B-2*S+L-H+1):
       lo=[max(0,L-p[i],L-Z[i],sz[i]-(n-L)) for i in I]
       hi=[min(L,2*kap[i]*p[i],sz[i]) for i in I]
       if any(lo[i]>hi[i] for i in I):continue
       if allocate(R,M,d,zcap,dummy,q,g,Z,p,L,lo,hi):
        yield mask,(odd,p,S,L,n,tuple(lo),tuple(hi),B)

def allocate(R,M,d,zcap,dummy,q,g,Z,p,L,lo,hi):
 # A witness is (row, other end of mutual edge, recipient); a dummy is -1.
 # Zero good memberships use injective row-local mutual witnesses.
 # Actual external red light-tag demands and mutual image slots are separate.
 profiles=[]
 for ex in range(1,7):
  ins=[i for i in I if ex>>i&1];outs=[i for i in I if not(ex>>i&1)]
  for i in ins:
   for h in (*M[i],*((-1,) if dummy[i] else ())):
    for a,c in combinations_with_replacement(outs,2):
     e=tuple(int(j in outs)+int(a==j)+int(c==j) for j in I)
     w=tuple(int(j==h and j not in ins) for j in I)
     if any(e[j]+w[j]>Z[j] for j in I):continue
     if a==c and (p[a]<2 or Z[a]<4 or e[a]+w[a]>=Z[a]):continue
     profiles.append((ex,i,h,e,w))
 def can_site(z,du,used,es,ws,edge):
  ext=[Z[i]-es[i]-ws[i] for i in I]
  choices=[]
  for i in I:
   a,b=[j for j in I if j!=i]
   def mx(j):return min(g[j]-int(R[j][i] and not R[i][j]),q[j]-1 if R[j][i] else ext[j])
   def mn(j):
    if not R[j][i]:return 0
    if not R[i][j]:return int(z[j]==zcap[j])
    return int(d[j]<14 and len(M[j])==1)
   cs=[((a,i,x),(b,i,2*p[i]-x))
       for x in range(max(mn(a),2*p[i]-mx(b)),min(mx(a),2*p[i]-mn(b))+1)]
   if not cs:return False
   choices.append(cs)
  for c in product(*choices):
   pairs=[x for y in c for x in y]
   ext2=[ext[j]-sum(t for a,b,t in pairs if a==j and not R[a][b]) for j in I]
   if min(ext2)<0:continue
   if any(sum(t for a,b,t in pairs if a==j)+es[j]>2*g[j] for j in I):continue
   zeros=[(a,b,not R[b][a]) for a,b,t in pairs if not t and R[a][b]]
   def zz(idx,z,du,used,ext2,edge):
    if idx==len(zeros):return True
    a,v,good=zeros[idx]
    if good and z[a]==zcap[a]:return False
    if good:
     z=list(z);z[a]+=1
    if (good and du[a]<dummy[a]) or (not good and d[a]>=14):
     du2=list(du);du2[a]+=int(good)
     if zz(idx+1,z,du2,used,ext2,edge):return True
    for h in M[a]:
     if h==v or good and (a,h) in used:continue
     key=tuple(sorted((a,h)));hits=edge.get(key,())
     fresh=v not in hits
     if fresh and len(hits)>=2:continue
     ex2=list(ext2);ex2[h]-=int(fresh and not R[h][v])
     if min(ex2)<0:continue
     ed2=dict(edge);ed2[key]=tuple(sorted(set(hits)|{v}))
     if zz(idx+1,z,du,used|({(a,h)} if good else set()),ex2,ed2):return True
    return False
   if zz(0,z,du,used,ext2,edge):return True
  return False
 def rec(start,left,ls,z,du,used,es,ws,edge):
  if any(ls[i]>hi[i] or z[i]>zcap[i] or du[i]>dummy[i] or es[i]+ws[i]>Z[i] or es[i]>g[i] for i in I):return False
  if not left:return all(ls[i]>=lo[i] for i in I) and can_site(z,du,used,es,ws,edge)
  for t in range(start,len(profiles)):
   ex,i,h,e,w=profiles[t]
   if h!=-1 and (i,h) in used:continue
   v=3+L-left;ed=dict(edge)
   if h!=-1:
    key=tuple(sorted((i,h)));ed[key]=ed.get(key,())+(v,)
    if len(ed[key])>2:continue
   if rec(t,left-1,[ls[j]+(ex>>j&1) for j in I],[z[j]+int(i==j) for j in I],
     [du[j]+int(i==j and h==-1) for j in I],used|({(i,h)} if h!=-1 else set()),
     [es[j]+e[j] for j in I],[ws[j]+w[j] for j in I],ed):return True
  return False
 return rec(0,L,[0]*3,[0]*3,[0]*3,set(),[0]*3,[0]*3,{})

def allcases(profiles=range(4)):
 out=defaultdict(list)
 for pid in profiles:
  q,k=PROFILES[pid]
  for mask,row in ledger(q,k):out[pid,mask,row[4]].append(row)
 return dict(sorted(out.items()))

def main():
 ap=argparse.ArgumentParser()
 ap.add_argument('--json',type=Path)
 args=ap.parse_args()
 data=allcases()
 counts=[]
 for pid,(q,k) in enumerate(PROFILES):
  cases={key:rows for key,rows in data.items() if key[0]==pid}
  rr=[r for rows in cases.values() for r in rows]
  counts.append((len(rr),len(cases)))
  print(pid,q,'rows',len(rr),'instances',len(cases),'B',dict(sorted(Counter(r[-1] for r in rr).items())),flush=True)
  print('keys',[(m,n) for _,m,n in cases],flush=True)
 assert counts==[(0,0),(24,12),(0,0),(589,54)],counts
 if args.json:args.json.write_text(json.dumps({':'.join(map(str,key)):rows for key,rows in data.items()},sort_keys=True,indent=2)+'\n')
 print('PASS exact finite scalar ledger, no host order bound')

if __name__=='__main__':main()
