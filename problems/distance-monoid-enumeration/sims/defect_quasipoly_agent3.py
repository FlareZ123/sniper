#!/usr/bin/env python3
"""Certify an eventual quasipolynomial by exact per-cell interpolation.
Usage: python defect_quasipoly.py 3 defect3_cells.json
No empirical inference: defect_period computes each cell's stabilization threshold
and period from every possible affine vertex. Brion's theorem then bounds the
residue-polynomial degree by d. ISL performs exact finite lattice counts.
"""
from collections import Counter
from math import comb,lcm
import sys,json,time
from defect_period_agent3 import check_cell
import symbolic_defect_agent3 as s
fix=s.fun('set_fix_si',s.P,s.P,s.I,s.I,s.I)
count=s.fun('set_count_val',s.P,s.P)

def value(poly,ell):
    z=s.Set(fix(s.copy(poly.ptr),3,0,ell));return s.intval(count(z.ptr))

def diffs(v):
    out=[]
    while v:
        out.append(v[0]);v=[b-a for a,b in zip(v,v[1:])]
    return out

def evaluate(v,j):return sum(c*comb(j,k) for k,c in enumerate(v) if j>=k)

def predicted(n,d,marked):
    if d==1:return 2*n-2+int(marked)
    if d==2:
        a=2*n*n-2*n-8+int(n%3!=1)
        return a+2*n+1 if marked else a
    if d==3:
        c=[66,67,71,69,64,74][n%6]
        a=(4*n**3+3*n*n-(80+6*(n%3==2))*n+c)//3
        return a+2*n*n+7*n-21-int(n%3==2) if marked else a
    raise ValueError('no formula')

def main():
    d=int(sys.argv[1]);data=json.load(open(sys.argv[2]));assert d==data['d'];m=data['min_ell'];start=time.monotonic()
    allcells={name:Counter(tuple(map(tuple,c)) for c in data[name]) for name in ['cells','marked_cells'] if data[name]}
    uniq=set().union(*(set(cs) for cs in allcells.values()))
    periods={c:check_cell(c,d,m)[:2] for c in uniq}
    T=max(t for t,p in periods.values());P=lcm(*(p for t,p in periods.values()))
    print('unique cells',len(uniq),'T',T,'P',P,'period sum',sum(p for t,p in periods.values()),flush=True)
    groups={name:{} for name in allcells};small={name:[0]*(T-m) for name in allcells};checks=0
    for i,c in enumerate(sorted(uniq)):
        _,p=periods[c];poly=s.make(' and '.join(s.fmt(row)+' >= 0' for row in c))
        for name,cs in allcells.items():
            mult=cs[c]
            if not mult:continue
            groups[name].setdefault(p,[[0]*(d+1) for _ in range(p)])
        for ell in range(m,T):
            v=value(poly,ell);checks+=1
            for name,cs in allcells.items():small[name][ell-m]+=cs[c]*v
        for r in range(p):
            ell=T+(r-T)%p
            vals=[value(poly,ell+j*p) for j in range(d+1)];checks+=d+1
            for name,cs in allcells.items():
                mult=cs[c]
                if mult:
                    dst=groups[name][p][r]
                    for j,v in enumerate(vals):dst[j]+=mult*v
        if i%100==99:print('cells',i+1,'counts',checks,'elapsed',round(time.monotonic()-start,1),flush=True)
    out={'d':d,'threshold_ell':T,'period':P,'samples':checks,'small':small,'groups':groups,'totals':{}}
    for name in allcells:
        marked=name=='marked_cells';g={p:[diffs(v) for v in rows] for p,rows in groups[name].items()}
        vals=[]
        for r in range(P):
            ell=T+(r-T)%P;row=[]
            for k in range(d+1):
                z=ell+k*P;v=0
                for p,rows in g.items():
                    e=T+(z-T)%p;assert z>=e and (z-e)%p==0
                    v+=evaluate(rows[z%p],(z-e)//p)
                pred=predicted(z+d,d,marked)
                assert v==pred,(name,z+d,v,pred)
                row.append(v)
            vals.append(row)
        for ell,v in zip(range(m,T),small[name]):assert v==predicted(ell+d,d,marked),(name,ell+d,v,predicted(ell+d,d,marked))
        out['totals'][name]=vals
        print(name,'all',P*(d+1),'residue values and',T-m,'small ranks PASS',flush=True)
    print('DONE',checks,'exact lattice counts, seconds',round(time.monotonic()-start,2),flush=True)
    json.dump(out,open(sys.argv[2].replace('_cells.json','_quasipoly.json'),'w'),separators=(',',':'))

if __name__=='__main__':main()
