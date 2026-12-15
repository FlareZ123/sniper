// Exact, solver-free joint two-mark rectangle separation verifier.
// C++17; all score arithmetic signed 128-bit, input magnitude <= 10^12.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using I=__int128_t; using A=array<int,4>; using V=array<I,4>;
const I NEG=-(I(1)<<100); const long long LIM=1000000000000LL;
long long binom(int n,int k){if(k<0||k>n||n<0)return 0;long long z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
int total(const A&c){return c[0]+c[1]+c[2]+c[3];}
int filter(const A&c,int p){int z=0;for(int m=0;m<4;m++)if((m&p)==p)z+=c[m];return z;}
long long count(const A&c,int a,int p){long long z=0;for(int u=0;u<4;u++)if((u&p)==p)z+=((__builtin_popcount(unsigned(u^p))&1)?-1:1)*binom(filter(c,u),a);assert(z>=0);return z;}
vector<A> profiles(int n,int cap,int e,bool left){vector<A>v;for(int a=0;a<=n;a++)for(int b=0;b<=n-a;b++)for(int c=0;c<=n-a-b;c++){A d{a,b,c,n-a-b-c};if(filter(d,1)>cap-1||filter(d,2)>cap-1||(e&&filter(d,3)>cap-2))continue;if(left&&filter(d,1)>filter(d,2))continue;v.push_back(d);}return v;}
vector<A> all_degrees(int n){vector<A>v;for(int a=0;a<=n;a++)for(int b=0;b<=n-a;b++)for(int c=0;c<=n-a-b;c++)for(int d=0;d<=n-a-b-c;d++)v.push_back({a,b,c,d});return v;}
vector<V> X(30);V Y[16][16];
void init(){X[0]={1,0,0,0};for(int i=0;i<29;i++){auto a=X[i];X[i+1]={-a[3],a[0],a[1]-3*a[3],a[2]};}for(int a=0;a<16;a++)for(int d=0;d<16&&a+d<30;d++){V z{};for(int i=0;i<=d;i++)for(int h=0;h<4;h++)z[h]+=binom(d,i)*X[a+i][h];Y[a][d]=z;}}
I dot(const V&x,const V&y){I z=0;for(int i=0;i<4;i++)z+=x[i]*y[i];return z;}
string dec(I x){if(!x)return"0";bool n=x<0;if(n)x=-x;string s;while(x){s.push_back(char('0'+x%10));x/=10;}if(n)s.push_back('-');reverse(s.begin(),s.end());return s;}
struct Moment{int a,b,p,u;long long w;};struct Bound{int a,b,M,sgn;long long w;};
struct Case{int r,q,k,e,nu;vector<pair<int,int>> forbid;vector<Bound> bounds;};
struct Dir{V ell;vector<Moment> mom;vector<Bound> bounds;};
bool legal(const Case&c,int a,int p,const A&d,bool left){int D=total(d);if(a+D>c.r)return false;if((p&1)&&a+filter(d,1)+1>c.r)return false;if((p&2)&&a+filter(d,2)+1>c.r)return false;if(c.e&&p==3&&a+filter(d,3)+2>c.r)return false;for(auto [f,g]:c.forbid)if(left?(a>=f&&D>=g):(D>=f&&a>=g))return false;for(auto b:c.bounds)if(b.sgn<0&&(left?binom(a,b.a)*binom(D,b.b):binom(a,b.b)*binom(D,b.a))>b.M)return false;if(c.nu&&!left&&p==3&&D==c.q)return false;return true;}
I score(const Case&c,const Dir&w,int a,int p,const A&d,bool left){I v=0;if(left){v=dot(w.ell,Y[a][total(d)]);if(p&1)v+=dot(w.ell,Y[a+1][filter(d,1)]);if(p&2)v+=dot(w.ell,Y[a+1][filter(d,2)]);if(c.e&&p==3)v+=dot(w.ell,Y[a+2][filter(d,3)]);}for(auto m:w.mom){if(left&&m.a==a&&m.p==p)v+=I(m.w)*count(d,m.b,m.u);if(!left&&m.b==a&&m.u==p)v-=I(m.w)*count(d,m.a,m.p);}if(left)for(auto b:w.bounds)if(a==b.a)v+=I(b.sgn)*b.w*binom(total(d),b.b);return v;}
bool fits(const A&d,const A&cap){for(int i=0;i<4;i++)if(d[i]>cap[i])return false;return true;}
vector<vector<I>> supports(const Case&c,const Dir&w,const vector<A>&caps,bool left){int n=left?c.r:c.q,own=left?c.q:c.k;auto D=all_degrees(n);vector<vector<I>>ans(caps.size(),vector<I>(own*4,NEG));for(int a=1;a<=own;a++)for(int p=0;p<4;p++){int j=(a-1)*4+p;vector<pair<A,I>>scores;for(auto d:D)if(legal(c,a,p,d,left))scores.push_back({d,score(c,w,a,p,d,left)});for(size_t i=0;i<caps.size();i++){I z=NEG;for(auto [d,v]:scores)if(fits(d,caps[i]))z=max(z,v);ans[i][j]=z;}}return ans;}
vector<vector<long long>> masses(const vector<A>&p,int n){vector<vector<long long>>v;for(auto c:p){vector<long long>x;for(int a=1;a<=n;a++)for(int m=0;m<4;m++)x.push_back(count(c,a,m));v.push_back(x);}return v;}
I scalar(const vector<I>&x,const vector<long long>&y){assert(x.size()==y.size());I z=0;for(size_t i=0;i<x.size();i++)if(y[i]){assert(x[i]>NEG);z+=x[i]*y[i];}return z;}
long long readw(){long long x;assert(bool(cin>>x));assert(-LIM<=x&&x<=LIM);return x;}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);init();int N;assert(bool(cin>>N));assert(1<=N&&N<=100);for(int cc=0;cc<N;cc++){
 Case c;int nf,nl,nu,nd;assert(bool(cin>>c.r>>c.q>>c.k>>c.e>>c.nu>>nf>>nl>>nu>>nd));assert(c.r==13&&c.q==8&&1<=c.k&&c.k<=c.r&&(c.e==0||c.e==1)&&(c.nu==0||c.nu==1)&&0<=nf&&nf<=20&&0<=nl&&nl<=20&&0<=nu&&nu<=20&&1<=nd&&nd<=10000);
 for(int i=0;i<nf;i++){int a,b;assert(bool(cin>>a>>b));assert(1<=a&&a<=c.q&&1<=b&&b<=c.r);c.forbid.push_back({a,b});}for(int i=0;i<nl+nu;i++){int a,b,M;assert(bool(cin>>a>>b>>M));assert(1<=a&&a<=c.q&&1<=b&&b<=c.r&&0<=M&&M<=binom(c.q,a)*binom(c.r,b));c.bounds.push_back({a,b,M,i<nl?1:-1,0});}
 // The certificate header is part of the mathematical statement; print it for exact audit.
 cout<<"case "<<cc+1<<" r="<<c.r<<" q="<<c.q<<" k="<<c.k<<" e="<<c.e<<" no_universal="<<c.nu<<" forbid";for(auto [a,b]:c.forbid)cout<<" ("<<a<<","<<b<<")";for(auto b:c.bounds)cout<<" N("<<b.a<<","<<b.b<<")"<<(b.sgn>0?">=":"<=")<<b.M;cout<<"\n";
 auto Q=profiles(c.q,c.q,c.e,true),K=profiles(c.r,c.r,c.e,false);auto ma=masses(Q,c.q),mb=masses(K,c.k);vector<vector<bool>>done(K.size(),vector<bool>(Q.size()));size_t remain=K.size()*Q.size();I worst=NEG;
 for(int j=0;j<nd;j++){
  Dir w;for(int i=0;i<4;i++)w.ell[i]=readw();int nm;assert(bool(cin>>nm));assert(0<=nm&&nm<=c.q*c.k*16);vector<bool>seen(c.q*c.k*16);for(int i=0;i<nm;i++){int a,b,p,u;assert(bool(cin>>a>>b>>p>>u));long long z=readw();assert(1<=a&&a<=c.q&&1<=b&&b<=c.k&&0<=p&&p<4&&0<=u&&u<4);int index=(((a-1)*c.k+b-1)*4+p)*4+u;assert(!seen[index]);seen[index]=true;w.mom.push_back({a,b,p,u,z});}w.bounds=c.bounds;I constant=0;for(auto&b:w.bounds){b.w=readw();assert(b.w>=0);constant-=I(b.sgn)*b.M*b.w;}
  auto L=supports(c,w,K,true),R=supports(c,w,Q,false);size_t hit=0;I maxneg=NEG;
  for(size_t b=0;b<K.size();b++){I pure=dot(w.ell,Y[0][c.r])+dot(w.ell,Y[1][filter(K[b],1)])+dot(w.ell,Y[1][filter(K[b],2)]);if(c.e)pure+=dot(w.ell,Y[2][filter(K[b],3)]);for(size_t a=0;a<Q.size();a++)if(!done[b][a]){I v=pure+constant+scalar(L[b],ma[a])+scalar(R[a],mb[b]);if(v<0){done[b][a]=true;--remain;++hit;maxneg=max(maxneg,v);worst=max(worst,v);}}}
  cout<<" direction "<<j+1<<" new="<<hit<<" remaining="<<remain<<" worst_new="<<dec(maxneg)<<"\n";
 }
 assert(remain==0);cout<<"PASS profiles "<<Q.size()<<" x "<<K.size()<<" = "<<Q.size()*K.size()<<", worst accepted margin "<<dec(worst)<<"\n";
 }string extra;assert(!(cin>>extra));}
