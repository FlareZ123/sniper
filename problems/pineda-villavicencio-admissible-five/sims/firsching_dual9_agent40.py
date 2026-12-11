"""Exact dual facet census from Firsching's 9-vertex 4-polytope catalogue.

Usage: python3 firsching_dual9_agent40.py all4polytopes9vertices.txt
The catalogue must contain all 274148 types, at pinned source commit
5ac1c22a04318eb9a944c06b79171c40c5d0eb58 of mo271/polytope-data.
A candidate is a combinatorial type, NOT automatically an indecomposable realization.
"""
from fractions import Fraction
from itertools import combinations
from collections import Counter
import hashlib, json, math, re, sys

def det(M):
    n=len(M); M=[list(row) for row in M]; s=1; prev=1
    for k in range(n-1):
        p=next((i for i in range(k,n) if M[i][k]),None)
        if p is None: return 0
        if p!=k: M[k],M[p]=M[p],M[k]; s=-s
        a=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=M[i][j]*a-M[i][k]*M[k][j]
                assert z%prev==0
                M[i][j]=z//prev
            M[i][k]=0
        prev=a
    return s*M[-1][-1]

def facets(points):
    out=set()
    for I in combinations(range(len(points)),4):
        rows=[points[i] for i in I]
        h=[(-1)**j*det([[row[k] for k in range(5) if k!=j] for row in rows]) for j in range(5)]
        if not any(h): continue
        vals=[sum(a*b for a,b in zip(h,p)) for p in points]
        if all(v>=0 for v in vals) or all(v<=0 for v in vals):
            out.add(sum(1<<j for j,v in enumerate(vals) if not v))
    return sorted(out)

def parse_points(s):
    rows=re.findall(r'\[([^\[\]]+)\]',s); out=[]
    for row in rows:
        a=[Fraction(x.strip()) for x in row.split(',')]
        assert len(a)==4
        d=math.lcm(*(x.denominator for x in a))
        out.append([d]+[int(d*x) for x in a])
    return out

def dual_faces(F,m):
    """Vertex masks of all dual faces; begin with all dual vertices."""
    full=(1<<len(F))-1
    fs={full}
    for j in range(m):
        f=sum(1<<i for i,S in enumerate(F) if S>>j&1)
        fs|={s&f for s in fs}
    fs.discard(0)
    # ranks in the face lattice (vertex=0).
    dim={}
    for s in sorted(fs,key=int.bit_count):
        dim[s]=max((d+1 for t,d in dim.items() if t!=s and t&s==t),default=0)
    return dim

def triangle_cover(F,dim):
    """Sufficient indecomposability certificate: edge-connected triangle chain
    covering all vertices of a 3-facet. Reject any polytope containing one."""
    edges=[s for s,d in dim.items() if d==1]
    tri=[s for s,d in dim.items() if d==2 and s.bit_count()==3 and s&F==s]
    # Two triangles sharing an edge have the same homothety.
    seen=set()
    for t in tri:
        if t in seen: continue
        seen.add(t); queue=[t]; union=0
        while queue:
            s=queue.pop(); union|=s
            for u in tri:
                if u not in seen and (s&u).bit_count()==2:
                    seen.add(u);queue.append(u)
        if union==F: return True
    return False

def run(path):
    digest=hashlib.sha256();counts=Counter(); candidates=[]
    pat=re.compile(r'^\((\d+),\s*(\d+),\s*(\d+),\s*(\d+)\)\s+(\d+)\s+(.*)$')
    with open(path,'rb') as f:
        for i,line in enumerate(f,1):
            digest.update(line); s=line.decode().strip()
            if not s: continue
            ma=pat.match(s)
            if not ma: raise ValueError(f'line {i}: invalid format')
            m,e,r,n,inc=map(int,ma.groups()[:5]);counts['total']+=1
            assert m==9
            if n not in (11,12): continue
            counts[f'n={n}']+=1
            if inc<6*m: continue
            counts[f'flag-survives-{n}']+=1
            P=parse_points(ma.group(6));assert len(P)==m
            F=facets(P)
            assert len(F)==n and sum(s.bit_count() for s in F)==inc
            deg=[sum(s>>j&1 for s in F) for j in range(m)]
            if min(deg)<6: continue
            counts[f'facets>=6-{n}']+=1
            dim=dual_faces(F,m)
            assert max(dim.values())==4
            PF=[sum(1<<i for i,s in enumerate(F) if s>>j&1) for j in range(m)]
            if any(triangle_cover(f,dim) for f in PF):
                counts[f'triangle-reject-{n}']+=1;continue
            # At any 6-vertex decomposable 3-facet the type is a triangular prism.
            def prism(f):
                face2=[s for s,d in dim.items() if d==2 and s&f==s]
                return sorted(s.bit_count() for s in face2)==[3,3,4,4,4] and (face2[0]!=0)
            if any(f.bit_count()==6 and not prism(f) for f in PF):
                counts[f'nonprism-reject-{n}']+=1;continue
            # Combinatorial upper bound on rank of all non-simple vertex constraints.
            rank_upper=sum(max(0,s.bit_count()-4) for s in F)
            if rank_upper<m-5:
                counts[f'rank-reject-{n}']+=1;continue
            rec=dict(line=i,vertices=n,flag=inc,facet_sizes=deg,Q_facets=F,rank_upper=rank_upper,coords=ma.group(6))
            candidates.append(rec);counts[f'residual-{n}']+=1
            print('CANDIDATE '+json.dumps(rec),flush=True)
    assert counts['total']==274148,counts
    print('SHA256',digest.hexdigest())
    print('COUNTS',json.dumps(counts,sort_keys=True))
    print('RESIDUAL',len(candidates))
if __name__=='__main__': run(sys.argv[1])
