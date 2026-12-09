import itertools, random
import sympy as s

def row(r,rng):
    z=[s.Rational(rng.randint(-5,5),rng.randint(1,5)) for _ in range(r-1)]
    a=sum(x*x for x in z)
    return s.Matrix([2*x/(1+a) for x in z]+[(1-a)/(1+a)])

def psd(M):
    assert M==M.T
    return all(M.extract(I,I).det()>=0 for k in range(1,M.rows+1) for I in itertools.combinations(range(M.rows),k))

rng=random.Random(151204)
cases=pairs=square=parallel=0
for r in (2,3,4):
  for m in range(r,r+4):
    for t in range(8):
      U=[row(r,rng) for _ in range(m)]
      if m>r and t%2==0: U[-1]=(-1 if t%4==0 else 1)*U[0]
      S=sum((u*u.T for u in U),s.zeros(r))
      if S.det()==0: continue
      R=S.inv(); total=s.zeros(r); M=m*(m-1)
      for i,j in itertools.permutations(range(m),2):
        u,v=U[i],U[j];c=(u.T*v)[0];B=u*v.T+v*u.T
        V=R+c*R*B*R
        if abs(c)==1:
          Rp=R;parallel+=1
        else:
          D=(c*c*(u*u.T+v*v.T)-c*B)/(1-c*c)
          Rp=(S+D).inv()
        assert psd(V-Rp)
        if m==r: assert V==Rp;square+=1
        total+=Rp;pairs+=1
      assert psd(s.Rational(M-2,M)*R+s.Rational(2,M)*s.eye(r)-total/M)
      if m==r: assert total/M==s.Rational(M-2,M)*R+s.Rational(2,M)*s.eye(r)
      cases+=1
print(f'PASS {cases} full-rank rational frames, {pairs} ordered-pair inequalities, {square} exact square equalities, {parallel} parallel skips')
