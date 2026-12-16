// Exact fixed-region square-achievement game: lower with move-only confinement,
// upper with all threats confined and at most one quiet move. C++20, no dependencies.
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
 U A;bool strong;vector<U> sq,forbid;Solver* outer=nullptr;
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
   if(!(s&x)){int count=pc(s&o);if(count==3)forced|=s&~o;else if(count==2){U m=s&~o,a=m&-m,b=m^a;opp[ct(a)]|=b;opp[ct(b)]|=a;danger|=m;}}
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
    bool ok=true;U replies=F&~(y|o);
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
void lower(int lo=0,int hi=36){
 if(lo==0)for(auto [a,b]:array<pair<int,int>,5>{{{0,1},{1,2},{2,8},{7,8},{8,14}}}){Solver s(F,false);assert(!s.opening(a,b,4));cout<<"excluded opening "<<a<<" reply "<<b<<" calls "<<s.calls<<endl;}
 constexpr array<int,36> witness={15,20,7,20,15,20,15,15,15,12,15,-1,7,15,-1,20,6,20,15,2,15,0,15,-1,15,20,1,8,8,20,15,-1,15,-1,15,-1};
 U mandatory=bit(14);int count=0;
 for(int omit=lo;omit<hi;omit++)if(witness[omit]>=0){Solver s(F^bit(omit),false);int b=witness[omit];assert(b!=14);assert(!s.opening(14,b,4));mandatory|=bit(omit);count++;cout<<"mandatory cell "<<omit<<" reply "<<b<<" calls "<<s.calls<<endl;}
 if(lo==0&&hi==36){assert(count==30&&mandatory==P&&pc(mandatory)==31);cout<<"LOWER PASS: move-only confinement, unrestricted quiet budget, unique possible size-31 mask "<<mandatory<<endl;}
 else cout<<"LOWER PASS subset "<<lo<<" "<<hi<<" count "<<count<<" mask "<<mandatory<<endl;
}
void two_outside(Solver& s){ // Right opening, transpose of the analytic down construction.
 const array<int,3> a={9,16,21},b={8,20,13};
 const array<int,2> ba={8,10},bb={9,21};
 for(int side=0;side<2;side++){U x=bit(14)|bit(15),o=0;auto m=side?b:a;auto blocks=side?bb:ba;for(int i=0;i<3;i++){U z=bit(m[i]);assert((z&P)&&!(z&(x|o)));x|=z;U t=s.threats(x,o);assert(!(t&~P));if(i<2){assert(t==bit(blocks[i]));o|=t;}else assert(pc(t)>=2);}}
}
void upper(){Solver inner(P,true),outer(P,true);outer.forbid=union_forbid();assert(outer.forbid.size()==70);inner.outer=&outer;two_outside(inner);int hist=0;
 for(int b=-1;b<36;b++)if(b!=14){bool ok=false;for(U cs=P&~(bit(14)|(b>=0?bit(b):0));cs&&!ok;){U c=cs&-cs;cs^=c;U x=bit(14)|c,o=b<0?0:bit(b);if(b<0&&c!=bit(15))continue;if(b>=0&&!outer.win(x,o,6,0))continue;bool good=true;for(U ds=F&~(x|o);ds&&good;){U d=ds&-ds;ds^=d;if(b<0){if(!outer.win(x,d,6,0))good=false;}else if(!inner.win(x,o|d,6,1))good=false;}if(good){ok=true;cout<<"uniform reply "<<b<<" X2 "<<ct(c)<<endl;}}assert(ok);hist++;}
 assert(hist==36);cout<<"UPPER PASS: all "<<hist<<" first-reply types, inner calls "<<inner.calls<<", outer calls "<<outer.calls<<endl;
}
int main(int argc,char**argv){if(argc==1||argv[1][0]=='l')lower(argc>2?stoi(argv[2]):0,argc>3?stoi(argv[3]):36);if(argc==1||argv[1][0]=='u')upper();}
