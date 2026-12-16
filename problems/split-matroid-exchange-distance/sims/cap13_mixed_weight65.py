import itertools

def profiles(Nmax):
 # sep bounds individual variables; k>=47
 lim=33*Nmax-15*47+198
 if lim<0:return
 for v in range(0,lim//48+1,2):
  for a in range((lim-48*v)//69+1):
   t=a+v
   if not (a or v):continue
   for u in range(min(v,(lim-48*v-36*a)//43)+1):
    for V in range((lim-48*v-36*a-43*u)//75+1):
     for n20 in range((lim-48*v-36*a-43*u-75*V)//66+1):
      if a>V+2*n20:continue
      for n22 in range(min((v-u)//2,(lim-48*v-36*a-43*u-75*V-66*n20)//76)+1):
       if V+2*n20>a+u+2*n22:continue
       for delta in range(min(v-u-2*n22,(lim-48*v-36*a-43*u-75*V-66*n20-76*n22)//50)+1):
        for c in range((lim-48*v-36*a-43*u-75*V-66*n20-76*n22-50*delta)//42+1):
         C=48*v+36*a+43*u+75*V+66*n20+76*n22+50*delta+42*c
         for k in range(47,(33*Nmax+198-C)//15+1):
          m=k-v//2
          if Nmax<=24: assert m>=45
          for d in range(a+2*u+3*n22+delta,t+u+n22+1):
           r=2*d+a-2*u-4*n22-delta
           G=(2*k-a-3*t)//2-d-u-V-n20-n22-2*c
           if G<0 or (a+G+u+V)%2:continue
           b=(a+G+u+V+2*n20+2*n22+4*c)//2
           # directional split, same OO count, same row count; cross-host capacity
           splits=[]
           for ax,tx,dx,ux,Vx,n20x,n22x in itertools.product(range(a+1),range(t+1),range(d+1),range(u+1),range(V+1),range(n20+1),range(n22+1)):
            Gx=b-ax-ux-Vx-2*n20x-2*n22x-2*c
            if not (0<=Gx<=G):continue
            if k!=ax+2*(dx+Gx+ux+Vx+n20x+n22x+c)+3*tx:continue
            # d on either side must be hosted opposite
            if dx>t-tx+u-ux+n22-n22x or d-dx>tx+ux+n22x:continue
            # singleton opposite eligible labels
            if ax>V-Vx+2*(n20-n20x) or a-ax>Vx+2*n20x:continue
            splits.append((ax,tx,dx,ux,Vx,n20x,n22x,Gx))
           if not splits:continue
           for N in range(max(0,(15*k-198+C+32)//33),Nmax+1):
            lo=(10*k-132+28*r+48*v+12*a+34*u+50*V+44*n20+40*n22+28*delta+28*c+21)//22
            hi=min(2*r+N-2*a,N+3*t-2*d+3*u+2*n22,(m*m+16*r+48*v-48*k)//4)
            for F in range(max(0,lo),hi+1):
             M=max(0,(G-2*n22-F+2)//3)
             if a+26*d+24*V+22*n20-2*n22+24*c+27*t+22*M<=4*k+44 and a+26*d+24*V+22*n20-2*n22+24*c+27*t+8*max(0,G-2*n22-F)<=4*k+44:
              yield ((k,a,v,u,V,n20,n22,delta,c,d,r,F,N,G,M),splits)

if __name__=='__main__':
 assert list(profiles(23)) == []
 expected = [
  ((51,0,2,0,0,0,0,0,0,0,0,24,24,48,8),[(0,1,0,0,0,0,0,24)]),
  ((51,0,2,1,0,0,0,0,0,2,2,28,24,45,6),[(0,1,1,0,0,0,0,23),(0,1,1,1,0,0,0,22)])]
 actual = list(profiles(24))
 assert actual == expected
 print('N<=23: no mixed profiles; N=24: exactly two aggregate profiles')
 for p,s in actual:print(p,'splits',s)
