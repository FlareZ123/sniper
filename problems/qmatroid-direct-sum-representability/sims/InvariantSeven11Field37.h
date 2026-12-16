// Field and orbit routines for InvariantSeven11Agent37.cpp (q=11 only).
#include <array>
#include <vector>
#include <random>
#include <iostream>
#include <algorithm>
#include <chrono>
#include <bit>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int Q=11,N=21;
constexpr int powi(int q,int n){int r=1;while(n--)r*=q;return r;}
constexpr int E=powi(Q,7),ORBS=(E-Q)/(7*Q*(Q*Q-1));
array<int,7> mp={4,1,0,0,0,0,0};
int sm[Q][Q],sa[Q][Q],sn[Q],si[Q];array<array<array<int,7>,7>,7> FB;
int pcode(const array<int,7>&v){int c=0;for(int j=6;j>=0;j--)c=c*Q+v[j];return c;}
array<int,7> digs(int c){array<int,7>v{};for(int j=0;j<7;j++,c/=Q)v[j]=c%Q;return v;}
int mul(int a,int b){auto x=digs(a),y=digs(b);array<int,13>c{};for(int i=0;i<7;i++)for(int j=0;j<7;j++)c[i+j]+=x[i]*y[j];for(int i=12;i>=7;i--){int d=c[i]%Q;if(d){c[i-7]+=(Q-d)*mp[0];c[i-6]+=(Q-d)*mp[1];}}array<int,7>v{};for(int j=0;j<7;j++)v[j]=c[j]%Q;return pcode(v);}
int ppow(int a,int e){int r=1;while(e){if(e&1)r=mul(r,a);a=mul(a,a);e>>=1;}return r;}
int inv(int a){assert(a);return ppow(a,E-2);}
int add(int a,int b){auto x=digs(a),y=digs(b);for(int j=0;j<7;j++)x[j]=(x[j]+y[j])%Q;return pcode(x);}
int scale(int a,int k){auto x=digs(a);for(int j=0;j<7;j++)x[j]=x[j]*k%Q;return pcode(x);}
int frob(int a,int i=1){auto x=digs(a);array<int,7>r{};for(int j=0;j<7;j++)if(x[j])for(int k=0;k<7;k++)r[k]+=x[j]*FB[i][j][k];for(auto&c:r)c%=Q;return pcode(r);}
void setup(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){sm[a][b]=a*b%Q;sa[a][b]=(a+b)%Q;if(sa[a][b]==0)sn[a]=b;if(sm[a][b]==1)si[a]=b;}for(int j=0;j<7;j++){int a=powi(Q,j);for(int i=0;i<7;i++,a=ppow(a,Q))FB[i][j]=digs(a);}}
vector<int>reps;
void orbits(bool useFrob=true){reps.clear();vector<bool>seen(E);int count=0;for(int a=Q;a<E;a++){if(seen[a])continue;reps.push_back(a);int l=a;for(int f=0;f<(useFrob?7:1);f++,l=frob(l)){for(int j=0;j<Q+1;j++){int v=j==Q?l:inv(l-l%Q+(l%Q+j)%Q);for(int s=1;s<Q;s++){int z=scale(v,s),h=z-z%Q;for(int t=0;t<Q;t++){int b=h+(z%Q+t)%Q;assert(b>=Q&&!seen[b]);seen[b]=true;count++;}}}}}assert(reps.size()==size_t(useFrob?ORBS:7*ORBS)&&count==E-Q);cerr<<"orbits="<<reps.size()<<endl;}
using Codes=array<int,3>;using B=array<Codes,10>;using R=array<int,N>;
R row(Codes a){R r{};for(int j=0;j<3;j++){auto z=digs(a[j]);copy(z.begin(),z.end(),r.begin()+7*j);}return r;}
R multrow(Codes a,int mu){for(auto &x:a)x=mul(x,mu);return row(a);}
Codes fc(Codes a){for(auto&x:a)x=frob(x);return a;}
int rankadd(R v,array<R,N>&piv){for(int i=0;i<N;i++){int a=v[i];if(!a)continue;if(!piv[i][i]){int k=si[a];for(int j=i;j<N;j++)v[j]=v[j]*k%Q;piv[i]=v;return 1;}for(int j=i;j<N;j++)v[j]=(v[j]+(Q-a)*piv[i][j])%Q;}return 0;}
array<int,2>generators;
void components_setup(){vector<array<int,4>> polys;for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)for(int c=1;c<Q;c++){array<int,4>f={c,b,a,1};array<int,7>p;fill(p.begin(),p.end(),1);for(int i=6;i>=3;i--){int k=p[i];for(int j=0;j<4;j++)p[i-3+j]=(p[i-3+j]+(Q-k)*f[j])%Q;}bool ok=true;for(auto v:p)if(v)ok=false;if(ok){bool ir=true;for(int t=0;t<Q;t++){int v=0;for(int j=3;j>=0;j--)v=(v*t+f[j])%Q;if(!v)ir=false;}if(ir)polys.push_back(f);}}assert(polys.size()==2);for(int k=0;k<2;k++){auto f=polys[k];cerr<<"factor "<<k<<"="<<f[0]<<","<<f[1]<<","<<f[2]<<",1"<<endl;int g=1;for(;g<E;g++){int a=g,r=0;for(int j=0;j<4;j++,a=frob(a))r=add(r,scale(a,f[j]));if(!r)break;}assert(g<E);generators[k]=g;cerr<<"component generator="<<g<<endl;}}
int score(const B&b,int cutoff=1){array<R,N>base{};for(auto v:b)if(!rankadd(row(v),base))return 100000;int bad=0;for(int mu:reps){auto piv=base;bool fail=false;for(auto v:b)if(!rankadd(multrow(v,mu),piv)){fail=true;break;}if(fail&&++bad>=cutoff)return bad;}return bad;}
