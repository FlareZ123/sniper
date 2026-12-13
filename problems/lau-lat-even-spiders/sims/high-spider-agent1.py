# (n0,F,V,row growth), with E=0, D=1, M=3*n-1, S=2*n-1.
T=[
(19,[63,58,50,66,61,62,51,64,65,67,68,69,70,71,72,73,74,75],[48,52,59,42,46,44,54,40,38,35,33,31,29,27,25,23,21,19],{1:1,4:1,7:1,9:3}),
(21,[65,56,73,68,69,64,57,70,71,72,74,75,76,77,78,79,80,81,82,83],[58,66,48,52,50,54,60,46,44,42,39,37,35,33,31,29,27,25,23,21],{0:1,3:1,7:1,10:3}),
(23,[62,70,77,78,71,72,63,76,79,80,75,81,82,83,84,85,86,87,88,89,90,91],[73,64,56,54,60,58,66,52,48,46,50,43,41,39,37,35,33,31,29,27,25,23],{1:1,4:1,7:1,8:1,11:4}),
(29,[89,92,97,88,93,76,101,94,95,96,77,98,99,100,102,103,104,105,106,107,108,109,110,111,112,113,114,115],[82,78,72,80,74,90,64,70,68,66,84,62,60,58,55,53,51,49,47,45,43,41,39,37,35,33,31,29],{0:1,1:1,4:1,7:1,11:1,14:5}),
(35,[111,106,107,114,115,108,92,122,117,112,113,116,93,118,119,120,121,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139],[96,100,98,90,88,94,109,78,82,86,84,80,102,76,74,72,70,67,65,63,61,59,57,55,53,51,49,47,45,43,41,39,37,35],{1:1,5:1,9:1,11:1,13:2,17:6}),
(41,[131,124,125,126,133,134,127,108,141,132,135,136,139,130,109,142,137,138,143,140,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163],[112,118,116,114,106,104,110,128,94,102,98,96,92,100,120,86,90,88,82,84,79,77,75,73,71,69,67,65,63,61,59,57,55,53,51,49,47,45,43,41],{1:1,6:1,9:1,12:1,15:1,18:1,20:6})]

def coeff(tab):
 n,F,V,G=tab;M=3*n-1;S=M-n;c=[G.get(i,0) for i in range(n-1)];d=sum(c)
 order=sorted([(0,n,d,'E'),(S,1,0,'S'),(M,2,0,'M')]+[(F[i],1,c[i],('F',i)) for i in range(n-1)]+[(V[i],2,2*c[i],('V',i)) for i in range(n-1)])
 z,w=0,0;starts={}
 for a,l,s,tag in order:
  assert a==z
  starts[tag]=(z,w);z+=l;w+=s
 assert (z,w)==(4*n,4*d)
 assert starts['S']==(S,2*d) and starts['M']==(M,3*d)
 R=0;rows=[]
 for i in range(n-1):
  f,fs=starts['F',i];v,vs=starts['V',i]
  assert i+f+v==2*M-1 and R+fs+vs+2*c[i]==6*d
  rows.append((1,c[i],f,fs,v,vs));R+=c[i]
 assert R==d
 return n,d,rows

def expand(tab,t):
 n,d,rows=coeff(tab);n+=d*t;M=3*n-1;S=M-n
 F=[];V=[]
 for L,l,f,fs,v,vs in rows:
  L+=l*t;f+=fs*t;v+=vs*t
  F.extend(f+j for j in range(L));V.extend(v+2*(L-1-j) for j in range(L))
 assert len(F)==len(V)==n-1
 assert all(i+f+v==2*M-1 for i,(f,v) in enumerate(zip(F,V)))
 assert sorted(list(range(n))+[S,M,M+1]+F+[x+j for x in V for j in (0,1)])==list(range(4*n))
 return n,M,S,F,V

def label(tab,t,k=None,swap=None):
 n,M,S,F,V=expand(tab,t)
 if k is None:k=4*n-1
 H=(2*M+2)*k+1+(2 if swap is not None else 0)
 O=(2*M+1)*k+2+(2 if swap is not None else 0)
 h=(n if swap is not None else 4*n)*k+1
 seen=[h];hub=h
 for i in range(1,k+1):
  e=[];v=[]
  for r in range(n-1):
   e.extend([(r+1)*k+1-i,(F[r]+1)*k+1-i+(swap is not None)])
   v.extend([V[r]*k+2*i+(swap is not None),V[r]*k+2*i-1+(swap is not None)])
  e.extend([n*k+1-i,M*k+2*i+(swap is not None)])
  v.extend([(S+1)*k+1-i+(swap is not None),M*k+2*(k+1-i)-1+(swap is not None)])
  if i==swap:e[0],v[0]=v[0],e[0]
  hub+=e[0];seen.extend(e+v)
  assert all(v[j]+e[j]+(e[j+1] if j+1<len(e) else 0)==(O if j%2==0 else H) for j in range(2*n))
 assert hub==H and O!=H and sorted(seen)==list(range(1,4*n*k+2))

if __name__=='__main__':
 for tab in T:
  n,d,rows=coeff(tab);L,c,f,fs,v,vs=rows[0];V0=v;Vs=vs+2*c;A=10*n+1-2*V0;As=10*d-2*Vs
  print(n,d,'V0',V0,Vs,'A',A,As,'mod6',[(t,(A+As*t)%6) for t in range(6)])
  for t in range(4):
   label(tab,t)
   a=A+As*t
   if a%6==3:
    for q in (1,2,4,5):
     k=a-q;i=(k*q+4)//6;assert 1<=i<=k and 6*i==k*q+4;label(tab,t,k,i)
 print('PASS')
