"""Exact replay of the order-191 refinement. No optimization package needed.
Run in a writable directory containing pairtypes.txt from the order-126 check,
a compiled executable named extend191, and this script's compressed certificate.
"""
from pathlib import Path
import gzip, json, subprocess

CERT = Path(__file__).with_name('psd_order191_cover_agent5.json.gz')

def run(pattern, chosen):
    for name in ('extended.txt', 'ext_allclauses.txt', 'ext_clauses.txt'):
        Path(name).unlink(missing_ok=True)
    subprocess.run(['./extend191', str(pattern), *map(str, chosen)], check=True)
    with open('extended.txt') as f:
        N,K,r=map(int,f.readline().split())
        adj=list(map(int,f.readline().split()))
        rows=[list(map(int,f.readline().split())) for _ in range(K)]
        E=[list(map(int,f.readline().strip())) for _ in range(K)]
    assert N==18+len(chosen) and len(adj)==N and all(len(e)==K for e in E)
    req={i for i in range(K) if rows[i][2]}
    active={i for i in range(K) if rows[i][3]}
    assert len(req)==r and req<=active
    clauses={}
    for line in open('ext_allclauses.txt'):
        a,*c=map(int,line.split())
        c=frozenset(c)
        assert c<=active and (a==-1 or a in active)
        a=-1 if a in req else a
        if c&req or a in c:
            continue
        clauses.setdefault(a,set()).add(c)
    return N,K,rows,E,req,active,clauses

def verify(data, cert):
    N,K,rows,E,req,active,clauses=data
    D=cert['scale']
    assert isinstance(D,int) and D>0
    coeff=[0]*K; rhs=0
    for w,a,c in cert['clauses']:
        assert isinstance(w,int) and w>0 and frozenset(c) in clauses[a]
        assert len(c)==len(set(c))
        for j in c:
            coeff[j]+=w
        if a>=0:
            coeff[a]-=w
        else:
            rhs+=w
    for w,i,j in cert['incompatibilities']:
        assert isinstance(w,int) and w>0 and i<j and i in active and j in active and E[i][j]==0
        coeff[i]-=w; coeff[j]-=w; rhs-=w
    # Every occurrence indicator x_i is in [0,1], with x_i=1 for required
    # types and x_i=0 for excluded types. Add the weighted inequalities and
    # bound each residual coefficient separately, using exact integers.
    lower=rhs+sum((D-c)*(i in req) if D>=c else (D-c)*(i in active) for i,c in enumerate(coeff))
    bound=N+(-(-lower//D))
    assert bound>=cert['order_lower_bound']
    print(f'Exact certificate: {len(cert["clauses"])} witness clauses, {len(cert["incompatibilities"])} incompatible pairs; lower bound {N}+{lower}/{D} => n >= {bound}',flush=True)
    return bound

def main():
    with open('pairtypes.txt') as f:
        M,r=map(int,f.readline().split())
        rows=[list(map(int,f.readline().split())) for _ in range(M)]
        assert M==259 and r==108
        assert all(rows[i][1] for i in (19,241,246))
        assert rows[241][0]==262101 and rows[246][0]==262122 and rows[19][0]==126943
    with gzip.open(CERT,'rt') as f:
        certs=json.load(f)
    bounds=[]
    for b in (0,1):
        data=run(b,[241,246])
        _,_,types,_,req,_,_=data
        # A third actual vertex is required, with original type 19, and
        # nonadjacent to both selected representatives, in either branch.
        assert any(types[i][1]==19 and types[i][0]>>18==0 for i in req)
        print(f'Branch {b}: third representative forced',flush=True)
        data=run(b,[241,246,19])
        bounds.append(verify(data,certs[str(b+2)]))
    assert bounds==[191,218]
    print('PASS: all-order conditional minimum order >= 191')

if __name__=='__main__':
    main()
