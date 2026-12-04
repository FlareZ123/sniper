// Simultaneous 31-cell read/play region, ply 15, one quiet, one bit. C++20.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr U bit(int i){return U(1)<<i;}
constexpr U F=bit(36)-1,P=23613929471ULL;
int pc(U x){return popcount(x);}
int ct(U x){return countr_zero(x);}
struct Key{U x,o;int r,q;bool operator==(const Key&)const=default;};
struct Hash{size_t operator()(const Key& k)const{return (k.x*0x9e3779b97f4a7c15ULL)^(k.o*0xbf58476d1ce4e5b9ULL)^(k.r*0x94d049bb133111ebULL)^(k.q*0x8c3c010cb4754c91ULL);}};
struct Solver{
 U A;bool strong;bool hidden=false;U read=F;vector<U> sq,forbid;Solver* outer=nullptr;
 unordered_map<Key,bool,Hash> memo;uint64_t calls=0;
 Solver(U a,bool s):A(a),strong(s){for(int l=1;l<6;l++)for(int i=0;i+l<6;i++)for(int j=0;j+l<6;j++)sq.push_back(bit(6*i+j)|bit(6*(i+l)+j)|bit(6*i+j+l)|bit(6*(i+l)+j+l));}
 U threats(U x,U o)const{U t=0;for(U s:sq)if(!(s&o)){U m=s&~x;if(m&&!(m&(m-1)))t|=m;}return t;}
 // Invariant: neither side has won, and X has no current allowed completion.
 // The root has two X marks; exact forced blocks and quiet moves preserve this.
 bool win(U x,U o,int r,int q){
  ++calls;if(r<2)return false;q=min(q,r-2);
  Key k{x,o,r,q};auto it=memo.find(k);if(it!=memo.end())return it->second;
  auto ans=[&](bool v){memo.emplace(k,v);return v;};
  for(U p:forbid)if((p&o)==p)return ans(false);
  U forced=0,creates=0,danger=0;array<U,36> completion{},opp{};
  for(U s:sq){
   if(!(s&x)){if(hidden){for(U hs=s&~read;hs;){U h=hs&-hs;hs^=h;U m=s^h;if((m&o)==m)return ans(false);if(pc(m&o)==2)forced|=m&~o;}}int count=pc(s&o);if(count==3)forced|=s&~o;else if(count==2){U m=s&~o,a=m&-m,b=m^a;opp[ct(a)]|=b;opp[ct(b)]|=a;danger|=m;}}
   if(!(s&o)&&pc(s&x)==2){U m=s&~x,a=m&-m,b=m^a;U ma=strong?a:a&A,mb=strong?b:b&A;completion[ct(a)]|=mb;completion[ct(b)]|=ma;if(mb)creates|=a;if(ma)creates|=b;}
  }
  if(pc(forced)>1)return ans(false);
  U legal=A&~(x|o);if(forced)legal&=forced;
  for(U moves=legal&creates;moves;){U z=moves&-moves;moves^=z;U t=completion[ct(z)];if(t&~A)continue;if(pc(t)>1)return ans(true);if(r>=3&&win(x|z,o|t,r-1,q))return ans(true);}
  if(q>0){U quiet=legal&~creates;
   // Necessary quiet-move filter: O must not be able to create a fork or
   // an unoccupiable threat. Deleting quiet cell z removes its incident edges.
   for(U ds=danger;ds&&quiet;){U w=ds&-ds;ds^=w;U ns=opp[ct(w)];int d=pc(ns);if(d>=3)quiet&=w;else if(d==2)quiet&=w|ns;if(ns&~A)quiet&=w;}
   for(U moves=quiet;moves;){U z=moves&-moves;moves^=z;U y=x|z;
    if(outer&&!outer->win(y,o,r-1,0))continue; // one arbitrary new outside reply
    bool ok=true;U replies=read&~(y|o);
    for(int phase=0;phase<2&&ok;phase++)for(U b=phase==0?danger&replies:replies&~danger;b&&ok;){U w=b&-b;b^=w;if(!win(y,o|w,r-1,q-1))ok=false;}
    if(ok)return ans(true);
   }
  }
  return ans(false);
 }
 // Fixed X1, O1. O1 may be outside A. All X2 and all O2 are exhaustive.
 bool opening(int a,int b,int q){for(U cs=A&~(bit(a)|bit(b));cs;){U c=cs&-cs;cs^=c;U x=bit(a)|c,o=bit(b);bool good=true;for(U ds=F&~(x|o);ds&&good;){U d=ds&-ds;ds^=d;if(!win(x,o|d,6,q))good=false;}if(good)return true;}return false;}
};
vector<U> union_forbid(){vector<U> v;for(int l=1;l<11;l++)for(int i=0;i+l<11;i++)for(int j=0;j+l<11;j++){U mask=0;for(auto [a,b]:array<pair<int,int>,4>{{{i,j},{i+l,j},{i,j+l},{i+l,j+l}}})if(a<6&&b<6)mask|=bit(6*a+b);if(pc(mask)==2)v.push_back(mask);}sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;}
using V=__uint128_t;
V vb(int i){return V(1)<<i;}
struct Cover{
 struct Hazard{U block;V types;};
 vector<U> sq;array<array<vector<Hazard>,36>,36> hazards;array<V,36> hole{};V all=0;unordered_map<Key,vector<V>,Hash> memo;uint64_t calls=0;
 Cover(){int id=0;int typ[11][11];for(int i=0;i<11;i++)for(int j=0;j<11;j++){if(i<6&&j<6&&(bit(6*i+j)&P))typ[i][j]=-1;else{typ[i][j]=id;if(i<6&&j<6)hole[6*i+j]=vb(id);id++;}}all=vb(id+1)-1;assert(id==90);
  for(int l=1;l<11;l++)for(int i=0;i+l<11;i++)for(int j=0;j+l<11;j++){
   array<pair<int,int>,4> q={{{i,j},{i+l,j},{i,j+l},{i+l,j+l}}};array<int,4> t{},p{};for(int z=0;z<4;z++){auto [a,b]=q[z];t[z]=typ[a][b];p[z]=t[z]<0?6*a+b:-1;}
   for(int z=0;z<4;z++)if(t[z]>=0)for(int a=0;a<4;a++)if(p[a]>=0)for(int b=a+1;b<4;b++)if(p[b]>=0){int w=6-z-a-b;assert(w>=0&&w<4&&w!=a&&w!=b&&w!=z);U block=p[w]>=0?bit(p[w]):0;int u=min(p[a],p[b]),v=max(p[a],p[b]);auto &h=hazards[u][v];auto it=find_if(h.begin(),h.end(),[&](auto e){return e.block==block;});if(it==h.end())h.push_back({block,vb(t[z])});else it->types|=vb(t[z]);}
   if(i+l<6&&j+l<6)sq.push_back(bit(6*i+j)|bit(6*(i+l)+j)|bit(6*i+j+l)|bit(6*(i+l)+j+l));
  }
 }
 V safe(U x,U o)const{for(U s:sq)if(!(s&x)&&pc(s&o)>=3)return 0;V mask=all;for(U a=o;a;){U z=a&-a;a^=z;for(U b=a;b;){U w=b&-b;b^=w;for(auto h:hazards[ct(z)][ct(w)])if(!(h.block&x))mask&=~h.types;}}return mask;}
 void insert(vector<V>&v,V m){if(!m)return;for(V a:v)if((a&m)==m)return;v.erase(remove_if(v.begin(),v.end(),[&](V a){return (a&m)==a;}),v.end());v.push_back(m);}
 const vector<V>& lines(U x,U o,int r){++calls;Key k{x,o,r,0};auto it=memo.find(k);if(it!=memo.end())return it->second;vector<V> out;if(r>=2){array<U,36> comp{};U moves=0;for(U s:sq)if(!(s&o)&&pc(s&x)==2){U m=s&~x,a=m&-m,b=m^a;comp[ct(a)]|=b;comp[ct(b)]|=a;moves|=m;}moves&=P&~(x|o);while(moves){U z=moves&-moves;moves^=z;U t=comp[ct(z)],allowed=t&P,outside=t&~P;if(!allowed||pc(outside)>1)continue;V m=safe(x|z,o);if(outside)m&=hole[ct(outside)];if(!m)continue;if(pc(allowed)>1)insert(out,m);else if(r>=3){for(V c:lines(x|z,o|allowed,r-1))insert(out,m&c);}if(out.size()==1&&out[0]==all)break;}}
 return memo.emplace(k,move(out)).first->second;}
 int cover(U x,U o,int r){const auto&v=lines(x,o,r);for(V m:v)if(m==all)return 1;for(size_t i=0;i<v.size();i++)for(size_t j=0;j<i;j++)if((v[i]|v[j])==all)return 2;return 0;}
};

struct Robust{
 struct Haz{U req,block;bool operator<(const Haz&h)const{return req<h.req||(req==h.req&&block<h.block);}bool operator==(const Haz&)const=default;};
 vector<U> sq;vector<Haz> hz;unordered_map<Key,bool,Hash> memo;uint64_t calls=0;
 using Pt=pair<int,int>;
 Robust(vector<vector<Pt>> types){
  for(int l=1;l<11;l++)for(int i=0;i+l<11;i++)for(int j=0;j+l<11;j++){
   array<Pt,4> q={{{i,j},{i+l,j},{i,j+l},{i+l,j+l}}};array<U,4> b{};for(int k=0;k<4;k++){auto [a,c]=q[k];if(a<6&&c<6&&(bit(6*a+c)&P))b[k]=bit(6*a+c);}
   for(auto &t:types){int h=0;for(auto p:t)if(find(q.begin(),q.end(),p)!=q.end())h++;if(!h)continue;if(h==1){for(int a=0;a<4;a++)if(b[a])for(int c=a+1;c<4;c++)if(b[c]){U block=0;for(int w=0;w<4;w++)if(w!=a&&w!=c&&b[w])block|=b[w];assert(pc(block)<=1);hz.push_back({b[a]|b[c],block});}}else{assert(h==2);for(int a=0;a<4;a++)if(b[a]){U block=0;for(int w=0;w<4;w++)if(w!=a&&b[w])block|=b[w];assert(pc(block)<=1);hz.push_back({b[a],block});}}}
   if(i+l<6&&j+l<6)sq.push_back(bit(6*i+j)|bit(6*(i+l)+j)|bit(6*i+j+l)|bit(6*(i+l)+j+l));
  }
  sort(hz.begin(),hz.end());hz.erase(unique(hz.begin(),hz.end()),hz.end());
 }
 bool safe(U x,U o)const{for(U s:sq)if(!(s&x)&&pc(s&o)>=3)return false;for(auto h:hz)if((h.req&o)==h.req&&!(h.block&x))return false;return true;}
 U threats(U x,U o)const{U t=0;for(U s:sq)if(!(s&o)&&pc(s&x)==3)t|=s&~x;return t;}
 bool pure(U x,U o,int r){++calls;if(r<2)return false;Key k{x,o,r,0};auto it=memo.find(k);if(it!=memo.end())return it->second;auto ans=[&](bool v){memo.emplace(k,v);return v;};array<U,36> comp{};U moves=0;for(U s:sq)if(!(s&o)&&pc(s&x)==2){U m=s&~x,a=m&-m,b=m^a;comp[ct(a)]|=b;comp[ct(b)]|=a;moves|=m;}moves&=P&~(x|o);while(moves){U z=moves&-moves;moves^=z;U t=comp[ct(z)];if(t&~P||!safe(x|z,o))continue;if(pc(t)>1)return ans(true);if(r>=3&&pure(x|z,o|t,r-1))return ans(true);}return ans(false);}
};

int main(){
 Solver inner(P,true),outer(P,true);outer.forbid=union_forbid();assert(outer.forbid.size()==70);inner.outer=&outer;inner.read=P;outer.read=P;outer.hidden=true;
 Cover cv;U x=bit(14)|bit(8);int one=0,two=0;
 for(U ds=P&~x;ds;){U d=ds&-ds;ds^=d;if(d==bit(13))continue;int n=cv.cover(x,d,6);assert(n);one+=n==1;two+=n==2;}
 V bad=cv.hole[11]|cv.hole[23];bool good=false;for(V m:cv.lines(x,bit(13),6))if((m|(bad))==cv.all){good=true;break;}assert(good);
 using Pt=pair<int,int>;vector<vector<Pt>> types1={{{1,5}},{{3,5}}},types2;
 for(auto &h:types1){types2.push_back(h);for(int i=0;i<11;i++)for(int j=0;j<11;j++)if(!(i<6&&j<6&&(bit(6*i+j)&P))&&Pt{i,j}!=h[0])types2.push_back({h[0],{i,j}});}
 Robust a(types1),b(types2);U y=x|bit(2),o=bit(13);assert(!a.threats(y,o)&&a.safe(y,o));assert(b.pure(y,o,5));for(U ds=P&~(y|o);ds;){U d=ds&-ds;ds^=d;assert(a.pure(y,o|d,5));}
 cout<<"Hidden first reply: ordinary one-hidden histories "<<one<<" single, "<<two<<" two-line; exceptional two-hole class quiet X3=2 PASS"<<endl;
 int hist=0,visvis=0,vishid=0,vishidtwo=0;
 for(int i=0;i<36;i++)if(i!=14&&(bit(i)&P)){
  bool ok=false;for(U cs=P&~(bit(14)|bit(i));cs&&!ok;){U c=cs&-cs;cs^=c;U x=bit(14)|c,o=bit(i);int n=cv.cover(x,o,6);if(!n)continue;bool good=true;int count=0;for(U ds=P&~(x|o);ds&&good;){U d=ds&-ds;ds^=d;count++;if(!inner.win(x,o|d,6,1))good=false;}if(good){ok=true;visvis+=count;vishid++;vishidtwo+=n==2;cout<<"Visible O1="<<i<<" X2="<<ct(c)<<" hidden-O2 cover="<<n<<endl;}}
  assert(ok);hist++;
 }
 assert(hist==30&&visvis==840&&vishid==30);cout<<"PASS visible-visible="<<visvis<<" visible-hidden="<<vishid<<" (two-line="<<vishidtwo<<") inner calls="<<inner.calls<<" outer calls="<<outer.calls<<" cover calls="<<cv.calls<<" exceptional calls="<<a.calls+b.calls<<endl;
 cout<<"Both initial replies hidden: use the pinned Agent68 up-opening two-line theorem, horizon 11."<<endl;
}
