// Binary128 Fredholm proposal and independently outward-checked residuals.
// Build: g++ -O3 -std=c++17 -fopenmp -fno-fast-math -ffp-contract=off ... -lquadmath -ldl
// All input intervals enclose exact rational values generated/checked by the Python driver.
#include <quadmath.h>
#include <algorithm>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <dlfcn.h>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <omp.h>
#include <string>
#include <vector>
using Q=__float128;
static_assert(sizeof(Q)==16 && FLT128_MANT_DIG==113,"IEEE binary128 required");
static inline Q dn(Q x){return nextafterq(x,-HUGE_VALQ);}
static inline Q up(Q x){return nextafterq(x,HUGE_VALQ);}
struct I {
    Q a,b;
    I(Q x=0):a(x),b(x){}
    I(Q x,Q y):a(x),b(y){assert(x<=y);}
    Q mid()const{return (a+b)/2;}
    Q absmax()const{return fmaxq(fabsq(a),fabsq(b));}
};
static inline I operator+(I x,I y){return I(dn(x.a+y.a),up(x.b+y.b));}
static inline I operator-(I x,I y){return I(dn(x.a-y.b),up(x.b-y.a));}
static inline I operator-(I x){return I(-x.b,-x.a);}
static inline I operator*(I x,I y){
    if(x.a>=0 && y.a>=0)return I(dn(x.a*y.a),up(x.b*y.b));
    if(x.a>=0 && y.b<=0)return I(dn(x.b*y.a),up(x.a*y.b));
    if(x.b<=0 && y.a>=0)return I(dn(x.a*y.b),up(x.b*y.a));
    if(x.b<=0 && y.b<=0)return I(dn(x.b*y.b),up(x.a*y.a));
    Q p=x.a*y.a,q=x.a*y.b,r=x.b*y.a,s=x.b*y.b;
    return I(dn(fminq(fminq(p,q),fminq(r,s))),up(fmaxq(fmaxq(p,q),fmaxq(r,s))));
}
static inline I operator/(I x,I y){assert(y.a>0);return x*I(dn(1/y.b),up(1/y.a));}
static inline I sq(I x){Q a=x.a*x.a,b=x.b*x.b;return I(x.a>=0?fmaxq(0,dn(a)):(x.b<=0?fmaxq(0,dn(b)):0),up(fmaxq(a,b)));}
static inline I rt(I x){
    assert(x.a>=0);Q a=x.a==0?0:dn(sqrtq(x.a)),b=x.b==0?0:up(sqrtq(x.b));
    while(a>0 && up(a*a)>x.a)a=dn(a);
    while(x.b>0 && dn(b*b)<x.b)b=up(b);
    return I(a,b);
}
static inline I p32(I x){return x*rt(x);}
static inline I widen(I x,I e){assert(e.a>=0);return I(dn(x.a-e.b),up(x.b+e.b));}
static I sum(std::vector<I>& a){
    size_t n=a.size();if(!n)return I(0);
    while(n>1){size_t k=n/2;for(size_t i=0;i<k;i++)a[i]=a[2*i]+a[2*i+1];if(n%2)a[k++]=a[n-1];n=k;}
    return a[0];
}
static Q readQ(std::istream &in){std::string s;in>>s;assert(in);char *end=nullptr;Q x=strtoflt128(s.c_str(),&end);assert(end&&!*end&&finiteq(x));return x;}
static I readI(std::istream& in){Q a=readQ(in),b=readQ(in);return I(a,b);}
static std::vector<I> readV(std::istream& in,int n){std::vector<I> a(n);for(I&x:a)x=readI(in);return a;}
static std::string hex(Q q){char b[128];int n=quadmath_snprintf(b,sizeof(b),"%Qa",q);assert(n>0&&n<(int)sizeof(b));return std::string(b);}
static std::string dec(Q q){char b[128];quadmath_snprintf(b,sizeof(b),"%.12Qe",q);return b;}
static void put(std::ostream& f,const char* name,I x){f<<name<<" "<<hex(x.a)<<" "<<hex(x.b)<<"\n";std::cout<<name<<" ["<<dec(x.a)<<", "<<dec(x.b)<<"]\n";}
static I rr,HH,co,si;
static void constants(){rr=rt(I(3));HH=I(2)-rr;co=(rt(I(6))+rt(I(2)))/I(4);si=(rt(I(6))-rt(I(2)))/I(4);}
struct XP {I p,p2,a;};
struct YP {I b2,b1,b0,c;};
struct X2 {XP d,r;};
struct Y2 {YP d,r;};
static XP xprep(I p){I p2=sq(p);return {p,p2,p32(I(1)+p2)};}
static YP yprep(I q,I weight){I q2=sq(q),rq=I(1)-rr*q;return {rq+q2,q*rq,q2,weight*q2*sq(rr-q)/(I(8)*p32(I(1)+q2))};}
static X2 Xprep(I x){I p=HH*x,P=(I(1)-rr*p)/(rr+p);return {xprep(p),xprep(P)};}
static Y2 Yprep(I y,I weight){I q=HH*y,S=(I(1)-rr*q)/(rr+q);I j=I(4)/sq(rr+q);return {yprep(q,HH*weight),yprep(S,HH*weight*j)};}
static inline I jt(const XP&x,const YP&y){I B=y.b2*x.p2+y.b1*x.p+y.b0;assert(B.a>0);return x.a*y.c/p32(B);}
static inline I kt(const X2&x,const Y2&y){return (jt(x.d,y.d)+jt(x.r,y.d))+(jt(x.d,y.r)+jt(x.r,y.r));}
static std::vector<I> cheb(I x,int n){std::vector<I> a(n);a[0]=I(1);if(n>1)a[1]=x;for(int k=2;k<n;k++)a[k]=I(2)*x*a[k-1]-a[k-2];return a;}
static I val(const Q* c,const std::vector<I>& basis,int n){std::vector<I> terms(n);for(int k=0;k<n;k++)terms[k]=I(c[k])*basis[k];return sum(terms);}
static Q valmid(const Q* c,const std::vector<I>& basis,int n){Q z=0;for(int k=0;k<n;k++)z+=c[k]*basis[k].mid();return z;}
static I cnorm(const Q* c,int n){std::vector<I> a(n);for(int k=0;k<n;k++)a[k]=I(fabsq(c[k]));return sum(a);}
static I lowerpoly(const Q* c,int n){std::vector<I> a(n-1);for(int k=1;k<n;k++)a[k-1]=I(fabsq(c[k]));return I(c[0])-sum(a);}
// LAPACK/BLAS used only to propose polynomial coefficients. No accuracy presumed.
using getrf_t=void(*)(int*,int*,double*,int*,int*,int*);
using getrs_t=void(*)(char*,int*,int*,double*,int*,int*,double*,int*,int*);
using gemm_t=void(*)(char*,char*,int*,int*,int*,double*,double*,int*,double*,int*,double*,double*,int*);
static getrf_t getrf;static getrs_t getrs;static gemm_t gemm;
static void loadblas(const char* lib){void*h=dlopen(lib,RTLD_NOW|RTLD_LOCAL);if(!h){std::cerr<<dlerror()<<"\n";abort();}
    getrf=(getrf_t)dlsym(h,"scipy_dgetrf_");getrs=(getrs_t)dlsym(h,"scipy_dgetrs_");gemm=(gemm_t)dlsym(h,"scipy_dgemm_");assert(getrf&&getrs&&gemm);
}
static void checkleb(const std::vector<std::vector<I>>& X,int N){
    // B=(2-delta_k0)/N*T_k(z_i), ||B||inf<=2 (true values), BA-I inf<1/3.
    Q mx=0;
    for(int k=0;k<N;k++){
        std::vector<I> errs(N);
        for(int j=0;j<N;j++){
            std::vector<I> t(N);for(int i=0;i<N;i++)t[i]=X[i][k]*X[i][j];
            I e=I(k==0?1:2)/I(N)*sum(t)-I(k==j?1:0);errs[j]=I(e.absmax());
        }
        mx=fmaxq(mx,sum(errs).b);
    }
    assert(mx < (I(1)/I(3)).a);
    std::cout<<"DCT inverse error <= "<<dec(mx)<<", Lebesgue <= "<<3*N<<"\n";
}
static I dotrow(const Q* mid,const double* rad,const std::vector<I>& hy,int ny,std::vector<I>& terms){
    for(int j=0;j<ny;j++)terms[j]=I(dn(mid[j]-Q(rad[j])),up(mid[j]+Q(rad[j])))*hy[j];
    return sum(terms);
}
static I gap_observe(I x,const std::vector<Y2>& yy,const std::vector<I>& hy,std::vector<I>& terms){
    X2 xp=Xprep(x);int ny=(int)yy.size();for(int j=0;j<ny;j++)terms[j]=kt(xp,yy[j])*hy[j];
    return (I(1)-sum(terms))/p32(I(1)+sq(HH*x));
}
static void solve(std::istream&in,std::ostream&out,const char*lib){
    int N,Qn,nc,pos;in>>N>>Qn>>nc>>pos;assert(N>=2&&Qn>=N&&nc>0);
    const int n=N*nc,ny=Qn*nc;std::cout<<"solve N="<<N<<" Q="<<Qn<<" cells="<<nc<<" n="<<n<<" ny="<<ny<<" positive="<<pos<<"\n";
    auto z=readV(in,N),u=readV(in,Qn),x=readV(in,n),y=readV(in,ny),W=readV(in,ny);
    I rel=readI(in),obs=readI(in),tail=readI(in),qerr=readI(in),gapobs=readI(in),d=readI(in);assert(in);
    std::vector<std::vector<I>> X(N),Y(Qn);for(int i=0;i<N;i++)X[i]=cheb(z[i],N);for(int i=0;i<Qn;i++)Y[i]=cheb(u[i],N);checkleb(X,N);
    std::vector<X2> xx(n);std::vector<Y2> yy(ny);for(int i=0;i<n;i++)xx[i]=Xprep(x[i]);for(int j=0;j<ny;j++)yy[j]=Yprep(y[j],W[j]);
    std::vector<Q> mid(size_t(n)*ny);std::vector<double> rad(size_t(n)*ny);
    double start=omp_get_wtime();
#pragma omp parallel for schedule(dynamic,4)
    for(int i=0;i<n;i++){
        for(int j=0;j<ny;j++){
            I k=kt(xx[i],yy[j]);Q m=k.mid();Q e=fmaxq(up(m-k.a),up(k.b-m));double ed=std::nextafter((double)e,std::numeric_limits<double>::infinity());assert(std::isfinite(ed)&&Q(ed)>=e);size_t ij=size_t(i)*ny+j;mid[ij]=m;rad[ij]=ed;
        }
        if(i%512==0){
#pragma omp critical
            std::cout<<"kernel row "<<i<<"/"<<n<<" elapsed "<<omp_get_wtime()-start<<"\n";
        }
    }
    std::cout<<"interval kernel matrix completed "<<omp_get_wtime()-start<<" seconds\n";
    loadblas(lib);std::vector<double> A(size_t(n)*n),D(size_t(n)*Qn),yb(size_t(Qn)*N);for(int k=0;k<N;k++)for(int j=0;j<Qn;j++)yb[size_t(k)*Qn+j]=(double)Y[j][k].mid();
    char tr='N';double one=1,zero=0;int nn=n,qn=Qn,nnc=N;
    for(int c=0;c<nc;c++){
#pragma omp parallel for schedule(static)
        for(int j=0;j<Qn;j++)for(int i=0;i<n;i++)D[size_t(j)*n+i]=(double)mid[size_t(i)*ny+c*Qn+j];
        gemm(&tr,&tr,&nn,&nnc,&qn,&one,D.data(),&nn,yb.data(),&qn,&zero,A.data()+size_t(c*N)*n,&nn);
    }
    for(int c=0;c<nc;c++)for(int k=0;k<N;k++)for(int j=0;j<N;j++)A[size_t(c*N+k)*n+c*N+j]+=(double)X[j][k].mid();
    D.clear();D.shrink_to_fit();std::vector<int> piv(n);int info=0;getrf(&nn,&nn,A.data(),&nn,piv.data(),&info);assert(!info);std::cout<<"double LU completed "<<omp_get_wtime()-start<<" seconds\n";
    std::vector<Q> coeff(n,0),hx(n),hy(ny);std::vector<double> res(n);int nrhs=1;
    for(int it=0;it<6;it++){
#pragma omp parallel for schedule(static)
        for(int i=0;i<n;i++)hx[i]=valmid(coeff.data()+(i/N)*N,X[i%N],N);
#pragma omp parallel for schedule(static)
        for(int j=0;j<ny;j++)hy[j]=valmid(coeff.data()+(j/Qn)*N,Y[j%Qn],N);
        Q mx=0;
#pragma omp parallel for schedule(static) reduction(max:mx)
        for(int i=0;i<n;i++){
            Q lane[16]={};const Q* row=mid.data()+size_t(i)*ny;for(int j=0;j<ny;j++)lane[j%16]+=row[j]*hy[j];Q s=0;for(int j=0;j<16;j++)s+=lane[j];Q v=1-hx[i]-s;res[i]=(double)v;mx=fmaxq(mx,fabsq(v)*sqrtq(x[i].mid()));
        }
        std::cout<<"proposal refinement "<<it<<" weighted residual "<<dec(mx)<<"\n";
        getrs(&tr,&nn,&nrhs,A.data(),&nn,piv.data(),res.data(),&nn,&info);assert(!info);
        for(int i=0;i<n;i++)coeff[i]+=Q(res[i]);
    }
    A.clear();A.shrink_to_fit();std::vector<I> norms(nc);Q low=HUGE_VALQ,maxnorm=0;for(int c=0;c<nc;c++){norms[c]=cnorm(coeff.data()+c*N,N);assert(norms[c].b<2);maxnorm=fmaxq(maxnorm,norms[c].b);low=fminq(low,lowerpoly(coeff.data()+c*N,N).a);}
    std::cout<<"coefficient l1 max "<<dec(maxnorm)<<"\n";
    std::vector<I> hxi(n),hyi(ny);
#pragma omp parallel for schedule(static)
    for(int i=0;i<n;i++)hxi[i]=val(coeff.data()+(i/N)*N,X[i%N],N);
#pragma omp parallel for schedule(static)
    for(int j=0;j<ny;j++)hyi[j]=val(coeff.data()+(j/Qn)*N,Y[j%Qn],N);
    Q mx=0;
#pragma omp parallel reduction(max:mx)
    {
        std::vector<I> terms(ny);
#pragma omp for schedule(dynamic,8)
        for(int i=0;i<n;i++){
            I resi=(hxi[i]+dotrow(mid.data()+size_t(i)*ny,rad.data()+size_t(i)*ny,hyi,ny,terms)-I(1))*rt(x[i]);mx=fmaxq(mx,resi.absmax());
        }
    }
    mid.clear();mid.shrink_to_fit();rad.clear();rad.shrink_to_fit();
    // Lebesgue bound 3N; weight ratios <2; analytic OBS already includes 2(1+3N)*2600.
    I e0=I(2)*(I(3*N)*(I(mx)+I(5)/I(8)*rel)+obs);
    I e=I(8)/I(3)*I(fmaxq(e0.b,tail.b));
    put(out,"nodal",I(mx));put(out,"error",e);put(out,"lowerpoly",I(low));put(out,"firstnorm",norms[0]);
    if(pos){I v=I(low)-e/rt(d);put(out,"positivity",v);assert(v.a>0);}
    // Direct exact interval moments of approximate density; analytic quadrature and weighted residual added.
    std::vector<I> bt(ny),vt(ny),wt(ny);
#pragma omp parallel for schedule(static)
    for(int j=0;j<ny;j++){
        I p=HH*y[j],p2=sq(p),s=rt(I(1)+p2),D=I(2)*HH/(I(1)+p2),V=I(2)+I(2)*(I(1)+HH*p)/s,w=(co+si*p)/s;
        I hW=W[j]*hyi[j]*D;bt[j]=hW;vt[j]=hW*V;wt[j]=hW*w;
    }
    I B=widen(sum(bt),qerr+I(2)*e),V=widen(sum(vt),I(5)*qerr+I(12)*e),W0=widen(sum(wt),I(2)*qerr+I(2)*e);
    put(out,"B",B);put(out,"V",V);put(out,"W0",W0);
    out<<"COEFF "<<n<<"\n";for(Q c:coeff)out<<hex(c)<<"\n";
    if(pos){
        // Construct P-polynomial at the same rational Chebyshev nodes on eight equal t cells.
        std::vector<I> Pval(8*N);std::vector<Q> cp(8*N);
#pragma omp parallel
        {
            std::vector<I> terms(ny);
#pragma omp for schedule(dynamic,4)
            for(int i=0;i<8*N;i++){I t=I(2*(i/N)+1)/I(16)+z[i%N]/I(16);Pval[i]=gap_observe(d*t,yy,hyi,terms);}
        }
        for(int c=0;c<8;c++)for(int k=0;k<N;k++){
            Q s=0;for(int i=0;i<N;i++)s+=Pval[c*N+i].mid()*X[i][k].mid();cp[c*N+k]=s*Q(k==0?1:2)/Q(N);
        }
        Q pmx=0;for(int c=0;c<8;c++)for(int i=0;i<N;i++)pmx=fmaxq(pmx,(val(cp.data()+c*N,X[i],N)-Pval[c*N+i]).absmax());
        I pe=I(3*N)*(I(pmx)+I(15)*rel)+gapobs+I(50)*e;put(out,"Perror",pe);put(out,"Pnodal",I(pmx));
        out<<"PCOEFF "<<8*N<<"\n";for(Q c:cp)out<<hex(c)<<"\n";
    }
    std::cout<<"solve completed seconds "<<omp_get_wtime()-start<<"\n";
}
static void integrate(std::istream&in,std::ostream&out){
    int N,Qn,nc,ns;in>>N>>Qn>>nc>>ns;assert(N>=2&&Qn>0&&nc>0&&ns>0);
    std::vector<Q> c(size_t(nc)*N);for(Q&v:c)v=readQ(in);
    int nf;in>>nf;assert(nf==N+2);std::vector<std::vector<I>> f(8);for(auto&v:f)v=readV(in,nf);
    std::vector<I> terms(size_t(ns)*Qn);
    for(int j=0;j<ns;j++){
        int ci,fi;in>>ci>>fi;assert(0<=ci&&ci<nc&&0<=fi&&fi<8);
        for(int k=0;k<Qn;k++){
            I x=readI(in),w=readI(in),z1=readI(in),z2=readI(in);auto base=cheb(z1,N);I hv=val(c.data()+size_t(ci)*N,base,N),fv=f[fi].back();for(int l=nf-2;l>=0;l--)fv=fv*z2+f[fi][l];
            terms[size_t(j)*Qn+k]=w*hv*fv/p32(I(1)+sq(HH*x));
        }
    }
    put(out,"Jraw",sum(terms));
}
int main(int argc,char**argv){assert(argc>=4);assert(fegetround()==FE_TONEAREST);constants();std::ifstream in(argv[2]);std::ofstream out(argv[3]);assert(in&&out);std::cout<<std::unitbuf;if(std::strcmp(argv[1],"solve")==0){assert(argc==5);solve(in,out,argv[4]);}else if(std::strcmp(argv[1],"integrate")==0)integrate(in,out);else abort();out<<"DONE\n";}
