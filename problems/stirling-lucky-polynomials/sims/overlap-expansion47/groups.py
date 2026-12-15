from certificate import *
# profile,M,U,R,G,L_num,L_den,z,q,alpha,loss,J,N_warm,N_plain
GROUPS=[
(0,5000,160,20,1024,12,1,'0.8872349','0.0479703','4.460',5,2,65536,2000000),
(0,500,64,12,512,25,2,'0.8964464','0.0458941','4.425',5,2,16384,100000),
(0,200,40,10,256,13,1,'0.9022031','0.0446946','4.410',5,2,8192,32768),
(1,5000,160,20,1024,18,1,'0.9286288','0.0247121','5.020',5,3,32768,1000000),
(1,200,48,10,512,19,1,'0.9353197','0.0254765','4.920',5,3,16384,32768),
(1,100,32,8,256,20,1,'0.9387449','0.0249466','4.925',5,3,4096,16384),
]
D=2**32

def weights(M,U,R,G,Lnum,Lden,z,q):
    z,q=F(z),F(q);Z=int(D*z);total=Z
    lines=[f'{G} {U} {R} {Lnum} {Lden} {Z}'];zp=fac=F(1);qp=[q**r for r in range(R+1)];fact=1
    assert M>=U>=1 and R>=1 and 0<z<1 and 0<q<1
    for u in range(1,U+1):
        zp*=z*z;fac*=F(M+u-1,M+2*u-2);fact*=u
        p=[0]*(R+1);p[1]=1
        for j in range(1,u):
            for r in range(min(R,j+1),0,-1):p[r]=j*p[r]+(2*u-2*j-1)*p[r-1]
        w=[int(D*zp*qp[r]*(max(fac*F(p[r],fact),F(1,u)-F(1,2*M)) if r==1 else fac*F(p[r],fact))) for r in range(1,R+1)]
        total+=sum(w);lines.append(' '.join(map(str,w)))
    assert total<=D,(total,D)
    return '\n'.join(lines)+'\n'

def group_certificate(exe,spec):
    num,M,U,R,G,ln,ld,z,q,alpha,loss,J,Nwarm,Nplain=spec;L=F(ln,ld);z,q,alpha,loss=F(z),F(q),F(alpha),F(loss)
    LAM,T,B,BETA,S0=PROFILES[num]
    data=weights(M,U,R,G,ln,ld,z,q)
    out=subprocess.run([str(exe)],input=data,text=True,check=True,capture_output=True).stdout.split();v=list(map(int,out));assert len(v)==G+1 and all(0<a<D for a in v)
    E=F(ceilq(upper_exp(alpha)),DEN);EL=F(int(DEN*lower_exp(loss)),DEN)
    num=den=1;prev=0;qe=q*E
    for r,a in enumerate(v):
        ell=r*ln//ld
        if r:
            num*=z.numerator**(ell-prev)*qe.numerator;den*=z.denominator**(ell-prev)*qe.denominator
        prev=ell
        if r==G:assert a*den>D*num,(spec,r)
        else:assert a*den*EL.numerator>D*num*EL.denominator,(spec,r)
    delta=BETA-(J*LAM+S0-alpha)/L;assert delta>0 and M>=2*L and J*LAM+S0-alpha>0
    d=-(-(F(M)-2*L)//L);assert d>=0
    # Moment bound has factor exp(4) n^2; full correction is 6+log n.
    for N,drop in [(Nwarm,0),(Nplain,d)]:
        assert N>0 and Nplain>=M
        C=alpha*(2+drop)+loss+6*LAM+4-S0;H=F(5,2)+LAM
        assert C>=H
        power=(N-1).bit_length()
        assert delta*N>C+H*power*F(694,1000),(spec,drop,delta,C)
    print('tilted groups',M,str(L),'G',G,'alpha',alpha,'loss',loss,'delta',delta,'d',d,'all',G+1,'masses and both scalar thresholds PASS',flush=True)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--group',type=int,choices=range(len(GROUPS)));a=p.parse_args()
 with tempfile.TemporaryDirectory() as td:
    exe=Path(td)/'tilted_dp';subprocess.run(['g++','-O3','-std=c++17','-march=native',str(HERE/'tilted_dp.cpp'),'-o',str(exe)],check=True)
    for i,spec in enumerate(GROUPS):
        if a.group is None or i==a.group:group_certificate(exe,spec)
