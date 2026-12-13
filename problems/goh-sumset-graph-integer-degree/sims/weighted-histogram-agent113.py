#!/usr/bin/env python3
"""All integral multiplicities at p=59. Exact Farkas certificates + set census.
python weighted-histogram-agent113.py --generate weighted59.json --jobs 5
python weighted-histogram-agent113.py --verify weighted59.json --jobs 5
"""
import argparse, importlib.util, json, subprocess, tempfile
from fractions import Fraction
from multiprocessing import Pool
from pathlib import Path
import numpy as np
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('g',HERE/'prime-histogram-agent113.py')
g=importlib.util.module_from_spec(spec);spec.loader.exec_module(g);h=g.h;P=59

def rows():
 # If epsilon=1, ordinary degree is t-1; the ordinary theorem is strict
 # because its unique equality type has epsilon=0.
 for b in range(1,P):
  for c in range(2,P-b+1):
   for s in range(2*b+c-1,P):
    lo=min((216*s+41*b+82*b-1)//(82*b),(169*s+21*b+63*b-1)//(63*b),(39*s+14*b-1)//(14*b));u=P-s
    hi=min(c,u,(108*s-1)//(41*b)+1)
    for t in range(max(2,lo),hi+1):
     if c*t>h.mass_bound(c,c,u):continue
     if (min(P,2*c-1)-1)*max(0,2*t-u)>c*(c-1):continue
     yield b,c,s,t

def model(row,proper):
 b0,c,s,t=row;u=P-s;a=b0+c;alpha=max(0,2*t-u);gg=c-t
 M,N,b,k,names,prof=h.model((b0,c,s,t-1),proper,True);D,L,Q=prof
 rb,rc,e,f,ra,ru=D.T
 ok=((rc==0)|(rc>=alpha)) & ((rc==0)|(ru>=2*t-c)) & ((rc==0)|(f<=gg))
 if proper:ok &= rc<=c-max(1,alpha)
 ok &= ((e+f==0)|((ra<=a-t)&(ru<=u-t)))
 ok &= ((e==0)|(rc+f<=gg)) & ((f==0)|(rc+e<=gg))
 z=u-ru
 for mm,yy in ((e,c-rc-f),(f,c-rc-e)):
  for i in range(1,min(b0,c)+1):
   ok &= (mm<i)|(yy<i)|(i*np.minimum(P,yy+mm-i)<=i*z+mm*(yy-t))
 qok=(Q[:,2]!=1)|(Q[:,1]>=t)
 mask=np.r_[ok,np.ones(len(L),dtype=bool),qok]
 M,N=M[:,mask],N[:,mask];D,Q=D[ok],Q[qok];prof=(D,L,Q)
 rb,rc,e,f,ra,ru=D.T;X,Y,Z,F=L.T;r,q,cat,diag=Q.T
 new=[];rhs=[];newnames=[]
 def G(v,name,dv=0,lv=0,qv=0):
  new.append(np.r_[np.broadcast_to(dv,(len(D),)),np.broadcast_to(lv,(len(L),)),np.broadcast_to(qv,(len(Q),))].astype(np.int32));rhs.append(v);newnames.append(name)
 G(c*t,'inclusive_mass',lv=(1-F)*Z)
 G(1,'epsilon_one',qv=(cat==1)&(q==t)&(diag==1))
 if proper:G(-1,'inclusive_reflection_max',lv=-(2*Z>2*c-max(1,alpha)).astype(int))
 # A bad-diagonal CCC midpoint consumes one excluded common-label slot
 # at each of its two consecutive-pair starts. Sum of these slots <= rc*(rc-alpha).
 lower=np.maximum(0,2*rc-c-np.maximum(0,rc*(rc-alpha))//2)
 G(0,'inclusive_CCC_good_midpoints',dv=-2*lower,lv=(1-F)*(Z%2)*(Z-1))
 # At inclusive terminal saturation, a B-C-O midpoint is forced good.
 lower=np.where((e>0)&(rc+f==gg),np.maximum(0,e-rc-f),0)+np.where((f>0)&(rc+e==gg),np.maximum(0,f-rc-e),0)
 G(0,'inclusive_BCO_good_midpoints',dv=-lower,lv=(1-F)*(Z%2)*(b0-X-Y))
 # Reverse-reflection level growth with inclusive mass ct.
 guaranteed=(c*t+u-1)//u
 for i in range(1,c+1):
  for j in range(i+1,min(c,guaranteed)+1):
   rad=2*c-i-j
   if rad>=c or not (proper or (P-1)*(c-rad)>c*(c-1)):continue
   R=Z*(1-F)
   G(-2,f'inclusive_refl:{i}:{j}',dv=2*(rc>=c-rad).astype(int),lv=-(R>=i).astype(int)-(R>=j).astype(int))
 return M,np.vstack([N,np.array(new)]),b,np.r_[k,rhs],names+newnames,prof

def one(args):
 row,proper,old=args;M,N,b,k,names,prof=model(row,proper)
 if not len(prof[0]):assert old in (None,'empty');return h.key(row,proper),'empty'
 if old is None:
  cc=h.certify(M,N,b,k,names,prof)
  if cc is not None:data={'cert':cc}
  else:
   assert proper,(row,'full-support certificate discovery failed')
   data=g.certify_bounds(M,N,b,k,names,prof)
 else:data=old
 assert isinstance(data,dict)
 if 'cert' in data:h.exact_check(M,N,b,k,data['cert'])
 else:
  assert proper;g.check_bounds(row,M,N,b,k,prof,data)
 return h.key(row,proper),data

def run_search(res):
 inp=''.join(' '.join(map(str,[i,*row,2*data['support']+1,data['mr']]))+'\n' for i,(row,data) in enumerate(res))
 with tempfile.TemporaryDirectory() as td:
  binary=Path(td)/'search';subprocess.run(['g++','-std=c++17','-O3','-DPVAL=59','-DINCLUSIVE=1',str(HERE/'prime-histogram-search113.cpp'),'-o',str(binary)],check=True)
  out=subprocess.run([str(binary)],input=inp,text=True,capture_output=True,check=True).stdout
 print(out,end='');done=[x for x in out.splitlines() if x.startswith('DONE ')];w=[x for x in out.splitlines() if x.startswith('WITNESS ')]
 assert len(done)==len(res) and {int(x.split()[1]) for x in done}==set(range(len(res)))
 assert sum(int(x.split('solutions=')[1].split()[0]) for x in done)==len(w)
 got=set();want={g.canon(tuple(range(13)),tuple(range(21,30)))}
 for x in w:
  i=int(x.split()[1]);row=res[i][0]
  B=tuple(map(int,x.split(' B={')[1].split('}')[0].split(',')));C=tuple(map(int,x.split(' C={')[1].split('}')[0].split(',')));S=set(map(int,x.split(' S={')[1].split('}')[0].split(',')))
  assert len(B)==len(set(B))==row[0] and len(C)==len(set(C))==row[1] and not set(B)&set(C)
  actual={(a+b)%P for a in B+C for b in B};assert actual==S and len(S)==row[2]
  q={x:sum((x+y)%P not in S for y in C) for x in C};t=min(q.values())
  eps=int(any(v==t and 2*x%P not in S for x,v in q.items()));assert t>=row[3]
  if eps==0:continue
  # Only threshold-reaching epsilon=1 configurations occur in the profile set.
  assert t==row[3] and Fraction(len(B)*(2*t-1),len(S))<Fraction(216,41)
  assert Fraction(len(B)*(3*t-1),len(S))<=Fraction(169,21)
  assert Fraction(len(B)*t,len(S))<=Fraction(39,14)
  if Fraction(len(B)*(3*t-1),len(S))==Fraction(169,21) or Fraction(len(B)*t,len(S))==Fraction(39,14):got.add(g.canon(B,C))
 assert got==want,(got,want)
 print('PASS p59 all multiplicities; H9 unique for h>=3',flush=True)

def main():
 ap=argparse.ArgumentParser();g1=ap.add_mutually_exclusive_group(required=True);g1.add_argument('--generate',type=Path);g1.add_argument('--verify',type=Path);ap.add_argument('--jobs',type=int,default=1);args=ap.parse_args()
 g.init(P);rr=list(rows());old=json.loads(args.verify.read_text()) if args.verify else None
 keys={h.key(r,p) for r in rr for p in (True,False)}
 if old is not None:assert set(old)==keys
 jobs=[(r,p,None if old is None else old[h.key(r,p)]) for r in rr for p in (True,False)]
 result={}
 with Pool(args.jobs) as pool:
  for i,(k,v) in enumerate(pool.imap_unordered(one,jobs,chunksize=1)):
   assert k not in result;result[k]=v
   if (i+1)%100==0:print('checked',i+1,flush=True)
 assert set(result)==keys
 empty=sum(v=='empty' for v in result.values());res=[(r,result[h.key(r,True)]) for r in rr if isinstance(result[h.key(r,True)],dict) and 'support' in result[h.key(r,True)]]
 print('PROFILES',P,len(rr),len(keys),empty,len(keys)-empty-len(res),len(res),flush=True)
 if args.generate:args.generate.write_text(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n')
 run_search(res)
if __name__=='__main__':main()
