#!/usr/bin/env python3
from phase import *
import multiprocessing as mp

def work(args):
    l,r,mode=args
    return check_cell(l,r,mode,7,76)

def endpoint(a):
    a=F(a);r=(a-1)/(a+1);q=coeff(r,r);row_check(q,r);h=propose(q);err=360*residual(q,r,h);v=evaluate(h,F(-1));print('ENDPOINT',a,'lower',float(v-err),'upper',float(v+err),flush=True);return v-err,v+err
if __name__=='__main__':
    high_rows()
    cells=[]
    for i in range(43):cells.append((F(i,100),F(i+1,100),'pos'))
    for i in range(43,45):cells.append((F(i,100),F(i+1,100),'transition'))
    for i in range(45,66):cells.append((F(i,100),F(i+1,100),'neg'))
    cells.append((F(66,100),F(2,3),'neg'))
    st=time.time()
    with mp.Pool(4) as pool:out=pool.map(work,cells)
    print('ALL CELLS PASS',len(out),'elapsed',time.time()-st,flush=True)
    a=F(26001,10000);b=F(26002,10000)
    require(endpoint(a)[0]>0);require(endpoint(b)[1]<0)
    print('PHASE PASS',a,b,flush=True)
