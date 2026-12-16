#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
#include <omp.h>
using I=__int128_t;using L=int64_t;
using P=std::array<int,4>;
struct F {L q,r,s,t;}; // A, B, q, R
F fac(L a,L b,L c,L d){L q=a*b*c*d+a*b+a*d+c*d+1,p=b*c*d+b+d,r=a*b*c+a+c,s=b*c+1;return {q+p,q+r,q,q+p+r+s};}
struct Quad{L a,b,c;};
Quad den(F u,F v){L a=v.q-u.q,b=v.r-u.r;return {a*b,a*u.r+b*u.q,u.q*u.r};}
I val(Quad p,L x){return ((I)p.a*x+p.b)*x+p.c;}
int type(P p,P q){P t;for(int i=0;i<4;i++)t[i]=std::find(p.begin(),p.end(),q[i])-p.begin();if(t[0]>t[3])std::reverse(t.begin(),t.end());
// For fixed p=(0,1,2,3) representatives after reversing second path
if(t==P{0,2,3,1}||t==P{0,3,1,2}||t==P{1,2,0,3}||t==P{2,0,1,3})return 1;
if(t==P{1,0,3,2})return 2;
if(t==P{1,3,0,2})return 3;
return 0;}
bool matched(F a,F b){return (a.q==b.q&&a.r==b.r)||(a.q==b.r&&a.r==b.q)||(a.s==b.s&&a.t==b.t);}
std::vector<L> roots(Quad p,L lo,L hi){std::vector<L> r;if(p.a==0){if(p.b==0){assert(p.c!=0);return r;}if((-p.c)%p.b==0){L x=-p.c/p.b;if(lo<=x&&x<=hi)r.push_back(x);}return r;}
// Convexity/monotonicity quick exclusion using exact integer endpoints and derivative.
I v0=val(p,lo),v1=val(p,hi);I d0=2*(I)p.a*lo+p.b,d1=2*(I)p.a*hi+p.b;
if(v0>0&&v1>0&&(p.a<0||d0>=0||d1<=0))return r;
if(v0<0&&v1<0&&(p.a>0||d0<=0||d1>=0))return r;
I D=(I)p.b*p.b-4*(I)p.a*p.c;if(D<0)return r;
// Exact small modulus filters; all 128-bit arithmetic within stated bound.
constexpr uint64_t mask=(1ULL<<0)|(1ULL<<1)|(1ULL<<4)|(1ULL<<9)|(1ULL<<16)|(1ULL<<17)|(1ULL<<25)|(1ULL<<33)|(1ULL<<36)|(1ULL<<41)|(1ULL<<49)|(1ULL<<57);
if(!(mask&(1ULL<<(unsigned)(D%64))))return r;
I s=(I)sqrtl((long double)D);while(s*s>D)--s;while((s+1)*(s+1)<=D)++s;if(s*s!=D)return r;
for(I u:{-(I)p.b+s,-(I)p.b-s}){I v=2*(I)p.a;if(u%v)continue;I x=u/v;if(x>=lo&&x<=hi&&(r.empty()||x!=r[0])){assert(val(p,(L)x)==0);r.push_back((L)x);}}
return r;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):300;assert(N>=4&&N<=1000);std::vector<P> paths;P p={0,1,2,3};do{if(p[0]<p[3])paths.push_back(p);}while(std::next_permutation(p.begin(),p.end()));std::vector<std::array<int,3>> pairs;for(int i=0;i<12;i++)for(int j=i+1;j<12;j++){int t=type(paths[i],paths[j]);if(t)pairs.push_back({i,j,t});}std::cerr<<"paths "<<paths.size()<<" residual pairs "<<pairs.size()<<"\n";assert(pairs.size()==36);
L nfound[4]={},nmatched[4]={};std::set<P> unmatched;
#pragma omp parallel for schedule(dynamic,1) reduction(+:nfound[:4],nmatched[:4])
for(int x=1;x<N-2;x++)for(int y=x+1;y<N-1;y++)for(int z=y+1;z<N;z++){L a[4]={x,y,z,0};F f0[12],f1[12];Quad ds[12];for(int i=0;i<12;i++){auto p=paths[i];f0[i]=fac(a[p[0]],a[p[1]],a[p[2]],a[p[3]]);}a[3]=1;for(int i=0;i<12;i++){auto p=paths[i];f1[i]=fac(a[p[0]],a[p[1]],a[p[2]],a[p[3]]);ds[i]=den(f0[i],f1[i]);}
for(auto pair:pairs){int i=pair[0],j=pair[1],t=pair[2];auto u=ds[i],v=ds[j];Quad diff={u.a-v.a,u.b-v.b,u.c-v.c};for(L w:roots(diff,z+1,N)){a[3]=w;auto p=paths[i],q=paths[j];F U=fac(a[p[0]],a[p[1]],a[p[2]],a[p[3]]),V=fac(a[q[0]],a[q[1]],a[q[2]],a[q[3]]);assert((I)U.q*U.r==(I)V.q*V.r);nfound[t]++;if(matched(U,V)){nmatched[t]++;continue;}
#pragma omp critical
{unmatched.insert(P{x,y,z,(int)w});std::cout<<"unmatched type "<<t<<" : "<<a[p[0]]<<","<<a[p[1]]<<","<<a[p[2]]<<","<<a[p[3]]<<" vs "<<a[q[0]]<<","<<a[q[1]]<<","<<a[q[2]]<<","<<a[q[3]]<<" Df "<<U.q<<","<<U.r<<" / "<<V.q<<","<<V.r<<" qR "<<U.s<<","<<U.t<<" / "<<V.s<<","<<V.t<<"\n"<<std::flush;}}}}
std::cerr<<"N="<<N<<" unmatched sets "<<unmatched.size()<<"\n";for(int t=1;t<=3;t++)std::cerr<<"type "<<t<<" pairs "<<nfound[t]<<" matched "<<nmatched[t]<<"\n";}
