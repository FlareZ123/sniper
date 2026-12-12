#!/usr/bin/env python3
"""Exact finite five-minimum classification, extending five_fan7.py.
Run in this directory: python five_minima7.py (Python 3 + SymPy).
All pruning is necessary, factor certificates exact; searches seeded.
"""
import itertools as it
from collections import Counter
import five_fan7 as base
from five_fan7 import dot,add,sub,mul,det,R,sectors,grad_rank,irreducibility

def model(P,ss):
 M=len(P);Z=sectors(P);idx=[j for j in ss if j!=M];signed=set(P)|{mul(-1,p)for p in P}
 # Reject supports on which one proposed minimum dominates another
 # whenever their comparison is fixed throughout the row sectors.
 for a,b in it.permutations(P,2):
  if any(det(sub(a,b),r)==0 for r in P):
   if not any(max(0,dot(a,Z[j]))>max(0,dot(b,Z[j]))for j in ss):return None
 def form(rr):return tuple(v for j in idx for v in max([(0,0)]+list(rr),key=lambda r:dot(r,Z[j])))
 wf={p:form([p])for p in P};pf={};tf={}
 for a,b in it.combinations(P,2):
  if det(a,b)!=1:continue
  # The only missing difference is the extreme pair. Its active
  # term cancels the extreme-parent mediant triple.
  if sub(a,b)not in signed:
   assert (a,b)==(P[0],P[-1]);assert add(a,b)in P;continue
  pf[a,b]=form([a,b]);r=add(a,b)
  if r in P:tf[a,b,r]=add(wf[a],wf[b])
 B=[((1,0),(0,1))]+[((-a[1],a[0]),(-b[1],b[0]))for a,b in zip(P,P[1:])]
 B=B+[(mul(-1,a),mul(-1,b))for a,b in B]
 def dominates(f,g):
  d=sub(f,g);return all(dot(d[2*l:2*l+2],z)>=0 for l,j in enumerate(idx)for z in B[j])
 forbidden=set()
 # Adjacent incomparable supports force their mediant inactive.
 for a,b in zip(P,P[1:]):
  if any(dot(a,Z[j])>0>dot(b,Z[j])for j in ss)and any(dot(b,Z[j])>0>dot(a,Z[j])for j in ss):
   forbidden.add(add(wf[a],wf[b]))
 # A common positive row forces the extreme pair overlap inactive.
 if any(dot(P[0],Z[j])>0 and dot(P[-1],Z[j])>0 for j in ss):
  forbidden.add(add(wf[P[0]],wf[P[-1]]))
 allf=set(wf.values())|set(pf.values())|set(tf.values());on0=set(wf.values())
 off0={f for f in allf if any(dominates(f,g)for g in forbidden)}
 if on0&off0:return None
 implied={f:{g for g in allf if dominates(f,g)}for f in allf}
 for rr,f in tf.items():implied[f]|={g for ab,g in pf.items()if set(ab)<=set(rr)}
 on0|=set().union(*(implied[f]for f in on0))
 if on0&off0:return None
 off0|={f for f in allf if implied[f]&off0}
 if on0&off0:return None
 return wf,pf,tf,allf,on0,off0,implied

def check():
 base.model=model
 bad,st=base.classify(5,100)
 assert st['collapse']==25298 and st['pair']==22814 and len(bad)==434,(st,len(bad))
 print('CLASSIFY',st,flush=True)
 assert Counter(R(list(fs))for P,ss,fs,on in bad)==Counter({3:1,4:42,5:231,6:160})
 # Check every possible shortest ray, since long rank is independent
 # of which other minimum completes its unimodular shortest basis.
 for n in range(4,21):
  for i,(P,ss,fs,on) in enumerate(bad):
   assert grad_rank(fs,n),(n,i,'gradient')
   assert irreducibility(fs,n,max_trials=100),(n,i,'irreducibility')
   if len(ss)>n+1:continue
   for u in P:
    if not any(abs(det(u,v))==1 for v in P):continue
    b=R([tuple(det(u,f[j:j+2])for j in range(0,len(f),2))for f in fs])
    a=R(list(fs))-b
    assert a<=n-1,(n,i,u,a,b)
  print('DEGREE',n,'CERTIFIED',len(bad),'and anisotropic pivots',flush=True)
if __name__=='__main__':check()
