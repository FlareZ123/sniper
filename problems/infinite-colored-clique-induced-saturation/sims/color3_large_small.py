"""Run the exact cut enumeration, then verify every residual universal core."""
import re
import subprocess
import sys
from itertools import combinations
from color3_small import constant_fails

binary=sys.argv[1] if len(sys.argv)>1 else '/tmp/color3_enum'
expected={6:(393,365,22,6),7:(5431,5258,137,36)}
for n in (6,7):
    run=subprocess.run([binary,str(n)],text=True,capture_output=True,check=True)
    print(run.stderr,flush=True)
    match=re.search(r'DONE n=(\d+) classes=(\d+) constant=(\d+) variable=(\d+) remaining=(\d+)',run.stderr)
    assert match and int(match[1])==n and tuple(map(int,match.groups()[1:]))==expected[n]
    count=0
    for line in run.stdout.splitlines():
        tag,s,bs=line.split()
        assert tag=='FAIL' and bs and set(bs)<=set('12')
        H=tuple(map(int,s));assert len(H)==n*(n-1)//2 and set(H)=={0,1,2}
        h=dict(zip(combinations(range(n),2),H))
        def c(i,j):return h[tuple(sorted((i,j)))]
        U=[i for i in range(n) if all(c(i,j)==0 for j in range(n) if i!=j)]
        assert len(U)==1
        V=[i for i in range(n) if i not in U]
        F=tuple(c(i,j) for i,j in combinations(V,2))
        assert set(F)=={0,1,2}
        assert all(any(c(i,j)!=0 for j in V if i!=j) for i in V)
        assert not constant_fails(F,len(V)),(s,F)
        count+=1
    assert count==expected[n][3]
    print('order',n,'all',count,'residual universal-core certificates PASS',flush=True)
print('ALL PASS')
