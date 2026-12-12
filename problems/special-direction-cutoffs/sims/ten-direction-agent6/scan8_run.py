"""Run exact disjoint leading/degree-six normalized prefix scans."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from math import gcd
from sympy import primitive_root
from scan8_tables import table
import subprocess,sys,time

def prefixes(p):
    g=gcd(8,p-1);root=int(primitive_root(p));H=[x for x in range(1,p) if pow(x,8,p)==1]
    seen=set();leaders=[]
    for a in range(1,p):
        if a in seen:continue
        leaders.append(a);seen|={(s*a*pow(x,8,p))%p for s in (-1,1) for x in range(1,p)}
    # Full stabilizer under input scaling and output sign. Includes -1 input reflection.
    P=[]
    for a in leaders:
        K=[(s,x) for s in (-1,1) for x in range(1,p) if s*pow(x,8,p)%p==1]
        seen=set()
        for b in range(p):
            if b in seen:continue
            seen.add(b);seen|={s*b*pow(x,6,p)%p for s,x in K};P.append((a,b))
    return P

def run(p,cap=None,start=0):
    C,S=table(p);Path(f'table{p}.txt').write_text(' '.join(map(str,C))+'\n'+' '.join(map(str,S))+'\n');P=prefixes(p);P=P[start:start+cap] if cap else P[start:];t=time.time()
    def shard(ab):
        a,b=ab;f=Path(f'shard{p}-{a}-{b}.txt');want=(p**5+p*p)//2
        if f.exists():
            L=f.read_text().splitlines();D=L[-1].split() if L else [];ok=len(D)==8 and D[:4]==['DONE',str(p),str(a),str(b)] and int(D[4])==want and int(D[6])==len(L)-1
            if ok:return D
        r=subprocess.run(['./scan8',str(p),str(a),str(b)],capture_output=True,text=True,check=True);L=r.stdout.splitlines();D=L[-1].split();assert len(D)==8 and D[:4]==['DONE',str(p),str(a),str(b)] and int(D[4])==want and int(D[6])==len(L)-1,(a,b,D);f.write_text(r.stdout);return D
    N=G=A=0
    with ThreadPoolExecutor(max_workers=4) as ex:
        for D in ex.map(shard,P):
            N+=int(D[4]);G+=int(D[5]);A+=int(D[6]);print(' '.join(D),flush=True)
    print('TOTAL',p,len(P),N,G,A,time.time()-t,flush=True)
if __name__=='__main__':
 p=int(sys.argv[1]);cap=int(sys.argv[2]) if len(sys.argv)>2 else None;start=int(sys.argv[3]) if len(sys.argv)>3 else 0;run(p,cap,start)
