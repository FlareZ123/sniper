#!/usr/bin/env python3
"""Independent exact-integer replay of selected J=14 local certificates.

This verifies finite arithmetic domains only; it does not certify geometric
incidence reductions, inherited catalogs, or the full original theorem.
"""
EXCLUDED = {
(8,0,7,0,0,0),(0,8,0,2,1,0),(0,6,0,3,1,0),(0,4,0,4,1,0),
(1,3,0,3,2,0),(1,1,0,4,2,0),(2,0,0,2,3,0),(0,3,0,2,3,0),
(1,1,1,2,3,0),(2,0,0,3,3,0),(0,1,0,3,3,0),(1,2,0,1,4,0),
(2,0,1,1,4,0),(0,1,1,1,4,0),(1,0,0,2,4,0),(1,0,1,0,5,0),
(0,0,0,1,5,0),(0,3,0,3,1,1),(1,2,0,2,2,1),(0,1,1,2,2,1),
(1,0,0,3,2,1),(2,0,2,0,3,1),(0,1,2,0,3,1),(0,2,0,1,3,1),
(1,0,1,1,3,1),(0,0,0,2,3,1),(1,1,0,0,4,1),(0,0,1,0,4,1),
(0,2,0,2,1,2),(0,0,0,3,1,2),(0,2,1,0,2,2),(1,0,2,0,2,2),
(0,0,1,1,2,2),(0,1,0,0,3,2),(0,1,3,0,0,3),(0,0,2,0,1,3),
(0,1,0,1,1,3),(0,0,0,0,1,4),
}

def c2(n):
    return n*(n-1)//2

def six_cut(t,p):
    a,b,c,d,e,f=p
    return (-15+100*(a+b+c-d-e-f)+61*c2(a)+c2(b)+92*c2(c)+75*c2(d)+6*c2(e)+37*c2(f)
      +18*a*b-100*a*c+4*a*d-14*a*e+100*a*f-14*b*c-24*b*d+10*b*e+37*b*f
      +100*c*d-7*c*e-100*c*f-67*d*e+13*d*f-60*e*f
      +(-100 if t==1 else 100)+t*(12*a-44*b+46*c+100*(d+e+f)))

def six_profiles(t):
    T=12+17*t
    out=[]
    for f in range(min(18,T//6)+1):
      for e in range(min(18-f,(T-6*f)//5)+1):
       for d in range(min(18-f-e,(T-6*f-5*e)//4)+1):
        for c in range(min(18-f-e-d,(T-6*f-5*e-4*d)//3)+1):
         for b in range(min(18-f-e-d-c,(T-6*f-5*e-4*d-3*c)//2)+1):
          a=T-6*f-5*e-4*d-3*c-2*b
          p=(a,b,c,d,e,f)
          if sum(p)>18 or a+b+c+d+e==0: continue
          if t==0 and sum(p)<3: continue
          if t==1 and p in EXCLUDED: continue
          out.append(p)
    return out

def marked_cut(t,p):
    a,c,e,f=p
    return (3+20*a-25*c-5*e+8*f+5*c2(a)+80*c2(c)+4*c2(e)
      -11*a*c-5*a*e-10*c*f-(19 if t==0 else 0)-t*a+5*t*e+f*f)

def marked_profiles(t):
    T=12+17*t
    cap=(1,2,7)[t]
    out=[]
    for f in range(cap+1):
      for e in range(19-f):
       for c in range(19-e-f):
        a=T-3*c-5*e-6*f
        p=(a,c,e,f)
        if a<0 or sum(p)>18 or a+c+e==0: continue
        if t==0 and sum(p)<3: continue
        out.append(p)
    return out

def pats(total, cap=18, k=6):
    if total < 0 or cap < 0: return
    if k == 1:
        if total <= cap: yield (total,)
        return
    for n in range(min(total//k, cap)+1):
        for h in pats(total-n*k, cap-n, k-1): yield h+(n,)

def features(p):
    from itertools import combinations
    return (1,*p,*(c2(x) for x in p),*(p[i]*p[j] for i,j in combinations(range(6),2)))

NEW=[-15,100,100,100,-100,-100,-100,61,1,92,75,6,37,18,-100,4,-14,100,-14,-24,10,37,100,-7,-100,-67,13,-60,100,-100,100,12,-44,46,100,100,100]

def scalar_checks():
    assert 324*19 <= 174*(19+17) and 324*20 > 174*(20+17)
    assert 948-187*9+17*14 == -497
    assert -27*19 <= -497
    assert 174-171 <= 3 and 58 > 3*2
    assert 5*18 > 948-187*6+17*14
    assert 301 > 251
    assert 5*34 <= 608-17*25 and 5*34 > 608-17*26
    assert 14+24 <= 38 and 38-6 == 32

def main(catalog_path="lacunary.out"):
    scalar_checks()
    unit={tuple(map(int,line.split()[1:7])) for line in open(catalog_path) if line.startswith("P ")}
    assert len(unit)==367 and unit.isdisjoint(EXCLUDED)
    assert all(sum((i+1)*x for i,x in enumerate(p))==29 and sum(p)<=18 and sum(p[:5])>0 and local_cut(1,p)<0 for p in EXCLUDED)
    assert all(local_cut(1,p)>=0 for p in unit)
    bad=set()
    for t in range(3):
        for p in pats(12+17*t):
            if (t==0 and sum(p)<3) or not sum(p[:5]): continue
            col=features(p)+(tuple(int(t==j) for j in range(3)))+tuple(t*x for x in p)
            if sum(x*y for x,y in zip(NEW,col))<0:
                assert t==1 and p not in unit and sum(p)<18
                bad.add(p)
    assert bad==EXCLUDED,(len(bad),len(EXCLUDED),bad^EXCLUDED)
    assert len(EXCLUDED)==38
    six_counts=[]
    for t in range(3):
        ps=six_profiles(t)
        assert len(ps)==len(set(ps))
        bad=[p for p in ps if six_cut(t,p)<0]
        assert not bad,(t,bad[:5])
        six_counts.append(len(ps))
    assert six_counts==[57,906,3066],six_counts
    marked_counts=[]
    for t in range(3):
        ps=marked_profiles(t)
        assert len(ps)==len(set(ps))
        bad=[p for p in ps if marked_cut(t,p)<0]
        assert not bad,(t,bad[:5])
        marked_counts.append(len(ps))
    assert marked_counts==[13,60,134],marked_counts
    H=(20,0,14,0,22,13)
    rhs=(3*307+20*(18*H[0])-25*(18*H[2])-5*(18*H[4])+8*(18*H[5])
      +5*c2(H[0])+80*c2(H[2])+4*c2(H[4])-11*H[0]*H[2]-5*H[0]*H[4]
      -10*H[2]*H[5]-19*267-3*20+5*7*22+(13*13+17*13))
    assert rhs==-206,rhs
    print("PASS regenerated 367-profile Frobenius catalog; exact 38-profile negative set matches Lean exclusions")
    print("PASS scalar e=9/e<=5/e=5/e=2 inequalities")
    print("PASS six-type local separator; profile counts:",six_counts,"excluded:",len(EXCLUDED))
    print("PASS marked local separator; profile counts:",marked_counts,"aggregate RHS:",rhs)
    print("LIMIT: geometry, inherited catalogs, and source-scope reductions are not checked")

if __name__=="__main__":
    main()
