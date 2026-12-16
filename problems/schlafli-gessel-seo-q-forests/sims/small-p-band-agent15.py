#!/usr/bin/env python3
"""Extend continuous q-SGS certificate to p in [1/16,1/4]."""
import importlib.util
from pathlib import Path
import sys,time
spec=importlib.util.spec_from_file_location('continuous',Path(__file__).with_name('continuous-p-frontier-agent15.py'))
c=importlib.util.module_from_spec(spec);spec.loader.exec_module(c)
def run(kind):
    lo,hi={'pd0':(0.,16.),'pd3':(0.,16.),'pos':(0.,13.25),'der':(13.25,15.25),'neg':(15.25,40.)}[kind]
    stack=[((.0625,.25,lo,hi),0)];n=fail=deep=0
    start=time.monotonic()
    while stack:
        box,dep=stack.pop()
        if kind=='pd0':ok=c.pd_box(box,0,2.**-10)
        elif kind=='pd3':ok=c.pd_box(box,3,2.**-6)
        else:ok=c.scalar_box(box,kind)
        if ok:n+=1;deep=max(deep,dep)
        else:
            fail+=1
            if fail>1000000 or dep>=45:raise RuntimeError(('failed',kind,box,dep,n,fail))
            a,b,l,h=box
            # The near-zero p direction needs more resolution.
            if (b-a)*100>(h-l):
                m=(a+b)/2;sub=[(a,m,l,h),(m,b,l,h)]
            else:
                m=(l+h)/2;sub=[(a,b,l,m),(a,b,m,h)]
            stack.extend((v,dep+1) for v in sub)
        if (n+fail)%500==0:print(kind,'accepted',n,'split',fail,'pending',len(stack),'seconds',round(time.monotonic()-start,1),flush=True)
    print(kind,'PASS','accepted',n,'split',fail,'maxdepth',deep,'seconds',round(time.monotonic()-start,1),flush=True)
if __name__=='__main__':
    for kind in sys.argv[1:] or ['pd0','pd3','pos','der','neg']:run(kind)
