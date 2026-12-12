"""Reproduce the exact degree-five lower bounds from Agent32's enumerator.
Compile ddi5_exact_agent32.cpp with g++ -O3 -march=native -std=c++20.
Run python replay_ddi5_agent32.py ./ddi5 [workers].
Every subprocess must exit successfully and give a negative result.
"""
import concurrent.futures
import itertools
import re
import subprocess
import sys

binary = sys.argv[1]
workers = int(sys.argv[2]) if len(sys.argv) > 2 else 4
large = {(14,12), (18,12), (21,12)}
tasks = [(16,)]
for x,y in itertools.product(range(23), repeat=2):
    if (x,y) in large:
        tasks.extend((18,x,y,8,j) for j in range(8))
    else:
        tasks.append((18,x,y))
assert len(tasks)==551

def run(task):
    p = subprocess.run([binary, *map(str,task)], capture_output=True, text=True, check=True)
    m = re.fullmatch(r"NO DDI n=(\d+) partial=(\d+) leaves=(\d+)\n",p.stdout)
    assert m, (task,p.stdout,p.stderr)
    n,a,b = map(int,m.groups())
    assert n==task[0]
    return task,n,a,b

totals = {16:[0,0],18:[0,0]}
seen = set()
with concurrent.futures.ThreadPoolExecutor(workers) as pool:
    for task,n,a,b in pool.map(run,tasks):
        assert task not in seen
        seen.add(task)
        totals[n][0]+=a
        totals[n][1]+=b
        print(task,a,b,flush=True)
assert seen==set(tasks)
assert totals=={16:[49820,25464],18:[1395825826,3783380047]},totals
print("PASS",totals)
