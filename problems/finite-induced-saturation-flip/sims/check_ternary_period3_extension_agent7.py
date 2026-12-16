"""Exact local matrices and sample iterates for the proved extension lemma.

The universal result follows from the manuscript's block identity;
these finite calculations check its constants and displayed bases.
"""
import json
from pathlib import Path

ROOT=Path(__file__).parent
DATA=ROOT.parent/'im-results' if ROOT.name=='sims' else ROOT

def transpose(A):return list(map(list,zip(*A)))
def mul(A,B):return [[sum(x*y for x,y in zip(row,col))%3 for col in zip(*B)] for row in A]
def identity(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def minus(A,B):return [[(x-y)%3 for x,y in zip(a,b)] for a,b in zip(A,B)]
def residual(M):return minus(identity(len(M)),mul(M,transpose(M)))

def symmetric_profile(A):
    A=[row[:] for row in A];rank=0;disc=1
    while A:
        n=len(A)
        i=next((i for i in range(n) if A[i][i]),None)
        if i is not None:
            d=A[i][i];keep=[j for j in range(n) if j!=i]
            A=[[(A[j][k]-A[j][i]*d*A[i][k])%3 for k in keep] for j in keep]
            rank+=1;disc=disc*d%3
        else:
            pair=next(((i,j) for i in range(n) for j in range(i+1,n) if A[i][j]),None)
            if pair is None:break
            i,j=pair;v=A[i][j];keep=[k for k in range(n) if k not in pair]
            A=[[(A[k][l]-v*(A[k][i]*A[j][l]+A[k][j]*A[i][l]))%3 for l in keep] for k in keep]
            rank+=2;disc=disc*2%3
    return rank,disc

def check_support(M,r):
    assert len(M)==2*r and all(len(row)==2*r+1 for row in M)
    for i,row in enumerate(M,1):
        for j,x in enumerate(row):
            assert bool(x)==(j<i if i%2==0 else j>=i)
            assert x in (0,1,2)

def extend(M,N):
    n=len(M[0]);c=[row[-1] for row in M]
    v=[1]*(n-1)+[2]
    top=[row+[x]*6 for row,x in zip(M,c)]
    bottom=[[(row[0]*x)%3 for x in v]+row[1:] for row in N]
    return top+bottom

def main():
    data=json.loads((DATA/'ternary_period3_block_certificate_agent7.json').read_text())
    N,Z,S=data['N'],data['Z'],data['S']
    P=[row[1:] for row in N]
    check_support(N,3)
    assert all(sum(row)%3==0 for row in N)
    assert minus(identity(6),mul(P,transpose(P)))==mul(Z,transpose(Z))==S
    assert symmetric_profile(S)==(3,1)
    assert symmetric_profile(mul(P,transpose(P)))[0]==6
    B1=[[0,1,2],[1,2,0]]
    raw=['011111111','110000000','000122111','112200000',
         '000001122','111221000','000000011','111111110']
    B4=[[int(x) for x in row] for row in raw]
    kernel=[1,2,1,2,1,2,1,2,1]
    assert all(sum(x*y for x,y in zip(row,kernel))%3==0 for row in B4)
    B4=[[(x*y)%3 for x,y in zip(row,kernel)] for row in B4]
    results=[]
    for initial,disc in [(B1,2),(B4,1)]:
        M=initial
        for iteration in range(5):
            r=len(M)//2;n=2*r+1
            check_support(M,r)
            assert r%3==1 and all(sum(row)%3==0 for row in M)
            R=residual(M)
            assert symmetric_profile(R)==(r,disc)
            results.append({'r':r,'residual_rank':r,'full_gram_rank':3*r+1,'discriminant':disc})
            nxt=extend(M,N);Rnext=residual(nxt)
            expected=[[0]*(2*r+6) for _ in range(2*r+6)]
            for i in range(2*r):expected[i][:2*r]=R[i]
            for i in range(6):expected[2*r+i][2*r:]=S[i]
            assert Rnext==expected
            M=nxt
    result={'local_rank':3,'local_discriminant':1,'base_and_iterate_checks':results,
            'universal_argument':'proved block identity and support in manuscript','status':'PASS'}
    (DATA/'ternary_period3_extension_replay_agent7.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))

if __name__=='__main__':main()
