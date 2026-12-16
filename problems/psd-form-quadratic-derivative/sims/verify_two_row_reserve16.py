#!/usr/bin/env python3
"""Exact reserve replay for the midpoint of a uniform 2x4 grid."""
from verify_row_pair16 import F,comps,multin,permavg,bp,reduce,solve,seedparse,Path,gzip,json,sys
E=sorted({e[:2]+tuple(sorted(e[2:],reverse=True)) for e in comps(5,6)
          if e[1]%2==0 and len({k%2 for k in e[2:]})==1},reverse=True)
assert len(E)==17 and E[0]==(6,0,0,0,0)
def moment(seed):
    a,b,u,p=seed
    return [a**e[0]*b**e[1]*(p if e[2]%2 else 1)*permavg(u,e[2:]) for e in E]

def target(j,lo,hi):
    # degree-8 Bernstein coefficients of 4(1+r²)(15 q'A' - n S').
    B=lambda k:bp(k,j,lo,hi,8)
    y=[]
    for e in E:
        v=F(0)
        for i,k in enumerate(e):
            if k<2:continue
            f=list(e);f[i]-=2;f=tuple(f)
            # All surviving fourth monomials have normalized moment one,
            # with a factor r^f[0], except the corrected pure center fourth.
            k=0 if f==(4,0,0,0,0) else f[0]
            v+=F(multin(f),multin(e))*(30*(B(k)+2*B(k+2)+B(k+4)) if i==0 else 60*(B(k)+B(k+2)))
        v-=5*B(e[0])+3*B(e[0]+2)
        if e==E[0]:v-=10+16*B(2)-4*B(4)-16*B(6)-6*B(8)
        y.append(v)
    return y

def patch(data,seeds):
    d=F(data['d']);assert 0<d<1;fixed=[[] for _ in range(9)];moving=[]
    for h,i in data['terms']:
        assert type(i)==int and 0<=i<len(seeds);seed=seeds[i]
        if h==-1:moving.append(seed)
        else:assert 0<=h<9;fixed[h].append(seed)
    m=len(moving);eq=[];blocks=[]
    for h in range(9):
        y=target(h,F(0),d);fs=[moment(s) for s in fixed[h]]
        ms=[[v*bp(e[0],h,F(0),d,8) for v,e in zip(moment(s),E)] for s in moving]
        n=len(fs);R=reduce([list(row)+[rhs] for row,rhs in zip(zip(*(fs+ms)),y)],n)
        eq+=R[n:];blocks.append((R[:n],fs,ms,y))
    mw=solve(list(zip(*eq))[:-1],[r[-1] for r in eq]);assert len(mw)==m and all(w>0 for w in mw)
    cnt=m
    for R,fs,ms,y in blocks:
        w=[row[-1]-sum(a*b for a,b in zip(row[:-1],mw)) for row in R]
        assert all(x>0 for x in w);cnt+=len(w)
        assert all(sum(wi*vi for wi,vi in zip(w+mw,row))==rhs for row,rhs in zip(zip(*(fs+ms)),y))
    print('PASS moving patch [0,',d,'];',m,'moving weights;',cnt,'strict weights; 153 identities')
    return d,cnt

def main():
    p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('two_row_reserve16_data.json.gz')
    data=json.loads(gzip.decompress(p.read_bytes()));seeds=list(map(seedparse,data['seeds']))
    end,cnt=patch(data['patch'],seeds);n=9
    for rec in data['intervals']:
        l,h=F(rec['lo']),F(rec['hi']);assert l==end and l<h<=1 and len(rec['supports'])==9
        for j,ls in enumerate(rec['supports']):
            assert all(type(i)==int and 0<=i<len(seeds) for i in ls) and len(ls)==len(set(ls))
            w=solve([moment(seeds[i]) for i in ls],target(j,l,h));assert all(x>0 for x in w);cnt+=len(w)
        n+=9;end=h;print('PASS fixed patch',l,h,'153 identities')
    assert end==1
    print('PASS full interval;',len(seeds),'orbit seeds;',cnt,'strict rational coefficients;',n*len(E),'identities; cost <= 8')
if __name__=='__main__':main()
