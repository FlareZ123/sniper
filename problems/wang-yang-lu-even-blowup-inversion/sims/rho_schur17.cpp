// A17 exact rho<=k decision by chronological symmetric Schur elimination.
// C++20. Each input line is a comma-separated array of out-neighbor masks.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;using V=uint64_t;
constexpr int N=20;
int pc(U x){return __builtin_popcount(x);}int low(U x){return __builtin_ctz(x);}int high(U x){return 31-__builtin_clz(x);}
struct S{U R=0;array<U,N> in{},c{};int d=0;};
// in[v] bit x means x -> v; cross space reduced echelon by highest coordinate.
void canon(S& s){array<U,N>a{};int d=0;for(int i=0;i<s.d;i++){U x=s.c[i]&s.R;while(x){int h=high(x);if(a[h])x^=a[h];else{a[h]=x;d++;break;}}}for(int i=0;i<N;i++)if(a[i])for(int j=i+1;j<N;j++)if(a[j]>>i&1)a[j]^=a[i];s.c.fill(0);s.d=0;for(int i=0;i<N;i++)if(a[i])s.c[s.d++]=a[i];assert(s.d==d);}
bool inspan(const S& s,U x){for(int i=s.d-1;i>=0;i--)if(x>>high(s.c[i])&1)x^=s.c[i];return !x;}
int coupling(const S& s,int v){for(int i=0;i<s.d;i++)if(s.c[i]>>v&1)return i;return -1;}
void removeV(S& s,int v){s.R^=1u<<v;for(U r=s.R;r;r&=r-1)s.in[low(r)]&=s.R;s.in[v]=0;canon(s);}
void toggle(S& s,U a,U b,bool outer){a&=s.R;b&=s.R;for(U r=s.R;r;r&=r-1){int v=low(r);U t=0;if(a>>v&1)t^=b;if(b>>v&1)t^=a;if(outer&&(a>>v&1))t^=a;s.in[v]^=t&~(1u<<v);}}
// Quotient gauge: add an alternating matrix vanishing on ker C x ker C.
void gauge(S& s){if(!s.d)return;U P=0;int piv[N];for(int i=0;i<s.d;i++){piv[i]=high(s.c[i]);P|=1u<<piv[i];}U Q=s.R^P;array<U,N>B{},L{},BL{},G{};
 for(U r=s.R;r;r&=r-1){int i=low(r);B[i]=s.in[i]^(((1u<<i)-1)&s.R);}
 for(U r=Q;r;r&=r-1){int i=low(r);U x=1u<<i;for(int k=0;k<s.d;k++)if(s.c[k]>>i&1)x|=1u<<piv[k];L[i]=x;U y=0;for(U t=x;t;t&=t-1)y^=B[low(t)];BL[i]=y;}
 for(U r=Q;r;r&=r-1){int i=low(r);for(U t=Q;t;t&=t-1){int j=low(t);if(pc(BL[i]&L[j])&1)G[i]|=1u<<j;}}
 for(U r=s.R;r;r&=r-1){int i=low(r);s.in[i]=G[i]^(((1u<<i)-1)&s.R);}
}
struct Key{array<U,N> in{},c{};U R;unsigned char d,b;bool operator==(const Key& x)const{return R==x.R&&d==x.d&&b==x.b&&in==x.in&&c==x.c;}};
struct Hash{size_t operator()(const Key&k)const{V h=0x9e3779b97f4a7c15ULL*(k.R+37*k.d+101*k.b+1);for(U r=k.R;r;r&=r-1){int i=low(r);h^=(V(k.in[i])+0x9e3779b97f4a7c15ULL)+(h<<6)+(h>>2);}for(int i=0;i<k.d;i++)h^=(V(k.c[i])+0x517cc1b727220a95ULL)+(h<<6)+(h>>2);return h;}};
struct Move{int v,kind,diag;U flip=0;}; // delete, zero row, rank-one, rank-two
struct Solver{
 unordered_set<Key,Hash> failed;vector<Move> path;V nodes=0,hits=0,freeMoves=0;size_t cacheLimit=1800000;V nodeLimit=0;bool interrupted=false;chrono::steady_clock::time_point deadline;bool timed=false;
 bool lower(const S&s,int b){if(s.d>b)return false;if(!s.d||2*s.d<=b)return true;
  int need=2*s.d-b,eligible=0;for(int j=1;j<(1<<s.d);j++){U x=0;for(int i=0;i<s.d;i++)if(j>>i&1)x^=s.c[i];if(pc(x)<=b)eligible++;}
  return eligible>=((1<<need)-1);
 }
 bool visit(S s,int b){nodes++;if((nodeLimit&&nodes>nodeLimit)||(timed&&(nodes&4095)==0&&chrono::steady_clock::now()>deadline)){interrupted=true;return false;}if(b<0||!lower(s,b))return false;
  gauge(s);
  if(pc(s.R)<=b){for(U r=s.R;r;r&=r-1)path.push_back({low(r),0,0});return true;}
  int forced=-1;for(U r=s.R;r;r&=r-1){int v=low(r);if(coupling(s,v)<0&&inspan(s,s.in[v])){forced=v;break;}}
  if(forced>=0){freeMoves++;path.push_back({forced,1,0});removeV(s,forced);if(visit(s,b))return true;path.pop_back();return false;}
  if(b==0)return false;
  if(2*s.d>b){
    vector<U> supp;for(int j=1;j<(1<<s.d);j++){U x=0;for(int i=0;i<s.d;i++)if(j>>i&1)x^=s.c[i];if(pc(x)<=b)supp.push_back(x);}
    sort(supp.begin(),supp.end(),[](U x,U y){return pc(x)<pc(y);});vector<U> minimal;
    for(U x:supp){bool contained=false;for(U y:minimal)if((x&y)==y){contained=true;break;}if(!contained)minimal.push_back(x);}
    for(U x:minimal){S t=s;size_t p=path.size();for(U r=x;r;r&=r-1){int v=low(r);path.push_back({v,0,0});removeV(t,v);}if(visit(t,b-pc(x)))return true;path.resize(p);if(interrupted)return false;}
    return false;
  }
  Key key{s.in,s.c,s.R,(unsigned char)s.d,(unsigned char)b};if(failed.find(key)!=failed.end()){hits++;return false;}
  struct Child{S s;Move m;int b,score;};vector<Child> ch;ch.reserve(4*pc(s.R));
  auto put=[&](S t,Move m,int bb){if(bb<0||!lower(t,bb))return;gauge(t);int f=0;for(U r=t.R;r;r&=r-1){int v=low(r);if(coupling(t,v)<0&&inspan(t,t.in[v]))f++;}int score=100*f+12*bb-7*t.d;ch.push_back({t,m,bb,score});};
  for(U r=s.R;r;r&=r-1){int v=low(r),j=coupling(s,v);U a=s.in[v];
   if(j<0){S t=s;t.c[t.d++]=a;removeV(t,v);put(t,{v,1,0},b);
    if(b>=1){t=s;removeV(t,v);toggle(t,a,0,true);put(t,{v,2,1,a},b-1);}
   }else if(b>=2){U u=s.c[j];for(int diag=0;diag<2;diag++){S t=s;for(int i=0;i<t.d;i++)if(i!=j&&(t.c[i]>>v&1))t.c[i]^=u;t.c[j]=t.c[--t.d];removeV(t,v);toggle(t,u,a,diag);put(t,{v,3,diag,diag?u:0},b-2);}}
  }
  sort(ch.begin(),ch.end(),[](auto&a,auto&b){return a.score>b.score;});
  for(auto& c:ch){path.push_back(c.m);if(visit(c.s,c.b))return true;path.pop_back();if(interrupted)return false;}
  if(failed.size()<cacheLimit)failed.insert(move(key));return false;
 }
};
S fromOut(const vector<U>& out){S s;s.R=(1u<<out.size())-1;for(int i=0;i<(int)out.size();i++)s.in[i]=s.R&~(out[i]|(1u<<i));return s;}
int gf_rank(vector<U> a){int r=0;array<U,N> p{};for(U x:a)while(x){int h=high(x);if(p[h])x^=p[h];else{p[h]=x;r++;break;}}return r;}
int verify(const vector<U>& o,const vector<Move>& path,int budget){U flip=0,del=0,diag=0,seen=0;vector<int> order;
 for(Move m:path){assert(m.v>=0&&m.v<(int)o.size()&&!(seen>>m.v&1));seen|=1u<<m.v;if(m.kind==0)del|=1u<<m.v;else{order.push_back(m.v);diag|=U(m.diag^((flip>>m.v)&1))<<m.v;flip^=m.flip;}}
 assert(seen==(1u<<o.size())-1);vector<U> mat;for(int i=0;i<(int)order.size();i++){int v=order[i];U x=diag&(1u<<v);for(int j=0;j<(int)order.size();j++)if(i!=j){int w=order[j];if(bool(o[v]>>w&1)!=(i<j))x|=1u<<w;}mat.push_back(x);}int k=gf_rank(mat)+pc(del);assert(k<=budget);return k;}
int main(int argc,char**argv){int budget=argc>1?atoi(argv[1]):7;int sec=argc>2?atoi(argv[2]):20;string line;while(getline(cin,line)){if(line.empty())continue;vector<U> o;size_t at=0;while(at<line.size()){size_t e=line.find(',',at);if(e==string::npos)e=line.size();o.push_back(stoul(line.substr(at,e-at)));at=e+1;}assert(o.size()<=N);Solver sol;sol.timed=sec>0;sol.deadline=chrono::steady_clock::now()+chrono::seconds(sec);auto begin=chrono::steady_clock::now();bool ok=sol.visit(fromOut(o),budget);double t=chrono::duration<double>(chrono::steady_clock::now()-begin).count();cout<<(ok?"SAT":sol.interrupted?"UNKNOWN":"UNSAT")<<" n="<<o.size()<<" b="<<budget<<" nodes="<<sol.nodes<<" cache="<<sol.failed.size()<<" hits="<<sol.hits<<" free="<<sol.freeMoves<<" sec="<<t;if(ok){cout<<" verified="<<verify(o,sol.path,budget)<<" path=";for(auto m:sol.path)cout<<m.v<<":"<<m.kind<<":"<<m.diag<<",";}cout<<"\n";cout.flush();}return 0;}
