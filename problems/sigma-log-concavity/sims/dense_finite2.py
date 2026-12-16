#!/usr/bin/env python3
"""Exact finite witness for the linearly connected ten-type family."""
from sigma_independent2 import profiles, surj
from collections import Counter
from math import prod

hist={}
for q in (3,4,5):
    c=Counter()
    for mult,p in profiles(q):
        c[tuple(m.bit_count() for m in p)]+=mult
    hist[q]=c
    print(q,len(c),sum(c.values()))
assert [(len(hist[q]),sum(hist[q].values())) for q in (3,4,5)]==[(1,12),(96,28224),(2000,12306180)]
first=None
for t in range(1,23):
    p={}
    for q,c in hist.items():
        vals={(w,k):surj(w*t,k) for w in (1,4) for k in range(1,q+1)}
        p[q]=sum(mult*prod(vals[1 if i<6 else 4,k] for i,k in enumerate(ks)) for ks,mult in c.items())
    s={3:p[3]//6,4:(p[4]-4*p[3])//24,5:(p[5]-5*p[4]+10*p[3])//120}
    if s[4]**2<s[3]*s[5] and first is None: first=t
    if t==22:
        assert p[4]**2<p[3]*p[5]
        assert s[4]**2<s[3]*s[5]
        assert s=={3:2,4:16872848315347765085757150341932690858900687056814694035622757,5:149869210001775682790149852605545651429586862889151445347872639418790542587159568095077751983326732481970093066187336462209}
        print('t=22, N=484, kappa>=22, S3/S4/S5',s)
assert first==22
print('First ordinary failure within this one-parameter family: t=',first)
