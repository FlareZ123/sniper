"""Generate exact inputs for grouped-agent36.cpp, preserving executed block IDs.

Run from any directory. Optional arguments n k [lo hi] restrict to block order n
and k child ports (not counting the distinguished parent port). No arguments
generates all 425 noncycle types, including the singleton.
"""
from pathlib import Path
import subprocess, sys, importlib.util, hashlib

base=Path(__file__).resolve().parent
def blob(path):
    b=path.read_bytes()
    return hashlib.sha1(("blob "+str(len(b))+"\0").encode()+b).hexdigest()
assert blob(base/'profiles20-agent36.txt')=='e63e6b4b0416ef1016439c7e70b2144ca2a473ca'
assert blob(base/'independent-blocks-agent36.py')=='5fc74e32747dce95fd86ceabc4eb17edd53a3d52'
assert blob(base/'larger-blocks-agent36.py')=='b34b0e8fd0f1ed9c0b13c7584271427ac635554f'
spec=importlib.util.spec_from_file_location('larger',base/'larger-blocks-agent36.py')
larger=importlib.util.module_from_spec(spec);spec.loader.exec_module(larger)
lines=subprocess.check_output([sys.executable,str(base/'independent-blocks-agent36.py'),'0','53'],text=True).splitlines()
i=1
for _ in range(int(lines[0])):i+=1+int(lines[i].split()[1])
count=int(lines[i]);assert count==53 and len(lines)==i+1+3*count
B=[lines[i+1+3*j:i+4+3*j] for j in range(count)]
for n,k,num in [(8,2,22),(8,4,48),(8,6,17),(9,1,18),(9,3,120),(9,5,126),(9,7,26)]:
    A=list(larger.blocks(n,k));assert len(A)==num
    for E in A:
        B.append([f'0 {n} {k-1} {len(E)} 0',' '.join(str(x) for e in E for x in e),' '.join(map(str,range(1,k)))])
for n in (8,9):
    E=[(i,i+1) for i in range(n-1)]+[(0,n-1)]
    B.append([f'0 {n} {n-1} {n} 1',' '.join(str(x) for e in E for x in e),' '.join(map(str,range(1,n)))])
for j,b in enumerate(B):b[0]=str(j)+' '+b[0].split(' ',1)[1]
assert len(B)==432
if len(sys.argv)>1:
    n,k=map(int,sys.argv[1:3])
    B=[b for b in B if int(b[0].split()[1])==n and int(b[0].split()[2])==k]
else:
    B=[b for b in B if b[0].split()[-1]=='0']
    assert len(B)==425
if len(sys.argv)>3:
    lo,hi=map(int,sys.argv[3:5]);assert 0<=lo<=hi<=len(B);B=B[lo:hi]
rows=[line.split() for line in (base/'profiles20-agent36.txt').read_text().splitlines()]
print(len(rows))
for r,*A in rows:
    print(r,len(A))
    for a in A: print(a.replace(',',' '))
print(len(B))
for b in B:print('\n'.join(b))
