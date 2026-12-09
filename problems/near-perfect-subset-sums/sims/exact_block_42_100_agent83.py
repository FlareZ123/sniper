#!/usr/bin/env python3
"""Exact r=42..100 noncentral exclusion driver."""
from exact_block_arithmetic_agent83 import *
from exact_block_mixed_agent83 import *
from prime_quotient_digit_lift_agent52 import digit_lift,moment_initial,canonical

RESIDUAL=[(43,2520),(47,1716),(58,638),(66,715),(72,3150),(81,351),(81,4851),(81,5075),(82,5075),(83,5075),(90,1375),(97,485)]

def main(exe):
    a=sieve(); b=[]
    for r,m,roots in a:
        if not balanced(m,r,roots):b.append((r,m,roots))
    assert len(b)==98,len(b)
    print('balanced short mixed',len(a)-len(b),'remain',len(b),flush=True)
    profiles=c3_profiles(exe,[(r,m) for r,m,_ in b if comb(m,r)%3==0]);res=[];cnt=[0]*3
    for r,m,roots in b:
        s=profiles.get((r,m));done=False
        if s==[]:cnt[0]+=1;done=True
        elif s==[(m//3,)*3] and balanced(m,r,roots,(3,)):cnt[1]+=1;done=True
        elif s==[(m//3,m//3,m//3+1)] and m%3==1 and r%3==2 and any(extra(m,r,3,p,True) for p in reversed(large_primes(m,r))):cnt[2]+=1;done=True
        if not done:res.append((r,m))
    assert cnt==[32,47,7] and res==RESIDUAL,(cnt,res)
    print('after C3/mixed',cnt,res,flush=True)
    finish(exe,res)

# Three repeated-exception whole-fibre applications of Agent14's theorem.
RANK_ROWS=[
(43,2520,839,3,[2503,1259,1249,829,827,503,499,419,359,313,311,277,251,229,227,193,191,179,167,157,139,131,113,109,89,83]),
(47,1716,857,2,[1709,1699,1697,1693,853,839,571,569,563,557,421,419,337,283,281,241,239,211]),
(97,485,241,3,[479,467,463,461,457,449,443,439,431,421,419,409,401,397,389,239,233,229,227,223,211])]

def rank_cases(exe):
    inputs=[];expect=[]
    for r,m,p,j,qs in RANK_ROWS:
        c,j0=divmod(m,p);assert j==j0 and p in large_primes(m,r) and c+j<p
        assert j==1 or 2*j*m<p*(p-j)
        assert first(r,m,p,1,j+1,p-2)==p-1
        assert 2**j*c<=r and 2*r!=p+j and p>comb(2**(j+1),2)+j*2**(j+1)
        assert len(set(qs))==len(qs) and all(q in P and q!=p for q in qs)
        N=comb(m,r)//p;bad=N
        for q in qs:
            v=aug(m,r,q)[1];assert v and bad%(q**v)==0;bad//=q**v
        for e in [[0]*j]+([[0,0,1]] if j==3 else []):
            h=len(set(e));assert comb(p-h,r//c)>p*bad
            inputs.append(' '.join(map(str,[p,r,j,*e,*qs,0])))
            expect.extend((p,r,q,p-h-1) for q in qs)
        print('whole-fibre count',r,m,p,c,j,'bad order',bad,flush=True)
    rows=subprocess.run([exe,'rank'],input='\n'.join(inputs)+'\n',capture_output=True,text=True,check=True).stdout.splitlines()
    assert [tuple(map(int,z.split())) for z in rows]==expect
    print('rank certificates',len(rows),flush=True)
    return {(r,m) for r,m,*_ in RANK_ROWS}

def small_lams(m,r,q):
    return [sum((-1)**(a-1)*lucas(m,r-a,q)*pow(a,k-1,q) for a in range(1,r+1))%q for k in range(1,q)]

def near_one(m,r,q,resonance=None):
    """Centered one-extra residue necessity; optional isolated resonance > (q-1)/2."""
    assert q in P and m%q==1 and r%q>=2 and aug(m,r,q)[1]==1
    lam=small_lams(m,r,q);zeros=[k for k,u in enumerate(lam,1) if not u]
    assert zeros==([1] if resonance is None else [1,resonance]),zeros
    b=m//q
    if resonance is None:
        return {canonical(tuple([(b+1)%q]+[b%q]*(q-1)))}
    assert 2*resonance>q-1
    return {canonical(tuple([(b+1)%q]+[(b-a*pow(x,-resonance,q))%q for x in range(1,q)])) for a in range(q)}

def finish(exe,res):
    closed=rank_cases(exe)
    for r,m,stats0 in [(81,351,[1,1,1,0]),(81,4851,[1,1,1,1,0]),(90,1375,[16,0])]:
        sol,stats=digit_lift(m,r,5,verbose=False,initial=moment_initial(m,r,5))
        assert not sol and stats==stats0,(r,m,stats,sol)
        closed.add((r,m));print('no C5',r,m,stats,flush=True)
    rows=[(58,638,7,617,None,[3,10,1,0],False),(66,715,17,701,None,[1,1,0],True),
          (72,3150,67,3137,None,[1,0],True),(81,5075,59,5059,30,[3,1,0],False),
          (82,5075,43,5059,None,[1,1,0],True),(83,5075,43,5059,None,[1,1,0],True)]
    for r,m,q,p,k,stats0,full in rows:
        init=moment_initial(m,r,q) if q==7 else near_one(m,r,q,k)
        sol,stats=digit_lift(m,r,q,verbose=False,initial=init)
        assert sol=={tuple([m//q]*(q-1)+[m//q+1])} and stats==stats0,(r,m,q,stats,sol)
        assert extra(m,r,q,p,full),(r,m,q,p)
        closed.add((r,m));print('one-extra',r,m,q,p,'stats',stats,'full' if full else 'cycle',flush=True)
    assert closed==set(res),(closed,set(res))
    print('PASS: all noncentral m, effective radii 42..100 excluded',flush=True)

if __name__=='__main__':
    with TemporaryDirectory() as d:
        exe=str(Path(d)/'check')
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_suffix('.cpp')),'-o',exe],check=True)
        main(exe)
