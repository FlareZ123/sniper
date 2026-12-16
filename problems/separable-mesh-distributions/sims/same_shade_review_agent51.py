#!/usr/bin/env python3
"""Independent last-cut exact replay. Run with SymPy."""
import itertools as it
import re
from collections import Counter
from pathlib import Path
import sympy as sp
x,t,z=sp.symbols('x t z')
F=sp.QQ.frac_field(x,t)
src=(Path(__file__).resolve().parents[1]/'im-results/same-shade-complete-agent14.md').read_text()
POLS={int(m):s for m,s in re.findall(r'^\|(\d+)\|\d+\|\x60(.*)\x60\|$',src,re.M)}
CLASSES={int(m):list(map(int,ms.split(','))) for m,ty,ms in re.findall(r'^\|(\d+)\|([AN])\|([^|]+)\|$',src,re.M)}
assert len(POLS)==20 and len(CLASSES)==31
def poly(m):
    s=POLS[m]; assert s[0]=='(' and s[-1]==')'
    return sp.expand(sum(sp.sympify(a.replace('^','**'))*z**j for j,a in enumerate(s[1:-1].split(','))))
def masks(m,o):
    bit=lambda i,j:bool(m & (1<<(3*i+j)))
    A={(i,j) for i in range(2) for j in range(2) if bit(i,j+o)}
    B={(i,j) for i in range(2) for j in range(2) if bit(i+1,j+1-o)}
    bd=lambda S:any(a!=b and (a[0]==b[0] or a[1]==b[1]) for a in S for b in S)
    return A,B,bd(A),bd(B)
def grammar(m,o=0):
    A,B,ba,bb=masks(m,o); assert ba or bb
    bit=lambda i,j:bool(m & (1<<(3*i+j)))
    bounded=list(it.product(range(2),repeat=int(ba)+int(bb)))
    rootctx=(1,0) if not(ba and bb) else (1,)
    if ba and bb: ctx=[(0,),(1,)]
    else:
        a=(1,1-o) not in A; b=(0,o) not in B
        ctx=list(it.product(range(2),repeat=2))
        if (bb and a) or (ba and b): ctx.remove((1,1))
    leafstate=(1,)*len(bounded[0])
    eq={(e,s,c):[] for e in (0,1) for s in bounded for c in ctx}
    for e in (0,1):
        al,ar=int((1,1-e) not in A),int((0,e) not in A)
        bl,br=int((1,1-e) not in B),int((0,e) not in B)
        cl,cr=int(not bit(2,2-2*e)),int(not bit(0,2*e)); d=int(e==o)
        for ls,rs,c in it.product(bounded,bounded,ctx):
            i=c[0];j=c[-1] if len(c)==2 else 0
            if ba and bb:
                u,v=ls;U,V=rs; ps=(al*u+ar*U,bl*v+br*V)
                lc,rc=(i*cl,),(i*cr,);shift=i*d*u*V
            elif bb:
                v,=ls;V,=rs;ps=(bl*v+br*V,)
                lc,rc=(i*cl,j*al+i*d*V),(i*cr,j*ar);shift=0
            else:
                u,=ls;U,=rs;ps=(al*u+ar*U,)
                lc,rc=(i*cl,j*bl),(i*cr,j*br+i*d*u);shift=0
            if ps not in bounded:continue
            assert lc in ctx and rc in ctx
            # Last cut: arbitrary left, indecomposable right.
            for a,b in it.product((-1,0,1),(-1,1-e)):
                if (a==-1 and ls!=leafstate) or (b==-1 and rs!=leafstate):continue
                L=('leaf',lc[1] if len(lc)==2 else 0) if a==-1 else (a,ls,lc)
                R=('leaf',rc[1] if len(rc)==2 else 0) if b==-1 else (b,rs,rc)
                eq[e,ps,c].append((L,R,shift))
    good=set()
    while True:
        more={v for v,terms in eq.items() if any(all(a[0]=='leaf' or a in good for a in (L,R)) for L,R,s in terms)}
        if more<=good:break
        good|=more
    eq={v:[(L,R,s) for L,R,s in eq[v] if all(a[0]=='leaf' or a in good for a in (L,R))] for v in sorted(good)}
    colors={v:0 for v in eq}
    def sig(v):
        terms=Counter()
        for L,R,s in eq[v]:
            a=[]; xp=0;tp=s
            for w in (L,R):
                if w[0]=='leaf':xp+=1;tp+=w[1]
                else:a.append(colors[w])
            terms[(xp,tp,tuple(sorted(a)))]+=1
        return tuple(sorted(terms.items()))
    while True:
        groups={};new={}
        for v in eq:
            key=colors[v],sig(v)
            if key not in groups:groups[key]=len(groups)
            new[v]=groups[key]
        if len(set(new.values()))==len(set(colors.values())):
            colors=new;break
        colors=new
    rep={c:v for v,c in colors.items()}
    out=Counter(colors[v] for v in eq if v[2]==rootctx)
    rules={i:sig(v) for i,v in rep.items()}
    reach=set(out)
    while True:
        new=reach|{i for j in reach for (xp,tp,ch),n in rules[j] for i in ch}
        if new==reach:break
        reach=new
    ys={i:sp.Symbol('y%d'%i) for i in sorted(reach)}
    rhs={ys[i]:sum(n*x**xp*t**tp*sp.prod(ys[k] for k in ch) for (xp,tp,ch),n in rules[i]) for i in reach}
    return rhs,x+sum(n*ys[i] for i,n in out.items())
def eliminate(rhs,target):
    eq=[sp.expand(k-v) for k,v in rhs.items()]+[z-target]
    variables=list(rhs)
    while True:
        cand=[]
        for v in variables:
            for i,p in enumerate(eq):
                pp=sp.Poly(p,v)
                if pp.degree()==1 and not(pp.coeff_monomial(v).free_symbols & (set(variables)|{z})):
                    cand.append((sp.count_ops(pp.coeff_monomial(1)),i,v,pp))
        if not cand:break
        _,i,v,pp=min(cand,key=lambda c:(c[0],c[1],str(c[2])))
        sol=-pp.coeff_monomial(1)/pp.coeff_monomial(v)
        eq=[sp.cancel(p.subs(v,sol)).as_numer_denom()[0] for j,p in enumerate(eq) if j!=i]
        variables.remove(v)
    G=sp.groebner(eq,*variables,z,domain=F,order='grevlex')
    if G.is_zero_dimensional:G=G.fglm('lex')
    else:G=sp.groebner(eq,*variables,z,domain=F,order='lex')
    univ=[p.as_expr() for p in G.polys if p.as_expr().free_symbols<={x,t,z} and z in p.as_expr().free_symbols]
    assert univ
    return sp.factor(univ[0])
def transform(m,f):
    return sum(1<<(3*a+b) for i in range(3) for j in range(3) if m&(1<<(3*i+j)) for a,b in [f(i,j)])
def orbit(m):
    return min(transform(m,f) for f in [lambda i,j:(i,j),lambda i,j:(j,i),lambda i,j:(2-i,2-j),lambda i,j:(2-j,2-i)])
def reflect(m):return transform(m,lambda i,j:(i,2-j))
def algebraic():
    n=0
    for m,ms in CLASSES.items():
        orb=sorted({orbit(v) for a in ms for v in [a,reflect(a)]})
        if m not in POLS:
            assert len(orb)==1
            A,B,ba,bb=masks(m,0); assert not ba and not bb
            continue
        p=poly(m)
        d=sp.Poly(sp.diff(p,z).subs({t:2,z:x+3*x*x}),x)
        assert any(d.nth(i)!=0 for i in range(3))
        for a in orb:
            q=eliminate(*grammar(a))
            factors=sp.factor_list(q,z,domain=F)[1]
            assert len(factors)==1
            assert sp.Poly(factors[0][0],z,domain=F).monic()==sp.Poly(p,z,domain=F).monic()
            print('PASS class',m,'orbit',a,flush=True)
            n+=1
    assert n==29
    print('algebraic orbit certificates:',n)
def census():
    def std(p):return tuple(sorted(p).index(a)+1 for a in p)
    H={(m,o):[] for m in range(512) for o in range(2)}
    for n in range(1,6):
        c={k:Counter() for k in H}
        for p in it.permutations(range(1,n+1)):
            if any(std(q) in ((2,4,1,3),(3,1,4,2)) for q in it.combinations(p,4)):continue
            occ=[[],[]]
            for i,j in it.combinations(range(n),2):
                a,b=sorted((p[i],p[j]));o=int(p[i]>p[j]);s=0
                for k,v in enumerate(p):
                    if k in (i,j):continue
                    s|=1<<(3*(int(k>i)+int(k>j))+int(v>a)+int(v>b))
                occ[o].append(s)
            for (m,o) in H:c[m,o][sum(not(s&m) for s in occ[o])]+=1
        for k in H:H[k].append(tuple(sorted(c[k].items())))
    same=[m for m in range(512) if H[m,0]==H[m,1]]
    assert set(same)=={m for c in CLASSES.values() for m in c}
    for r,ms in CLASSES.items():assert all(H[m,0]==H[r,0] for m in ms)
    assert len({tuple(H[r,0]) for r in CLASSES})==31
    print('PASS independent direct avoidance census:',len(same),'masks,',len(CLASSES),'classes')
def crosswalk():
    f,g,h=sp.symbols('f g h')
    l=(f+x)/2;i=(f-x)/2
    rec=[f*f+(x-1)*f+x,g-x*t-(l+x*t)*g-l*g*g,h*h+(x*t-1)*h+x*t]
    G=sp.groebner(rec,g,h,f,domain=F,order='grevlex')
    spfix=(x*t+i)/(1-x*t-i)
    forms={255:f+(t-1)*x*x*(1+f),247:f+(t-1)*x*x*(1+f)**2,511:f+(t-1)*x*x,63:x+(1+t)*(f-x)/2,191:f*(1+(t-1)*x),121:f+(t-1)*(f-x*(1+f)),343:f+x*(1+f)*(spfix-f),7:x*(1+f)*(1+h)/(1-f*h),45:g/t,189:x*(1+(t-1)*x)/(1-2*l-(t-1)*x*x),47:l+g/(1+g)-x*t,175:f/(1-(t-1)*x*(1+f)),61:(x+(t-1)*x*l)/(1-2*l-(t-1)*x*l),173:f/(1-(t-1)*f)}
    for m,expr in forms.items():
        assert G.reduce(sp.cancel(poly(m).subs(z,expr)).as_numer_denom()[0])[1]==0
    assert G.reduce(sp.cancel(forms[175]-f*(1+(t-1)*x*(1+spfix))).as_numer_denom()[0])[1]==0
    assert sp.expand(poly(56)-(x+(t+1)*x*z+t*x*z*z+t*z**3-z))==0
    assert sp.expand(poly(186)+(x+t*x*z+(1+(1-t)*x)*z*z-z))==0
    print('PASS 16 exact formula-level crosswalk identities')
if __name__=='__main__':
    census()
    crosswalk()
    algebraic()
