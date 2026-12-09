"""Exact all-length 8-to-9 robust-band certificate; compile assertions enabled."""
import argparse, os, subprocess, pathlib

def params(t,n):
    a=88 if n==15 else 86 if n==16 else 85
    if t==8:
        L=11 if n<=21 else 10 if n<=26 else 9 if n<=34 else 8 if n<=49 else 7 if n<=79 else 6 if n<=119 else 5
        mode=32
    else:
        L=11 if n<=16 else 10 if n<=18 else 9 if n<=30 else 7 if n<=39 else 6 if n<=59 else 5 if n<=119 else 4
        mode=16 if n<=18 else 32
    return a,10*(n-8),L,mode

def run(t,n,args):
    a,b,L,mode=params(t,n)
    exe=args.short if mode==16 else args.wide
    path=pathlib.Path(args.logdir)/f'fast-{t}-{n}-{L}-{a}.log'
    if not (args.reuse and path.exists()):
        p=subprocess.run([exe,str(t),str(n),str(L),'65',str(1 if t==8 else -1),str(a),str(b)],capture_output=True,text=True,check=True,env={**os.environ,'OMP_NUM_THREADS':str(args.threads)})
        path.write_text(p.stdout)
    rows=[tuple(map(int,l.split())) for l in path.read_text().splitlines()]
    assert rows and all(len(r)==5 for r in rows)
    assert [r[0] for r in rows]==list(range(1,len(rows)+1))
    h,z,e,d,mx=rows[-1]
    assert t<=h<=65 and z>0,(t,n,L,a,rows[-1])
    pre=[e for k,_,e,_,_ in rows if 19<=k<h]
    assert all(e>0 for e in pre),(t,n,L,a,pre)
    cap=32763 if mode==16 else 2147483643
    assert all(1<=div<=n and 0<=mx<=cap and -mx<=mn<=e<=mx for _,mn,e,div,mx in rows)
    return t,n,L,a,mode,h,z,min(pre) if pre else 0

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('wide');p.add_argument('short');p.add_argument('--lo',type=int,default=15);p.add_argument('--hi',type=int,default=178);p.add_argument('--logdir',default='meter89_logs');p.add_argument('--threads',type=int,default=4);p.add_argument('--reuse',action='store_true');p.add_argument('--meter',type=int,choices=[8,9]);args=p.parse_args();pathlib.Path(args.logdir).mkdir(parents=True,exist_ok=True)
    allrows=[]
    for t in (8,9):
        if args.meter and t!=args.meter:continue
        rows=[]
        for n in range(args.lo,args.hi+1):
            r=run(t,n,args);rows.append(r);allrows.append(r);print(*r,flush=True)
        for mode in sorted({r[4] for r in rows}):
            a=[r for r in rows if r[4]==mode];print('PASS',t,mode,len(a),max(r[5] for r in a),min(r[6] for r in a),min((r[7] for r in a if r[7]),default=0),flush=True)
