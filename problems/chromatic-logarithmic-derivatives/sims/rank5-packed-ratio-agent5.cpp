// Exact packed-cycle Hilbert-function curvature envelope. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using I=long long; using Z=__int128_t;
constexpr I Q=16384,W=1LL<<40,T=1LL<<20;
struct Rat { I n,d; Rat(I a=0,I b=1):n(a),d(b){assert(b>0&&a>=0);I g=gcd(a,b);n/=g;d/=g;} };
bool lessr(Rat a,Rat b){return Z(a.n)*b.d<Z(b.n)*a.d;}
Rat mix(Rat a,Rat b,I j,I k){return Rat((k-j)*a.n*b.d+j*b.n*a.d,k*a.d*b.d);}
I ceildiv(Z a,Z b){assert(a>=0&&b>0);Z c=(a+b-1)/b;assert(c<=INT64_MAX);return I(c);}
struct Moments{I lo,hi,s;};
struct Check {
 int d,k,D;vector<I>B;vector<Rat>q;I nodes=0;
 Check(int dd,int kk,vector<int>caps):d(dd),k(kk),D(dd-1){
  assert(d>=2&&d<=50&&caps.size()<=5);while(caps.size()<5)caps.push_back(D);
  B.assign(D+1,0);B[0]=1;for(int u:caps){assert(u>=1);vector<I>A(D+1);for(int j=0;j<=D;j++)for(int x=0;x<=min(u,j);x++)A[j]+=B[j-x];B.swap(A);}
  while(D>0&&!B[D])D--;B.resize(D+1);k=min(k,D);assert(k>=0);
  for(int j=1;j<=D;j++){assert(B[j]>0);if(j<D)assert(Z(B[j])*B[j]>=Z(B[j-1])*B[j+1]);}
  q.push_back(Rat());for(int j=D;j>k;j--){Rat x(B[j],B[j-1]);if(lessr(q.back(),x))q.push_back(x);}
 }
 Moments moment(int p,Rat cap){
  I l=W,h=W;Z sl=l,sh=h,ml=0,mh=0,ss=0;
  for(int j=1;j<=D;j++){
   Rat r(B[j],B[j-1]);if(j>k&&lessr(cap,r))r=cap;
   Z n=Z(p)*r.n,den=Z(Q)*r.d;l=I(Z(l)*n/den);h=ceildiv(Z(h)*n,den);
   assert(h<=Z(W+j)*B[j]);sl+=l;sh+=h;ml+=Z(j)*l;mh+=Z(j)*h;ss+=Z(j)*(j+1)*h;
  }
  return {I(Z(T)*ml/sh),ceildiv(Z(T)*mh,sl),ceildiv(Z(T)*ss,sl)};
 }
 bool rect(int a,int b,Rat l,Rat h){
  nodes++;array<Moments,4>m{moment(a,l),moment(a,h),moment(b,l),moment(b,h)};
  I lo=T*d,hi=0;for(auto u:m){lo=min(lo,u.lo);hi=max(hi,u.hi);}I t=(lo+hi)/2;
  Z v=Z(Q-a)*(Q-a),rhs=Z(T)*T*(Z(d)*v+Z(Q)*Q);
  for(auto u:m)if((Z(T)*u.s-2*Z(t)*u.lo+Z(t)*t)*v>=rhs)return false;return true;
 }
 bool qseg(int a,int b,Rat l,Rat h,int j=0,int dep=0){
  I den=1LL<<dep;Rat x=mix(l,h,j,den),y=mix(l,h,j+1,den);
  if(rect(a,b,x,y))return true;if(dep==12)return false;
  return qseg(a,b,l,h,2*j,dep+1)&&qseg(a,b,l,h,2*j+1,dep+1);
 }
 bool cell(int a,int b){
  if(Z(4*d+D*D)*Z(Q-a)*(Q-a)<4*(Z(d)*(Q-a)*(Q-a)+Z(Q)*Q))return true; // mu<=d, Var<=D^2/4
  if(q.size()==1)return rect(a,b,q[0],q[0]);
  for(size_t i=1;i<q.size();i++)if(!qseg(a,b,q[i-1],q[i]))return false;return true;
 }
 // Certified intervals [0,lo/Q], [hi/Q,1); any gap is UNKNOWN.
 pair<int,int> run(){
  int lo=0,hi=Q;for(int step:{256,64,16,4,1})while(lo<hi&&cell(lo,min(hi,lo+step)))lo=min(hi,lo+step);
  for(int step:{256,64,16,4,1})while(hi>lo&&cell(max(lo,hi-step),hi))hi=max(lo,hi-step);
  return {lo,hi};
 }
};
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage: packed_ratio d girth_lower [cycle_length_upper ...]\n";return 2;}
 int d=stoi(argv[1]),g=stoi(argv[2]);vector<int>c;for(int i=3;i<argc;i++){int x=stoi(argv[i]);assert(x>=g&&x>=3);c.push_back(x-2);}
 Check a(d,g-2,c);auto [lo,hi]=a.run();cout<<d<<' '<<g;for(int x:c)cout<<' '<<x+2;cout<<" : "<<lo<<' '<<hi<<" / "<<Q<<" nodes "<<a.nodes<<'\n';
}
