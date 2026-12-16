"""Independent complete small-degree certificate, integer row weights only."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from collections import defaultdict

def rad(x,y):
    a,s=x;b,t=y
    return 2*(a*a+b*b)+4-F(16*a*a*b*b,b*s+a*t)

def ge(A,B,R):
    # A+B sqrt(R) >= 0, R>0, B>=0.
    assert B>=0 and R>0
    return A>=0 or B*B*R>=A*A

def run(D):
    R0=F(max((D-1)**2,2*D*D-7*D+4)); R1=F(min((2*D-2)**2,400))
    types=[(a,s) for a in range(1,D+1) for s in range(a,a*D+1)]
    # Enumerate rows independently of any edge-pruning loop. Each row
    # already obeys exact degree and sum, and enters at its largest radicand.
    allrows=[]; events={R0}
    for i,(a,s) in enumerate(types):
        js=[j for j,(b,t) in enumerate(types) if a+b-1<=s<=b+(a-1)*D and a+b-1<=t<=a+(b-1)*D and rad(types[i],types[j])<=R1]
        # Include every individual compatible edge event, even if it is not a row event.
        events.update(max(R0,rad(types[i],types[j])) for j in js)
        for row in combinations_with_replacement(js,a):
            if sum(types[j][0] for j in row)!=s:continue
            threshold=max([R0]+[rad(types[i],types[j]) for j in row])
            allrows.append((threshold,i,row))
    total_rows=0;feasible_events=0;maxw=0;nontrivial=0; certs=[]
    for R in sorted(events):
        rows=[(i,r) for t,i,r in allrows if t<=R]
        # A real vertex's row survives: every actual adjacent vertex has a
        # reverse-compatible row containing the first vertex's type.
        feasible_events+=1;total_rows+=len(rows)
        grouped=defaultdict(list)
        for i,r in rows:grouped[i].append(r)
        w=[1]*len(types)
        # Search is not proof; a separate exhaustive postcondition is proof.
        for step in range(100000):
            changed=False
            for i,rs in grouped.items():
                a=types[i][0];target=max(sum(w[j] for j in r) for r in rs)
                # Find the least positive integer weight satisfying current rows.
                while not ge((2-a)*w[i]-target,w[i],R):
                    w[i]+=1;changed=True
                    assert w[i]<=10000,(D,R,types[i],step)
            if not changed:break
        else:raise AssertionError((D,R,'no convergence'))
        assert min(w)>0
        assert all(ge((2-types[i][0])*w[i]-sum(w[j] for j in r),w[i],R) for i,r in rows)
        maxw=max(maxw,max(w));nontrivial+=max(w)>1
        assert max(w)<=32
        code=sum((wi-1)*32**(a*(D*D+1)+s) for (a,s),wi in zip(types,w))
        certs.append((R.numerator,R.denominator,code))
    print(D,len(events),len(allrows),feasible_events,total_rows,maxw,nontrivial,'PASS',flush=True)
    return certs
if __name__=='__main__':
    with open("smallCerts.lean.inc","w") as f:
        for D in (2,3,4):
            c=run(D)
            f.write(f"def certs{D} : List Cert := [\n"+",\n".join(f"  ⟨{p}, {q}, {w}⟩" for p,q,w in c)+"\n]\n\n")
