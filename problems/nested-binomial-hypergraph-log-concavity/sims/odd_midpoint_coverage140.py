import sys,re
from odd_midpoint_edge140 import T,cutoff
lo,hi=map(int,sys.argv[1:3])
actual={}
for path in ('mid.out','small.out','desc.out'):
    for line in open(path):
        m=re.fullmatch(r'(?:PASS )?d=(\d+) t=(\d+) N=(\d+) .*\n',line)
        assert m,line
        d,t,n=map(int,m.groups())
        assert (d,t) not in actual,(d,t)
        actual[d,t]=n
expected={(d,t) for d in range(lo,hi+1) for t in range(3,cutoff(d)-1,2)}
assert set(actual)==expected,(len(actual),len(expected),expected-set(actual),set(actual)-expected)
print('COMPLETE',len(actual),'exact cases')
for d in range(lo,hi+1):
    print(d,','.join(f'{t}:{actual[d,t]}' for dd,t in sorted(actual) if dd==d))
