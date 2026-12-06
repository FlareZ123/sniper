"""Exact sharper turning envelopes + all-n composition certificate; stdlib only."""
from fractions import Fraction as F
from math import gcd,isqrt,factorial
from jacobi_composition_agent49 import certify as previous,old,ceildiv,ceilroot2,ceilroot3,expupper,Q

# Analytic constants (strict inequalities, rational after squaring/powering).
assert (F(17,10)*F(8,5))**2 < 8
assert (F(3,2)*F(17,10))**6*F(32,9) < F(9,8)**6*512
# Bessel phase at remaining action 3/4 is in final negative-derivative quadrant.
assert F(3,4)<F(157,50)/4
assert 5*F(1,6)>F(3,4)

ratios={}
def getratio(N):
    if N not in ratios:
        ratio=[[0]*(N+1) for _ in range(N+1)]
        for r in range(1,N+1):
            for n in range(r+1,N+1):
                ratio[r][n]=ceilroot2(Q*Q*n**3,r**3)
        ratios[N]=ratio
    return ratios[N]

def certify(a,c,N):
    assert c>=2
    root={216:6,512:8,1000:10}[N]
    assert root**3==N
    M=a*c*(a*a-c*c);D=F(51,35)
    # (3/2)^3 *2/M = 27/(4M); (9/8)^3*2/M = 729/(256M)
    At=F(ceilroot3(729*Q**3,256*M),Q)
    w=[0]+[min(ceildiv(2*Q,(a+c)*r),ceilroot3(27*Q**3,4*M*r**4) if r<5 else ceilroot3(729*Q**3,256*M*r**4)) for r in range(1,N+1)]
    S=F(sum(w),Q)+3*At/root
    if S>=14:return False,None,None
    X=expupper(S)
    moment=F(sum(r*w[r] for r in range(1,5)),Q*N)+F(3,2)*At/root
    tail=D*(X-1+moment*X*(S*S+5*S+4))
    if tail>=1:return False,None,tail
    ratio=getratio(N)
    f=[0]*(N+1);f[0]=Q
    err=[0]*(N+1)
    for r in range(1,N+1):
        q=[0]*(N+1);v=Q
        for k in range(1,N//r+1):
            if k>1:v=ceildiv(v*w[r],Q*k)
            offset=k*r
            for i in range(N+1-offset):
                if f[i]:q[offset+i]+=ceildiv(v*f[i],Q)
        for n in range(r+1,N+1):
            if q[n]:err[n]+=ceildiv(ratio[r][n]*q[n],Q)
        for n in range(r,N+1):
            if q[n]:f[n]+=ceildiv(w[r]*q[n],Q)
    finite=D*F(max(err[5:]),Q)
    return finite<1,finite,tail

if __name__=='__main__':
    initial=[(a,c) for c in range(1,30) for a in range(c+1,45) if gcd(a,c)==1 and not old(a,c) and not previous(a,c)[0]]
    assert len(initial)==75
    # c=1 handled independently by the ordinary valley bijection and integer slope.
    integer=[p for p in initial if p[1]==1]
    assert len(integer)==21
    left=[];counts={216:0,512:0,1000:0};worst=F(0)
    for a,c in initial:
        if c==1:continue
        for N in counts:
            ok,finite,tail=certify(a,c,N)
            if ok:
                counts[N]+=1;worst=max(worst,finite,tail);break
        else:left.append((a,c))
    assert counts=={216:29,512:3,1000:1}
    assert len(left)==21
    assert worst<F(994,1000)
    print('Integer slopes:',len(integer),'new analytic pairs by N:',counts,'remaining:',len(left),'worst < .994')
    print('Remaining:',left)
