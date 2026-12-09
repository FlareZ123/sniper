"""Independent exact HK certificate: solve scheduled affine map, then ignore it and simulate all individuals."""
from fractions import Fraction as F
from math import lcm
from itertools import combinations

NB = {
    'A': ((1,-1,2,3),(1,2,3),(1,2,3,4),(4,),(5,)),
    'B': ((1,-1,2,-2,3),(1,2,3),(1,2,3,4),(4,),(5,)),
    'C': ((1,-1,2,-2,3),(2,3),(1,2,3,4),(4,),(5,)),
    'E': ((1,-1,2,3),(2,3),(1,2,3,4),(4,),(5,)),
}

def solve(weights, word, extra, anchors):
    """The signed schedule acts on each coordinate independently."""
    dim=len(anchors[0]); n=len(weights)
    def step(v, t):
        rows=list(NB[word[t]][:n]);
        if t in extra: rows[2]+=(5,)
        return tuple(sum(F(weights[abs(j)-1]) * (v[abs(j)-1] if j>0 else -v[abs(j)-1]) for j in row)/sum(weights[abs(j)-1] for j in row) for row in rows)
    def period(v):
        for t in range(len(word)): v=step(v,t)
        return v
    cols=[period(tuple(F(i==j) for i in range(n))) for j in range(n)]
    axes=[]
    for k in range(dim):
        anc=tuple(x[k] for x in anchors)
        aug=[[F(i==j)-cols[j][i] for j in range(3)]+[sum(cols[j][i]*anc[j-3] for j in range(3,n))] for i in range(3)]
        for j in range(3):
            i=next(i for i in range(j,3) if aug[i][j]); aug[i],aug[j]=aug[j],aug[i]
            z=aug[j][j]; aug[j]=[x/z for x in aug[j]]
            for i in range(3):
                if i!=j:
                    z=aug[i][j]; aug[i]=[x-z*y for x,y in zip(aug[i],aug[j])]
        v=tuple(row[-1] for row in aug)+anc
        assert period(v)==v
        axes.append(v)
    return tuple(zip(*axes))

def certify(weights, positions, r, R, period, require_area=False):
    # Full list of individual agents. All distances checked directly, no assumed masks.
    dim=len(positions[0]); pts=[]; radii=[]
    for j,w in enumerate(weights):
        for s in (1,-1):
            pts.extend([tuple(s*x for x in positions[j])]*w)
            radii.extend([R if j in (0,2) else r]*w)
    start=tuple(pts); N=len(pts); states=[]; seen=set(); lo=[None,None]; hi=[F(0),F(0)]
    comparisons=0
    for t in range(period):
        state=tuple(pts); assert state not in seen; seen.add(state); states.append(state)
        D=lcm(*(x.denominator for p in pts for x in p)); P=[tuple(int(x*D) for x in p) for p in pts]
        limits=[(D*r.numerator)**2,(D*R.numerator)**2]; mult=[r.denominator**2,R.denominator**2]
        nxt=[]; mini=[None,None]; maxi=[0,0]
        for i,p in enumerate(P):
            c=int(radii[i]==R); count=0; sums=[0]*dim
            for j,q in enumerate(P):
                d=sum((a-b)**2 for a,b in zip(p,q)); d0=d*mult[c]; lim=limits[c]
                assert d0!=lim; comparisons+=1
                if d0<lim:
                    count+=1
                    for k in range(dim): sums[k]+=q[k]
                    maxi[c]=max(maxi[c],d)
                else:
                    if mini[c] is None or d<mini[c]: mini[c]=d
            assert count>0
            nxt.append(tuple(F(x,D*count) for x in sums))
        for c in range(2):
            hi[c]=max(hi[c],F(maxi[c],D*D)); z=F(mini[c],D*D)
            lo[c]=z if lo[c] is None else min(lo[c],z)
        pts=nxt
    assert tuple(pts)==start
    for c,rho in enumerate((r,R)): assert hi[c]<rho*rho<lo[c]
    print('PASS',N,'agents',period,'distinct phases',comparisons,'individual directed comparisons')
    print('squared max trust and min nontrust',[(float(a),float(b)) for a,b in zip(hi,lo)])
    if require_area:
        i=2*(weights[0]+weights[1]) # first +h individual
        x=states[0][i]; area=None
        for s,t in combinations(range(1,period),2):
            y,z=states[s][i],states[t][i]
            det=(y[0]-x[0])*(z[1]-x[1])-(y[1]-x[1])*(z[0]-x[0])
            if det:
                area=(s,t,det); break
        assert area is not None
        print('noncollinearity',area[0],area[1],float(area[2]),'exact nonzero',area[2]!=0)
        return states,hi,lo,area
    return states,hi,lo,None

CASES=[
    ('Agent33 original 126',(14,21,9,19),'A'*9+'B'+'C'*5+'E'+'A'*5,set(),((F(1),),),F(1,4),F(137,250)),
    ('Agent65 alternate 18',(2,3,1,3),'A'*6+'B'+'C'*6+'E',set(),((F(1),),),F(27,100),F(14,25)),
    ('Agent33 scalar 18',(2,3,1,3),'A'*7+'B'+'C'*5+'E',set(),((F(1),),),F(13,50),F(8,15)),
    ('Agent33 plane 254',(28,42,14,42,1),'A'*7+'B'+'C'*5+'E',{1,2,3},((F(1),F(0)),(F(41,40),F(3,10))),F(13,50),F(8,15)),
    ('Agent65 plane 38',(4,6,2,6,1),'A'*7+'B'+'C'*6+'E',{1,2,3,4},((F(1),F(0)),(F(28,25),F(1,4))),F(27,100),F(14,25)),
]

def main():
    import sys
    for name,w,word,mask,anc,r,R in CASES:
        if len(sys.argv)>1 and sys.argv[1] not in name: continue
        print(name,flush=True)
        pts=solve(w,word,mask,anc)
        D=lcm(*(x.denominator for p in pts for x in p)); numerators=[tuple(int(x*D) for x in p) for p in pts]
        print('D =',D,'numerators =',numerators,flush=True)
        certify(w,pts,r,R,len(word),len(anc[0])==2)
if __name__=='__main__': main()
