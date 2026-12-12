#!/usr/bin/env python3
"""Independent exact per-interior-normalized anchor partition for size-two masks."""
from geometry107 import *
from pathlib import Path
import argparse,json

def reps():
 def cycles(v):
  a,b,c=V[v];d,e=sorted(set(range(5))-{a,b,c})
  def canon(p):return min(p[i:]+p[:i] for i in range(5))
  return {canon((a,b,c,d,e)),canon((a,b,c,e,d))}
 classes=[cycles(v) for v in TV];inv={v:j for j,v in enumerate(TV)};seen=set();rs=[]
 for m,n in sorted(combinations(range(60),2),key=lambda p:(1<<p[0])+(1<<p[1])):
  mask=(1<<m)+(1<<n)
  if mask in seen or classes[m]&classes[n]:continue
  orb={(1<<inv[g[TV[m]]])+(1<<inv[g[TV[n]]]) for g in ACT};seen|=orb
  assert min(orb)==mask;rs.append(mask)
 assert len(seen)==1530 and len(rs)==13
 return rs

def code(A):
 return A@np.array([3**i for i in range(A.shape[1]-1,-1,-1)],dtype=np.uint64)

def census(mask,out):
 marks=[v for j,v in enumerate(TV) if mask>>j&1];assert len(marks)==2
 I=join([pair_rows([tuple(w for w in SV[s][1:4] if w!=v) for s in VS[v]],6) for v in marks]); E=join([pair_rows([(SV[s][0],SV[s][4]) for s in VS[v]],1) for v in marks]); stab=[a for a in ACT if {a[v] for v in marks}==set(marks)]
 wi=sorted(I[0]);we=sorted(E[0]);vs=sorted(set(wi)|set(we)|set(marks));ix={v:i for i,v in enumerate(vs)};iix={v:i for i,v in enumerate(wi)}
 assert set(wi).isdisjoint(we) and set(marks).isdisjoint(wi) and set(marks).isdisjoint(we) and len(vs)<=40
 I=np.array([[d[v] for v in wi] for d in I],dtype=np.uint8);E=np.array([[d[v] for v in we] for d in E],dtype=np.uint8)
 ci=code(I);ic=ci.copy();actions=[(g,np.array(p,dtype=np.uint8)) for g in stab for p in COL]
 for g,p in actions:ic=np.minimum(ic,code(p[I[:,[iix[g[v]] for v in wi]]]))
 canonI=I[ci==ic];canonI=canonI[np.argsort(code(canonI))];assert len(np.unique(code(canonI)))==len(canonI)
 # Choose lex least full word among the stabilizer of the chosen interior word.
 # No further normalizations of outside views are imposed.
 results=[];nraw=0;badtotal=0;rows=[];orbits=[];ids=[];offset=0
 local=[(tuple(ix[v] for v in l),tuple(ix[v] for v in r)) for l,r in PR if all(v in ix for v in l+r)]
 N=len(E)*9
 for i in canonI:
  orbit=int(code(i[None,:])[0]);fixers=[(g,p) for g,p in actions if np.array_equal(p[i[[iix[g[v]] for v in wi]]],i)]
  A=np.empty((N,len(vs)),dtype=np.uint8);A[:,[ix[v] for v in wi]]=i;A[:,[ix[v] for v in we]]=np.repeat(E,9,axis=0);A[:,ix[marks[0]]]=np.tile(np.repeat(np.arange(3,dtype=np.uint8),3),len(E));A[:,ix[marks[1]]]=np.tile(np.arange(3,dtype=np.uint8),len(E)*3)
  C=code(A);minC=C.copy()
  for g,p in fixers:minC=np.minimum(minC,code(p[A[:,[ix[g[v]] for v in vs]]]))
  A=A[C==minC];C=C[C==minC];assert len(np.unique(C))==len(C)
  A=A[np.argsort(C)];C=np.sort(C)
  # Transport uniqueness against the full group follows from same canonical I and least full under its stabilizer.
  bad=np.zeros(len(A),dtype=bool)
  for l,r in local:
   eq=np.ones(len(A),dtype=bool)
   for c in range(3):eq&=(A[:,l]==c).sum(axis=1)==(A[:,r]==c).sum(axis=1)
   bad|=eq
  nraw+=len(A);badtotal+=int(bad.sum());rows.append(A[~bad]);orbits.extend([orbit]*int((~bad).sum()));ids.extend((np.flatnonzero(~bad)+offset).tolist());offset+=len(A)
  results.append({'orbit':orbit,'canonical':len(A),'bad':int(bad.sum()),'remaining':int((~bad).sum()),'fixers':len(fixers)})
 R=np.concatenate(rows);assert len(R)==nraw-badtotal and len(set(ids))==len(ids)
 out=Path(out);out.mkdir(parents=True,exist_ok=True)
 np.savez(out/'partition.npz',mask=mask,vs=vs,A=R,orbits=np.array(orbits,dtype=np.uint64),ids=ids)
 receipt={'mask':mask,'reps':reps(),'stab':len(stab),'canonicalI':len(canonI),'wi':wi,'we':we,'marks':marks,'canonical':nraw,'fixed_collision':badtotal,'nonforced':len(R),'words_sha256':hashlib.sha256(''.join(f'{i} {word(vs,r)}\n' for i,r in zip(ids,R)).encode()).hexdigest(),'cases':results}
 (out/'partition.json').write_text(json.dumps(receipt,sort_keys=True,indent=2)+'\n')
 print({k:v for k,v in receipt.items() if k!='cases'},flush=True)
 return receipt
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('mask',type=int);p.add_argument('out');a=p.parse_args();assert a.mask in reps();census(a.mask,a.out)
