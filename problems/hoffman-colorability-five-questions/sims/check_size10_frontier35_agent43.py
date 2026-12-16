"""Exact degree-profile exclusion of the last noninteger size-ten partitions."""
from itertools import permutations
from math import prod
from collections import Counter
from check_order32_agent43 import S
from check_order33_agent43 import fractional_energy_ok
from check_energy_frontier_agent43 import energy_ok
from order33_weight_profiles_agent43 import get_q_intervals,localwalk,matchq,qprofiles,compatible_profiles

def eval_scaled(p,t):
    v=p[0];scale=S
    for a in p[1:]:v=v*t+a*scale;scale*=S
    return v

def root_interval(p,L,R):
    assert eval_scaled(p,L)<0<eval_scaled(p,R)
    while R-L>1:
        m=(L+R)//2
        v=eval_scaled(p,m)
        if v==0:return m,m
        if v<0:L=m
        else:R=m
    return L,R

def edge_ok(es,ms,L,R,s2,s3):
    pairs=((ms[0],ms[1]),(ms[0],ms[2]),(ms[1],ms[2]))
    if any((e*S)**2>R**2*m1*m2 for e,(m1,m2) in zip(es,pairs)):return False
    if not energy_ok(es,L):return False
    if s3>0 and (min(es)<=s2 or prod(e-s2 for e in es)*R**3<8*s3**3*S**3):return False
    return fractional_energy_ok(es,s2,s3,R)

def main():
    candidates=[((1,-2,-4),32360,32370),((1,-2,-5),34490,34500),
                ((1,-2,-6),36450,36460),((1,-3,-1),33020,33030),
                ((1,-3,-2),35610,35620),((1,-1,-6,-3),31810,31820)]
    tested=0;surv=[]
    for p,l0,r0 in candidates:
        L,R=root_interval(p,l0,r0);d=len(p)-1
        s1=-p[1];s2=s1*s1-2*p[2];s3=s1*s2-p[2]*s1-3*(p[3] if d>=3 else 0)
        K=R**3//(4*S**3)
        if 2*s3>(10-d)*K:continue
        if 2*L**3>9*K*S**3:continue
        for partition in [(10,12,12),(10,12,13)]:
            for ms in sorted(set(permutations(partition))):
                if ms[1]>ms[2]:continue
                if 9*L>sum(ms)*S:continue
                tested+=1;ints=get_q_intervals(ms,L,R)
                qstarts=sorted({l for _,_,ql,qr in ints for l in range(ql//100*100,qr+1,100)})
                for l in qstarts:
                    r=l+100
                    if not any(localwalk(ms,a,b,L,R,r) for a,b,_,_ in ints):continue
                    sol,ps=matchq(ms,L,R,l,r)
                    for es in sol:
                        if not edge_ok(es,ms,L,R,s2,s3):continue
                        for pp in compatible_profiles(ps,es,L,R,l,r,ms):
                            sig=tuple(tuple(sorted(Counter((a,b) for a,b,_,_ in row).items())) for row in pp)
                            surv.append((p,ms,es,sig))
                    qprofiles.cache_clear()
                print(p,ms,'done',flush=True)
    assert not surv,surv
    print('PASS:',tested,'ordered spectral/partition cases; no size-ten survivor.')

if __name__=='__main__':main()
