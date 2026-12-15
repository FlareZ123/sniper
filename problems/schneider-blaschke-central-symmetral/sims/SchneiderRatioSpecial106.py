"""Exact special-ratio exclusions in the nonzero-leading 1:3:5 branch.

Uses A61's exact necessary P2,...,P6 recurrence; no finite-field inference.
By default generate these polynomials with the adjacent SchneiderDirect61.py.
--sparse-input accepts the independent A106 sparse QQ recurrence output.
"""
import argparse
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from functools import reduce
from sympy import QQ, Rational, sympify, sqrt
from sympy.polys.rings import ring


def primitive(f):
    return f.clear_denoms()[1].primitive()[1]


def source_polynomials(sparse_input=None):
    if sparse_input:
        obj=json.loads(Path(sparse_input).read_text())
        assert obj['prime']==0
        R,*gens=ring('b a A c u C',QQ)
        return [R.from_dict({tuple(k):QQ.convert(v) for k,v in obj['polys'][f'P{n}']}) for n in range(2,7)]
    with tempfile.TemporaryDirectory() as tmp:
        out=Path(tmp)/'exact.json'
        subprocess.run([sys.executable,str(Path(__file__).with_name('SchneiderDirect61.py')),
                        '--order','6','--format','json','--output',str(out)],check=True)
        obj=json.loads(out.read_text());assert obj['variables']==['b','a','A','c','u','t']
        R,*gens=ring('b a A c u t',QQ)
        return [R.from_expr(sympify(s)) for s in obj['polynomials']]


def chart(P,r):
    """The A61 identity E=0 solves b or a, without losing a genuine branch."""
    K=QQ if isinstance(r,Rational) else r[0]
    r=K.from_sympy(r) if K==QQ else r[1]
    d=1871100*(20*r*r-21*r+5);ell=115200*r-51840
    R,z,X,Y=ring('z X Y',K,order='lex')
    Q=(1540-1232*r)*X*X+(3157-1540*r)*X*Y+1540*Y*Y+(26192*r-17700)*X+(29920*r-20856)*Y
    if d:
        a=z;b=-(ell*a+Q)/d
    else:
        assert ell;b=z;a=-Q/ell
    A=-a-72*a/77-2025*b/8+405*r*b/8-X*Y/480-17*X/616+17*Y/420-R(1)/3
    c=(135*a-X)/11;u=(270*a-X+Y)/42
    old=[b,a,A,c,u]
    out=[];removed=[]
    for i,p in enumerate(P):
        f=R.zero
        for m,v in p.items():
            assert m[-1]==0
            q=R(K.convert(v))
            for k,e in enumerate(m[:-1]):
                if e:q*=old[k]**e
            f+=q
        if i==0:assert f==0;continue
        assert f
        n=0
        while True:
            h,rem=divmod(f,b)
            if rem:break
            f=h;n+=1
        assert n>=1
        out.append(primitive(f) if K==QQ else f.monic());removed.append(n)
    return R,b,out,removed


def specialize(f,var,value):
    return f.compose(var,f.ring(value))


def coeff(f,var,i):
    R=f.ring;j=R.gens.index(var)
    return R.from_dict({m[:j]+(0,)+m[j+1:]:v for m,v in f.items() if m[j]==i})


def resultant_outer(f,g,outer,inner):
    """Return exact resultant in outer as a polynomial in inner."""
    R=f.ring;K=R.domain;io=R.gens.index(outer);ii=R.gens.index(inner)
    T,t=ring(str(inner),K);U,u=ring(str(outer),T.to_domain())
    def conv(p):
        q={}
        for m,v in p.items():
            assert all(m[j]==0 for j in range(len(m)) if j not in (io,ii))
            q.setdefault(m[io],{})[(m[ii],)]=v
        return U.from_dict({(k,):T.from_dict(v) for k,v in q.items()})
    return T(conv(f).resultant(conv(g)))


def univar(f,var):
    T,t=ring(str(var),f.ring.domain);i=f.ring.gens.index(var)
    assert all(all(m[j]==0 for j in range(len(m)) if j!=i) for m in f)
    return T.from_dict({(m[i],):v for m,v in f.items()})


def gcds(seq):
    seq=list(seq);assert any(seq)
    return reduce(lambda f,g:f.gcd(g),seq).monic()


def rho5(P):
    R,b,Q,removed=chart(P,Rational(5));a,X,Y=R.gens
    assert [max(map(sum,f)) for f in Q]==[4,6,7,9]
    F=Q[0].monic();assert F.LM==(2,0,0)
    A1=coeff(F,a,1);A0=coeff(F,a,0)
    U=[];V=[]
    for q in Q[1:]:
        rem=q.rem([F]);assert rem.degree(a)<=1
        U.append(coeff(rem,a,1));V.append(coeff(rem,a,0))
    D={(i,j):primitive(U[i]*V[j]-U[j]*V[i]) for i,j in [(0,1),(0,2),(1,2)]}
    E=[primitive(V[i]**2-A1*U[i]*V[i]+A0*U[i]**2) for i in range(3)]
    res=[resultant_outer(D[0,1],p,X,Y) for p in (D[0,2],E[0],D[1,2])]
    g=gcds(res);assert g==g.ring.gens[0]
    gx=gcds(univar(specialize(D[i,j],Y,0),X) for i,j in [(0,1),(0,2)])
    assert gx==gx.ring.gens[0]
    ga=gcds(univar(specialize(specialize(q,X,0),Y,0),a) for q in Q[:2]);assert ga==ga.ring.gens[0]
    assert specialize(specialize(specialize(b,a,0),X,0),Y,0)==0
    print('rho=5: exact resultant degrees',[p.degree() for p in res],'; gcd Y, then X, then a; b=0, excluded',flush=True)


def rho9over20(P):
    R,b,Q,removed=chart(P,Rational(9,20));a,X,Y=R.gens
    T,a1,X1,S=ring('a X S',QQ,order='lex')
    def tr(f):
        z=T.zero
        for (i,j,k),v in f.items():z+=T(v)*a1**i*X1**j*((S-4*X1)/5)**k
        return primitive(z)
    B=tr(b);qs=[tr(f) for f in Q];assert B.monic()==(S*(S-24)).monic()
    D=coeff(qs[0],a1,1);N=-coeff(qs[0],a1,0)
    d0=19*S*S-504*S+3168
    assert qs[0].degree(a1)==1 and D.monic()==d0.monic()
    fs=[]
    for q in qs[1:]:
        k=q.degree(a1);f=T.zero
        for (i,j,l),v in q.items():f+=T(v)*N**i*D**(k-i)*X1**j*S**l
        f=primitive(f)
        for g in (S,S-24,D):
            while True:
                h,rem=divmod(f,g)
                if rem:break
                f=primitive(h)
        fs.append(f)
    res=[resultant_outer(fs[0],q,X1,S) for q in fs[1:]]
    g=gcds(res);s=g.ring.gens[0]
    assert g==(s*(s-12)**16*(19*s*s-504*s+3168)**24).monic()
    assert gcds(univar(specialize(q,S,12),X1) for q in fs).is_ground
    K=QQ.algebraic_field(sqrt(23));s0=K.from_sympy((252+12*sqrt(23))/19)
    U,a2,X2=ring('a X',K,order='lex')
    def sp(q):
        f=U.zero
        for (i,j,k),v in q.items():f+=U(K.convert(v)*s0**k)*a2**i*X2**j
        return f
    p=[sp(q) for q in qs];assert p[0].degree(a2)==0 and p[0].degree(X2)==2
    res0=resultant_outer(p[1],p[2],a2,X2)
    assert gcds([univar(p[0],X2),res0]).is_ground
    print('rho=9/20: resultant degrees',[q.degree() for q in res],'; gcd degree',g.degree(),'; S=12 and D=0 excluded exactly; remaining S=0 violates b!=0',flush=True)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--sparse-input');args=ap.parse_args()
    P=source_polynomials(args.sparse_input);assert [len(f) for f in P]==[46,116,328,711,1371]
    rho5(P);rho9over20(P)
    print('PASS: both special ratios excluded over C; no modular argument')

if __name__=='__main__':main()
