#!/usr/bin/env python3
"""Exact reproducible weighted-flow certificates for two hard shift boxes.
Without --generate, standard-library only; verifies the literal fixture.
"""
from fractions import Fraction as F
from types import SimpleNamespace
from pathlib import Path
import argparse,json
from graph_pool import pool,orient
from flow98 import FlowBox

TARGET=F(73,200)
ASSIGNMENTS=[
 [(0,0,'-23/800','0'),(17,1,'23/400','69/800'),(7,0,'-23/800','0'),(38,0,'-23/800','0'),(1,1,'0','23/400')],
 [(0,0,'23/800','23/400'),(17,1,'0','23/800'),(7,0,'-23/400','-23/800'),(38,0,'-23/400','0'),(1,1,'0','23/400')],
]

def boxes():
 G=pool();mod=SimpleNamespace(target=TARGET,M=2*TARGET,D=4*TARGET-1,anchor=G[0],arrays=[orient(g) for g in G[1:]])
 return [FlowBox(mod,tuple((g,o,F(a),F(b)) for g,o,a,b in A)) for A in ASSIGNMENTS]

def main():
 p=argparse.ArgumentParser();p.add_argument('--generate',action='store_true');p.add_argument('--fixture',default=str(Path(__file__).with_name('flow_examples98.json')));args=p.parse_args();B=boxes()
 if args.generate:
  out=[]
  for b in B:
   r,lb,w=b.solve();assert lb is not None and lb>=TARGET
   out.append({'paths':w,'bound':str(lb)})
  Path(args.fixture).write_text(json.dumps(out,separators=(',',':'))+'\n')
 else:
  out=json.loads(Path(args.fixture).read_text());assert len(out)==len(B)
  for i,(b,row) in enumerate(zip(B,out)):
   lb=b.exact(*row['paths']);assert lb==F(row['bound']) and lb>=TARGET
   print('PASS',i+1,'vertices',b.K,'corners',len(b.corners),'bound',lb,'approx',float(lb))

if __name__=='__main__':main()
