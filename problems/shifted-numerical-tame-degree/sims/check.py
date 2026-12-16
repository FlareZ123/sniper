from formula import *
import subprocess,random
rng=random.Random(68059)
cases=[]
for C in range(1,6):
 for d in [1,2,3]:
  z=list(range(1,C));rng.shuffle(z);z=sorted(z[:min(len(z),2)])
  if gcd(C,reduce(gcd,z,0))!=1:z=sorted(set(z+[1]))
  off=tuple([0]+[d*t for t in z]+[d*C]);Q=data(off)[7]
  n=C*Q+rng.randrange(C)
  while gcd(n,d)!=1:n+=1
  cases.append((n,off,True))
  cases.append((n+d*C,off,True))
for _ in range(80):
 C=rng.randrange(2,22);d=rng.randrange(1,5);z=sorted(rng.sample(range(1,C),rng.randrange(1,min(4,C))))
 if gcd(C,reduce(gcd,z,0))!=1:z=sorted(set(z+[1]))
 off=tuple([0]+[d*t for t in z]+[d*C]);n=rng.randrange(max(d*C+1,3*C*C),5*C*C+2)
 while gcd(n,d)!=1:n+=1
 cases.append((n,off,False))
cases.append((401,(0,6,9,20),False))
proc=subprocess.Popen(['./direct'],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
counts=[0,0];miss=[]
for n,off,strict in cases:
 pred,w=tame_eventual(n,off,strict)
 proc.stdin.write(' '.join(map(str,[n,len(off),*off]))+'\n');proc.stdin.flush()
 line=proc.stdout.readline().strip();a,b,F=map(int,line.split());assert a==n
 if pred!=b:
  if strict:raise AssertionError((n,off,pred,b,F,w))
  miss.append((n,off,pred,b,F))
 else:counts[0 if strict else 1]+=1
 if strict:print('proved-range pass',n,off,pred,'F',F,flush=True)
proc.stdin.close();proc.wait()
print('counts',counts,'early failures',miss,flush=True)
