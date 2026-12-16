#!/usr/bin/env python3
"""Certify disjoint elementary tail boxes, hence exact gap-period counts."""
from minimal_periods_agent60 import *
def tail_boxes(name):
 def B(a,b,c,d,cond='1=1'):return tuple(map(str,(a,b,c,d,cond)))
 if name=='close':return [B(1,1,'x-1','f+x-2')]
 if name=='3f-1':return [B(1,1,-1,1),B(3,3,-1,'f-3'),B(5,5,0,'f-3'),B(8,8,-4,-3)]
 if name in ('odd center','odd center -1'):
  o=0 if name=='odd center' else -1;d=-1 if o==0 else -3
  return [B(1,'2*h-3',0,0),B('2*h-1','2*h-1',0,1),B('2*h+1','2*h+1',o,f'f-2+{o}'),B('2*h+3','4*h-1',o,f'f-1+{o}'),B('4*h+1','4*h+1',1 if o==0 else 0,'f-1' if o==0 else 'f-3'),B('4*h+4','4*h+4',2*o-2,2*o-1),B('4*h+6','6*h+2',d,d)]
 if name=='even multiple':return [B(1,1,-1,0),B(5,'2*h-1',-3,-2),B('2*h','4*h-2',1,'f-4'),B('2*h+2','4*h-2',0,0),B('2*h','2*h','f-3','f-2'),B('2*h+2','2*h+2','f-3','f-2','h>=2'),B('4*h','4*h',0,0),B('4*h+2','6*h-2',-2,-1)]
 if name=='even+1':return [B(1,1,-1,0),B(3,'2*h-1',-1,-1),B(5,'2*h-1',-2,-2),B('2*h','4*h-2',2,'f-2'),B('2*h+2','4*h-2',1,1),B('2*h','2*h','f-1','f-1'),B('2*h+2','2*h+2','f-1','f-1','h>=2'),B('4*h','6*h-2',1,1),B('4*h','4*h',2,2),B('4*h+2','6*h-2',0,0)]
 if name=='far negative':return [B(1,'2*h-1','1-x',0),B('2*h','2*h','x+1','f'),B('2*h+2','4*h-2','x','f'),B('4*h','4*h','x','2*x'),B('4*h+2','6*h-2','x','2*x-1')]
 if 'midpoint' in name:return [B(0,'6*h-2','x','f-1'),B(1,'6*h-1',0,0)]
 if name=='near center':return [B(1,'2*h-1','-x',0),B('2*h-1','2*h-1',1,1),B('2*h+1','4*h-1','-x','f-2*x-1'),B('4*h+1','4*h+1','1-x','f-2*x-1'),B('4*h+4','6*h+2','-3*x-1','-2*x-1')]
 H=[B('4*h+4','4*h+4','2*x-2','2*x-1'),B('4*h+6','6*h+2','2*x-1','2*x-1')]
 E=[B(1,1,0,0),B('2*h+1','2*h+1','x','f+x-2'),B('2*h+3','2*h+3','x','f+x-1')]
 if name.startswith('positive h1 '):return [B(1,1,0,1),B(3,3,'x','f+x-2'),B(5,5,'x+1','f+x-1')]+H
 if name.startswith('positive broad '):return E+H+[B('2*h+5','2*h+5','x','2*x-4'),B('2*h+5','2*h+5','2*x','f+x-1'),B('2*h+7','4*h+1','x','2*x-3'),B('2*h+7','4*h+1','2*x','f+x-1')]
 if name.startswith('positive '):return E+H+[B(3,'2*h-1','x','x'),B('2*h+5','4*h+1','2*x','f+x-1')]
 raise ValueError(name)

def check_tail(name,domain,Mq,Mr,rows):
 boxes=tail_boxes(name);J='4*h+10';B=[]
 for a,b,c,d,cond in boxes:
  # Prove every represented raw coordinate lies in the block and the digit
  # interval has width <2f, making a single step-two box injective.
  raw=AND(domain,cond,'i>=0',f'({a})+2*i<=({b})',f'({c})<=v<=({d})')
  def readiv(clauses):return need(lib.isl_set_read_from_str(ctx,('[h,f,x] -> { '+'; '.join('[i,v] : '+z for z in clauses)+' }').encode()))
  A=readiv([raw]);Q=[]
  for t in range(-4,5):
   q=f'(({a})+2*i+{t})';r=f'(v+{-t}*f)';m=f'({Mq[0]}*h+{Mq[1]})'
   Q.append(AND(raw,f'{q}>=0',f'0<={r}<f',OR(f'{q}<{m}',AND(f'{q}={m}',f'{r}<({Mr})'))))
  same(A,readiv(Q),(name,'raw box range',a,b,c,d))
  T=readiv([AND(raw,f'({d})-({c})>=2*f')]);empty(T,(name,'raw width'));free(T)
  B.append((f'({a})+2*i',c,d,AND(cond,'i>=0',f'({a})+2*i<=({b})')))
 for p in (0,1):
  common=AND(domain,f'j={J}',mod_dom(p,Mq,Mr))
  R=rows_to_set(rows,common,p);U=read(['1=0'])
  for row in B:
   T=rows_to_set([row],common,p);I=need(lib.isl_set_intersect(copy(U),copy(T)));empty(I,(name,'disjoint boxes',p,row));free(I)
   U=co(lib.isl_set_union(U,T))
  same(R,U,(name,'tail formula',p))
 print(name,'TAIL BOXES PASS',flush=True)
if __name__=='__main__':
 for args in cases():check_tail(*args)
 lib.isl_ctx_free(ctx)
