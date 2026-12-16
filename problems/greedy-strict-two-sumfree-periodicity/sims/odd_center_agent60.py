#!/usr/bin/env python3
"""Direct unbounded Presburger check of both central odd-multiple families."""
from block_certificate_core_agent60 import certify,AND,lib,ctx

def rows(o):
    d=-1 if o==0 else -3
    def box(a,b,c,e):return (f'({a})+2*i',str(c),str(e),f'0<=i and ({a})+2*i<=({b})')
    H=[box('4*h+4','4*h+4',2*o-2,2*o-1),box('4*h+6','6*h+2',d,d)]
    P=[box(1,1,0,0),box('2*h+1','4*h+1',o,f'f-1+{o}')]+H
    R=[box(1,'2*h-3',0,0),box('2*h-1','2*h-1',0,1),box('2*h+1','2*h+1',o,f'f-2+{o}'),box('2*h+3','4*h-1',o,f'f-1+{o}'),box('4*h+1','4*h+1',1 if o==0 else 0,'f-1' if o==0 else 'f-3')]+H
    return [(q,l,u,AND(c,j)) for B,j in [(P,'j=0'),(R,'j>=1')] for q,l,u,c in B]
if __name__=='__main__':
    certify('odd center','h>=1 and f>=4 and x=0',(6,2),'f-1','2*h+1','0',rows(0))
    certify('odd center -1','h>=2 and f>=4 and x=1',(6,2),'f-3','2*h','f-1',rows(-1))
    lib.isl_ctx_free(ctx)
