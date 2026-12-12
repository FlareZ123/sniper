#!/usr/bin/env python3
"""Per-interior canonical anchor table from other_masks107.py, exact MDD."""
from mdd107 import *
import sys

def main():
 p=argparse.ArgumentParser();p.add_argument('partition');p.add_argument('orbit',type=int);p.add_argument('out');p.add_argument('--mode',choices=['match','hist','hybrid','private-hybrid','pure'],default='match');p.add_argument('--slice',default='0/1');a=p.parse_args();D=np.load(a.partition);mask=int(D['mask']);vs,A,O,ids=[D[k] for k in ('vs','A','orbits','ids')];sel=O==a.orbit;R=A[sel];ids=ids[sel];off,mod=map(int,a.slice.split('/'));assert 0<=off<mod;R=R[off::mod];ids=ids[off::mod];assert len(R)>0
 q=MatchCNF() if a.mode=='match' else CountCNF();q.build(mask) if a.mode=='match' else q.build(mask,a.mode)
 nn,dd=table_mdd(q,vs,R,'entropy');q.write(a.out)
 Path(a.out+'.words').write_text(''.join(word(vs,r)+'\n' for r in R));Path(a.out+'.ids').write_text(''.join(str(i)+'\n' for i in ids));print('MDD',mask,a.orbit,a.mode,a.slice,'rows',len(R),'nodes',nn,'vars depth',dd,'cnf',q.n,len(q.cl),flush=True)
if __name__=='__main__':main()
