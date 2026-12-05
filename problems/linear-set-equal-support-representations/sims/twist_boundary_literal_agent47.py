"""Literal centered supports and trace-orthogonal complement check for n=6."""
from rank5_deep_holes_agent47 import field
from norm_twist_semilinear_agent47 import twist_pairs,Pg

def least_rotation(a):
    n=len(a);s=a+a;i=0;j=1;k=0
    while i<n and j<n and k<n:
        if s[i+k]==s[j+k]:k+=1;continue
        if s[i+k]>s[j+k]:i=i+k+1;i+=i==j
        else:j=j+k+1;j+=i==j
        k=0
    t=min(i,j);return tuple(s[t:t+n])
def canonical(S,M):
    a=sorted(S);g=[a[i+1]-a[i] for i in range(len(a)-1)]+[a[0]+M-a[-1]]
    return least_rotation(g)
def run(p,e):
 q=p**e;Q=q**3;N,add,neg,mul,pow,exp,log,f=field(p,e*6);M=N-1;h=Pg(3,q);L=M//h
 E=[0]+[exp[i*(Q+1)] for i in range(Q-1)]; xbasis=[1,exp[Q+1],pow(exp[Q+1],2)]
 def Tr(z):
  t=0
  for i in range(6):t=add(t,pow(z,q**i))
  return t
 def Y(s,x):return add(x,mul(s,pow(x,q)))
 def D(s,x):
  bar=pow(s,Q);return mul(mul(bar,pow(add(s,neg(bar)),-1)),Y(pow(bar,-1),x))
 pairs=twist_pairs(q,6);js=set(j for pair in pairs for j in pair)
 for j in js:
  s=exp[j];A={Y(s,x) for x in E};B={D(s,x) for x in E};assert len(A)==len(B)==Q
  assert all(Tr(mul(Y(s,x),D(s,y)))==0 for x in xbasis for y in xbasis)
 supports={};raw={}
 for j,k in pairs:
  s,t=exp[j],exp[k];A=[log[Y(s,x)] for x in E if x];B=[log[D(t,x)] for x in E if x]
  m=M//(q-1);A=set(a%m for a in A);B=set(b%m for b in B);assert len(A)==len(B)==h
  S={(b-a)%m for a in A for b in B};assert len(S)==h*h
  c=canonical(S,m);assert c not in supports;supports[c]=(j,k);raw[(j,k)]=S
 fixed=0
 for j,k in pairs:
  m=M//(q-1);S=raw[(j,k)];op=tuple(sorted((-Q*j%L,-Q*k%L)))
  assert supports[canonical({(-x)%m for x in S},m)]==op
  fixed+=op==(j,k)
 assert fixed==((Q-1)//2 if q%2 else 0)
 print('literal twist',q,'dual basis checks',len(js)*9,'supports',len(pairs),'quotient slopes each',h*h,'fixed',fixed,'unmarked',(len(pairs)+fixed)//2,flush=True)
if __name__=='__main__':
 for p,e in [(3,1),(2,2),(5,1)]:run(p,e)
