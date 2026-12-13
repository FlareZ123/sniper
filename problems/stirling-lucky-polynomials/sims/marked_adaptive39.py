#!/usr/bin/env python3
"""Replay all marked adaptive-parity shapes; default is the proved e=4,K=6 case."""
import argparse, concurrent.futures, itertools, math, pathlib, re, subprocess
P=pathlib.Path(__file__).resolve().parent
def shapes(E,K):
    for U in range(E,K+4):
        for plus in itertools.combinations(range(2*U-E),U):
            s=''.join('+' if j in plus else '-' for j in range(2*U))
            h=0
            for c in s:
                h+=1 if c=='+' else -1
                if h<0:break
            else:yield U,s
def main():
    a=argparse.ArgumentParser()
    a.add_argument('--E',type=int,default=3);a.add_argument('--K',type=int,default=6)
    a.add_argument('--t',type=int,default=15);a.add_argument('--jobs',type=int,default=4)
    a=a.parse_args();rows=list(shapes(a.E,a.K))
    cap=24*math.factorial(a.t-(a.E+1)//2)//math.factorial(a.t-a.K)
    def run(row):
        U,s=row
        line=subprocess.check_output([str(P/'marked_adaptive39'),str(a.E),str(a.K),s],text=True).strip()
        m=re.fullmatch(r'(\S+) U=(\d+) scaled_bound=(\d+) nodes=(\d+) hits=(\d+) misses=(\d+)',line)
        assert m and m[1]==s and int(m[2])==U
        return U,s,int(m[3]),int(m[4])
    result={}
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as ex:
        for U,s,b,n in ex.map(run,rows):
            print(U,s,b,n,flush=True)
            z=result.setdefault(U,[0,0,0,0]);z[0]+=1;z[1]=max(z[1],b);z[2]+=n;z[3]+=b>cap
    print('summary',result,'threshold',cap,flush=True)
    if (a.E,a.K,a.t)==(3,6,15):
        assert result=={3:[1,120,10391,0],4:[4,2400,311341,0],5:[14,23256,5518758,0],6:[48,103680,59442605,0],7:[165,183360,349828967,0],8:[572,279360,934626285,0],9:[2002,244800,689019791,0]}
    assert all(z[3]==0 for z in result.values())
if __name__=='__main__':main()
