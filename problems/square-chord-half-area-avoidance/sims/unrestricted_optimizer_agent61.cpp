// Agent61: exact rational branch-and-bound for the unrestricted square-chord optimum.
// All pruning comparisons use integer interval arithmetic. Floating point is only a
// heuristic for choosing which valid dual inequality to try and its rational parameter.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using namespace std;
using Z=int64_t; using W=__int128_t; using U=__uint128_t;
constexpr Z S=Z(1)<<48;
constexpr int N=1<<15;
void need(bool x,const char* s){if(!x)throw runtime_error(s);}
Z ck(W x){need(x>=numeric_limits<Z>::min()&&x<=numeric_limits<Z>::max(),"integer overflow");return Z(x);}
Z fd(W a,W b){need(b>0,"nonpositive divisor");W q=a/b;if(a%b<0)--q;return ck(q);}
Z cd(W a,W b){return ck(-W(fd(-a,b)));}
struct I{
 Z l,h;
 I(Z n=0):l(ck(W(n)*S)),h(l){}
 static I raw(Z l,Z h){need(l<=h,"inverted interval");I a;a.l=l;a.h=h;return a;}
 static I pt(Z a){return raw(a,a);}
 static I rat(Z n,Z d){return raw(fd(W(n)*S,d),cd(W(n)*S,d));}
 friend I operator+(I a,I b){return raw(ck(W(a.l)+b.l),ck(W(a.h)+b.h));}
 friend I operator-(I a){return raw(ck(-W(a.h)),ck(-W(a.l)));}
 friend I operator-(I a,I b){return a+(-b);}
 friend I operator*(I a,I b){
  W p[]={W(a.l)*b.l,W(a.l)*b.h,W(a.h)*b.l,W(a.h)*b.h};
  return raw(fd(*min_element(p,p+4),S),cd(*max_element(p,p+4),S));
 }
 friend I operator/(I a,I b){
  if(b.h<0)return -(a/(-b));
  need(b.l>0,"division interval crosses zero");
  return a*raw(fd(W(S)*S,b.h),cd(W(S)*S,b.l));
 }
 bool zero()const{return l==0&&h==0;}
};
I sq(I a){if(a.l>=0||a.h<=0)return a*a;return I::raw(0,max(cd(W(a.l)*a.l,S),cd(W(a.h)*a.h,S)));}
uint64_t isqrt(U n){uint64_t r=0;for(uint64_t b=uint64_t(1)<<62;b;b>>=1){uint64_t q=r|b;if(U(q)*q<=n)r=q;}return r;}
I root(I a){
 need(a.l>=0,"negative square root"); U l=U(a.l)*S,h=U(a.h)*S;
 uint64_t x=isqrt(l),y=isqrt(h);if(U(y)*y<h)++y;
 return I::raw(ck(x),ck(y));
}
I log_unit(Z y){
 need(y>=S&&y<=2*S,"log range");
 I t=(I::pt(y)-1)/(I::pt(y)+1),p=t,t2=sq(t),sum=0;
 for(int j=0;j<32;j++){sum=sum+p/I(2*j+1);p=p*t2;}
 // Positive atanh tail <= 3 t^65, since 0<=t<=1/3.
 return I(2)*sum+I::raw(0,ck(W(3)*p.h));
}
I log_inv_raw(Z x){
 need(x>0&&x<=S,"log input");
 static const I log2=log_unit(2*S);
 int n=0;while(x<S){x*=2;++n;}
 I v=I(n)*log2-log_unit(x);return I::raw(max<Z>(0,v.l),v.h);
}
I log_inv(I x){return I::raw(log_inv_raw(x.h).l,log_inv_raw(x.l).h);}
struct HS{I C,H;};
HS hyper(I u){
 need(u.l>=0&&u.h<=5*S,"hyperbolic series range");
 I v=sq(u),c=1,h=u,C=c,H=h;
 for(int n=1;n<=32;n++){c=c*v/I((2*n-1)*(2*n));h=h*v/I((2*n)*(2*n+1));C=C+c;H=H+h;}
 I cn=c*v/I(65*66),hn=h*v/I(66*67);
 // Subsequent term ratios are <=25/(67*68)<1/2.
 C=C+I::raw(0,ck(W(2)*cn.h));H=H+I::raw(0,ck(W(2)*hn.h));
 return {C,H};
}
struct Val{I D,c,L,cp,T;};
Val scalar(I x,I k,I mu){
 if(x.zero())return {0,0,mu.zero()?I(0):I(1)/mu,0,mu.zero()?I(0):I(1)};
 I ell=log_inv(x);
 HS h=hyper(mu*ell);I T=h.H/h.C,c=root(x)/h.C;
 I D=I(2)*mu*x*T+x/2-k*sq(x)-I::rat(2,3)*sq(k)*sq(x)*x-I(2)*k*x;
 return {D,c,mu.zero()?ell:T/mu,c/x*(I::rat(1,2)+mu*T),T};
}
I sign_k(I m,I k){I mu=root(I::rat(1,4)-k);return k*m-mu*scalar(m,k,mu).T;}
I k_of(I m){
 Z l=I::rat(215,1000).l,h=I::rat(230,1000).h;
 need(sign_k(m,I::pt(l)).h<0&&sign_k(m,I::pt(h)).l>0,"k bracket");
 for(int n=0;n<48&&h-l>1;n++){Z z=(l+h)/2;I f=sign_k(m,I::pt(z));if(f.h<0)l=z;else if(f.l>0)h=z;else break;}
 return I::raw(l,h);
}
struct AP{I A,p;};
AP area_prob(I a,I k){
 I mu=root(I::rat(1,4)-k),ell=log_inv(a);
 HS h=hyper(mu*ell),h2=hyper(I(2)*mu*ell);
 I J=a/sq(h.C)*(ell/2+h2.H/(I(4)*mu));
 I A=1-a-I(4)*k*sq(a)-I::rat(4,3)*sq(k)*sq(a)*a-I(4)*k*J;
 I p=I::rat(4,3)*(a/2+sq(a)/4+k*sq(a)*a/3+J/2);
 return {A,p};
}
const I p0=I::rat(3458649,10000000);
void local_certificate(){
 I l=I::rat(4,25),u=I::rat(23,100);
 // k(m) is decreasing: hence 0.215<k(m)<0.230 on this interval.
 need(sign_k(u,I::rat(215,1000)).h<0,"lower k bound");
 need(sign_k(l,I::rat(230,1000)).l>0,"upper k bound");
 Z margin=numeric_limits<Z>::max();
 for(int j=215;j<230;j++){
  I k=I::raw(I::rat(j,1000).l,I::rat(j+1,1000).h),mu=root(I::rat(1,4)-k);
  Val vl=scalar(l,k,mu),vu=scalar(u,k,mu);
  I wa=sq(vu.cp)/(I(2)*vl.L),wo=I(1)/(I(8)*u)+k/2+sq(k)*l/2;
  // The alternating-cycle gap is increasing in both weights.
  I A=I::pt(wa.l),B=I::pt(wo.l);
  need(A.l>0&&B.l>0,"positive weights");
  I gap=A+B-root(sq(A)+sq(B));
  I curv=(I(2)*sq(mu)*(1+I(2)*mu*vl.T)/l+I(2)*k+I(4)*sq(k)*u)/4;
  margin=min(margin,gap.l-curv.h);
  need(gap.l>curv.h,"local spectral margin");
  need(sq(vl.T).h<I::rat(1,3).l,"monotone nesting");
 }
 I a=I::rat(194841329,1000000000),b=I::rat(194841331,1000000000);
 I ka=k_of(a),kb=k_of(b);
 need(area_prob(a,ka).A.l>S/2,"area lower endpoint");
 need(area_prob(b,kb).A.h<S/2,"area upper endpoint");
 AP ap=area_prob(I::raw(a.l,b.h),I::raw(kb.l,ka.h));
 need(ap.p.l>p0.h,"candidate probability exceeds global strict cutoff");
 cout<<"local certificate PASS; positive spectral margin >= "<<margin<<"/"<<S
     <<"; candidate p lower endpoint "<<ap.p.l<<"/"<<S<<"\n";
}
struct Approx{double D,c,L,cp;};
struct Table{
 int j; I k,mu,thr;double K,M,threshold;
 vector<Val> exact;vector<Approx> approximate;vector<unsigned char> have,got;
 Table(int j):j(j),k(I::rat(j,200)),mu(root(I::rat(50-j,200))),thr(1-I(12)*k*p0),
 K(j/200.),M(sqrt(max(0.,.25-K))),threshold(1-12*K*.3458649),
 exact(N+1),approximate(N+1),have(N+1),got(N+1){}
 const Val& v(int x){if(!have[x]){exact[x]=scalar(I::rat(x,N),k,mu);have[x]=1;}return exact[x];}
 const Approx& a(int x){
  if(!got[x]){
   double q=double(x)/N;
   if(!x)approximate[x]={0,0,M>0?1/M:1e100,0};
   else{double ell=log(1/q),T=tanh(M*ell),c=sqrt(q)/cosh(M*ell);
    approximate[x]={2*M*q*T+q/2-K*q*q-(2./3)*K*K*q*q*q-2*K*q,c,M>0?T/M:ell,c/q*(.5+M*T)};}
   got[x]=1;
  }return approximate[x];
 }
};
vector<Table> tables;
struct Box{array<int,8> l,u;};
int mid(const Box&x,int i){return (x.l[i]+x.u[i])/2;}
double O_r(const Box&x,int i,int h){int d=mid(x,i)-mid(x,h),s=mid(x,i)+mid(x,h);return s?double(d)/(2*s):0;}
double A_r(const Box&x,Table&t,int i,int h){
 if(t.mu.zero()&&(!x.l[i]||!x.l[h]))return 0;
 auto p=t.a(mid(x,i)),q=t.a(mid(x,h));double s=p.L+q.L;
 return s>0?(p.c-q.c)/s:0;
}
I rational_choice(double r){if(!isfinite(r)||abs(r)>16)r=0;return I::pt(ck(W(llround(r*S))));}
double approx_gap(const Box&x,Table&t){
 double f=0;for(int i=0;i<8;i++)f+=.5*min(t.a(x.l[i]).D,t.a(x.u[i]).D);
 for(int i=0;i<8;i++){
  int h=(i+1)%8;
  if(i%2==0){
   double d=double(max({0,x.l[i]-x.u[h],x.l[h]-x.u[i]}))/N;
   if(d>0)f+=d*d*(.25/(double(x.u[i]+x.u[h])/N)+t.K/2+t.K*t.K*(x.l[i]+x.l[h])/N/4);
  }else if(!t.mu.zero()||(x.l[i]&&x.l[h])){
   double d=max({0.,t.a(x.l[i]).c-t.a(x.u[h]).c,t.a(x.l[h]).c-t.a(x.u[i]).c});
   if(d>0)f+=d*d/(t.a(x.l[i]).L+t.a(x.l[h]).L);
  }
 }return f;
}
bool exact_gap(const Box&x,Table&t){
 I f=0;for(int i=0;i<8;i++)f=f+I::pt(min(t.v(x.l[i]).D.l,t.v(x.u[i]).D.l))/2;
 for(int i=0;i<8;i++){
  int h=(i+1)%8;
  if(i%2==0){
   int g=max({0,x.l[i]-x.u[h],x.l[h]-x.u[i]});
   if(g){I d=I::rat(g,N),s=I::rat(x.u[i]+x.u[h],N),r=I::rat(x.l[i]+x.l[h],N);
    f=f+sq(d)*(I(1)/(I(4)*s)+t.k/2+sq(t.k)*r/4);}
  }else if(!t.mu.zero()||(x.l[i]&&x.l[h])){
   Z g=max({Z(0),t.v(x.l[i]).c.l-t.v(x.u[h]).c.h,t.v(x.l[h]).c.l-t.v(x.u[i]).c.h});
   if(g){I den=t.v(x.l[i]).L+t.v(x.l[h]).L;f=f+sq(I::pt(g))/I::pt(den.h);}
  }
 }return f.l>t.thr.h;
}
double approx_dual(const Box&x,Table&t){
 double a[8]={},c[8]={},L[8]={},f=0;
 for(int i=0;i<8;i++){
  int h=(i+1)%8;
  if(i%2==0){
   double d=double(mid(x,i)-mid(x,h))/N,r=O_r(x,i,h),w=t.K/2+t.K*t.K*(x.l[i]+x.l[h])/N/4;
   a[i]+=r-r*r+2*w*d;a[h]+=-r-r*r-2*w*d;f-=w*d*d;
  }else{double r=A_r(x,t,i,h);c[i]+=2*r;c[h]-=2*r;L[i]-=r*r;L[h]-=r*r;}
 }
 for(int i=0;i<8;i++){
  int m=mid(x,i);auto v=t.a(m);
  auto ev=[&](int z){auto q=t.a(z);double cc=c[i]>=0?q.c:m?v.c+v.cp*(z-m)/N:t.a(x.u[i]).c;
   return .5*q.D+a[i]*double(z)/N+c[i]*cc+L[i]*q.L;};
  f+=min(ev(x.l[i]),ev(x.u[i]));
 }return f;
}
bool exact_dual(const Box&x,Table&t){
 I a[8],c[8],L[8],f=0;
 for(int i=0;i<8;i++){
  int h=(i+1)%8;
  if(i%2==0){
   I d=I::rat(mid(x,i)-mid(x,h),N),r=rational_choice(O_r(x,i,h));
   I w=t.k/2+sq(t.k)*I::rat(x.l[i]+x.l[h],N)/4;
   a[i]=a[i]+r-sq(r)+I(2)*w*d;a[h]=a[h]-r-sq(r)-I(2)*w*d;f=f-w*sq(d);
  }else{
   I r=rational_choice(A_r(x,t,i,h));
   c[i]=c[i]+I(2)*r;c[h]=c[h]-I(2)*r;L[i]=L[i]-sq(r);L[h]=L[h]-sq(r);
  }
 }
 for(int i=0;i<8;i++){
  int m=mid(x,i);
  auto ev=[&](int z){
   const Val&q=t.v(z);I val=q.D/2+a[i]*I::rat(z,N);
   if(!L[i].zero())val=val+L[i]*q.L;
   if(!c[i].zero()){
    need(c[i].l==c[i].h,"dual coefficient not exact");
    I cc=c[i].l>=0?q.c:m?t.v(m).c+t.v(m).cp*I::rat(z-m,N):t.v(x.u[i]).c;
    val=val+c[i]*cc;
   }
   return val;
  };
  f=f+I::pt(min(ev(x.l[i]).l,ev(x.u[i]).l));
 }return f.l>t.thr.h;
}
uint64_t nodes=0,local=0,pruned=0,invalid=0;int depthmax=0;
bool certify(Box x,int depth){
 ++nodes;depthmax=max(depthmax,depth);need(nodes<=10000000,"node budget exceeded");
 // The alternating cycle's dihedral symmetries act transitively; set x_0=min x.
 for(int i=1;i<8;i++){x.l[i]=max(x.l[i],x.l[0]);x.u[0]=min(x.u[0],x.u[i]);}
 for(int i=0;i<8;i++)if(x.l[i]>x.u[i]){++invalid;return true;}
 // Adjacent corner triangles with shared side have short intercept sum <=1.
 for(int i=0;i<8;i+=2){int h=(i+5)%8;
  if(x.l[i]+x.l[h]>N){++invalid;return true;}
  x.u[i]=min(x.u[i],N-x.l[h]);x.u[h]=min(x.u[h],N-x.l[i]);
 }
 int l=*min_element(x.l.begin(),x.l.end()),u=*max_element(x.u.begin(),x.u.end());
 if(25*l>=4*N&&100*u<=23*N){++local;return true;}
 for(int j=int(tables.size())-1;j>=0;j--){
  auto&t=tables[j];
  if((approx_gap(x,t)>t.threshold+1e-12&&exact_gap(x,t))||
     (approx_dual(x,t)>t.threshold+1e-12&&exact_dual(x,t))){++pruned;return true;}
 }
 int i=0;for(int j=1;j<8;j++)if(x.u[j]-x.l[j]>x.u[i]-x.l[i])i=j;
 if(x.u[i]-x.l[i]<=1){cerr<<"unresolved box:";for(int j=0;j<8;j++)cerr<<" ["<<x.l[j]<<","<<x.u[j]<<"]";cerr<<"\n";return false;}
 int m=mid(x,i);Box y=x;x.u[i]=m;y.l[i]=m;
 return certify(x,depth+1)&&certify(y,depth+1);
}
int main(){
 try{
  local_certificate();
  tables.reserve(31);for(int j=20;j<=50;j++)tables.emplace_back(j);
  Box x; x.l.fill(0);x.u.fill(N);
  need(certify(x,0),"global coverage failed");
  cout<<"GLOBAL INTERVAL CERTIFICATE PASS: nodes="<<nodes<<" strict-pruned="<<pruned
      <<" local="<<local<<" infeasible="<<invalid<<" max-depth="<<depthmax<<"\n";
  need(nodes==2*(pruned+local+invalid)-1,"tree coverage count");
 }catch(const exception&e){cerr<<"FAIL: "<<e.what()<<"\n";return 1;}
}
