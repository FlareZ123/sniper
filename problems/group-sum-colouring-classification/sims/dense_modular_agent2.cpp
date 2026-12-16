// Exact signed-palette mod P^3, retaining moments through total degree two.
// Output d and F0,B,C for r=1..P-1; F(r+t(P-1))=F0+t P B+binom(t,2) P^2 C
// for m>=3. Nonunit bases vanish in this exponent range.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using i64=int64_t;using u32=uint32_t;using i128=__int128_t;
static i64 mul(i64 a,i64 b,i64 m){return (i128)a*b%m;}
static i64 pw(i64 x,i64 n,i64 mod){i64 r=1;while(n){if(n&1)r=mul(r,x,mod);x=mul(x,x,mod);n>>=1;}return r;}
static bool prime(int p){if(p<2)return false;for(int a=2;1LL*a*a<=p;a++)if(p%a==0)return false;return true;}
static int generator(int p){vector<int> fac;int n=p-1;for(int f=2;f*f<=n;f++)if(n%f==0){fac.push_back(f);while(n%f==0)n/=f;}if(n>1)fac.push_back(n);
    for(int g=2;g<p;g++){bool ok=true;for(int f:fac)if(pw(g,(p-1)/f,p)==1){ok=false;break;}if(ok)return g;}abort();}
struct Cell {i64 c;u32 u,v,uu,uv,vv;};
static void spectrum(int h,int d,int p,int g){
    const i64 pp=1LL*p*p,ppp=pp*p;const size_t N=(size_t)p*p;
    i64 z=pw(g,(p-1)/d,p),deriv=d*pw(z,d-1,p)%p,inv=pw(deriv,p-2,p);
    for(i64 base:{(i64)p,pp}){i64 mod=base*p,delta=(pw(z,d,mod)-1)/base;assert(pw(z,d,base)==1);z+=base*((p-delta)*inv%p);}
    assert(pw(z,d,ppp)==1);
    vector<Cell>a(N),b(N);a[0]={1,0,0,0,0,0};
    i64 root=1,invroot=1,zinv=pw(z,d-1,ppp);
    for(int j=0;j<d;j++){
        int r=root%p,s=invroot%p; i64 rl=root/p,sl=invroot/p;
        for(int copy=0;copy<h/d;copy++){
            for(int u=0;u<p;u++){
                int us=u-r;i64 e=rl;if(us<0){us+=p;e++;}if(e==pp)e=0;
                i64 ep=e%p,ep2=ep*ep%p;
                size_t row=(size_t)u*p,source=(size_t)us*p;
                for(int v=0;v<p;v++){
                    int vs=v-s;i64 f=sl;if(vs<0){vs+=p;f++;}if(f==pp)f=0;
                    i64 fp=f%p,fp2=fp*fp%p;
                    const Cell &x=a[source+v],&y=a[row+vs],&w=a[row+v];
                    i64 cc=x.c+y.c+ppp-w.c;if(cc>=ppp)cc-=ppp;if(cc>=ppp)cc-=ppp;
                    i64 U=(x.u+(i64)y.u+pp-w.u+e*(x.c%pp))%pp;
                    i64 V=(x.v+(i64)y.v+pp-w.v+f*(y.c%pp))%pp;
                    i64 UU=(x.uu+(i64)y.uu+p-w.uu+2*ep*(x.u%p)+ep2*(x.c%p))%p;
                    i64 UV=(x.uv+(i64)y.uv+p-w.uv+ep*(x.v%p)+fp*(y.u%p))%p;
                    i64 VV=(x.vv+(i64)y.vv+p-w.vv+2*fp*(y.v%p)+fp2*(y.c%p))%p;
                    b[row+v]={cc,(u32)U,(u32)V,(u32)UU,(u32)UV,(u32)VV};
                }
            }
            a.swap(b);
        }
        root=mul(root,z,ppp);invroot=mul(invroot,zinv,ppp);
    }
    assert(root==1 && invroot==1);
    vector<i64>C(p),M1(p),M2(p);
    for(int u=1;u<p;u++)for(int v=1;v<p;v++){
        const Cell &w=a[(size_t)u*p+v];i64 uv=(i64)u*v,c=uv/p;int k=uv%p;
        C[k]=(C[k]+w.c)%ppp;
        M1[k]=(M1[k]+c*(w.c%pp)+(i64)u*w.v+(i64)v*w.u+(i64)p*w.uv)%pp;
        M2[k]=(M2[k]+c*c*(w.c%p)+(i64)u*u*w.vv+(i64)v*v*w.uu+2*c*((i64)u*(w.v%p)+(i64)v*(w.u%p))+2*uv*w.uv)%p;
    }
    vector<i64> F[3];for(auto &a:F)a.resize(p);
    for(int k=1;k<p;k++){
        // inverse by Euler; k is a unit modulo P^3.
        i64 ki=pw(k,pp*(p-1)-1,ppp),jump=pw(k,p-1,ppp),power[3]={ki,mul(ki,jump,ppp),mul(mul(ki,jump,ppp),jump,ppp)};
        for(int r=1;r<p;r++)for(int t=0;t<3;t++){
            i64 m=r+(i64)t*(p-1),choose=m*(m-1)/2;
            i64 p0=power[t],p1=mul(p0,k,ppp),p2=mul(p1,k,ppp); // k^(m-2), k^(m-1), k^m
            i64 val=(mul(C[k],p2,ppp)+p*mul((m%pp)*M1[k]%pp,p1%pp,pp)+pp*((choose%p)*M2[k]%p)*(p0%p)%ppp)%ppp;
            F[t][r]=(F[t][r]+val)%ppp;power[t]=p1;
        }
    }
    cout<<d<<'\n';for(int r=1;r<p;r++){
        i64 B=(F[1][r]-F[0][r]+ppp)%ppp,C2=(F[2][r]-2*F[1][r]+F[0][r]+2*ppp)%ppp;
        assert(B%p==0 && C2%pp==0);
        cout<<F[0][r]<<' '<<B/p<<' '<<C2/pp<<'\n';
    }
}
int main(int argc,char**argv){if(argc!=3)return 2;int h=atoi(argv[1]),p=atoi(argv[2]);assert(h>=3&&h<p&&prime(p)&&(p-1)%h==0&&p<5000);int g=generator(p);cout<<h<<' '<<p<<'\n';for(int d=2;d<=h;d++)if(h%d==0)spectrum(h,d,p,g);}
