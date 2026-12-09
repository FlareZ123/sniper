#include <array>
#include <vector>
#include <atomic>
#include <cstdint>
#include <cassert>
#include <algorithm>
#include <iostream>
#include <cstdlib>
#include <omp.h>
using namespace std;using U=uint64_t;
constexpr U MASK=0x5555555555555555ull;
int deg(U x){return x?(63-__builtin_clzll(x))/2:-1;}
int coeff(U x,int i){return (x>>(2*i))&3;}
U neg(U x){return ((x&MASK)<<1)|((x>>1)&MASK);}
U add(U x,U y){U a=x&MASK,b=(x>>1)&MASK,c=y&MASK,d=(y>>1)&MASK;U e=MASK^(a|b),f=MASK^(c|d);return ((e&c)|(a&f)|(b&d))|(((e&d)|(b&f)|(a&c))<<1);}
U sub(U x,U y){return add(x,neg(y));}
U scale(U x,int a){return a==0?0:a==1?x:neg(x);}
U mul(U x,U y){assert(!x||!y||deg(x)+deg(y)<32);if(x<y)swap(x,y);U z=0;while(y){z=add(z,scale(x,y&3));x<<=2;y>>=2;}return z;}
U rem(U x,U f){int m=deg(f);assert(f);int l=coeff(f,m);while(x&&deg(x)>=m){int i=deg(x);x=sub(x,scale(f,coeff(x,i)*l%3)<<(2*(i-m)));}return x;}
U gcd(U x,U y){while(y){U z=rem(x,y);x=y;y=z;}return x?scale(x,coeff(x,deg(x))):0;}
U mulmod(U x,U y,U f){int m=deg(f);assert(deg(x)<m&&deg(y)<m);U z=0;while(y){z=add(z,scale(x,y&3));y>>=2;x<<=2;if(deg(x)==m)x=sub(x,scale(f,coeff(x,m)));}return z;}
bool irreducible(U f){int m=deg(f);assert(coeff(f,m)==1);U x=4;for(int i=1;i<=m;i++){x=mulmod(mulmod(x,x,f),x,f);if(i<=m/2&&m%i==0&&gcd(sub(x,4),f)!=1)return false;}return x==4;}
array<U,10>P{1,4,1,16,133,86,2072,602,332449,304682};U MOD=0;
struct Result{U all=0,strict=0;bool bad=false;};
// Compute in F3[X]; reduce only final products, since prefix goodness is preserved
// at any modulus whose degree exceeds the sum of prefix degrees.
template<int S> struct Check{
 static constexpr int N=2*S,K=S-1,L=1<<S;array<int,N+1>pow3{};
 vector<array<U,S>>eval;array<vector<int>,S>subsets;
 struct Pattern{array<int,K>pivot;array<int,S+1>free;array<vector<int>,K>rows;};vector<Pattern>patterns;
 atomic<bool>stop=false;
 Check(){pow3[0]=1;for(int i=0;i<N;i++)pow3[i+1]=3*pow3[i];eval.resize(pow3[N]);for(int r=0;r<pow3[N];r++){int v=r;for(int i=0;i<S;i++){eval[r][i]=add(scale(P[2*i],v%3),scale(P[2*i+1],v/3%3));v/=9;}}
 for(int m=0;m<L;m++)if(__builtin_popcount(m)<=K)subsets[__builtin_popcount(m)].push_back(m);
 for(int m=0;m<(1<<N);m++)if(__builtin_popcount(m)==K){Pattern p{};int a=0,b=0;for(int i=0;i<N;i++)if(m>>i&1)p.pivot[a++]=i;else p.free[b++]=i;for(int j=0;j<K;j++){p.rows[j].push_back(pow3[p.pivot[j]]);for(int i:p.free)if(i>p.pivot[j]){int l=p.rows[j].size();for(int k=0;k<l;k++){int r=p.rows[j][k];p.rows[j].push_back(r+pow3[i]);p.rows[j].push_back(r+2*pow3[i]);}}}patterns.push_back(move(p));}}
 bool independent(const array<U,S+1>&B){array<U,32>piv{};for(U v:B)for(U a:{P[2*S],P[2*S+1]}){U x=mul(v,a);if(MOD)x=rem(x,MOD);while(x){int i=deg(x),c=coeff(x,i);if(!piv[i]){piv[i]=scale(x,c);break;}x=sub(x,scale(piv[i],c));}if(!x)return false;}return true;}
 void wedge(const array<U,L>&w,array<U,L>&v,int k,int r){const auto&z=eval[r];for(int t:subsets[k]){U x=0;int pos=0;for(int u=t;u;u&=u-1,pos++){int j=__builtin_ctz(u);if(z[j]&&w[t^(1<<j)]){U c=mul(z[j],w[t^(1<<j)]);x=add(x,((k+pos+1)&1)?neg(c):c);}}v[t]=x;}}
 void rec(const Pattern&p,int d,const array<U,L>&w,Result&out){if(stop.load(memory_order_relaxed))return;if(d==K){out.all++;array<U,S>x{};for(int i=0;i<S;i++){x[i]=w[(L-1)^(1<<i)];if(!x[i])return;if(i&1)x[i]=neg(x[i]);}out.strict++;array<U,S+1>B;for(int i=0;i<S+1;i++){int j=p.free[i];B[i]=mul(x[j/2],P[j]);}if(!independent(B)){out.bad=true;stop=true;}return;}
 for(int r:p.rows[d]){array<U,L>v{};wedge(w,v,d+1,r);rec(p,d+1,v,out);if(stop.load(memory_order_relaxed))return;}}
 Result run(){Result R;
#pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)patterns.size();i++){if(stop)continue;array<U,L>w{};w[0]=1;Result out;rec(patterns[i],0,w,out);
#pragma omp critical
 {R.all+=out.all;R.strict+=out.strict;R.bad|=out.bad;}}return R;}
};
template<int S>void stage(){int D=0;for(int i=0;i<S;i++)D+=max(deg(P[2*i]),deg(P[2*i+1]));assert(!MOD||deg(MOD)>D);auto r=Check<S>{}.run();cout<<"s="<<S<<" all="<<r.all<<" strict="<<r.strict<<" result="<<(r.bad?"BAD":"GOOD")<<endl;assert(!r.bad);U num=1,den=1;for(int i=0;i<S-1;i++){U a=1,b=1;for(int j=0;j<2*S-i;j++)a*=3;for(int j=0;j<S-1-i;j++)b*=3;num*=a-1;den*=b-1;}assert(num%den==0&&r.all==num/den);if(S==4)assert(r.strict==23373824);}
int main(int argc,char**argv){if(argc>1)MOD=strtoull(argv[1],nullptr,0);if(argc>2){assert(argc==12);for(int i=0;i<10;i++)P[i]=strtoull(argv[2+i],nullptr,0);}if(MOD)assert(irreducible(MOD));for(int i=0;i<5;i++){U a=P[2*i],b=P[2*i+1];assert(a&&b&&a!=b&&a!=neg(b));if(MOD)assert(deg(a)<deg(MOD)&&deg(b)<deg(MOD));}stage<1>();stage<2>();stage<3>();stage<4>();cout<<"PASS modulus="<<MOD<<endl;}
