// Exact fixed-point interval census for the centered Jenkins norm obstruction.
// GMP, no floating-point arithmetic. Compile g++ -O3 -std=c++17 ... -lgmpxx -lgmp.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using Z=mpz_class;
constexpr unsigned PREC=192;
const Z SCALE=Z(1)<<PREC, SCALE2=Z(1)<<(2*PREC);
Z fd(const Z&a,const Z&b){Z q;mpz_fdiv_q(q.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return q;}
Z cd(const Z&a,const Z&b){Z q;mpz_cdiv_q(q.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return q;}
Z fs(const Z&a){Z q;mpz_fdiv_q_2exp(q.get_mpz_t(),a.get_mpz_t(),PREC);return q;}
Z cs(const Z&a){Z q;mpz_cdiv_q_2exp(q.get_mpz_t(),a.get_mpz_t(),PREC);return q;}
Z isq(const Z&a){assert(a>=0);Z q;mpz_sqrt(q.get_mpz_t(),a.get_mpz_t());return q;}
Z powz(Z a,unsigned n){Z q;mpz_pow_ui(q.get_mpz_t(),a.get_mpz_t(),n);return q;}
struct I{
 Z l,u;
 I():l(0),u(0){}
 I(long a):l(Z(a)<<PREC),u(l){}
 explicit I(const Z&a):l(a<<PREC),u(l){}
 static I raw(const Z&a,const Z&b){assert(a<=b);I q;q.l=a;q.u=b;return q;}
 static I rat(const Z&a,const Z&b){assert(b>0);return raw(fd(a<<PREC,b),cd(a<<PREC,b));}
 I operator-()const{return raw(-u,-l);}
 I abs()const{return l>=0?*this:u<=0?-*this:raw(0,std::max(Z(-l),u));}
 bool has0()const{return l<=0&&u>=0;}
 I inv()const{assert(!has0());return raw(fd(SCALE2,u),cd(SCALE2,l));}
 I sqrt()const{assert(l>=0);Z a=isq(l<<PREC),b=isq(u<<PREC);if(b*b!=(u<<PREC))++b;return raw(a,b);}
 Z ceil_lo()const{return cs(l);} Z floor_hi()const{return fs(u);}
};
I operator+(const I&a,const I&b){return I::raw(a.l+b.l,a.u+b.u);}
I operator-(const I&a,const I&b){return a+-b;}
I operator*(const I&a,const I&b){Z x=a.l*b.l,y=a.l*b.u,z=a.u*b.l,w=a.u*b.u;return I::raw(fs(std::min({x,y,z,w})),cs(std::max({x,y,z,w})));}
I operator*(const I&a,const Z&b){return b>=0?I::raw(a.l*b,a.u*b):I::raw(a.u*b,a.l*b);}
I operator*(const I&a,long b){return a*Z(b);} I operator*(long b,const I&a){return a*b;}
I operator/(const I&a,const I&b){return a*b.inv();}
I operator/(const I&a,const Z&b){assert(b>0);return I::raw(fd(a.l,b),cd(a.u,b));}
I operator/(const I&a,long b){return a/Z(b);}
I ipow(I a,unsigned n){I q(1);while(n){if(n&1)q=q*a;n>>=1;if(n)a=a*a;}return q;}
I sym(const I&a){assert(a.u>=0);return I::raw(-a.u,a.u);}
I hull0(const I&a){return I::raw(std::min(Z(0),a.l),std::max(Z(0),a.u));}
bool meet(I &a,const I&b){Z l=std::max(a.l,b.l),u=std::min(a.u,b.u);if(l>u)return false;a=I::raw(l,u);return true;}
struct Aff{Z a,b,d;I eval(const I&r)const{return (r*a+I(b))/d;} I der()const{return I::rat(a,d);}};
Z Zs(const char*x){return Z(x);}
struct Coeff{Aff B,C,D3,D4;explicit Coeff(long j){Z J(j),j2=J*J,j3=j2*J,j4=j2*j2;
 B={2*(46488*J-63000),2*(-22375*J+12363),2625};
 C={-361152000* j2+Zs("11225021184")*J,717265625*j2+Zs("2774051550")*J+Zs("5295736809"),172265625};
 D3={64*(Zs("247166812500")*j3-Zs("13517875105200")*j2+Zs("25608725359308")*J),64*(-Zs("150244140625")*j3-Zs("1247756915625")*j2-Zs("26245638698850")*J+Zs("14098693871808")),Zs("11304931640625")};
 D4={-64*(Zs("294503323406250000")*j4-Zs("28477346592939142500")*j3+Zs("148207147801114613400")*j2+Zs("171271944374662529532")*J),-64*(-Zs("113455684814453125")*j4-Zs("2001077454655312500")*j3-Zs("111629745517095349875")*j2+Zs("32630307092723312550")*J+Zs("219336320783413732032")),Zs("21217943572998046875")};
 }};
constexpr int MOD=288;
std::vector<uint8_t> goodT(MOD*MOD*MOD);std::array<std::vector<int>,MOD> goodK;
int mod(long x,int m=MOD){x%=m;return x<0?x+m:x;}
size_t idx(int j,int k,int t){return ((size_t)j*MOD+k)*MOD+t;}
void congruences(){
 for(long t=0;t<MOD;t++)for(long z=0;z<MOD;z++)for(long y=0;y<MOD;y++){
  if((y-z-t-1)%2)continue;
  long T=t*t%MOD,j=mod(6*y*y-30*z*z-24*z+5*(T-1));
  long k=mod(126000*j*z*z+126000*z*T+65625*T*T+2*((46488*j-63000)*z-22375*j*T+12363*T));
  goodT[idx(j,k,t)]=1;
 }
 for(int j=0;j<MOD;j++)for(int k=0;k<MOD;k++)for(int t=0;t<MOD;t++)if(goodT[idx(j,k,t)]){goodK[j].push_back(k);break;}
}
struct Counts{uint64_t congr=0,outside=0,branches=0,kcount=0,exactlimit=0,sign=0,empty=0,tcount=0,tcongr=0,zcount=0,square=0,unresolved=0;};
Z firstres(const Z&lo,int res){return lo+mod(res-(long)mpz_fdiv_ui(lo.get_mpz_t(),MOD));}
Z frontier(long V,const Z&Q){auto ok=[&](const Z&t){Z x=t*t/V;return Q>x+2*t&&(Q-x-2*t)*(Q-2*t)>(x+t)*(x+2*t);};Z l=0,h=1;while(ok(h))h*=2;while(h-l>1){Z m=(l+h)/2;if(ok(m))l=m;else h=m;}assert(ok(l)&&!ok(l+1));return l;}
int main(int argc,char**argv){
 if(argc!=3&&argc!=5){std::cerr<<"V T0 [jmin jmax]\n";return 2;}long Vmax=std::stol(argv[1]);Z t0(argv[2]),T0=t0*t0;
 assert(Vmax>=2&&Z(Vmax)*100<=t0);Z V4=powz(Z(Vmax),4);assert(1600*V4<T0);assert(50*24*V4<3*T0*(50-24));assert(8*V4<T0);
 long jmin=-(25*Vmax*Vmax+48*Vmax)/48-1;
 long start=argc==5?std::stol(argv[3]):jmin,stop=argc==5?std::stol(argv[4]):0;assert(jmin<=start&&start<=stop&&stop<=0);
 const I w0=I::rat(1,T0),g=I::rat(16*V4,T0),VmaxI(Vmax),minV=I::rat(3,2),Tmin(T0);
 congruences();Counts c;
 for(long j=start;j<=stop;j++){
  int jm=mod(j);if(goodK[jm].empty()){c.congr+=2;continue;}
  Z disc=2304-4800*Z(j);I sd=I(disc).sqrt();Coeff f(j);
  for(int sg:{-1,1}){
   I v0=(I(-48)+sd*sg)/50,av=v0.abs();
   if(av.u+g.u<minV.l||av.l-g.u>VmaxI.u){c.outside++;continue;}
   c.branches++;assert(av.l>0);Z Vu=std::min(VmaxI.u,Z(av.u+g.u));I V=I::raw(Vu,Vu),r=v0.inv();
   I L=f.C.eval(r)*(-2625),pp=r*(96*Z(j))+I(48),b1=-f.B.eval(r)/pp;
   I M=(f.C.der()*b1+f.D3.eval(r))*(-2625),E=ipow(V,8)*Zs("8000000000");
   I ki=L+hull0(M*w0)+sym(E*w0*w0);Z kl=ki.ceil_lo(),kh=ki.floor_hi();if(kl>kh)continue;
   bool haveQ=false;I Q,E3;
   for(int km:goodK[jm])for(Z k=firstres(kl,km);k<=kh;k+=MOD){
    c.kcount++;I G=I(k)-L;
    if(G.has0()){
     Z q=isq(disc);bool exact=false;if(q*q==disc){Z vn=-48+sg*q;if(vn!=0){Z a=f.C.a*50+f.C.b*vn;exact=k*f.C.d*vn==-2625*a;}}
     I mabs=M.abs(),bound=E*w0;if(exact&&!M.has0()&&mabs.l>bound.u){c.exactlimit++;continue;}
     std::cout<<"UNRESOLVED zero gap j="<<j<<" sg="<<sg<<" K="<<k<<"\n";c.unresolved++;continue;
    }
    I Qt=(M+sym(E*w0))/G;if(Qt.l<Tmin.l)Qt.l=Tmin.l;if(Qt.l>Qt.u){c.sign++;continue;}
    if(!haveQ){I b2=-(b1*b1*(48*Z(j))+f.B.der()*b1+f.C.eval(r))/pp;Q=(f.C.der()*b2+f.D3.der()*b1+f.D4.eval(r))*(-2625);E3=ipow(V,10)*Zs("2000000000000");haveQ=true;}
    bool ok=true;for(int step=0;step<3;step++){I inv=Qt.inv();I next=(M+Q*inv+sym(E3*inv*inv))/G;if(!meet(Qt,next)){ok=false;break;}}
    if(!ok){c.empty++;continue;}
    I ti=Qt.sqrt();Z tl=ti.ceil_lo(),th=ti.floor_hi();if(tl<t0)tl=t0;if(tl>th){c.empty++;continue;}
    if(th-tl>1000000){std::cout<<"UNRESOLVED wide t j="<<j<<" K="<<k<<" "<<tl<<" "<<th<<"\n";c.unresolved++;continue;}
    for(Z t=tl;t<=th;++t){c.tcount++;int tm=mpz_fdiv_ui(t.get_mpz_t(),MOD);if(!goodT[idx(jm,km,tm)]){c.tcongr++;continue;}
     Z T=t*t;I zi=r*T+b1+sym(ipow(V,3)*7000/T);Z zl=zi.ceil_lo(),zh=zi.floor_hi();if(zh-zl>1000000){c.unresolved++;continue;}
     for(Z z=zl;z<=zh;++z){c.zcount++;if(z==0||abs(z)*Vmax<T||3*abs(z)>=2*T)continue;Z A=30*z*z+24*z-5*(T-1)+j;if(A<0||A%6!=0)continue;Z q=isq(A/6);if(6*q*q!=A)continue;c.square++;std::cout<<"UNRESOLVED square j="<<j<<" sg="<<sg<<" K="<<k<<" t="<<t<<" z="<<z<<" yabs="<<q<<"\n";c.unresolved++;}
    }
   }
  }
  if(j%1000000==0)std::cerr<<"progress j="<<j<<" branches="<<c.branches<<" K="<<c.kcount<<" t="<<c.tcount<<"\n";
 }
 assert(c.congr+c.outside+c.branches==2*(uint64_t)(stop-start+1));
 std::cout<<"V="<<Vmax<<" T0="<<t0<<" j="<<start<<".."<<stop<<" congr="<<c.congr<<" outside="<<c.outside<<" branches="<<c.branches<<" K="<<c.kcount<<" exactlimit="<<c.exactlimit<<" sign="<<c.sign<<" empty="<<c.empty<<" t="<<c.tcount<<" tcongr="<<c.tcongr<<" z="<<c.zcount<<" square="<<c.square<<" unresolved="<<c.unresolved<<"\n";
 if(c.unresolved==0){std::cout<<"COMPLETE RANGE"<<"\n";if(start==jmin&&stop==0)std::cout<<"frontiers "<<frontier(Vmax,Zs("3999999999999999887"))<<" "<<frontier(Vmax,Zs("99999999999999999989"))<<"\n";}else std::cout<<"INCOMPLETE\n";
 return c.unresolved?1:0;
}
