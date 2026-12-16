#!/usr/bin/env python3
"""Exact rational eventual-root census for fixed powers R**m * V.

The theorem in complete-power-root-census-agent23.md supplies the asymptotic
central roots and the finite hull cutoff. This script uses no floating point.
Polynomials are coefficient lists in ASCENDING powers, input as JSON strings
or a JSON file. A repeated edge is reported, not silently counted as real.

Examples:
  python power_hull_census23.py --demo
  python power_hull_census23.py --json '{"a":"3/7","R":["29/35",1]}'
"""
from fractions import Fraction as F
import argparse
import json
from pathlib import Path


def trim(p):
    p = list(p)
    while p and not p[-1]:
        p.pop()
    return p


def poly(p):
    return trim([F(c) for c in p])


def val(p, x):
    y = F(0)
    for c in reversed(p):
        y = y*x+c
    return y


def derivative(p):
    return trim([i*c for i,c in enumerate(p) if i])


def divrem(p, q):
    assert q
    r = list(p)
    s = [F(0)]*max(0, len(r)-len(q)+1)
    while len(r) >= len(q):
        i = len(r)-len(q)
        c = r[-1]/q[-1]
        s[i] = c
        for j,b in enumerate(q):
            r[i+j] -= c*b
        r = trim(r)
    return trim(s), r


def gcd(p, q):
    while q:
        p,q = q,divrem(p,q)[1]
    return [c/p[-1] for c in p] if p else []


def sign(x):
    return (x>0)-(x<0)


def variations(s):
    s = [x for x in s if x]
    return sum(a!=b for a,b in zip(s,s[1:]))


def sturm(p):
    seq = [p,derivative(p)]
    assert seq[1]
    while True:
        r = divrem(seq[-2],seq[-1])[1]
        if not r:
            return seq
        seq.append([-c for c in r])


def simple_real_counts(p):
    """Exact real counts for a squarefree polynomial with p(0) != 0."""
    h = len(p)-1
    assert h>=1 and p[0]
    if h==1:
        positive = int(sign(p[0])!=sign(p[1]))
        return {'positive':positive,'negative':1-positive,'nonreal':0}
    if len(gcd(p,derivative(p)))!=1:
        return None
    seq=sturm(p)
    left=variations([sign(q[-1])*(-1)**(len(q)-1) for q in seq])
    zero=variations([sign(q[0]) for q in seq])
    right=variations([sign(q[-1]) for q in seq])
    return {'positive':zero-right,'negative':left-zero,'nonreal':h-(left-right)}


def rootbound(p):
    assert p and p[-1]==1
    return 1+max([abs(x) for x in p[:-1]] or [F(0)])


def ceil(x):
    return -((-x.numerator)//x.denominator)


def below_chord(i,u,k,v,j,w,strict=False):
    """Log point (k,log v) below chord (i,log u)--(j,log w)."""
    assert i<k<j and u>0 and v>0 and w>0
    lhs=v**(j-i)
    rhs=u**(j-k)*w**(k-i)
    return lhs<rhs if strict else lhs<=rhs


def hull(points):
    stack=[]
    for j,w in points:
        while len(stack)>=2:
            i,u=stack[-2]; k,v=stack[-1]
            if not below_chord(i,u,k,v,j,w):
                break
            stack.pop()
        stack.append((j,w))
    return stack


def rising_weights(a,J):
    out=[F(1)]
    for k in range(J):
        out.append(out[-1]*(a+k)/(k+1))
    return out


def ray(R,V,a,reflected):
    d,e=len(R)-1,len(V)-1
    M=max(rootbound(R),rootbound(V))
    if reflected:
        def Rk(k): return (-1)**d*val(R,-a-k)
        def Vk(k): return (-1)**e*val(V,-a-k)
        # For a>2M+2 all reflected samples are positive and strictly
        # log concave, so the first two consecutive edges are exposed.
        if a>2*M+2:
            J=1
        else:
            J=None
            M+=a
    else:
        def Rk(k): return val(R,k)
        def Vk(k): return val(V,k)
        J=None
    def support(k): return bool(Rk(k) and Vk(k))
    if J is None:
        K0=ceil(2*M+3)
        initial=[(i,abs(Rk(i))) for i in range(K0) if support(i)]
        # Every consecutive line from K0 onward supports the entire
        # strictly concave tail. Once it strictly dominates the finite
        # initial prefix, all subsequent lines do as well. Doubling
        # searches for such a line; the manuscript's explicit bound
        # guarantees termination independently of the search.
        k=K0
        while True:
            u,w=abs(Rk(k)),abs(Rk(k+1))
            assert u>0 and w>u and support(k) and support(k+1)
            if all(v*w**(k-i)<u**(k+1-i) for i,v in initial):
                J=k+1
                break
            k*=2
        assert J<=2*ceil(M+8*(K0+M)+2)+1
    points=[(k,abs(Rk(k))) for k in range(J+1) if support(k)]
    assert points and points[-1][0]==J
    vertices=hull(points)
    assert len(vertices)>=2
    mags=dict(points)
    weights=rising_weights(a,J)
    edges=[]
    for (i,u),(j,w) in zip(vertices,vertices[1:]):
        h=j-i
        on=[k for k in range(i,j+1) if k in mags and
            mags[k]**h==u**(j-k)*w**(k-i)]
        assert i in on and j in on
        counts=[]
        coeffs=[]
        for p in (0,1):
            f=[F(0)]*(h+1)
            for k in on:
                f[k-i]=weights[k]*Vk(k)*sign(Rk(k))**p
            assert f[0] and f[-1]
            counts.append(simple_real_counts(f))
            coeffs.append([str(c) for c in f])
        edges.append({'i':i,'j':j,'on':on,'counts_even_odd':counts,
                      'coeffs_even_odd':coeffs})
    return {'initial_zero_block':points[0][0],'J':J,'edges':edges}


def census(a,R,V):
    a=F(a); R=poly(R); V=poly(V)
    assert a>0 and len(R)>=2 and R[-1]==1 and V and V[-1]==1
    L=ray(R,V,a,False); H=ray(R,V,a,True)
    assert L['initial_zero_block']+H['initial_zero_block']<=len(R)+len(V)-2
    ans=[]
    for p in (0,1):
        pos=below=complex_=unknown=0
        for reflected,side in ((False,L),(True,H)):
            for edge in side['edges']:
                c=edge['counts_even_odd'][p]
                if c is None:
                    unknown+=edge['j']-edge['i']
                else:
                    if reflected:
                        below+=c['positive']
                    else:
                        pos+=c['positive']
                    complex_+=c['nonreal']
        info={'parity':'odd' if p else 'even','positive_known':pos,
              'below_minus_one_known':below,'nonreal_known':complex_,
              'unresolved_degenerate_cluster_degree':unknown,
              'zero_multiplicity':L['initial_zero_block'],
              'minus_one_multiplicity':H['initial_zero_block'],
              'central_simple_interior_offset':L['J']+H['J']}
        if not unknown:
            info['interior_count_n_minus']=pos+below+complex_+L['initial_zero_block']+H['initial_zero_block']
        ans.append(info)
    return {'degree_R':len(R)-1,'degree_V':len(V)-1,'left':L,'reflected':H,'census':ans}


def mul(p,q):
    out=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            out[i+j]+=x*y
    return trim(out)


def interpolate(values):
    # Newton forward differences, exact rational monic normalization.
    differences=list(map(F,values)); out=[F(0)]*len(values)
    basis=[F(1)]
    for j in range(len(values)):
        for k,b in enumerate(basis):
            out[k]+=differences[0]*b
        differences=[b-a for a,b in zip(differences,differences[1:])]
        basis=[c/(j+1) for c in mul(basis,[F(-j),F(1)])]
    out=trim(out)
    return [c/out[-1] for c in out]


def demos():
    A=F(3,7)
    t=census(A,[A+F(2,5),1],[1])
    assert t['census'][0]['nonreal_known']==2 and t['census'][0]['unresolved_degenerate_cluster_degree']==0
    assert t['census'][1]['below_minus_one_known']==1 and t['census'][1]['nonreal_known']==0
    print('Linear signed-hull example:',json.dumps(t['census']))
    t=census(1,[0,1],[1])
    assert all(c['zero_multiplicity']==1 and c['nonreal_known']==0 and c['unresolved_degenerate_cluster_degree']==0 for c in t['census'])
    print('Endpoint block example:',json.dumps(t['census']))
    t=census(1,[1,1,1],[1])
    assert all(c['interior_count_n_minus']==0 for c in t['census'])
    print('Positive quadratic example:',json.dumps(t['census']))
    B=10**6
    for vals in ([1,-B,-B**2,B**3],[1,-B,-B**2,B**3,-B**3]):
        R=interpolate(vals); t=census(1,R,[1])
        edge=t['left']['edges'][0]
        assert edge['i']==0 and edge['j']==3 and edge['on']==[0,1,2,3]
        assert edge['counts_even_odd'][1] is None
        assert t['census'][1]['unresolved_degenerate_cluster_degree']>=3
        print('Degenerate edge (degree %d): %s; odd edge marked unresolved' % (len(R)-1, edge['coeffs_even_odd'][1]))
    print('PASS: all exact hull/Sturm regression examples')


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--json',help='JSON object with a, R, optional V (ascending coefficients)')
    ap.add_argument('--file',type=Path,help='Read the same JSON object from a file')
    ap.add_argument('--demo',action='store_true')
    args=ap.parse_args()
    if args.demo:
        demos(); return
    if bool(args.json)==bool(args.file):
        ap.error('provide exactly one of --json/--file, or --demo')
    obj=json.loads(args.json if args.json else args.file.read_text())
    out=census(obj['a'],obj['R'],obj.get('V',[1]))
    print(json.dumps(out,indent=2))


if __name__=='__main__':
    main()
