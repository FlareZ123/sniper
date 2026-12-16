#!/usr/bin/env python3
"""Degree-five trace pattern gate, with exact finite witness enumeration."""
import argparse,itertools,json,time
from strongcube65 import stronger
from gradecube8 import And,Or,Eq,Imp,solve
from tracepatterns import patterns

def trace5(w,a,timeout,axes=None):
 s,names=stronger(w,5,a,timeout,axes)
 pats=patterns(5)
 xs=['(declare-fun z%d () (_ BitVec 5))'%i for i in range(1,6)]
 def ass(x):xs.append('(assert '+x+')')
 z=lambda i:'z%d'%i;b=lambda i:'(_ bv%d 5)'%i
 ass(Or(*(And(*(Or(*(Eq(z(i),b(v)) for i in range(1,6))) for v in pat)) for pat in pats)))
 for (i,j),(k,l) in itertools.combinations(itertools.combinations_with_replacement(range(1,6),2),2):
  ass(Imp(Eq(f't{i}_{j}',f't{k}_{l}'),Eq(f'(bvadd {z(i)} {z(j)})',f'(bvadd {z(k)} {z(l)})')))
 return s[:-len('(check-sat)\n')]+'\n'.join(xs)+'\n(check-sat)\n',names
def main():
 p=argparse.ArgumentParser();p.add_argument('--w',type=int,default=6);p.add_argument('--absent',type=int,nargs='+',default=list(range(5)));p.add_argument('--timeout',type=int,default=90000);p.add_argument('--axes');a=p.parse_args()
 for n in a.absent:
  t=time.monotonic();s,_=trace5(a.w,n,a.timeout,a.axes);res=solve(s).strip();print(json.dumps(dict(w=a.w,d=5,absent=n,axes=a.axes,result=res,seconds=round(time.monotonic()-t,3),bytes=len(s)),sort_keys=True),flush=True)
if __name__=='__main__':main()
