from cap13_revive65 import profiles

def directional():
    for p,splits in profiles(30):
        k,a,v,u,V,n20,n22,delta,c,d,r,F,N,G=p
        t=a+v; H=a+u+2*n22+delta
        good=[]
        for sp,M,shared in splits:
            ax,tx,dx,ux,Vx,n20x,n22x,Gx,Hx=sp[:9]
            ay,uy,Vy,n22y,Gy,Hy=a-ax,u-ux,V-Vx,n22-n22x,G-Gx,H-Hx
            if Vx-ux-2*n22x != Vy-uy-2*n22y:continue
            if Gy+Hy<Gx+ax+ux+2*n22x or Gx+Hx<Gy+ay+uy+2*n22y:continue
            good.append((sp,M,shared))
        if good:yield p,good

if __name__=='__main__':
    result=list(directional())
    expected=[(52,2,0,0,2,0,0,0,0,2,6,32,30,44)]
    expected += [(53,0,2,2,0,0,0,0,c,4,4,34,30,44-2*c) for c in range(3)]
    expected += [(54,0,4,2,0,0,0,0,c,4,4,38,30,42-2*c) for c in range(3)]
    assert [p for p,s in result]==expected
    assert all(len(s)==1 for p,s in result)
    print('Seven exact directional relaxed profiles; all eliminated by the graph and partial-revival proofs.')
    print('Length-52 final profile:',result[0])
