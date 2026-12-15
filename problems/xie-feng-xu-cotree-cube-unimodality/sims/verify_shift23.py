#!/usr/bin/env python3
"""Independent exact verifier for A23's shifted-forest finite-rank certificates.
No LP solver, floating point, graph enumeration, or network access required.
Optionally emit Lean source chunks that check the same data by kernel reduction.
"""
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import argparse, gzip, hashlib, json

HERE = Path(__file__).resolve().parent
SCALE = 10**11
BANDS = [(Q(1,5),Q(3,10),Q(8,5)),(Q(3,10),Q(3,5),Q(17,10)),
         (Q(3,5),Q(13,20),Q(19,10)),(Q(13,20),Q(3,4),Q(39,20)),
         (Q(3,4),Q(4,3),Q(2))]
FILES = [
 (2,6,'5376bf0e431f211251b73259544fa6413c35678174db724fc5fb75e17b72dbf2'),
 (7,11,'066a04de94444ad982f6ca5c807659a41e4ebe33b4d1282c00c28b235508a80e'),
 (12,16,'e9e064933f7f36a3d12d7e400d4160a4602fa73edd0c759522bd8f8f6e010109'),
 (17,21,'5c1aef39cbaa5647165b9f24698d561d3c44e067f21aef4eec518eb530f3347c')]

def require(ok, message):
    if not ok: raise ValueError(message)

def choose(k,j): return comb(k,j) if 0<=j<=k else 0

def unpack(row):
    require(len(row)==11 and all(type(x) is int for x in row),'row type')
    j,ln,ld,hn,hd,gn,gd,w,a,b,c=row
    require(min(ln,ld,hn,hd,gn,gd)>0,'denominator/sign')
    return j,Q(ln,ld),Q(hn,hd),Q(gn,gd),Q(w,SCALE),Q(a,SCALE),Q(b,SCALE),Q(c,SCALE)

def verify_row(row):
    j,l,u,g,w,a,b,c=unpack(row)
    require(2<=j<=21 and 0<l<u and 0<=w<=1 and c>=0,'row bounds')
    budget=a-c*g*u*(j-1)*(1+u)/(2+u)
    require(budget>0,('budget',j,l,u,budget))
    # Check every endpoint pair; include interior extrema when necessary.
    # h(r)=r^j/(1+r)^k is unimodal and the quadratic Q is concave.
    h=lambda r,k:r**j/(1+r)**k
    for k in range(7*j-3): # K=0,...,7j-4 inclusive
        d=choose(k,j)-w*choose(k,j-1)-(1-w)*choose(k,j+1)
        hs=[h(l,k),h(u,k)]
        if d<0 and k>j:
            peak=Q(j,k-j)
            if l<peak<u:hs.append(h(peak,k))
        x=lambda r:(k-j+1)*r-(j-1)
        xs=[x(l),x(u)]
        if c>0 and min(xs)<b/(2*c)<max(xs):xs.append(b/(2*c))
        require(all(d*hv>=a+b*z-c*z*z for hv in hs for z in xs),
                ('fiber',j,l,u,k))
    return budget,7*j-3

def load():
    rows=[]
    for first,last,sha in FILES:
        blob=(HERE/f'certs_{first}_{last}.json.gz').read_bytes()
        require(hashlib.sha256(blob).hexdigest()==sha,('sha256',first))
        rr=json.loads(gzip.decompress(blob))
        require(all(first<=r[0]<=last for r in rr),('rank group',first))
        rows+=rr
    return rows

def verify(rows):
    budgets=[]; fibers=0; pos=0; groups=[]
    for j in range(2,22):
        for band,(l,u,g) in enumerate(BANDS):
            at=l; rr=[]
            while at<u:
                require(pos<len(rows),'missing box')
                row=rows[pos]; r,lo,hi,cap,*_=unpack(row)
                require(r==j and lo==at and lo<hi<=u and cap==g,('cover',j,band,at,row))
                budget,count=verify_row(row)
                budgets.append(budget); fibers+=count; rr.append(row);pos+=1;at=hi
            require(at==u,'band not covered');groups.append((j,band,rr))
    require(pos==len(rows)==699,('row count',pos,len(rows)))
    # Exact log comparison for the upper-range one-sided kernel.
    require(2**400 * 107**107 * 200**200 * 3**93 < 307**307 * 7**93,'log comparison')
    # The univariate coefficients in the manuscript, after j=12+d.
    for j in (12,13,14):
        L=Q(307,200)*j-Q(5,4);T=2*j+1
        m=Q(8,5)*j;M=Q(7,4)*(j-1)
        require((T-m)*(m-L)-Q(3,5)*m==Q(13,500)*j*j-Q(79,200)*j+Q(5,4),'lower endpoint')
        require((T-M)*(M-L)-Q(3,5)*M==Q(43,800)*j*j-Q(467,800)*j-Q(13,40),'upper endpoint')
    print(f'PASS: {len(rows)} boxes, {len(groups)} complete bands, {fibers} integer fibers; exact positive budgets')
    print('Minimum exact budget:',min(budgets))
    return groups

def emit_lean(groups,out,chunk_size=4):
    """Generate bounded-size Lean modules. Cover is verified by verify() and
    each kernel theorem checks its consecutive sub-band (exact endpoints).
    """
    out.mkdir(parents=True,exist_ok=True)
    template=(HERE/'ShiftForestCertInt23.lean').read_text()
    count=0
    for j,band,rows in groups:
        for start in range(0,len(rows),chunk_size):
            rr=rows[start:start+chunk_size]; l=rr[0];u=rr[-1]
            # Keep each module independently importable/checkable.
            expr=lambda r:'⟨'+','.join(str(v) for v in r)+'⟩'
            name=f'Cert_{j:02d}_{band}_{start:03d}'
            src=template+'\nopen ShiftForestCertInt23\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
            src+='def rows : List Row := ['+',\n'.join(expr(r) for r in rr)+']\n'
            src+=f'theorem boxesOK : checkBand {j} {l[5]} {l[6]} {l[1]} {l[2]} {u[3]} {u[4]} rows = true := by decide +kernel\n#print axioms boxesOK\n'
            (out/(name+'.lean')).write_text(src);count+=1
    print('Emitted',count,'independent kernel-check modules')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--emit-lean',type=Path);p.add_argument('--chunk-size',type=int,default=4)
    a=p.parse_args();require(a.chunk_size>0,'chunk size');groups=verify(load())
    if a.emit_lean:emit_lean(groups,a.emit_lean,a.chunk_size)
