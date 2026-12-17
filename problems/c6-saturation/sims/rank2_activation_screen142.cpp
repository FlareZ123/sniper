// Full-rank spine port augmentation, exact degree/leaf/activation-budget relaxation.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int first(U x){assert(x);return __builtin_ctzll(x);}
U bit(int x){return 1ULL<<x;}
struct G{
 vector<U> adj;U F=0,A=0;int n()const{return adj.size();} U all()const{return (1ULL<<n())-1;}
 U B()const{return all()&~(A|F);}
 void add(int v,bool mark){int w=n();assert(w<62);adj.push_back(bit(v));adj[v]|=bit(w);if(mark)A|=bit(w);}
 void ports(){for(U s=F;s;s&=s-1){int v=first(s);if(!(adj[v]&B()))add(v,false);}for(int v=0;v<n();++v)if((B()&bit(v))&&!(adj[v]&A))add(v,true);}
};
struct Screen{
 G g;int target,f;array<vector<U>,5> end;array<vector<U>,5> roots;vector<int> marks;int baseweight;
 uint64_t leafcases=0,hits=0;
 void paths(int u,int v,int depth,U seen){end[depth][u]|=bit(v);if(depth==4)return;for(U s=g.adj[v]&~seen;s;s&=s-1){int w=first(s);paths(u,w,depth+1,seen|bit(w));}}
 void prepare(){
  int n=g.n();for(auto& x:end)x.assign(n,0);for(auto&x:roots)x.assign(n,0);
  for(int v=0;v<n;++v){paths(v,v,0,bit(v));U prev=0;for(int l=1;l<=4;++l){roots[l][v]=prev|(end[l-1][v]&~g.F);prev|=end[l-1][v];}}
  for(U s=g.A;s;s&=s-1)marks.push_back(first(s));
  baseweight=3+2*pc(g.A)-pc(g.B())-f;
 }
 // Need only decide if at most budget additional roots can hit all sets.
 bool cover(vector<U> req,int budget){
  ++hits;if(req.empty())return true;if(budget<=0)return false;
  sort(req.begin(),req.end(),[](U a,U b){return pc(a)<pc(b);});
  U used=0;int dis=0;for(U x:req)if(!(x&used)){used|=x;if(++dis>budget)return false;}
  U x=req[0];if(!x)return false;
  vector<pair<int,int>> score;for(U s=x;s;s&=s-1){int v=first(s),cnt=0;for(U y:req)if(y&bit(v))++cnt;score.push_back({-cnt,v});}sort(score.begin(),score.end());
  for(auto [unused,v]:score){vector<U> r;for(U y:req)if(!(y&bit(v)))r.push_back(y);if(cover(move(r),budget-1))return true;}
  return false;
 }
 bool degree_activation(const vector<U>& obligations,U A0,U A1,bool colored){
  vector<int> possible;for(U s=g.F;s;s&=s-1){int v=first(s);if(pc(g.adj[v])==1&&(g.adj[v]&g.B()))possible.push_back(v);}
  vector<array<U,2>> extra(marks.size());
  for(size_t i=0;i<marks.size();++i){int v=marks[i];U own=colored?((A0&bit(v))?A0:A1):g.A;for(int l=2;l<=3;++l)if(!(end[l][v]&own))extra[i][l-2]=roots[l][v];}
  unsigned am=marks.size();assert(am<31);
  for(unsigned k=0;k<(1u<<possible.size());++k){
   U leaves=0,supports=0;bool ok=true;
   for(size_t i=0;i<possible.size();++i)if(k>>i&1){int v=possible[i];leaves|=bit(v);if(supports&g.adj[v]){ok=false;break;}supports|=g.adj[v];}
   if(!ok)continue;
   U C=g.all()&~leaves;U active=0,upgrade=0;int cost=0;
   vector<U> leafneed(am);
   for(U s=C;s;s&=s-1){int v=first(s);int deg=pc(g.adj[v]&C)+bool(g.A&bit(v));int req=(g.adj[v]&supports)?3:2;int deficit=max(0,req-deg);cost+=deficit;if(deficit)active|=bit(v);if(req==2&&deg<=2)upgrade|=bit(v);}
   if(baseweight-(int)am+cost>target)continue;
   for(unsigned i=0;i<am;++i){int v=marks[i];U x=g.adj[v]&upgrade;if(!(g.adj[v]&g.A)&&!(active&bit(v)))x|=bit(v);leafneed[i]=x;}
   for(unsigned lm=(1u<<am);lm-->0;){
    ++leafcases;int ell=__builtin_popcount(lm);if(baseweight-ell+cost>target)continue;
    U forced=0;for(unsigned s=lm;s;s&=s-1)forced|=leafneed[__builtin_ctz(s)];
    int budget=target-baseweight+ell-cost-pc(forced);if(budget<0)continue;
    U hit=active|forced;vector<U> req;
    auto push=[&](U x){if(x&hit)return true;x&=C;if(!x)return false;req.push_back(x);return true;};
    bool feasible=true;for(U x:obligations)if(!push(x)){feasible=false;break;}if(!feasible)continue;
    for(unsigned s=lm;s&&feasible;s&=s-1){unsigned i=__builtin_ctz(s);for(U x:extra[i])if(x&&!push(x)){feasible=false;break;}}
    if(feasible&&cover(move(req),budget))return true;
   }
  }
  return false;
 }
 bool uncolored(){
  vector<U> req;for(int v=0;v<g.n();++v){U x=bit(v);U p1=end[1][v]&g.A,p2=end[2][v]&g.A,p3=end[3][v]&g.A;
   if(g.F&x){if(pc(p3)<2)req.push_back(roots[3][v]);}
   else{if(!p2)req.push_back(roots[2][v]);if(g.A&x){if(!(p1|p3))req.push_back(roots[1][v]|roots[3][v]);}
    else if(pc(p1|p3)<2&&!(p1&p3))req.push_back(roots[1][v]|roots[3][v]);}
  }
  return degree_activation(req,g.A,0,false);
 }
 bool color(U A0,U A1){
  // A six-cycle wholly in P is already absent. Through one hub it is
  // precisely an internal 4-path between marks of its hue. Through both
  // hubs it requires two disjoint cross-hue mark edges.
  for(int v:marks){U own=(A0&bit(v))?A0:A1;if(end[4][v]&own)return false;}
  vector<U> cross;for(U s=A0;s;s&=s-1){int v=first(s);for(U z=g.adj[v]&A1;z;z&=z-1){U e=bit(v)|bit(first(z));for(U a:cross)if(!(a&e))return false;cross.push_back(e);}}
  vector<U> req;for(int v=0;v<g.n();++v){U x=bit(v);U p1=end[1][v],p2=end[2][v],p3=end[3][v];
   if(g.F&x){if(!(p3&A0))req.push_back(roots[3][v]);if(!(p3&A1))req.push_back(roots[3][v]);}
   else{if(!(p2&g.A))req.push_back(roots[2][v]);
    if(A0&x){if(!(p1&A1)&&!(p3&A0))req.push_back(roots[1][v]|roots[3][v]);}
    else if(A1&x){if(!(p1&A0)&&!(p3&A1))req.push_back(roots[1][v]|roots[3][v]);}
    else{if(!(p1&A1)&&!(p3&A0))req.push_back(roots[1][v]|roots[3][v]);if(!(p1&A0)&&!(p3&A1))req.push_back(roots[1][v]|roots[3][v]);}
   }
  }
  return degree_activation(req,A0,A1,true);
 }
};
int main(int argc,char**argv){
 assert(argc==5);int f=atoi(argv[1]),d=atoi(argv[2]);ifstream s(argv[3]),m(argv[4]);int n;U F;vector<G> spines;
 while(s>>n>>F){G g;g.F=F;g.adj.resize(n);for(U &a:g.adj)s>>a;spines.push_back(move(g));}
 uint64_t idx,mask,total=0,uncolored=0,colored=0,leafcases=0,hits=0;
 while(m>>idx>>mask){++total;Screen z;z.g=spines.at(idx);z.g.A=mask;z.g.ports();z.f=f;z.target=d;assert(z.g.n()<=5*d+3+6*f&&pc(z.g.A)<=2*(d+1+f)-2);z.prepare();if(!z.uncolored()){leafcases+=z.leafcases;hits+=z.hits;continue;}++uncolored;unsigned am=z.marks.size();for(unsigned k=0;k<(1u<<am);k+=2){U A1=0;for(unsigned i=0;i<am;++i)if(k>>i&1)A1|=bit(z.marks[i]);if(z.color(z.g.A^A1,A1)){cout<<idx<<" "<<mask<<" "<<A1<<"\n";++colored;}}leafcases+=z.leafcases;hits+=z.hits;if(total%100000==0)cerr<<"progress "<<total<<" "<<uncolored<<" "<<colored<<"\n";}
 cerr<<"total="<<total<<" uncolored="<<uncolored<<" colored="<<colored<<" leafcases="<<leafcases<<" hitting_calls="<<hits<<"\n";
 if(d==0&&f==3)assert(total==338003&&uncolored==37&&colored==53);
 if(d==0&&f==4)assert(total==1418305&&uncolored==179&&colored==308);
}
