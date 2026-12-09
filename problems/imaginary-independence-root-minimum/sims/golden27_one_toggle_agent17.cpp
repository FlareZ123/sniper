#include <array>
#include <cstdint>
#include <cassert>
#include <vector>
#include <unordered_map>
#include <algorithm>
#include <iostream>
#include <chrono>
#include <cstdlib>
using namespace std;
using Mask=uint32_t;using Key=uint64_t;using V=array<int,4>;
struct Packed{int16_t a,b,c,d;};static_assert(sizeof(Packed)==8);
static constexpr int n=27;static constexpr Mask ALL=(Mask(1)<<n)-1;
static const array<Mask,n> H={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
static V unpack(Packed p){return {p.a,p.b,p.c,p.d};}
static bool fits(V a){return all_of(a.begin(),a.end(),[](int v){return -32768<=v&&v<=32767;});}
static Packed pack(V a){assert(fits(a));return {int16_t(a[0]),int16_t(a[1]),int16_t(a[2]),int16_t(a[3])};}
static Key key(V a){assert(fits(a));return Key(uint16_t(a[0]))|(Key(uint16_t(a[1]))<<16)|(Key(uint16_t(a[2]))<<32)|(Key(uint16_t(a[3]))<<48);}
static Key key(Packed p){return Key(uint16_t(p.a))|(Key(uint16_t(p.b))<<16)|(Key(uint16_t(p.c))<<32)|(Key(uint16_t(p.d))<<48);}
static V add(V a,V b,int s=1){for(int i=0;i<4;i++)a[i]+=s*b[i];return a;}
static V xx(V a){return {-a[2],-a[3],a[0]-3*a[2],a[1]-3*a[3]};}
static V xinv(V a){return {a[1],a[2]-3*a[0],a[3],-a[0]};}
static V neg(V a){for(int&v:a)v=-v;return a;}
static V x(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
struct Case{Mask D,uv;int u,v,s;};
struct E{int u,v,s;Mask uv,C;vector<pair<Key,Mask>> targets;};
static bool zero(V a){return a==V{0,0,0,0};}
static V direct(const vector<Mask>&h,Mask S){if(!S)return {1,0,0,0};int v=__builtin_ctz(S);S&=S-1;return add(direct(h,S),x(direct(h,S&h[v])));}
static void witness(const Case&c,Mask A){
 vector<Mask> h(H.begin(),H.end());h[c.u]^=Mask(1)<<c.v;h[c.v]^=Mask(1)<<c.u;
 Mask B=ALL^c.D;assert((A&c.D)==0&&(c.uv&c.D)==0);
 V res=add(direct(h,B),x(direct(h,A)));assert(zero(res));
 vector<int> old;for(int i=0;i<n;i++)if(B>>i&1)old.push_back(i);assert(old.size()==25);
 vector<Mask> adj(26);for(int i=0;i<25;i++)for(int j=0;j<25;j++)if(h[old[i]]>>old[j]&1)adj[i]|=Mask(1)<<j;
 for(int i=0;i<25;i++)if(A>>old[i]&1){adj[i]|=Mask(1)<<25;adj[25]|=Mask(1)<<i;}
 assert(zero(direct(adj,(Mask(1)<<26)-1)));
 cout<<"EXACT WITNESS deletion="<<c.D<<" toggle="<<c.u<<","<<c.v<<" new="<<A<<"\nADJ ";for(Mask m:adj)cout<<m<<",";cout<<endl;exit(0);
}
int main(int argc,char**argv){
 int start=argc>1?atoi(argv[1]):0,stop=argc>2?atoi(argv[2]):351;bool scan=argc>3?atoi(argv[3]):true;
 for(int i=0;i<n;i++){assert(!(H[i]>>i&1)&&!(H[i]&~ALL));for(int j=0;j<n;j++)assert((H[i]>>j&1)==(H[j]>>i&1));}
 vector<Packed> F(size_t(1)<<n);F[0]={1,0,0,0};V lo={1,0,0,0},hi=lo;
 for(Mask S=1;S<=ALL;S++){int v=__builtin_ctz(S);Mask T=S&(S-1);V a=add(unpack(F[T]),x(unpack(F[T&H[v]])));F[S]=pack(a);for(int j=0;j<4;j++){lo[j]=min(lo[j],a[j]);hi[j]=max(hi[j],a[j]);}}
 assert(zero(unpack(F[ALL])));cout<<"DP extrema ";for(int j=0;j<4;j++)cout<<lo[j]<<":"<<hi[j]<<" ";cout<<endl;
 vector<E> edges;unordered_map<Key,vector<Case>> global;uint64_t allcases=0,fitcases=0;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){
  Mask uv=(Mask(1)<<u)|(Mask(1)<<v),C=H[u]&H[v];int s=(H[u]>>v&1)?-1:1;E e{u,v,s,uv,C,{}};
  for(int a=0;a<n;a++)if(!(uv>>a&1))for(int b=a+1;b<n;b++)if(!(uv>>b&1)){
   Mask D=(Mask(1)<<a)|(Mask(1)<<b),B=ALL^D;
   V T=neg(xinv(add(unpack(F[B]),xx(unpack(F[B&C])),s)));allcases++;
   assert(fits(T));Key k=key(T);e.targets.emplace_back(k,D);fitcases++;
   if(scan)global[k].push_back({D,uv,u,v,s});
  }edges.push_back(move(e));
 }
 assert(allcases==351ULL*300&&fitcases==allcases);cout<<"cases="<<allcases<<" global keys="<<global.size()<<endl;
 if(scan){uint64_t hits=0,queries=0;for(Mask A=0;A<=ALL;A++){
  auto it=global.find(key(F[A]));if(it==global.end())continue;hits++;
  for(const Case&c:it->second){queries++;if(!(A&c.D)&&(A&c.uv)!=c.uv)witness(c,A);}
 }cout<<"NO endpoint-free witness: masks="<<(uint64_t(1)<<n)<<" keyhits="<<hits<<" tested cases="<<queries<<endl;}
 assert(0<=start&&start<=stop&&stop<=int(edges.size()));uint64_t checked=0,hits=0,queries=0;auto begin=chrono::steady_clock::now();
 for(int ei=start;ei<stop;ei++){
  const E&e=edges[ei];unordered_map<Key,vector<Mask>> tab;tab.reserve(512);array<bool,65536> fst{};
  for(auto [k,D]:e.targets){tab[k].push_back(D);fst[uint16_t(k)]=true;}
  Mask rem=ALL^e.uv,S=rem;uint64_t ehits=0,equeries=0;
  do{Mask A=S|e.uv;const Packed a=F[A],b=F[A&e.C];int v0=int(a.a)-e.s*int(b.c);checked++;
   if(-32768<=v0&&v0<=32767&&fst[uint16_t(v0)]){
    V p={v0,int(a.b)-e.s*int(b.d),int(a.c)+e.s*(int(b.a)-3*int(b.c)),int(a.d)+e.s*(int(b.b)-3*int(b.d))};
    if(fits(p)){auto it=tab.find(key(p));if(it!=tab.end()){ehits++;
      for(Mask D:it->second){equeries++;if(!(A&D))witness({D,e.uv,e.u,e.v,e.s},A);}
    }}
   }if(!S)break;S=(S-1)&rem;
  }while(true);
  hits+=ehits;queries+=equeries;
  if((ei-start+1)%5==0||ei+1==stop)cout<<"edge "<<ei<<" ("<<e.u<<","<<e.v<<") scans="<<checked<<" hits="<<hits<<" cases="<<queries<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;
 }
 assert(checked==uint64_t(stop-start)*(uint64_t(1)<<25));cout<<"EXACT NO BOTH-ENDPOINT WITNESS "<<start<<" "<<stop<<" scans="<<checked<<" hits="<<hits<<" queries="<<queries<<endl;
 return 0;
}
