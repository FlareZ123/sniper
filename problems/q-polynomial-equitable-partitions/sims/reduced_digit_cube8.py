#!/usr/bin/env python3
"""Ordinary seven-primary residual cube: new analytic gates + balanced closure.
The mixed-digit heavy higher-slab formula may be omitted as a sound relaxation.
"""
import argparse,itertools as it,json,time,hashlib
from mixed_digit_cube8 import build as base
from gradecube8 import And,Or,Not,Eq,Ne,Imp,solve

def build(w,d,a,common,timeout,axes=None,heavy=False,balance=True,sigma=None):
    s,names=base(w,d,a,common,timeout,axes,exact4=True,energy=True,mixed=heavy)
    N=1<<w; bits=[1<<i for i in range(w)]
    width=max(4,(2*d+2).bit_length());B=lambda v:f'(_ bv{v} {width})'
    f=lambda p,i:f'f{p}_{i}'; sep=lambda p:Ne(f(p,1),f(p,2))
    F=lambda m:f'first{m}'; H=lambda m:f'h{m}'; L=lambda m:f'x{m}' if common else f'l{m}'
    xs=[]
    def ass(x):xs.append('(assert '+x+')')
    def df(n,x):xs.append(f'(define-fun {n} () Bool {x})');return n
    if sigma is not None:ass(Eq('sigma',B(sigma)))
    if common:
        for m in range(1,N):
            ass(Imp(Eq(H(m),B(d)),Or(*(And(sep(p),Or(*(Eq(f(p,d),f(p,i)) for i in range(1,d))))
                                     for p in range(a) if m&bits[p]))))
        if d==4:
            ass(Eq('sigma',B(1)));ass(Ne('t1_2','t3_4'));ass(Ne('t1_2','t3_3'))
    else:
        # A separated absent prime with sigma=eta forbids every pure first
        # vector, including a full first plane. This lane requires pure first.
        for p in range(a):ass(Imp(Eq('sigma',B(2)),Not(sep(p))))
        if balance:
            for p,b in enumerate(bits[:a]):
                enable=And(sep(p),Eq('sigma',B(1)))
                bal=lambda m:f'bal{p}_{m}'
                pure=lambda m,i:Eq(f'p{"l" if i==0 else "r"}{m}',B(1))
                for m in range(1,N):
                    xs.append(f'(declare-fun {bal(m)} () Bool)')
                    ass(Imp(And(enable,bal(m)),And(F(m),Eq(f'x{m}',B(1)),Eq(f'y{m}',B(1)),Eq(H(m),B(2)))))
                    if m&b:ass(Imp(And(enable,F(m)),bal(m)))
                # Interval existential OR of p-free first masks not balanced,
                # or with a pure first vector in a specified sheet.
                memo={}
                def anybad(kind,u,v):
                    key=(kind,u,v)
                    if key in memo:return memo[key]
                    if u==v:
                        out='false' if not u else And(F(u),Not(bal(u))) if kind==0 else pure(u,kind-1)
                    else:
                        c=(v^u)&-(v^u)
                        out=df(f'bext{p}_{kind}_{u}_{v}',Or(anybad(kind,u|c,v),anybad(kind,u,v^c)))
                    memo[key]=out;return out
                for m in range(1,N):
                    if not m&b:continue
                    for k in range(1,N):
                        u=(m^k)&~b;v=(m|k)&~b
                        if not v:continue
                        ass(Imp(And(enable,bal(m),bal(k)),Not(anybad(0,u,v))))
                        if not k&b:
                            for i in (0,1):
                                ass(Imp(And(sep(p),F(m),pure(k,i)),Not(anybad(i+1,u,v))))
    return s[:-len('(check-sat)\n')]+'\n'.join(xs)+'\n(check-sat)\n',names

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--w',type=int,default=7);p.add_argument('--d',type=int,default=4);p.add_argument('--absent',type=int,required=True)
    p.add_argument('--common',action='store_true');p.add_argument('--axes');p.add_argument('--timeout',type=int,default=120000)
    p.add_argument('--heavy',action='store_true');p.add_argument('--no-balance',action='store_true');p.add_argument('--sigma',type=int,choices=(1,2))
    p.add_argument('--dump');p.add_argument('--model',action='store_true');z=p.parse_args()
    start=time.monotonic();s,names=build(z.w,z.d,z.absent,z.common,z.timeout,z.axes,z.heavy,not z.no_balance,z.sigma)
    if z.dump:open(z.dump,'w').write(s)
    r=solve(s).strip();row=dict(w=z.w,d=z.d,absent=z.absent,common=z.common,axes=z.axes,sigma=z.sigma,
                                 result=r,seconds=round(time.monotonic()-start,3),bytes=len(s),sha256=hashlib.sha256(s.encode()).hexdigest(),
                                 heavy=z.heavy,balance=not z.no_balance)
    if r=='sat' and z.model:row['model']=solve(s+'(get-value ('+' '.join(names)+'))\n')
    print(json.dumps(row,sort_keys=True),flush=True)
if __name__=='__main__':main()
