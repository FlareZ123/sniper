#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using M=uint64_t;
using Row=array<int,15>;
#ifndef PRIME
#define PRIME 53
#endif
const int P=PRIME;
static_assert(P>=53 && P<64);
const M ALL=(M(1)<<P)-1;
int pc(M a){return __builtin_popcountll(a);}
int first(M a){return __builtin_ctzll(a);}
M bit(int i){return M(1)<<i;}
M rot(M a,int i){return ((a<<i)|(a>>(P-i)))&ALL;}
M neg(M a){M b=0;while(a){int i=first(a);a&=a-1;b|=bit((P-i)%P);}return b;}
M sum(M a,M b){if(pc(a)>pc(b))swap(a,b);M c=0;while(a){int i=first(a);a&=a-1;c|=rot(b,i);}return c;}
M scaled(M a,int v){M b=0;while(a){int i=first(a);a&=a-1;b|=bit(i*v%P);}return b;}
int span(M a,int v){ // min length of a circular progression with step v containing a
 int inv=1;while(inv*v%P!=1)++inv;
 M b=scaled(a,inv);int f=first(b),last=f,gap=0;b&=b-1;
 while(b){int j=first(b);b&=b-1;gap=max(gap,j-last);last=j;}gap=max(gap,P+f-last);return P-gap+1;
}
vector<M> shapes(int n,int hmax){vector<M> out;for(int h=0;h<=hmax;h++){int len=n+h;M a=(bit(len)-1);if(h==0)out.push_back(a);else if(h==1)for(int i=1;i<len-1;i++)out.push_back(a^bit(i));else if(h==2)for(int i=1;i<len-1;i++)for(int j=i+1;j<len-1;j++)out.push_back(a^bit(i)^bit(j));else abort();}return out;}
struct Y{M y,t;int e;};
vector<Y> partners(M X,int y,int E){
 set<pair<M,M>> seen;vector<Y> out;int x=pc(X);
 for(int v=1;v<=P/2;v++){
  int hx=span(X,v)-x;if(hx>E)continue;
  for(M a:shapes(y,E)){
   int hy=63-__builtin_clzll(a)+1-y;
   a=scaled(a,v);M t=sum(X,a);int e=pc(t)-x-y+1;
   if(e<0||e>E||max(hx,hy)>e)continue;
   for(int sh=0;sh<P;sh++){M aa=rot(a,sh),tt=rot(t,sh);if(seen.emplace(aa,tt).second)out.push_back({aa,tt,e});}
  }
 }
 return out;
}
struct Profile{Row r;int id;};
using Key=array<int,5>; // 0 B common, 1 C common; x, y0, y1, E
struct Counters{long long x=0,y=0,triples=0,compatible=0,cap=0,degree=0;};
M neigh(M C,int x,M S){return C & ~rot(S,(P-x)%P);} // y+x in S iff y in S-x
int deg(M C0,M C1,int i,int x,M S0,M S1){return pc(neigh(C0,x,i?S1:S0)&~(i==0?bit(x):0))+pc(neigh(C1,x,i?S0:S1)&~(i==1?bit(x):0));}
bool degrees(M C0,M C1,M S0,M S1,int d){for(int i=0;i<2;i++){M z=i?C1:C0;while(z){int x=first(z);z&=z-1;if(deg(C0,C1,i,x,S0,S1)<d)return false;}}return true;}
bool mandatory(M S0,M S1,const Row&r){return pc(S0)<=r[8]&&pc(S1)<=r[9];}
bool quotas(M pool,M marked,int count,int mix){return mix>=0&&mix<=count&&pc(pool&marked)>=mix&&pc(pool&~marked)>=count-mix;}
bool upper(M C0,M chosen,M pool,int rem,M S0,M S1,int d){
 for(int i=0;i<2;i++){M z=i?chosen:C0;while(z){int v=first(z);z&=z-1;
  if(deg(C0,chosen,i,v,S0,S1)+min(rem,pc(neigh(pool,v,i?S0:S1)))<d)return false;}}
 return true;
}
bool possible(const Row&r,int type,M X,M Y0,M Y1,M T0,M T1,Counters&ct){
 if(type==0){M B0=X,C0=Y0,C1=Y1;if((B0&C0)||(C0&C1)||pc(B0&C1)!=r[12])return false;
  ++ct.compatible;M S0=T0|sum(B0,B0),S1=T1;if(!mandatory(S0,S1,r))return false;
  ++ct.cap;if(!degrees(C0,C1,S0,S1,r[3]))return false;++ct.degree;
  return true; // retained, not a witness
 }
 M C0=X,B0=Y0,B1=Y1;if((C0&B0)||(B0&B1)||pc(C0&B1)!=r[13])return false;
 ++ct.compatible;M S0=T0|sum(B0,B0)|sum(B1,B1),S1=T1|sum(B0,B1);if(!mandatory(S0,S1,r))return false;++ct.cap;
 M pool=ALL&~(C0|B1);int rem=r[7],mix=r[12];if(!upper(C0,0,pool,rem,S0,S1,r[3]))return false;++ct.degree;
 while(true){
  if(!quotas(pool,B0,rem,mix)||!upper(C0,0,pool,rem,S0,S1,r[3]))return false;
  M keep=0;for(M a=pool;a;a&=a-1){int v=first(a);M q=bit(v);bool marked=(q&B0)!=0;if((marked&&mix==0)||(!marked&&rem==mix))continue;
   M U0=T0|rot(B1,v),U1=T1|rot(B0,v);if(U0&U1)continue;
   M V0=S0|rot(B1,v),V1=S1|rot(B0,v);if(!mandatory(V0,V1,r))continue;
   if(!upper(C0,q,pool&~q,rem-1,V0,V1,r[3]))continue;
   keep|=q;
  }
  if(keep==pool)break;pool=keep;
 }
 return true; // retained, not a witness
}
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage: nearbc31 rows retained [keyindex]\n";return 1;}
 ifstream in(argv[1]);ofstream out(argv[2]);vector<Row> rows;map<Key,vector<Profile>> groups;Row r;
 while(in>>r[0]){for(int j=1;j<15;j++)in>>r[j];int id=rows.size();rows.push_back(r);int b=r[0],c=r[1],d=r[3],m=r[12]+r[13];
  if(r[10]||r[11]||r[14]||2*d<=P-b+m)continue;
  int E=P+2-b-c-max(abs(r[4]-r[5]),abs(r[6]-r[7]));
  if(E<0||E>2||min({r[4],r[5],r[6],r[7]})<E+3)continue;
  int type=abs(r[4]-r[5])>=abs(r[6]-r[7])?0:1;
  if((type==0&&r[4]<r[5])||(type==1&&r[6]<r[7])){swap(r[4],r[5]);swap(r[6],r[7]);swap(r[12],r[13]);}
  int x=type?r[6]:r[4],y0=type?r[4]:r[6],y1=type?r[5]:r[7];
  if(P-(x+y0-1+E)<E+3||P-(x+y1-1+E)<E+3)continue;
  groups[{type,x,y0,y1,E}].push_back({r,id});
 }
 vector<bool> reject(rows.size());int idx=0;long long total=0;
 for(auto&kv:groups){auto key=kv.first;auto&profs=kv.second;if(argc>=4&&idx!=stoi(argv[3])){idx++;continue;}int type=key[0],x=key[1],y0=key[2],y1=key[3],E=key[4];Counters ct;vector<bool> live(profs.size(),true); // live means still eligible to reject until surviving shape found
  int survive=0;auto start=chrono::steady_clock::now();
  for(M X:shapes(x,E/2)){++ct.x;auto Y0=partners(X,y0,E),Y1=partners(X,y1,E);ct.y+=Y0.size()+Y1.size();
   for(const auto&a:Y0){if(a.y&X)continue;
    for(const auto&b:Y1){if(a.e+b.e>E||(a.t&b.t)||(a.y&b.y))continue;++ct.triples;
     for(size_t j=0;j<profs.size();j++)if(live[j]){if(possible(profs[j].r,type,X,a.y,b.y,a.t,b.t,ct)){live[j]=false;++survive;}}
    }
   }
  }
  for(size_t j=0;j<profs.size();j++)if(live[j])reject[profs[j].id]=true;
  total+=profs.size()-survive;
  cerr<<"KEY "<<idx<<" "<<type<<" "<<x<<" "<<y0<<" "<<y1<<" "<<E<<" profiles "<<profs.size()<<" excluded "<<profs.size()-survive<<" X "<<ct.x<<" Y "<<ct.y<<" triples "<<ct.triples<<" compatible "<<ct.compatible<<" cap "<<ct.cap<<" degree "<<ct.degree<<" retained "<<survive<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";idx++;
 }
 for(size_t i=0;i<rows.size();i++)if(!reject[i]){for(int j=0;j<15;j++)out<<rows[i][j]<<(j==14?'\n':' ');}
 cerr<<"DONE "<<rows.size()<<" "<<total<<" "<<rows.size()-total<<" groups "<<groups.size()<<"\n";
}
