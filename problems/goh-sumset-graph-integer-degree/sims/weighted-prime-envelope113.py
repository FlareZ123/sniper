#!/usr/bin/env python3
"""Exact all-integer weighted prime envelope, conditional on known ordinary theorem.
python weighted-prime-envelope113.py 67 --generate weighted67.json --jobs 4
python weighted-prime-envelope113.py 67 --verify weighted67.json --jobs 4
Verify the corresponding ordinary theorem separately before using this driver.
"""
import argparse, importlib.util, json, math, subprocess, tempfile
from fractions import Fraction as F
from multiprocessing import Pool
from pathlib import Path
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('w',HERE/'weighted-histogram-agent113.py')
w=importlib.util.module_from_spec(spec);spec.loader.exec_module(w);g=w.g;h=w.h
P=0;E=0;H=0;SLOPE=0;LINES=[];TARGET={};WANT={};SLOPE_WANT=set()

def params(B,C):
 S={(a+b)%P for a in B+C for b in B};q={x:sum((x+y)%P not in S for y in C) for x in C};t=min(q.values());eps=int(any(v==t and 2*x%P not in S for x,v in q.items()));return len(S),t,eps

def init(p):
 global P,E,H,SLOPE,LINES,TARGET,WANT,SLOPE_WANT
 P=w.P=p;E=g.init(p);m=(p+1)//2;LINES=[]
 for e in range(1,m//3+1):
  b=m-2*e;B=tuple(range(b));C=tuple(range(m-e-1,m));s,t,eps=params(B,C);assert eps==0 and F(b*t,s)==F(b*e,p-2*e)
  if F(b*t,s)==E:LINES.append((E,F(0),g.canon(B,C)))
 for t in range(1,(m+1)//2+1):
  b=m-2*t+1
  if b<1:continue
  B=tuple(range(b));C=tuple(range(m-t,m));s,t0,eps=params(B,C);assert t0==t and eps==1
  LINES.append((F(b*t,s),F(b,s),g.canon(B,C)))
 SLOPE,inter,_=max(LINES,key=lambda v:(v[0],-v[1]));assert SLOPE>E
 H=max(2,max(math.ceil((inter-i)/(SLOPE-a)) for a,i,_ in LINES if a<SLOPE))
 TARGET={n:max(a*n-i for a,i,_ in LINES) for n in range(1,H+1)};assert TARGET[1]==E
 WANT={n:{orb for a,i,orb in LINES if a*n-i==TARGET[n]} for n in TARGET};SLOPE_WANT={orb for a,_,orb in LINES if a==SLOPE}
 print('ENVELOPE',P,'ordinary',E,'tail',H,'slope',SLOPE,'values',TARGET,flush=True)

def rows():
 for b in range(1,P):
  for c in range(2,P-b+1):
   for s in range(2*b+c-1,P):
    lo=min([math.ceil(SLOPE*s/b)]+[math.ceil((TARGET[n]*s+b)/(n*b)) for n in range(2,H+1)]);u=P-s
    hi=min(c,u,(E.numerator*s-1)//(E.denominator*b)+1)
    for t in range(max(2,lo),hi+1):
     if c*t>h.mass_bound(c,c,u):continue
     if (min(P,2*c-1)-1)*max(0,2*t-u)>c*(c-1):continue
     yield b,c,s,t

def run_search(res):
 inp=''.join(' '.join(map(str,[i,*row,2*data['support']+1,data['mr']]))+'\n' for i,(row,data) in enumerate(res))
 with tempfile.TemporaryDirectory() as td:
  binary=Path(td)/'search';subprocess.run(['g++','-std=c++17','-O3',f'-DPVAL={P}','-DINCLUSIVE=1',str(HERE/'prime-histogram-search113.cpp'),'-o',str(binary)],check=True)
  out=subprocess.run([str(binary)],input=inp,text=True,capture_output=True,check=True).stdout
 print(out,end='');done=[x for x in out.splitlines() if x.startswith('DONE ')];wins=[x for x in out.splitlines() if x.startswith('WITNESS ')]
 assert len(done)==len(res) and {int(x.split()[1]) for x in done}==set(range(len(res)))
 assert sum(int(x.split('solutions=')[1].split()[0]) for x in done)==len(wins)
 got={n:{orb for a,i,orb in LINES if a==E and i==0 and n*E==TARGET[n]} for n in TARGET};got_slope=set();tail=set()
 for x in wins:
  i=int(x.split()[1]);row=res[i][0]
  B=tuple(map(int,x.split(' B={')[1].split('}')[0].split(',')));C=tuple(map(int,x.split(' C={')[1].split('}')[0].split(',')));S=set(map(int,x.split(' S={')[1].split('}')[0].split(',')))
  assert len(B)==len(set(B))==row[0] and len(C)==len(set(C))==row[1] and not set(B)&set(C)
  actual={(a+b)%P for a in B+C for b in B};assert actual==S and len(S)==row[2]
  s,t,eps=params(B,C);assert t>=row[3]
  if eps==0:assert F(len(B)*t,s)<=E;continue
  slope=F(len(B)*t,s);inter=F(len(B),s);orb=g.canon(B,C)
  assert slope<=SLOPE,(B,C,'slope',slope,SLOPE)
  for n in TARGET:
   val=slope*n-inter;assert val<=TARGET[n],(B,C,n,val,TARGET[n])
   if val==TARGET[n]:got[n].add(orb)
  if slope==SLOPE:
   got_slope.add(orb)
   if slope*H-inter==TARGET[H]:tail.add(orb)
 assert got==WANT,(got,WANT)
 assert got_slope==SLOPE_WANT,(got_slope,SLOPE_WANT)
 assert tail=={orb for a,i,orb in LINES if a==SLOPE and a*H-i==TARGET[H]}
 print('PASS all h',P,'tail equality orbits',len(tail),'slope equality orbits',len(got_slope),flush=True)

def one(args):return w.one(args)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('prime',type=int);q=ap.add_mutually_exclusive_group(required=True);q.add_argument('--generate',type=Path);q.add_argument('--verify',type=Path);ap.add_argument('--jobs',type=int,default=1);args=ap.parse_args()
 init(args.prime);rr=list(rows());old=json.loads(args.verify.read_text()) if args.verify else None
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
