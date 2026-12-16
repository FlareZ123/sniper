// Exact small-group and ternary-line census for exponent-six proof.
// g++ -O3 -std=c++17 ExponentSix53Census.cpp -o sixcensus && ./sixcensus
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=__uint128_t;
using namespace std;
int need(int m){return (m+1)*(m+1)/4+1;}
int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
struct Group {
 int r,d,B,N,M; U full; array<U,4> mask{}; vector<array<int,9>> tm;
 Group(int r_,int d_):r(r_),d(d_),B(1<<r),N(d==1?3:9),M(B*N),full((U(1)<<M)-1),tm(N){
  assert(M<128);
  for(int j=0;j<r;j++)for(int x=0;x<M;x++)if(!(x>>j&1))mask[j]|=U(1)<<x;
  for(int t=0;t<N;t++)for(int s=0;s<N;s++)tm[t][s]=(t+s)%3+(d==2?3*((t/3+s/3)%3):0);
 }
 U shift(U x,int b,int t) const {
  for(int j=0;j<r;j++)if(b>>j&1)x=((x&mask[j])<<(1<<j))|((x&(~mask[j]&full))>>(1<<j));
  if(!t)return x;
  U z=0;for(int s=0;s<N;s++)z|=((x>>(B*s))&((U(1)<<B)-1))<<(B*tm[t][s]);return z;
 }
 bool aper(U x) const {
  int n=pop(x);if(n==M)return false;
  if(n%2==0)for(int b=1;b<B;b++)if(shift(x,b,0)==x)return false;
  if(n%3==0){if(shift(x,0,1)==x)return false;if(d==2)for(int t=3;t<=5;t++)if(shift(x,0,t)==x)return false;}
  return true;
 }
};
struct Pattern {array<uint8_t,16> n{};int m=0;U sums=1;bool canonical=false;array<uint8_t,16> w{};};
vector<array<int,16>> linear_maps(int r){
 int B=1<<r;vector<array<int,16>> out;array<int,16> f{};
 // Enumerate all ordered independent columns, extending the image of the span.
 auto rec=[&](auto&&self,int s)->void{
  if(s==r){out.push_back(f);return;}
  int span=1<<s;int seen=0;for(int i=0;i<span;i++)seen|=1<<f[i];
  for(int v=1;v<B;v++)if(!(seen>>v&1)){for(int i=0;i<span;i++)f[span+i]=f[i]^v;self(self,s+1);}
 };rec(rec,0);return out;
}
vector<Pattern> patterns(int r){
 Group g(r,1);vector<Pattern> out;Pattern p;auto rec=[&](auto&&self,int i,U sums,int m)->void{
  p.m=m;p.sums=sums;for(int u=1;u<g.B;u++){int c=0;for(int b=0;b<g.B;b++)if(__builtin_parity(u&b))c+=p.n[b];p.w[u]=c;}out.push_back(p);
  assert(pop(sums)>=need(m));
  for(int b=i;b<g.B;b++){
   U z=sums|g.shift(sums,b,1);if(!g.aper(z))continue;p.n[b]=1;self(self,b+1,z,m+1);
   if(b){U zz=z|g.shift(z,b,1);if(g.aper(zz)){p.n[b]=2;self(self,b+1,zz,m+2);}}
   p.n[b]=0;
  }
 };rec(rec,0,U(1),0);
 // Canonical flags only needed for rank <=3 plane search.
 if(r<=3){auto gl=linear_maps(r);for(auto &p:out){p.canonical=true;for(auto &f:gl){array<uint8_t,16> q{};for(int b=0;b<g.B;b++)q[f[b]]=p.n[b];if(q<p.n){p.canonical=false;break;}}}}
 int mx=0,ones=0;for(auto&p:out){mx=max(mx,p.m);ones=max(ones,int(p.w[1]));}
 cout<<"line r="<<r<<" patterns="<<out.size()<<" max="<<mx<<" primitive="<<ones<<endl;
 const int expected[5]={0,6,43,1053,106493};assert((int)out.size()==expected[r]);assert(mx==2*r+1&&ones==2*r);
 return out;
}
void plane(int r,int target,const vector<Pattern>&ps){
 Group g(r,2);const int dirs[4]={1,3,4,5};vector<vector<int>> by(2*r+2);for(int i=0;i<(int)ps.size();i++)by[ps[i].m].push_back(i);
 uint64_t visits[5]={};uint64_t periodic=0,large=0;
 // No minimal counterexample has a partial count exceeding the quotient cut.
 int Bmax=-1;for(int a=0;a<target;a++)if(2*need(a)<need(target))Bmax=a;
 int Amax=-1;for(int a=0;a<target;a++)if(min(3,target-a+1)*need(a)<need(target))Amax=a;
 int Zmax=-1;for(int a=0;a<target;a++)if((1<<r)*need(a)<need(target))Zmax=a;
 array<int,16> w{};int nzero=0;
 auto rec=[&](auto&&self,int j,int used,int cap,U sums)->void{
  ++visits[j];if(j==4){assert(used==target);if(g.aper(sums)&&pop(sums)<need(target)){cerr<<"COUNTEREXAMPLE candidate r="<<r<<" m="<<target<<" support="<<pop(sums)<<endl;abort();}return;}
  int rem=target-used;int lo=(rem+(4-j)-1)/(4-j),hi=min({cap,rem,Amax,2*r+1});
  for(int size=lo;size<=hi;size++)for(int idx:by[size]){
   auto&p=ps[idx];if(j==0&&!p.canonical)continue;
   if(nzero+p.n[0]>Zmax)continue;
   bool bad=false;for(int u=1;u<g.B;u++)if(used+size-w[u]-p.w[u]>Bmax){bad=true;break;}if(bad)continue;
   U z=sums;for(int b=0;b<g.B;b++)for(int k=0;k<p.n[b];k++)z|=g.shift(z,b,dirs[j]);
   if(pop(z)>=need(target)){large++;continue;}
   if(!g.aper(z)){periodic++;continue;}
   // If a smaller aperiodic subset already violates need, it is itself a counterexample.
   assert(pop(z)>=need(used+size)||used+size==target);
   for(int u=1;u<g.B;u++)w[u]+=p.w[u];nzero+=p.n[0];self(self,j+1,used+size,size,z);nzero-=p.n[0];for(int u=1;u<g.B;u++)w[u]-=p.w[u];
  }
 };rec(rec,0,0,2*r+1,U(1));cout<<"plane r="<<r<<" m="<<target<<" visits=";for(auto x:visits)cout<<x<<",";cout<<" periodic="<<periodic<<" large="<<large<<endl;
}
int main(){for(int r=1;r<=4;r++){auto ps=patterns(r);if(r==1)plane(r,7,ps);if(r==2)for(int m=8;m<=11;m++)plane(r,m,ps);if(r==3)for(int m=13;m<=16;m++)plane(r,m,ps);}cout<<"PASS small-group and line census"<<endl;}
