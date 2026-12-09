#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <omp.h>
using namespace std;
using R=array<int64_t,4>;
R operator+(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R operator-(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R mulx(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R f[28][28];
const R zero={};
constexpr uint64_t W[4]={0x9e3779b97f4a7c15ULL,0xa0761d6478bd642fULL,0xe7037ed1a0b428dbULL,0x8ebc6af09c88c6e3ULL};
uint64_t hashR(R a){uint64_t h=0;for(int i=0;i<4;i++)h+=uint64_t(a[i])*W[i];return h;}
uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Tab{vector<uint64_t> keys;vector<int> first,next;int mask;Tab(const vector<R>& v){int n=v.size();int sz=1;while(sz<4*n)sz*=2;mask=sz-1;keys.resize(sz);first.assign(sz,-1);next.resize(n);for(int i=0;i<n;i++){uint64_t h=hashR(v[i]);int p=mix(h)&mask;while(first[p]!=-1&&keys[p]!=h)p=(p+1)&mask;keys[p]=h;next[i]=first[p];first[p]=i;}}int find(uint64_t h)const{int p=mix(h)&mask;while(first[p]!=-1&&keys[p]!=h)p=(p+1)&mask;return first[p];}};
const array<uint32_t,27> adj={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
struct Base{vector<int> K,E;vector<uint32_t> ec,kn;vector<int> cl;Base(uint32_t keep){for(int i=0;i<27;i++)if(keep>>i&1)(i<14?K:E).push_back(i);int q=E.size(),n=1<<q;ec.resize(q);kn.resize(q);for(int i=0;i<q;i++){for(int j=0;j<q;j++)if(adj[E[i]]>>E[j]&1)ec[i]|=1u<<j;for(int j=0;j<(int)K.size();j++)if(adj[E[i]]>>K[j]&1)kn[i]|=1u<<j;}cl.push_back(0);for(int m=1;m<n;m++){int i=__builtin_ctz(m),u=m&(m-1);if((ec[i]&u)==(unsigned)u && binary_search(cl.begin(),cl.end(),u))cl.push_back(m);}}
 vector<R> vals(uint32_t core) const{int q=E.size(),n=1<<q;vector<R> v(n);for(int m:cl){uint32_t common=core;for(int z=m;z;z&=z-1)common &=kn[__builtin_ctz(z)];v[m]=f[__builtin_popcount(m)][__builtin_popcount(common)];}for(int i=0;i<q;i++)for(int m=0;m<n;m++)if(m>>i&1)v[m]=v[m]+v[m^(1<<i)];return v;}
};
R target(R a){return {-a[1],-a[2]+3*a[0],-a[3],a[0]};}
struct Hit{int a=-1,b=-1;bool edge=false;};
Hit repair(const vector<R>& u,const vector<R>& v,const vector<R>& w,R t,bool edge=true){Tab tab(v);uint64_t ht=hashR(t);vector<uint64_t> hw(w.size());for(int i=0;i<(int)w.size();i++)hw[i]=hashR(mulx(w[i]));for(int a=0;a<(int)u.size();a++){uint64_t h=ht-hashR(u[a]);if(!edge){for(int b=tab.find(h);b>=0;b=tab.next[b])if(u[a]+v[b]==t)return {a,b,false};continue;}for(int i=a;;i=(i-1)&a){for(int b=tab.find(h-hw[i]);b>=0;b=tab.next[b])if((a&b)==i && u[a]+v[b]+mulx(w[i])==t)return {a,b,true};if(i==0)break;}}return {};}
int main(int argc,char**argv){f[0][0]={1,0,0,0};for(int k=1;k<28;k++)f[0][k]=f[0][k-1]+mulx(f[0][k-1]);for(int s=1;s<28;s++)for(int k=0;k<28;k++)f[s][k]=mulx(f[s-1][k]);vector<array<int,3>> triples;for(int a=0;a<27;a++)for(int b=a+1;b<27;b++)for(int c=b+1;c<27;c++)triples.push_back({a,b,c});int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):triples.size();int mode=argc>3?atoi(argv[3]):0;atomic<int> done(0),hits(0);uint64_t probes=0,probes2=0;
#pragma omp parallel for schedule(dynamic,1) reduction(+:probes,probes2)
for(int idx=lo;idx<hi;idx++){auto del=triples[idx];uint32_t keep=(1u<<27)-1;for(int i:del)keep^=1u<<i;Base base(keep);uint32_t core=(1u<<base.K.size())-1;auto full=base.vals(core);R t=target(full.back());int q=base.E.size();uint64_t p=1;for(int i=0;i<q;i++)p*=3;auto check=[&](uint32_t ku,uint32_t kv,const vector<R>&u,const vector<R>&v,const vector<R>&w,bool edge){Hit hit=repair(u,v,w,t,edge);if(edge)probes+=p;else probes2+=1u<<q;if(hit.a>=0){hits++;
#pragma omp critical
{cout<<"HIT idx "<<idx<<" del "<<del[0]<<","<<del[1]<<","<<del[2]<<" core masks "<<ku<<","<<kv<<" exterior masks "<<hit.a<<","<<hit.b<<" adjacent "<<edge<<"\n";cout.flush();}}};
check(core,core,full,full,full,true);check(core,core,full,full,full,false);
if(mode==1){for(int j=0;j<(int)base.K.size();j++){uint32_t c=core^(1u<<j);auto part=base.vals(c);check(core,c,full,part,part,true);check(core,c,full,part,part,false);}}
int d=++done;if(d%100==0){
#pragma omp critical
cerr<<"progress "<<d<<"/"<<hi-lo<<" hits "<<hits<<"\n";}}
cout<<"complete "<<done<<" adjacent probes upper "<<probes<<" nonadjacent probes upper "<<probes2<<" hits "<<hits<<"\n";}
