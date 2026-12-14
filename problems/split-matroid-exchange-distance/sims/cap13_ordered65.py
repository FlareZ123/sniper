import itertools

# Exact bounded relaxation. All counts total both orientations except split data.
def profiles(Nmax):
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
        H=a+u+2*n22+delta
        for c in range((lim-48*v-36*a-43*u-75*V-66*n20-76*n22-50*delta)//42+1):
         C=48*v+36*a+43*u+75*V+66*n20+76*n22+50*delta+42*c
         for k in range(47,(33*Nmax+198-C)//15+1):
          m=k-v//2
          for d in range(a+2*u+3*n22+delta,t+u+n22+1):
           r=2*d+a-2*u-4*n22-delta
           G=(2*k-a-3*t)//2-d-u-V-n20-n22-2*c
           if G<0 or (a+G+u+V)%2:continue
           b=(a+G+u+V+2*n20+2*n22+4*c)//2
           splits=[]
           for ax,tx,dx,ux,Vx,n20x,n22x in itertools.product(range(a+1),range(t+1),range(d+1),range(u+1),range(V+1),range(n20+1),range(n22+1)):
            Gx=b-ax-ux-Vx-2*n20x-2*n22x-2*c
            if not (0<=Gx<=G):continue
            if k!=ax+2*(dx+Gx+ux+Vx+n20x+n22x+c)+3*tx:continue
            ay,ty,dy,uy,Vy,n20y,n22y=(a-ax,t-tx,d-dx,u-ux,V-Vx,n20-n20x,n22-n22x)
            if dx>ty+uy+n22y or dy>tx+ux+n22x:continue
            if ax>Vy+2*n20y or ay>Vx+2*n20x:continue
            mx=ax+dx+Gx+ux+Vx+n20x+n22x+c+tx
            my=m-mx
            assert my==ay+dy+(G-Gx)+uy+Vy+n20y+n22y+c+ty
            for Hx in range(H+1):
             Hy=H-Hx
             if Hx>min(tx,dy-ux-n22x) or Hy>min(ty,dx-uy-n22y):continue
             rx=2*ax+ux+2*dx-2*uy-2*n22y-Hy
             ry=2*ay+uy+2*dy-2*ux-2*n22x-Hx
             if min(rx,ry)<0:continue
             assert rx+ry==r
             sx=3*tx-2*(dy-ux-n22x)
             sy=3*ty-2*(dx-uy-n22y)
             if min(sx,sy)<0:continue
             # S_x charges Y, S_y charges X. Only surplus uncharged long bonuses
             # may increase either side's short-line capacity, once in aggregate.
             directional=u+min(sx,2*ry-2*ay)+min(sy,2*rx-2*ax)
             inc=(mx*my-12*k+12*v+9*r)//2
             splits.append((ax,tx,dx,ux,Vx,n20x,n22x,Gx,Hx,mx,rx,directional,inc))
           if not splits:continue
           for N in range(max(0,(15*k-198+C+32)//33),Nmax+1):
            lo=(10*k-132+28*r+48*v+12*a+34*u+50*V+44*n20+40*n22+28*delta+28*c+21)//22
            hi=min(2*r+N-2*a,N+3*t-2*d+3*u+2*n22,(m*m+(16+max(0,44-m))*r+48*v-48*k)//4)
            for F in range(max(0,lo),hi+1):
             R=a+26*d+24*V+22*n20-2*n22+24*c+27*t
             if R+8*max(0,G-2*n22-F)>4*k+44:continue
             valid=[]
             for sp in splits:
              dirF,inc=sp[-2:]
              if F>N+dirF or F>inc:continue
              M=max(0,(G-2*n22-F+2)//3,(G-2*n22-2*r-N+a+1)//2,(G-2*n22-inc+1)//2)
              if R+22*M<=4*k+44:valid.append((sp,M))
             if valid:yield ((k,a,v,u,V,n20,n22,delta,c,d,r,F,N,G),valid)

if __name__ == '__main__':
 expected = [
 (49,2,0,0,0,1,0,0,0,2,6,29,27,42),
 (51,0,2,0,0,0,0,0,0,2,4,29,27,46),
 (52,0,2,1,0,0,0,0,0,3,4,30,27,45),
 (51,0,2,2,0,0,0,0,0,4,4,31,27,42),
 ]
 assert list(profiles(26)) == []
 result = list(profiles(27))
 assert [p for p, _ in result] == expected
 print("N <= 26: no mixed profiles; N = 27: four relaxed profiles")
 for p, s in result:
  print(p, "splits", s)
