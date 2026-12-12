#!/usr/bin/env python3
"""Exact high-mass rank-17 reserve certificate, using row-pair orbit helpers."""
from verify_row_pair16 import F,E,SWAP,bp,tvb,moment,seedparse,reduce,solve,Path,gzip,json,sys

def sb(j,d,row):
    # Normalized moment of the scaled row's S_i, in degree-six Bernstein form.
    y=[]
    for e in E:
        if e[1-row]:y.append(F(0));continue
        k=e[row];v=bp(k,j,F(0),d,6)
        if k==6:v+=1+bp(2,j,F(0),d,6)-bp(4,j,F(0),d,6)-bp(6,j,F(0),d,6)
        y.append(v)
    return y

def patch(data,seeds):
    d,rho=F(data['delta']),F(data['rho']);assert 0<d<1 and rho>0
    controls=[(j,k) for j in range(7) for k in range(j,7)]
    fixed=[[] for _ in controls];moving=[]
    for h,i in data['terms']:
        assert type(i)==int and 0<=i<len(seeds);seed=seeds[i]
        if h==-1:moving.append(seed)
        else:assert 0<=h<len(controls);fixed[h].append(seed)
    m=len(moving);eq=[];blocks=[]
    for h,(j,k) in enumerate(controls):
        y=[z-rho*(x+w)/45 for z,x,w in zip(tvb(j,k,F(0),d,F(0),d),sb(j,d,0),sb(k,d,1))]
        fs=[moment(s) for s in fixed[h]];ms=[]
        for a,b,u,p in moving:
            v=[(x+y)/2 for x,y in zip(moment((a,b,u,p)),moment((a,-b,u,p)))]
            ms.append([v[i]*bp(e[0],j,F(0),d,6)+v[SWAP[i]]*bp(e[1],k,F(0),d,6) for i,e in enumerate(E)])
        A=[list(row)+[rhs] for row,rhs in zip(zip(*(fs+ms)),y)];n=len(fs);assert len(A)==27
        R=reduce(A,n);eq+=R[n:];blocks.append((R[:n],fs,ms,y))
    mw=solve(list(zip(*eq))[:-1],[r[-1] for r in eq]);assert len(mw)==m and all(w>0 for w in mw)
    cnt=m
    for R,fs,ms,y in blocks:
        w=[row[-1]-sum(a*b for a,b in zip(row[:-1],mw)) for row in R]
        assert all(x>0 for x in w);cnt+=len(w)
        assert all(sum(wi*vi for wi,vi in zip(w+mw,row))==rhs for row,rhs in zip(zip(*(fs+ms)),y))
    cost=F(128)/(8+rho);rank_budget=16-int(-(-cost.numerator//cost.denominator))
    print('PASS r<=',d,'t>=',d**-4-1,'rho',rho,'cost<=',cost,'extra rank',rank_budget,'strict weights',cnt,'identities',27*len(controls))
    return d,rho,cost,cnt

def main():
    p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('row_reserve16_data.json.gz')
    data=json.loads(gzip.decompress(p.read_bytes()));seeds=list(map(seedparse,data['seeds']))
    results=[patch(x,seeds) for x in data['patches']]
    assert {(d,rho,c) for d,rho,c,_ in results}=={(F(1,2),F(24,5),F(10)),(F(1,3),F(56,9),F(9))}
    print('PASS both reserve rectangles; total',sum(n for *_,n in results),'strict rational coefficients;',len(seeds),'orbit seeds; 1512 exact identities')
if __name__=='__main__':main()
