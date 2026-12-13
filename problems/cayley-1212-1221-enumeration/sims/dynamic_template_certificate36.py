#!/usr/bin/env python3
"""Exact degree-flow/entropy certificate for any positive rational binary-split template.
No external libraries. All proof decisions use integers/Fraction; display only is float.
"""
from fractions import Fraction as Q
from pathlib import Path
import argparse,json,math
S=1<<112
N=80
# interval endpoints in units 1/S

def floor(a,b):
    assert b>0
    return a//b

def ceil(a,b):return -floor(-a,b)

def iv(x):
    x=Q(x);return (floor(x.numerator*S,x.denominator),ceil(x.numerator*S,x.denominator))

def plus(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[1],-a[0])
def sub(a,b):return plus(a,neg(b))
def mul(a,b):
    z=[x*y for x in a for y in b];return (floor(min(z),S),ceil(max(z),S))
def scale(a,q):
    q=Q(q)
    if q<0:return neg(scale(a,-q))
    return (floor(a[0]*q.numerator,q.denominator),ceil(a[1]*q.numerator,q.denominator))

def atanh_log_unit(x):
    # log x = 2 sum_{k>=0} y^{2k+1}/(2k+1), y=(x-1)/(x+1) <= 1/3.
    assert 1<=x<=2
    y=iv((x-1)/(x+1));y2=mul(y,y);p=y;r=iv(0)
    for k in range(N):
        r=plus(r,scale(p,Q(2,2*k+1)));p=mul(p,y2)
    # Tail <= 2*(1/3)^(2N+1)/(1-1/9) < 1/S, integer checked.
    assert 9*S < 4*3**(2*N+1)
    return (r[0],r[1]+1)
LOG2=atanh_log_unit(Q(2))

def logq(x):
    x=Q(x);assert x>0
    e=x.numerator.bit_length()-x.denominator.bit_length()
    r=x/(Q(2)**e)
    if r<1:e-=1;r*=2
    assert 1<=r<2
    return plus(atanh_log_unit(r),scale(LOG2,e))

def logiv(x):
    assert x[0]>0
    return (logq(Q(x[0],S))[0],logq(Q(x[1],S))[1])

def xlog(x):return scale(logq(x),x) if x else iv(0)
def phi(a,b):return sub(xlog(a+b),plus(xlog(a),xlog(b)))
def logmean(d,delta):
    assert d>=0 and delta>0
    return sub(scale(sub(xlog(d+delta),xlog(d)),1/delta),iv(1))
def total(a):
    z=iv(0)
    for x in a:z=plus(z,x)
    return z

def quantize(xs,D):
    assert len(xs)<D and min(xs)>=0
    # Require positive integer proportions, exact final total.
    s=sum(xs);a=[1+int((D-len(xs))*x/s) for x in xs]
    left=D-sum(a);assert 0<=left<=len(a)+2
    for i in sorted(range(len(a)),key=lambda i:((D-len(xs))*xs[i]/s)%1,reverse=True)[:left]:a[i]+=1
    assert min(a)>0 and sum(a)==D
    return a

def quantized(z,D):
    q=lambda x:quantize(x,D)
    out=dict(D=D,q0=z['q0'],q=z['q'],lengths=q(z['lengths']),p=q(z['p']))
    out['epochs']=[]
    for ep in z['epochs']:
        y={'rows':[q(x) for x in ep['rows']], 'transfer':[{'index':t['index'],'plan':q(t['plan'])} for t in ep['transfer']]}
        if 'split' in ep:y.update(split=ep['split'],alloc=q(ep['alloc']))
        out['epochs'].append(y)
    return out

def cert(z):
    D=z['D'];q0=z['q0'];q=z['q'];E=len(z['epochs']);assert q0>=2 and q==q0+E-1
    def prob(a):
        assert min(a)>0 and all(type(x)==int for x in a) and sum(a)==D
        return [Q(x,D) for x in a]
    L=prob(z['lengths']);p=prob(z['p']);assert len(L)==E
    d=[Q(0)]*(q0+2);o={};A=iv(0)
    for e,(ell,ep) in enumerate(zip(L,z['epochs'])):
        qc=q0+e;rows=[prob(row) for row in ep['rows']];K=len(rows)
        assert K>0 and all(len(row)==qc for row in rows)
        if e:
            i=ep['split'];assert 1<=i<qc
            a,b,c=[w*d[i] for w in prob(ep['alloc'])]
            d=d[:i]+[a,b]+d[i+1:]
            o={k+(k>=i):v for k,v in o.items()};assert i not in o;o[i]=c
        mass=[[w*ell/K for w in row] for row in rows]
        inc=[[sum(row[max(0,i-2):min(i+1,qc)]) for i in range(qc+2)] for row in mass]
        assert sorted(o)==[t['index'] for t in ep['transfer']]
        for t in ep['transfer']:
            i=t['index'];assert 1<=i<qc
            a=prob(t['plan']);assert len(a)==2*K+1
            stock=o[i]
            for k,row in enumerate(mass):
                x,y=a[2*k]*stock,a[2*k+1]*stock
                inc[k][i]+=x;inc[k][i+1]+=y
                A=plus(A,plus(phi(row[i],x),phi(row[i-1],y)))
            o[i]=a[-1]*stock
        assert len(d)==qc+2
        for row,delta in zip(mass,inc):
            A=plus(A,xlog(sum(row)))
            for h,a in enumerate(row):
                A=plus(A,sub(scale(logmean(d[h+1],delta[h+1]),a),xlog(a)))
            d=[a+b for a,b in zip(d,delta)]
        assert sum(d)+sum(o.values())==3*sum(L[:e+1])
        assert min(d)>=0 and min(o.values(),default=0)>=0
    u=d+[o[i] for i in sorted(o)]
    assert len(u)==len(p) and sum(u)==3
    H=neg(total(xlog(w) for w in p));assert H[0]>0
    kl=total(scale(logq(a/(3*b)),a) if a else iv(0) for a,b in zip(u,p))
    logC=plus(iv(1),A)
    logG=sub(sub(logC,kl),scale(logiv(H),2))
    return logC,logG,H,kl,u

def main():
    ap=argparse.ArgumentParser();ap.add_argument('profile');ap.add_argument('--quantize',type=int);ap.add_argument('--out');ap.add_argument('--lower',default='1.553');ap.add_argument('--upper');ap.add_argument('--cap-lower');args=ap.parse_args()
    z=json.loads(Path(args.profile).read_text())
    if args.quantize:
        z=quantized(z,args.quantize);assert args.out;Path(args.out).write_text(json.dumps(z,separators=(',',':'))+'\n')
    C,G,H,kl,u=cert(z)
    print('q0,q=',z['q0'],z['q'],'epochs=',len(z['epochs']),'width logG=',(G[1]-G[0])/S)
    print('Diagnostic G=',math.exp((G[0]+G[1])/(2*S)),'C=',math.exp((C[0]+C[1])/(2*S)),'H=',H[0]/S,'KL=',kl[0]/S)
    assert G[0]>logq(Q(args.lower))[1]
    if args.upper:assert G[1]<logq(Q(args.upper))[0]
    if args.cap_lower:assert C[0]>logq(Q(args.cap_lower))[1]
    print('EXACT G >',args.lower, ('and G < '+args.upper) if args.upper else '', ('; fixed scaffold growth > '+args.cap_lower) if args.cap_lower else '')
if __name__=='__main__':main()
