#!/usr/bin/env python3
"""Generate every necessary adaptive high-row branch for the two exact orders.
The unique-five-row case uses fixed37.py; the all-four case uses four37.py.
"""
from highbranch37 import *
def job(a):
    m,r,h,target=a
    return Branch(m,r,tuple(h),target,tight=(m,target)==(14,14)).run()
if __name__=='__main__':
    assert __debug__;m,target=map(int,sys.argv[1:]);assert (m,target) in ((12,12),(14,14))
    scan=12 if m==12 else 15;tasks=[]
    for (mm,r,h),bd,_ in map(json.loads,open(f'high{m}-{scan}.jsonl')):
        if bd not in ('empty','infeasible') and Q(bd)>=target and sum(h)>1:tasks.append((mm,r,h,target))
    print('TASKS',len(tasks),flush=True)
    with ProcessPoolExecutor(max_workers=4) as pool:
        for v in pool.map(job,tasks):print('RESULT',v,flush=True)
