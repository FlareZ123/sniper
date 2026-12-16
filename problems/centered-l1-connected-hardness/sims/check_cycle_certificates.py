"""Independent exact checker for the supplied fourth-value cycle certificates.

No numerical solver, external package, or certificate-generator import is used.
The mathematical interpretation is in fourth-value-cohomology-cycles-agent80.md.
"""
from fractions import Fraction
from itertools import combinations
from collections import defaultdict
from pathlib import Path
import json,sys

def all_vertices(n):
    mask=(1<<n)-1
    def boundary(S):
        rotated=((S<<1)&mask)|(S>>(n-1))
        return (S^rotated).bit_count()
    result=[]
    for P in range(1,mask):
        available=mask^P
        N=available
        while N:
            if ((P|N)&-(P|N))&P:
                cost=Fraction(boundary(P),2*P.bit_count())+Fraction(boundary(N),2*N.bit_count())
                result.append(((P|N).bit_count(),P,N,cost))
            N=(N-1)&available
    return sorted(result)

def complex_at(allv,t):
    vertices=[v for v in allv if v[3]<=t]
    edges=[];lookup={};w=[];upper=defaultdict(set)
    for i,j in combinations(range(len(vertices)),2):
        _,P,N,_=vertices[i];_,Q,R,_=vertices[j]
        if (P&~Q)==0 and (N&~R)==0:flip=0
        elif (P&~R)==0 and (N&~Q)==0:flip=1
        else:continue
        lookup[i,j]=len(edges);edges.append((i,j));w.append(flip);upper[i].add(j)
    rows=[]
    for i in range(len(vertices)):
        for j in sorted(upper[i]):
            for k in sorted(upper[i]&upper[j]):
                a,b,c=lookup[i,j],lookup[j,k],lookup[i,k]
                assert (w[a]+w[b]-w[c])%2==0
                rows.append({a:1,b:1,c:-1})
    return vertices,edges,w,rows

def check(path):
    data=json.loads(Path(path).read_text());n=data['n']
    assert type(n) is int and n>=4
    allv=all_vertices(n);costs=sorted({v[3] for v in allv})
    H=Fraction(data['value']);L=Fraction(data['previous_cost'])
    assert [str(x) for x in costs]==data['all_costs']
    assert H in costs and L==max(c for c in costs if c<H)
    summaries=[]
    for name,t in [('lower',L),('upper',H)]:
        V,E,w,C=complex_at(allv,t);part=data[name]
        assert (len(V),len(E),len(C))==(part['vertices'],part['edges'],part['triangles'])
        cert=part['certificate']
        if name=='lower':
            z=cert
            assert len(z)==len(E) and all(type(x) is int for x in z)
            assert all((a-b)%2==0 for a,b in zip(z,w))
            assert all(sum(a*z[e] for e,a in row.items())==0 for row in C)
        else:
            den=cert['denominator'];assert type(den) is int and den>0
            row=dict(cert['row']);assert len(row)==len(cert['row'])
            assert row and all(type(e) is int and 0<=e<len(E) and type(a) is int for e,a in row.items())
            combination=dict(cert['combination']);assert len(combination)==len(cert['combination'])
            total=defaultdict(int)
            for i,a in combination.items():
                assert type(i) is int and 0<=i<len(C) and type(a) is int
                for e,b in C[i].items():total[e]+=a*b
            total={e:a for e,a in total.items() if a}
            assert total=={e:den*a for e,a in row.items() if a}
            assert sum(a*w[e] for e,a in row.items())%2==1
        summaries.append({'threshold':str(t),'vertices':len(V),'edges':len(E),'triangles':len(C)})
    return {'certificate':str(path),'n':n,'b4':str(H),'verified':True,'complexes':summaries}

def check_uniform(path):
    data=json.loads(Path(path).read_text())
    assert data['weights']==['1','r','r','1','r','r'] and data['valid_integer_r_min']==1
    given=data['vertices'];assert given==sorted(given) and len({tuple(v) for v in given})==len(given)
    polys=[]
    for rank,P,N in given:
        assert 0<P<64 and 0<N<64 and not(P&N) and rank==(P|N).bit_count()
        assert ((P|N)&-(P|N))&P
        def parts(S):return sum((S>>i)&1 for i in [1,2,4,5]),sum((S>>i)&1 for i in [0,3])
        def boundary(S):return (S^(((S<<1)&63)|(S>>5))).bit_count()
        a,b=parts(P);c,d=parts(N);e,f=boundary(P),boundary(N)
        coef=[2*b*d,
              4*b*d+2*(a*d+b*c)-(e*d+f*b),
              4*(a*d+b*c)+2*a*c-(e*c+f*a+e*d+f*b),
              4*a*c-(e*c+f*a)]
        shift=[sum(coef),coef[1]+2*coef[2]+3*coef[3],coef[2]+3*coef[3],coef[3]]
        assert min(shift)>=0
        polys.append(shift)
    assert polys==data['polynomials_in_r_minus_1']
    V,E,w,C=complex_at([(*v,Fraction(0)) for v in given],Fraction(0))
    assert len(E)==data['edges'] and len(C)==data['triangles']
    cert=data['obstruction'];den=cert['denominator'];assert type(den) is int and den>0
    row=dict(cert['row']);assert len(row)==len(cert['row']) and row
    combo=dict(cert['combination']);assert len(combo)==len(cert['combination'])
    total=defaultdict(int)
    for i,a in combo.items():
        assert type(i) is int and 0<=i<len(C) and type(a) is int
        for e,b in C[i].items():total[e]+=a*b
    assert {e:a for e,a in total.items() if a}=={e:den*a for e,a in row.items() if a}
    assert all(type(e) is int and 0<=e<len(E) and type(a) is int for e,a in row.items())
    assert sum(a*w[e] for e,a in row.items())%2
    return {'certificate':str(path),'verified':True,'for_all_integers_r_at_least':1,'upper_bound_b4_C4rplus2':'(2*r+1)/(r*(r+1))','vertices':len(V),'edges':len(E),'triangles':len(C),'obstruction_terms':len(combo)}

if __name__=='__main__':
    uniform=False
    for filename in sys.argv[1:]:
        if filename=='--uniform':uniform=True;continue
        print(json.dumps(check_uniform(filename) if uniform else check(filename)),flush=True)
