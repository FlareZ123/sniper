"""Exact forbidden-family pressure after varying interior runs in {3,4}."""
from fractions import Fraction
from itertools import product
import json

def mu(w):return Fraction(2,3)**w.count('a')*Fraction(1,3)**w.count('b')
def opp(x):return 'b' if x=='a' else 'a'

def pair_mass(x,y,d):
    # The first word starts at zero; the second starts at d>0.
    overlap=min(len(x)-d,len(y))
    if overlap>0 and x[d:d+overlap]!=y[:overlap]:return Fraction()
    if d>=len(x):return mu(x)*mu(y)
    if d+len(y)<=len(x):return mu(x)
    return mu(x)*mu(y[len(x)-d:])

def family_bound(W,T=10000):
    assert len(set(W))==len(W)
    assert all(x==y or not y.startswith(x) for x in W for y in W)
    ell=max(map(len,W));Z=sum(map(mu,W),Fraction())
    overlap=sum((pair_mass(x,y,d) for d in range(1,ell) for x in W for y in W),Fraction())
    # For every overlapping shift, the pair sum is an upper bound;
    # nonoverlapping pairs have exact probability Z^2.
    D=T*(Z-Fraction(T-1,2)*Z*Z-overlap)/(T+ell-1)
    return D,Z,overlap

def families():
    out=[]
    for x,u,l,r in product('ab','ab',(2,3),(2,3)):
        y=opp(x)
        if x==u:W=[y*2+x*(l+1)+y*t+x*(r+1)+y*2 for t in (3,4)]
        else:W=[y*2+x*(l+1)+y*t+x*s+y*(r+1)+x*2 for t,s in product((3,4),repeat=2)]
        out.append(('spines',W,{'left':y+x*l,'right':u*r+opp(u)}))
    for x,r,z in product('ab',(2,3),'ab'):
        y=opp(x)
        W=[y*2+x*(r+1)+y*t+x*s+y*2+x+z+opp(z) for t,s in product((3,4),repeat=2)]
        out.append(('tag',W,{'left':y+x*r,'tag':y+x,'extension':y+x+z}))
    return out

def run():
    rows=[]
    for kind,W,why in families():
        D,Z,O=family_bound(W)
        rows.append({'kind':kind,'words':W,'mass':str(Z),'overlap_sum':str(O),'bound':str(D),**why})
    delta=min(Fraction(row['bound']) for row in rows)
    assert len(rows)==24 and delta>0 and delta*3**15>31
    return {'families':rows,'minimum_gap':str(delta),'scaled_at_15':str(delta*3**15),
            'scaled_at_14':str(delta*3**14),'first_loss_upper_at_15':31}
if __name__=='__main__':print(json.dumps(run(),indent=2))
