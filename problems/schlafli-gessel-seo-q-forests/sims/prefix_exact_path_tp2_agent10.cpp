// Exact finite path-score certificate for B*: interval arithmetic at 2^36,
// min-plus path optimization with rigorous floor costs at the same scale.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <limits>
#include <vector>
#include <tuple>
#include <cstdlib>
using namespace std;
using I64=int64_t; using I128=__int128_t;
constexpr I64 D=I64(1)<<36;
constexpr I64 INF=I64(1)<<61;
I64 flo(I128 a,I128 b){assert(b>0); I128 q=a/b; if(a<0&&a%b)--q; assert(q>=numeric_limits<I64>::min()&&q<=numeric_limits<I64>::max());return (I64)q;}
I64 cei(I128 a,I128 b){return -flo(-a,b);}
I64 checked(I128 a){assert(a>=numeric_limits<I64>::min()&&a<=numeric_limits<I64>::max());return (I64)a;}
struct I{I64 l,h; I():l(0),h(0){} I(I64 a,I64 b):l(a),h(b){assert(a<=b);} explicit I(int a):l(I64(a)*D),h(I64(a)*D){} };
I rat(int n,int d){return I(flo(I128(n)*D,d),cei(I128(n)*D,d));}
I operator+(I a,I b){return I(checked(I128(a.l)+b.l),checked(I128(a.h)+b.h));} I operator-(I a){return I(checked(-I128(a.h)),checked(-I128(a.l)));} I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){I128 p[4]={I128(a.l)*b.l,I128(a.l)*b.h,I128(a.h)*b.l,I128(a.h)*b.h};return I(flo(*min_element(p,p+4),D),cei(*max_element(p,p+4),D));}
I operator/(I a,I b){assert(b.l>0);I128 x=I128(a.l)*D,y=I128(a.h)*D;return I(min(flo(x,b.l),flo(x,b.h)),max(cei(y,b.l),cei(y,b.h)));}
I sq(I a){if(a.l>=0)return a*a;if(a.h<=0)return (-a)*(-a);return I(0,cei(max(I128(a.l)*a.l,I128(a.h)*a.h),D));}
I pos(I a){return I(max<I64>(0,a.l),max<I64>(0,a.h));}
I atan_inv(int m){
 // alternating arctan series through exponent 65; remainder <= next term
 I x=rat(1,m),x2=sq(x),p=x,s;
 for(int k=0;k<=32;k++){I v=p/I(2*k+1);s=(k&1)?s-v:s+v;p=p*x2;}
 I rem=p/I(67);return s+I(-rem.h,0);
}
I pi(){return I(16)*atan_inv(5)-I(4)*atan_inv(239);}
I sin_bound(I x){
 I x2=sq(x),p=x,s;
 // k=0..14, positive last term, next term negative
 for(int k=0;k<=14;k++){s=(k&1)?s-p:s+p;p=p*x2/I((2*k+2)*(2*k+3));}
 return s+I(-p.h,0);
}
I cos_bound(I x){
 I x2=sq(x),p=I(1),s;
 for(int k=0;k<=14;k++){s=(k&1)?s-p:s+p;p=p*x2/I((2*k+1)*(2*k+2));}
 return pos(s+I(-p.h,0));
}
struct Root {I V,dia2;int k,m,mult;};
vector<vector<Root>> roots;
void init_roots(int M){
 roots.resize(M+1);I p=pi();
 assert(p.l>rat(314159,100000).h&&p.h<rat(314160,100000).l);
 for(int m=2;m<=M;m++)for(int k=1;k<=m/2;k++){
  I t=p*rat(k,m),s=sin_bound(t),co=cos_bound(t);assert(s.l>0);
  I V=rat(1,4)/sq(s),dia2=sq((I(1)+co/s)*rat(1,2));
  roots[m].push_back({V,dia2,k,m,2*k==m?1:2});
 }
}
struct Weights{
 I L,C,invL;
 vector<I> qpre,evenpre,vpre;
 Weights(int R,int M):qpre(M+1),evenpre(R+1),vpre(R+1){
  L=rat(8*R,25)+rat(1,2)+rat(1,5*R);C=L+I(1);invL=I(1)/L;
  I invL2=sq(invL),fac=I(1)-invL*rat(1,2);
  for(int m=1;m<=M;m++){
   I w,even;
   for(const auto& z:roots[m]){
    I v=I(z.mult)*z.V*pos(fac-z.dia2*invL2);
    w=w+v;if((z.k&1)&&(m%2==0))even=even+v;
   }
   qpre[m]=qpre[m-1]+w;
   if(m%2==0&&m/2<=R){int d=m/2;evenpre[d]=evenpre[d-1]+even;vpre[d]=vpre[d-1]+rat(d*d,4);}
  }
 }
 I wq(int m)const{assert(m>=1&&m<(int)qpre.size());return qpre[m]-qpre[m-1];}
 I baseline(int n,int h,int j,int rho)const{
  assert(rho>=j); return (qpre[n+j]-qpre[n-h]-qpre[j]-evenpre[rho]+vpre[rho]-vpre[j])*invL;
 }
};
struct State{I64 v[2][2]; State(){for(auto& x:v)for(auto& y:x)y=INF;}};
inline void relax(State& dst,const State& src,I64 b,I64 s){
 if(src.v[0][0]!=INF)dst.v[0][0]=min(dst.v[0][0],src.v[0][0]+b);
 if(src.v[0][1]!=INF)dst.v[0][1]=min(dst.v[0][1],src.v[0][1]+b);
 if(src.v[1][0]!=INF)dst.v[1][0]=min(dst.v[1][0],src.v[1][0]+s);
 if(src.v[1][1]!=INF)dst.v[1][1]=min(dst.v[1][1],src.v[1][1]+s);
}
inline void bear(State& dst){for(auto& x:dst.v){x[1]=min(x[1],x[0]);x[0]=INF;}}
struct Result{array<I64,2> base{INF,INF},sgn{INF,INF};};
// Compute minima of mu-C(3(h-j)-s) and its signed-pole version.
vector<vector<Result>> path_scores(int n,int H,int R,const Weights& w){
 vector<vector<Result>> res(H+1,vector<Result>(R+1));
 vector<array<I64,2>> B1(H+1),B2(H+1);
 vector<vector<array<I64,2>>> wc(H+1,vector<array<I64,2>>(R+1));
 // B rises depend on layer a and new label d, W on old label d and a.
 vector<I64> negB(R+1),negW(R+1);
 for(int d=1;d<=R;d++){
  negB[d]=(-rat(d*d,4)*w.invL).l;
  negW[d]=(-rat(d*d+(d+1)*(d+1),4)*w.invL).l;
 }
 for(int a=1;a<=H;a++){
  B1[a]={rat(3*(a-1),2).l,rat(3*(a-1),2).l};
  B2[a]={rat(3*(a-1)+2,2).l,rat(3*(a-1)+2,2).l};
  for(int d=1;d<R;d++){
   int i=a+d-1,U=n-2*a+i+1;
   if(i>=H)continue;assert(U>=1);
   I gain=rat(n,2)+w.C+I(a-1);
   wc[a][d]={gain.l,checked(I128(gain.l)+negW[d]+(w.wq(U)*w.invL).l)};
  }
 }
 for(int j=1;j<=R;j++){
  vector<State> cur(H+1),tmp(H+1);cur[j].v[0][0]=cur[j].v[1][0]=0;
  for(int a=1;a<=H;a++){
   int hi=min(H,a+R-1);
   // Each no-rise is free in the score after the baseline budget telescopes.
   tmp=cur;
   for(int i=a;i<hi;i++){int d=i-a+2;relax(tmp[i+1],cur[i],B1[a][0],B1[a][1]+negB[d]);}
   cur=tmp;
   for(int i=a;i<hi;i++){int d=i-a+2;relax(cur[i+1],tmp[i],B2[a][0],B2[a][1]+negB[d]);}
   for(int i=a;i<hi;i++){int d=i-a+1;relax(cur[i+1],cur[i],wc[a][d][0],wc[a][d][1]);}
   // Maximum label is attained at the end of some W stage.
   if(a+R-1<=H)bear(cur[a+R-1]);
   if(a>=j){
    I fixed=rat(n*(a+j),2)-I(j)-I(3*(a-j))*w.C;
    for(int f=0;f<2;f++){
     if(cur[a].v[0][f]!=INF)res[a][j].base[f]=checked(I128(cur[a].v[0][f])+fixed.l);
     if(cur[a].v[1][f]!=INF){int rho=f?max(j,R-1):j;res[a][j].sgn[f]=checked(I128(cur[a].v[1][f])+fixed.l+w.baseline(n,a,j,rho).l);}
    }
   }
   cur[a]=State();
  }
 }
 return res;
}
// Check all nontrivial pairs h1<h2=H, j1<j2<=h1, with at least one path bearing R.
// Prefix minima over j1 and h1 make this quadratic per (n,R), not a minor census.
struct Bad{int n,h,r,kind,j2; I64 val;};
vector<Bad> failures;
I64 bestmargin=INF;
uint64_t cases=0;
void check(int n,int H,int R,const Weights& w,vector<vector<Result>>& v,int hmin){
 I64 extra=(I(3)*w.C).l;
 for(int kind=0;kind<2;kind++){
  vector<array<I64,2>> pref(R+1,{INF,INF});
  for(int h=1;h<=H;h++){
   if(h>=hmin&&n*25<68*h+350){
    I64 worst=INF;int jbad=-1;
    for(int j=2;j<=min(h-1,R);j++){
     const auto& b=kind?v[h][j].sgn:v[h][j].base;
     // either row reaches R, or both; pref[0] includes both types.
     I64 x=INF;
     if(pref[j][0]!=INF&&b[1]!=INF)x=min(x,pref[j][0]+b[1]);
     I64 bmin=min(b[0],b[1]);if(pref[j][1]!=INF&&bmin!=INF)x=min(x,pref[j][1]+bmin);
     if(x<worst){worst=x;jbad=j;}
    }
    if(worst!=INF){cases++;I64 val=worst+extra;bestmargin=min(bestmargin,val);if(val<0)failures.push_back({n,h,R,kind,jbad,val});}
   }
   I64 all=INF,bearing=INF;
   for(int j=1;j<=min(h,R);j++){
    if(j>=2){pref[j][0]=min(pref[j][0],all);pref[j][1]=min(pref[j][1],bearing);}
    const auto& a=kind?v[h][j].sgn:v[h][j].base;
    all=min(all,min(a[0],a[1]));bearing=min(bearing,a[1]);
   }
  }
 }
}
int main(int argc,char** argv){
 int Hcap=argc>1?atoi(argv[1]):79,nmin=argc>2?atoi(argv[2]):11,nmax=argc>3?atoi(argv[3]):(68*Hcap+349)/25,hmin=argc>4?atoi(argv[4]):11;
 assert(Hcap>=hmin&&Hcap<=150&&nmin<=nmax);int M=nmax+Hcap+2;
 init_roots(max(M,2*Hcap));vector<Weights> ws;ws.reserve(Hcap+1);for(int R=1;R<=Hcap;R++)ws.emplace_back(R,max(M,2*Hcap));
 for(int n=nmin;n<=nmax;n++){
  int H=min(n,Hcap);size_t old=failures.size();
  for(int R=2;R<=H;R++){
   auto v=path_scores(n,H,R,ws[R-1]);check(n,H,R,ws[R-1],v,hmin);
  }
  cout<<"n="<<n<<" H="<<H<<" failures="<<failures.size()-old<<" cumulative="<<failures.size()<<" cases="<<cases<<endl;
 }
 cout<<"TOTAL cases="<<cases<<" failures="<<failures.size()<<" min="<<bestmargin<<"/"<<D<<endl;
 for(auto b:failures)cout<<"BAD "<<b.n<<" "<<b.h<<" "<<b.r<<" "<<b.kind<<" "<<b.j2<<" "<<b.val<<"\n";
}
