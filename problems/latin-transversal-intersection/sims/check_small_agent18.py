# Ghafari-Wanless arXiv:2607.17547v1 equation (11), with newly generated column witnesses.
X_T={
28:[
[8,19,0,26,5,1,7,2,17,13,14,24,4,6,11,18,22,15,27,9,21,10,12,3,25,23,20,16],
[8,19,3,18,9,25,20,2,17,13,4,7,5,22,26,15,27,12,23,14,16,10,6,1,24,0,21,11],
[1,21,3,2,12,23,7,18,5,26,10,20,14,9,15,6,22,19,0,25,8,24,17,4,27,16,11,13]],
32:[
[8,17,22,26,12,11,7,24,25,13,30,21,27,0,23,6,20,31,14,28,18,9,3,5,2,29,1,15,16,4,19,10],
[8,17,3,14,12,29,2,24,15,13,22,21,25,16,7,20,0,9,27,28,30,23,6,31,18,5,1,19,11,4,26,10],
[1,21,3,18,5,8,7,6,27,23,16,17,15,4,25,20,26,31,2,10,30,12,9,11,19,0,14,28,13,22,24,29]]}

def X_D(n,a,b):
 k=n//4; x=b-a
 if a in (0,4) and x in (1,5,8):return 3
 if a in (0,1) and b>10 and b%2:return 2
 if a in (4,5) and b%2 and b not in (5,7,9,11,13):return 2
 if a in (1,5) and x in (3,6,8):return 2
 if a==8 and b%2 and b!=13:return 2
 if 11<=a<3*k-10 and a%3==2 and b%2:return 2
 if a in (1,5) and x in (0,1,2,5):return 1
 if (a,b) in ((0,4),(2,3),(4,8),(6,7),(8,13),(8,14),(9,13)):return 1
 if a in (2,6) and x in (0,4,7):return -1
 if (a in (3,7) and x in (1,2,5,6)) or (a,b)==(9,14):return -1
 if 11<=a<3*k-10 and a%3==1 and b%2:return -2
 if a in (2,3) and b%2 and b!=9 and (a,b) not in ((2,3),(2,7),(3,5)):return -2
 if a in (6,7) and b%2 and b!=13 and (a,b) not in ((6,7),(6,11),(7,9)):return -2
 if a==10 and b%2:return -2
 if a in (2,6) and x in (2,6):return -2
 return 0

def check_small(n):
 S=set(range(n));D=[[X_D(n,r,c) for c in S] for r in S];L=[[(r+c+D[r][c])%n for c in S] for r in S]
 assert all(set(row)==S for row in L)
 assert all({L[r][c] for r in S}==S for c in S)
 assert (sum(map(min,D)),sum(map(max,D)))==(-n//2+3,n//2+1)
 for r,c in ((2,3),(6,7),(9,13)):
  assert D[r][c]==1 and all(D[r][k]<=0 for k in S-{c})
 for T in X_T[n]:
  assert len(T)==n and set(T)==S, (n,T)
  assert {L[r][c] for r,c in enumerate(T)}==S
 assert all(len({T[r] for T in X_T[n]})>=2 for r in S)
if __name__=='__main__':
 for n in (28,32):check_small(n)
 print('PASS source finite cases')
