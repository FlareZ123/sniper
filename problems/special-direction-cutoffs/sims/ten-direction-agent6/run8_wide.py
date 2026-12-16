"""Exact degree-eight scans with optional cyclic squared-sum cap."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from scan8_run import prefixes
from scan8_tables import table,hi
from fractions import Fraction as F
import subprocess,sys,time

def run(p,cap=None,start=0,end=None):
 C,S=table(p);Path(f'table{p}.txt').write_text(' '.join(map(str,C))+'\n'+' '.join(map(str,S))+'\n')
 if cap is None:cap=p**3//40
 z=4*hi**2*F(cap,p**3);assert z<9
 # Taylor lower bound on cosine, sufficient as long as positive.
 lower=1-z/2+z*z/24-z**3/720
 threshold=max(0,int(120*lower-2));assert threshold>=0
 if cap<=p**3//40:threshold=max(63,threshold) # certified by scan8_tables.py
 P=prefixes(p)[start:end];t=time.time()
 def shard(ab):
  a,b=ab;f=Path(f'wide{p}-{cap}-{a}-{b}.txt');want=(p**5+p*p)//2
  if f.exists():
   L=f.read_text().splitlines();D=L[-1].split() if L else [];ok=len(D)==8 and D[:4]==['DONE',str(p),str(a),str(b)] and int(D[4])==want and int(D[6])==len(L)-1
   if ok:return D
  r=subprocess.run(['./scan8_wide',str(p),str(a),str(b),str(cap),str(threshold)],capture_output=True,text=True,check=True);L=r.stdout.splitlines();D=L[-1].split();assert len(D)==8 and D[:4]==['DONE',str(p),str(a),str(b)] and int(D[4])==want and int(D[6])==len(L)-1,(a,b,D);f.write_text(r.stdout);return D
 N=G=A=0
 with ThreadPoolExecutor(max_workers=4) as ex:
  for D in ex.map(shard,P):
   N+=int(D[4]);G+=int(D[5]);A+=int(D[6]);print(' '.join(D),flush=True)
 print('TOTAL',p,cap,threshold,len(P),N,G,A,time.time()-t,flush=True)
if __name__=='__main__':
 p=int(sys.argv[1]);cap=int(sys.argv[2]) if len(sys.argv)>2 and sys.argv[2]!='default' else None;start=int(sys.argv[3]) if len(sys.argv)>3 else 0;end=int(sys.argv[4]) if len(sys.argv)>4 else None;run(p,cap,start,end)
