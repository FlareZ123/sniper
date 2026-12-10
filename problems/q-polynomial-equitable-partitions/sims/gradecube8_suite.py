#!/usr/bin/env python3
"""Reproduce the finite squarefree grade-cube exclusion.
All default cases use only the base necessary conditions, not earlier
connected-support, collision-rank or transport theorems. An unknown case
is not an exclusion. Run subsets with --start and --stop (zero-based).
"""
import argparse, concurrent.futures, json, time
from gradecube8 import build, solve

def cases(w):
    for a in range(w+1):
        for d in range(4,w+a+2):
            yield (w,d,a,True,None)
    for a in range(w):
        for d in range(4,2*w+2):
            if d==4 and a<=1:
                for m in range(w-a+1):
                    if a==0 and m==0: continue
                    for r in range((w-a-m)//2+1):
                        l=w-a-m-r
                        yield (w,d,a,False,'M'*m+'L'*l+'R'*r)
            else:
                yield (w,d,a,False,None)

def check(task):
    idx,case,timeout,strong=task
    w,d,a,common,axes=case
    t=time.monotonic()
    smt,_=build(w,d,a,common,timeout,True,axes,not common,strong,strong,strong)
    result=solve(smt).strip()
    return dict(i=idx,w=w,d=d,absent=a,common=common,axes=axes,strong=strong,result=result,seconds=round(time.monotonic()-t,3))

def main():
    p=argparse.ArgumentParser();p.add_argument('w',type=int);p.add_argument('--start',type=int,default=0);p.add_argument('--stop',type=int);p.add_argument('--workers',type=int,default=1);p.add_argument('--timeout',type=int,default=60000);p.add_argument('--strong',action='store_true');p.add_argument('--list',action='store_true');args=p.parse_args()
    cs=list(cases(args.w)); tasks=[(i,c,args.timeout,args.strong) for i,c in enumerate(cs) if i>=args.start and (args.stop is None or i<args.stop)]
    if args.list:
        for i,c,_,_ in tasks: print(i,*c)
        return
    with concurrent.futures.ProcessPoolExecutor(max_workers=args.workers) as e:
        for f in concurrent.futures.as_completed([e.submit(check,t) for t in tasks]):
            print(json.dumps(f.result(),sort_keys=True),flush=True)
if __name__=='__main__':main()
