from fractions import Fraction as Q

def sums(a,t,N):
 c=Q(1); f=c; df=Q(0)
 for j in range(1,N+1):
  c*=-(a*a+1)*t/(a**j+1)
  f+=c;df+=j*c/t
 return f,df

def bracket(a,t,N=16):
 flo,dlo=sums(a,t,N-1); fhi,dhi=sums(a,t,N)
 assert flo<=fhi and dlo<=dhi
 return flo,fhi,max(abs(dlo),abs(dhi))
A=Q('3.964228020707802795955864863312');B=A+Q(1,10**30);T=Q('0.664701939006832196531427218343808')
for a,t in [(Q('3.91719'),Q(2,3)),(A,T),(B,T)]:
 lo,hi,d=bracket(a,t)
 print('a:',a,'flo',float(lo),'fhi',float(hi),'D',float(d),'minlo',float(lo-2*d*d))
 if a==B:assert hi<0
 else:assert lo-2*d*d>0
print('all exact rational brackets PASS')
