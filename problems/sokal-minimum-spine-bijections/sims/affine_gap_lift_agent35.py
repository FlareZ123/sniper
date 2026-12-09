#!/usr/bin/env python3
"""Deterministic random disjoint-network diagnostic for signed-exit token lifts.
The theorem is analytic; this checks forward/inverse geometry and exact weights.
"""
from collections import Counter
from fractions import Fraction
from math import factorial
from random import Random
import sys
LAST = '--last' in sys.argv

rng = Random(3501247)

def strict(v): return len(set(v.values())) == len(v)
def order(v): return sorted(v, key=v.get)
def phase(p, m):
    q = (p-1) % m
    return 'U' if q == 0 else 'H' if q == m-1 else 'P'

def gen(times, ends, n):
    m=n+2; exit_at={t*m:i for i,t in enumerate(times)}
    v={}; layers=[None]*(max(exit_at)+1)
    for p in range(len(layers)-1,-1,-1):
        if p in exit_at:
            j=exit_at[p]
            if ends[j] in v.values(): return None
            v[j]=ends[j]
        layers[p]=v.copy()
        if p==0: break
        kind=phase(p,m); js=order(v)
        if kind=='U':
            if min(v.values())==0: return None
            v={j:h-1 for j,h in v.items()}
        elif kind=='H':
            v={j:rng.randint(v[j], min(v[js[i+1]]-1,v[j]+3) if i+1<len(js) else v[j]+3) for i,j in enumerate(js)}
        else:
            w={}; upper=10**9
            for j in reversed(js):
                hi=min(v[j]+1,upper-1)
                w[j]=rng.randint(v[j],hi);upper=w[j]
            v=w
    return layers

def valid(layers,times,n):
    m=n+2
    for p,v in enumerate(layers):
        assert strict(v)
        assert set(v)=={j for j,t in enumerate(times) if t*m>=p}
        assert min(v.values())>=0
        if p==0:continue
        u={j:layers[p-1][j] for j in v}; js=order(u)
        assert js==order(v)
        kind=phase(p,m)
        if kind=='U': assert all(v[j]==u[j]+1 for j in js)
        elif kind=='P': assert all(u[j]-v[j] in (0,1) for j in js)
        else:
            assert all(u[j]>=v[j] for j in js)
            assert all(u[j]<v[k] for j,k in zip(js,js[1:]))

def inversions(layers,times,n):
    m=n+2
    return sum(order(layers[t*m]).index(j) for j,t in enumerate(times))

def lift(layers, start, carrier, times, n):
    """Suffix starting after removal of the earlier exiting path."""
    m=n+2; out=[v.copy() for v in layers]
    h0=layers[start][carrier]; out[start][carrier]+=1; assert strict(out[start])
    K=0
    for p in range(start+1,len(layers)):
        v=layers[p]; u=layers[p-1]; js=order(v); i=js.index(carrier)
        assert out[p-1][carrier]==u[carrier]+1
        kind=phase(p,m)
        if kind=='P':
            while i+1<len(js) and v[js[i]]+1==v[js[i+1]]:
                i+=1;K+=1
            carrier=js[i]
        elif kind=='H' and i+1<len(js) and u[carrier]+1==v[js[i+1]]:
            carrier=js[i+1];K+=1
        out[p][carrier]+=1
        assert strict(out[p])
        if p==times[carrier]*m:
            L=(p-start)//m
            return out,carrier,h0,K,L
    raise AssertionError('token not terminated')

def weights(layers,n,g,start=0):
    m=n+2; w=Fraction(1);zp=ap=0
    for p in range(start+1,len(layers)):
        v=layers[p];u=layers[p-1];kind=phase(p,m)
        if kind=='P':zp+=sum(u[j]-v[j] for j in v)
        if kind=='H':
            for j in v:
                w*=u[j]+1
                for h in range(v[j]+1,u[j]+1):
                    w*=Fraction(g(h),h+1);ap+=1
    return w,zp,ap

def bound_weight(layers,times,n,g):
    w,zp,ap=weights(layers,n,g)
    for j,t in enumerate(times):w/=factorial(layers[t*(n+2)][j]+1)
    return w,zp,ap

def sort_one(layers,times,n,gs):
    m=n+2
    for j,t in (reversed(list(enumerate(times))) if LAST else enumerate(times)):
        p=t*m; js=order(layers[p]); i=js.index(j)
        if i: break
    else: raise AssertionError('no inversion')
    k=js[i-1];h=layers[p][k];delta=layers[p][j]-h
    out=[v.copy() for v in layers];del out[p][j]
    # The suffix excludes the exiting path at p. Intermediate layers at
    # p are disjoint suffix start states, not full source/exit states.
    marks=[];gains=[]
    for _ in range(delta):
        nxt,mark,h0,K,L=lift(out,p,k,times,n)
        for g in gs:
            w0,z0,a0=weights(out,n,g,p)
            w1,z1,a1=weights(nxt,n,g,p)
            assert (z0,a0)==(z1,a1)
            assert w1>=w0*Fraction(h0+L+K+2,h0+K+2)
        marks.append(mark);gains.append((h0,K,L));out=nxt
    # Keep geometric prefix and swap the two sink labels at source.
    for q in range(p+1):
        out[q]=layers[q].copy();out[q][j],out[q][k]=out[q][k],out[q][j]
    valid(out,times,n)
    assert inversions(out,times,n)==inversions(layers,times,n)-1
    assert sum(out[t*m][j] for j,t in enumerate(times))==sum(layers[t*m][j] for j,t in enumerate(times))
    return out,tuple(marks),gains

def unsort_one(image, marks, times, n):
    """Recover source event without knowing its time or lower/upper labels."""
    m=n+2;delta=len(marks);car=[None]*delta
    base=[v.copy() for v in image]
    for p in range(len(image)-1,-1,-1):
        for l,j in enumerate(marks):
            if p==times[j]*m:car[l]=j
        stages=[None]*(delta+1);stages[-1]=image[p].copy()
        for l in range(delta-1,-1,-1):
            v=stages[l+1].copy()
            if car[l] is not None:v[car[l]]-=1
            stages[l]=v
        base[p]=stages[0]
        if not strict(base[p]):
            # Necessarily the earlier exit source on an actual image.
            assert all(j is not None for j in car) and len(set(car))==1
            k=car[0];j=times.index(p//m);assert p%m==0 and j!=k
            assert base[p][j]==base[p][k] and image[p][k]-image[p][j]==delta
            for q in range(p+1):
                base[q]=image[q].copy();base[q][j],base[q][k]=base[q][k],base[q][j]
            return base
        if p==0:break
        kind=phase(p,m);u=image[p-1].copy();js=order({j:u[j] for j in image[p]})
        for l in range(delta-1,-1,-1):
            if car[l] is None:continue
            j=car[l];i=js.index(j)
            if kind=='P':
                while i and u[js[i]]==u[js[i-1]]+1:i-=1
            elif kind=='H' and i and stages[l+1][j]-1==u[js[i-1]]:i-=1
            j=js[i];u[j]-=1;car[l]=j
    raise AssertionError('source not recovered')

def main():
    gs=[lambda h:h+1,lambda h:h,lambda h:min(3*h,2*h+2)]
    tests=Counter();budget=0;seen={}
    for trial in range(24000):
        r=rng.randint(2,5);d=rng.randint(1,6);n=rng.randint(1,2)
        gap=rng.choice([1,2,4,5]);times=tuple(rng.randint(0,1)+gap*j for j in range(r))
        # Nominal gap plus independently chosen 0/1 offsets.
        if len(set(times))!=r:continue
        ends=[0]*r
        for _ in range(d):ends[rng.randrange(r)]+=1
        layers=gen(times,ends,n)
        if layers is None:continue
        valid(layers,times,n)
        if inversions(layers,times,n)%2==0:continue
        out,marks,gains=sort_one(layers,times,n,gs)
        rec=unsort_one(out,marks,times,n)
        assert rec==layers
        tests[(d,len(marks))]+=1
        key=(times,n,tuple(tuple(sorted(v.items())) for v in out),marks)
        value=tuple(tuple(sorted(v.items())) for v in layers)
        assert key not in seen or seen[key]==value
        seen[key]=value
        if d==2 and all(b-a>=4 for a,b in zip(times,times[1:])):
            ep=[out[t*(n+2)][j] for j,t in enumerate(times)]
            factor=(2 if len(marks)==1 else 7) if 2 in ep else (3 if len(marks)==1 else Fraction(21,2))
            for g in gs:
                w,z,a=bound_weight(layers,times,n,g);v,zz,aa=bound_weight(out,times,n,g)
                assert (z,a)==(zz,aa) and v>=factor*w
            budget+=1
    print('negative families with exact inverse:',sum(tests.values()),'unique images+marks:',len(seen))
    print('degree/lift counts:',sorted(tests.items()))
    print('gap-four quadratic weight bounds (three sandwich sequences):',budget)
    assert sum(tests.values())==1219 and len(seen)==1183 and budget==16
if __name__=='__main__':main()
