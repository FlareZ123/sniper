#include <bits/stdc++.h>
using namespace std;using Z=__int128_t;using I=long long;
#ifndef BS
#define BS 7
#endif
constexpr int B=BS,K=1<<B,ALL=K-1;using Vec=array<int,B>;
struct Range{Vec lo,hi;};struct Pot{int m,l,h;I f[56]{};I mx;};int pc(int m){return __builtin_popcount((unsigned)m);}
void sums(const Vec&x,int*s){s[0]=0;for(int m=1;m<K;m++){int i=__builtin_ctz(m);s[m]=s[m^(1<<i)]+x[i];}}
struct Worker{int S;I err;struct{int block=0;}cnt;vector<pair<int,int>>caps;
#include "rank5-block-support-agent37.hpp"
};
int main(){mt19937 rng(37);long long pts=0;int passed=0;Worker w;
 for(int r=0;r<300;r++){Range R;int lo[K],hi[K];Vec x0;for(int i=0;i<B;i++){R.lo[i]=rng()%2;R.hi[i]=R.lo[i]+1+rng()%3;}sums(R.lo,lo);sums(R.hi,hi);w.S=lo[ALL]+rng()%(hi[ALL]-lo[ALL]+1);x0=R.lo;for(int k=lo[ALL];k<w.S;k++)for(int j=0;j<B;j++)if(x0[j]<R.hi[j]){x0[j]++;break;}w.caps.clear();for(int j=0;j<3;j++){int m=1+rng()%(K-1),ss[K];sums(x0,ss);w.caps.push_back({m,ss[m]+int(rng()%3)});}
 array<Pot,K/2>P{};int t=0;for(int m=0;m<K;m++)if(pc(m)<pc(ALL^m)||(pc(m)==pc(ALL^m)&&m<(ALL^m))){auto&p=P[t++];p.m=m;p.l=max(lo[m],w.S-hi[ALL^m]);p.h=min(hi[m],w.S-lo[ALL^m]);for(int i=p.l;i<=p.h;i++)p.f[i]=int(rng()%201)-100;}
 I mx=LLONG_MIN;Vec x;auto dfs=[&](auto&&self,int d,int left)->void{if(d==B){if(left)return;int ss[K];sums(x,ss);for(auto [m,c]:w.caps)if(ss[m]>c)return;I v=0;for(auto&p:P)v+=p.f[ss[p.m]];mx=max(mx,v);pts++;return;}for(int y=R.lo[d];y<=R.hi[d]&&y<=left;y++){x[d]=y;self(self,d+1,left-y);}};dfs(dfs,0,w.S);assert(mx!=LLONG_MIN);
 w.err=-mx;assert(!w.blockPass(P,R,x0));w.err=-mx-1000;bool b=w.blockPass(P,R,x0);passed+=b;if(b)assert(mx+w.err<0);
 }
 cout<<"PASS "<<B<<" 300 exact random fibers "<<pts<<" points, "<<passed<<" negative block certifications\n";
}
