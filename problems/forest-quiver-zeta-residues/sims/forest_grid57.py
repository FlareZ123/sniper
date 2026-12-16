"""Equal-grid private exterior arms: exact first-gap classification.
Uses forest_multi57.py (same directory) for independent parity transfer.
"""
from forest_multi57 import first_gap, partitions, exact_field
from random import Random
from fractions import Fraction

def first_gap_private(S,a,b,d,theta,m,longA,A):
    """For P=D, two private transit arms, one with m-1 equal steps,
    other with one step. Common arm direct. Analytic prediction."""
    D=a+b;h=b+d;delta=m*theta
    assert sum(A)==D and m>=3 and 3*delta==2*S
    if len(A)>1:return A[0]
    if longA:
        return min(h,delta) if h!=delta else delta+theta
    e2=D+3*theta
    if e2==delta:
        rho=delta+theta
        return min(h,rho) if h!=rho else delta+2*theta
    rho=min(delta,e2)
    if h!=rho:return min(h,rho)
    if rho==delta:
        if e2!=delta+theta:return min(e2,delta+theta)
        return delta+3*theta
    # h=D+3theta<delta. First two coefficients of e2 are 1, next two 0.
    if delta<=h+theta:return delta
    if delta<h+2*theta:return delta
    if delta==h+2*theta:return h+3*theta
    return h+2*theta

def diagnostic(seed=571213):
    rng=Random(seed);nf=0;ng=0;special=0;gapmax=Fraction(0);cases={}
    # Scale choices keep theta integral; theta=2,4,6 ensures S integer.
    for m in range(3,31):
      for theta in (2,4):
       S=3*m*theta//2;M=5*S
       # all leaf pairs for smaller S; sampled for larger S.
       pairs=[(a,b) for a in range(1,S-1) for b in range(1,S-a)]
       if len(pairs)>70:pairs=rng.sample(pairs,70)
       for a,b in pairs:
        d=S-a-b;D=a+b
        for longA in (False,True):
         rA=m-1 if longA else 1;rB=1 if longA else m-1
         OA=tuple(a+i*theta for i in range(rA+1));OB=tuple(b+i*theta for i in range(rB+1));OC=(d,)
         if D<=OA[-1]:continue
         # singleton tie plus sample of long tied partitions
         As=[(D,)]
         loA=OA[-1]+1
         if 2*loA<D:
          for u in {loA,(D-1)//2,rng.randint(loA,(D-1)//2)}:
           As.append((u,D-u))
         if D<=50:
          more=partitions(D,loA)
          if len(more)>1:As += rng.sample(list(more),min(3,len(more)))
         As=list(set(As))
         for A in As:
          pred=first_gap_private(S,a,b,d,theta,m,longA,A)
          assert 0<pred<=S,(S,a,b,d,m,theta,longA,A,pred)
          lim=M-max(A)-d-1;lo=OB[-1]+1
          if lo>lim:continue
          for Bmax in {lo,lim,D+pred}:
           if Bmax<lo or Bmax>lim:continue
           B=(Bmax,)
           got=first_gap(M,OA,OB,OC,A,B,S)
           assert got==pred,(S,a,b,d,m,theta,longA,A,B,pred,got)
           ng+=1;gapmax=max(gapmax,Fraction(got,S))
          key=(longA,len(A)>1, h_case(b+d,D,theta,m))
          cases[key]=cases.get(key,0)+1
          if len(A)==1 and b+d in (m*theta,D+3*theta,m*theta+theta):special+=1
    print('PASS private-grid first gaps',ng,'special',special,'max r/S',gapmax,'cases',len(cases))

def h_case(h,D,theta,m):
    if h==m*theta:return 'delta'
    if h==D+3*theta:return 'e2'
    if h==(m+1)*theta:return 'delta+theta'
    return 'ordinary'



def first_gap_grid(S,a,b,d,theta,m,lengths,A):
    """All six placements of long m-1, short 1, direct 0 exterior arms."""
    rA,rB,rC=lengths;D=a+b;h=b+d;delta=m*theta
    assert sorted(lengths)==[0,1,m-1]
    if rC==0:return first_gap_private(S,a,b,d,theta,m,rA==m-1,A)
    if rB==0:return theta
    assert rA==0
    if len(A)==1:
        if h!=theta:return min(h,theta)
        if rB==1:return 2*theta
        return ({2:3,3:4,4:7}.get(rB,5))*theta
    s=A[0]
    if s!=theta:return min(s,theta)
    if rB==m-1:
        if A[1]!=delta:return min(A[1],delta)
        assert A==(theta,delta)
        if D!=h:return min(D,h)
        assert m==3 and 2*a==theta and 2*b==7*theta and 2*d==theta
        return 7*theta
    assert rB==1
    target=2*theta
    for s in A[1:]:
        if s!=target:
            r=min(s,target);assert r<D and r<h
            return r
        target*=2
    assert D==target-theta
    if D!=h:return min(D,h)
    return D+theta

def diagnostic_all(seed=571214):
    rng=Random(seed);ng=0;ties=0;special=0;maxg=Fraction(0);maxinner=Fraction(0)
    from itertools import permutations
    for m in range(3,24):
     for theta in (2,4):
      S=3*m*theta//2;M=5*S
      pairs=[(a,b) for a in range(1,S-1) for b in range(1,S-a)]
      if len(pairs)>35:pairs=rng.sample(pairs,35)
      # Target all exceptional singleton h=theta and long A s=theta cases.
      pairs.extend((S-theta,b) for b in range(1,theta))
      if m==3:pairs.append((theta//2,7*theta//2))
      for a,b in set(pairs):
       d=S-a-b;D=a+b;h=b+d
       for lens in permutations((0,1,m-1)):
        OA,OB,OC=[tuple(z+i*theta for i in range(r+1)) for z,r in zip((a,b,d),lens)]
        if D<=OA[-1]:continue
        loA=OA[-1]+1;As=[(D,)]
        if 2*loA<D:
         for u in {loA,(D-1)//2,rng.randint(loA,(D-1)//2)}:
          As.append((u,D-u))
        if lens[0]==0 and a<theta and D>2*theta:
         if D-theta>theta:As.append((theta,D-theta))
         seq=[];remaining=D;t=theta
         while remaining>=t:
          seq.append(t);remaining-=t;t*=2
         if remaining==0:As.append(tuple(seq))
         elif remaining>seq[-1]:As.append(tuple(seq+[remaining]))
        if D<=40:
         more=partitions(D,loA)
         if len(more)>1:As+=rng.sample(list(more),min(3,len(more)))
        for A in set(As):
         assert sum(A)==D and A[0]>OA[-1] and all(x<y for x,y in zip(A,A[1:]))
         pred=first_gap_grid(S,a,b,d,theta,m,lens,A)
         assert 0<pred<M
         lim=M-max(A)-OC[-1]-1;lo=OB[-1]+1
         if lo>lim:continue
         for Bmax in {lo,lim,D+pred}:
          if Bmax<lo or Bmax>lim:continue
          B=(Bmax,)
          got=first_gap(M,OA,OB,OC,A,B,pred)
          assert got==pred,(S,a,b,d,m,theta,lens,A,B,pred,got)
          ng+=1;maxg=max(maxg,Fraction(pred,S))
         # Test all possible B lengths/large sums by samples, including extrema.
         Q=D+pred
         if Q<=D:continue
         # B partitions at fixed Q, but limit huge combinatorial cases.
         Bs=[]
         if lo<=Q<=lim:Bs.append((Q,))
         if Q<=50:Bs+=list(partitions(Q,lo))[:12]
         else:
          for u in {lo,(Q-1)//2,rng.randint(lo,max(lo,(Q-1)//2))}:
           if u<Q-u<=lim:Bs.append((u,Q-u))
         for B in set(Bs):
          if max(B)>lim:continue
          got=first_gap(M,OA,OB,OC,A,B,pred);assert got==pred
          ties+=1;k=len(B)
          # isolated 5-charge (inward transit cut spans only)
          W=sum(v-A[0] for v in A)+sum(v-B[0] for v in B)
          if k==1:
           assert W<S;bound=Fraction(4,5)+Fraction(3*W,16*S)
          elif max(B)<S:
           bound=Fraction(3,5)+Fraction(3*W,16*S)
          else:
           assert W<S,(S,a,b,d,m,theta,lens,A,B,pred,W)
           bound=Fraction(4,5)+Fraction(3*W,16*S);special+=1
          assert bound<1,(S,a,b,d,m,theta,lens,A,B,pred,W,bound)
          maxinner=max(maxinner,bound)
    print('PASS all six grid placements',ng,'forced ties',ties,'special coarse charges',special,'max r/S',maxg,'max upper bound',maxinner)

if __name__=='__main__':diagnostic_all()
