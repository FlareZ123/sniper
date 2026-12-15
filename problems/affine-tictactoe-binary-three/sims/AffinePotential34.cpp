// Independent all-unblocked-flat potential strategy for the F2^5 game.
// Output is a coordinate-witnessed exhaustive DAG, not a sampled play tree.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint32_t; using K=uint64_t;
inline int pc(U x){return __builtin_popcount(x);}
inline int lo(U x){return __builtin_ctz(x);}
inline K key(U A,U B){return K(A)|(K(B)<<32);}
std::vector<U> flats;
void need(bool x,const char* why){if(!x)throw std::runtime_error(why);}
void make_flats(){
 // Enumerate all C(31,7) eight-subsets containing zero.  An order-8
 // subset closed under XOR is exactly a three-dimensional subspace.
 std::vector<U> dirs;std::unordered_set<U> fs;size_t examined=0;
 for(U m=(U(1)<<7)-1;m<(U(1)<<31);){
   ++examined;U f=(m<<1)|1;bool ok=true;
   for(U q=f&~U(1);q&&ok;q&=q-1){int x=lo(q);for(U p=q&(q-1);p;p&=p-1)if(!(f&(U(1)<<(x^lo(p))))){ok=false;break;}}
   if(ok)dirs.push_back(f);
   U c=m&(-m),r=m+c;m=(((r^m)>>2)/c)|r;
 }
 for(U f:dirs)for(int t=0;t<32;t++){
   U g=0;for(U q=f;q;q&=q-1)g|=U(1)<<(lo(q)^t);fs.insert(g);
 }
 flats.assign(fs.begin(),fs.end());std::sort(flats.begin(),flats.end());
 need(examined==2629575&&dirs.size()==155&&flats.size()==620,"flat enumeration");
}
struct Stat{int phi=0;std::array<int,32> wt{};std::array<K,32> rank{};bool win=false;};
Stat score(U A,U B){
 Stat s; U free=~(A|B);
 for(U f:flats)if(!(f&B)){
   int n=pc(f&A); int w=1<<n;s.phi+=w;
   if(n==8){s.win=true;continue;}
   for(U q=f&free;q;q&=q-1){int p=lo(q);s.wt[p]+=w;s.rank[p]+=K(1)<<(n*8);}
 }
 return s;
}
// All representatives are actual affine images. Autocorrelations merely
// guide the representative search, not equality or legality decisions.
K mix(K z){z+=0x9e3779b97f4a7c15ULL;z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}
struct Rep{K z;U map;};
U identity(){U m=0;for(int i=0;i<5;i++)m|=U(1<<i)<<(5*(i+1));return m;}
int apply(U m,int x){int y=m&31;for(int i=0;i<5;i++)if(x&(1<<i))y^=(m>>(5*(i+1)))&31;return y;}
struct Canon{
 std::array<int,32> col{},corr{},span{};
 Rep best={std::numeric_limits<K>::max(),0}; int budget;
 Canon(U a,U b,int limit):budget(limit){
   for(int x=0;x<32;x++)col[x]=((a>>x)&1)?2:(((b>>x)&1)?1:0);
   for(int d=1;d<32;d++){
     int aa=0,bb=0,ab=0;
     for(int x=0;x<32;x++)if(x<(x^d)){
       int p=col[x],q=col[x^d]; aa+=p==2&&q==2;bb+=p==1&&q==1;ab+=(p+q==3);
     }
     corr[d]=aa*289+bb*17+ab;
   }
 }
 void rec(int o,int sz,U mask){
   if(sz==32){
     U a=0,b=0;for(int x=0;x<32;x++){a|=U(col[o^span[x]]==2)<<x;b|=U(col[o^span[x]]==1)<<x;}
     K z=key(a,b);if(z<best.z){U map=o;for(int i=0;i<5;i++)map|=U(span[1<<i])<<(5*(i+1));best={z,map};}
     --budget;return;
   }
   std::array<int,64> sig{},win{};std::array<int,32> cand{};int nc=0;
   for(U f=~mask;f;f&=f-1){
     int d=lo(f);
     for(int i=0;i<sz;i++){sig[i]=corr[d^span[i]];sig[sz+i]=col[o^d^span[i]];}
     int cmp=-1;
     if(nc){cmp=0;for(int i=0;i<2*sz;i++){if(sig[i]<win[i]){cmp=-1;break;}if(sig[i]>win[i]){cmp=1;break;}}}
     if(cmp<0){win=sig;nc=0;}
     if(cmp<=0)cand[nc++]=d;
   }
   for(int j=0;j<nc;j++){
     int d=cand[j];U m=mask;for(int i=0;i<sz;i++){span[sz+i]=d^span[i];m|=U(1)<<span[sz+i];}
     rec(o,sz*2,m);if(budget<=0)break;
   }
 }
 Rep run(){
   K sig0=std::numeric_limits<K>::max();std::vector<int> origins;
   int prefer=*std::max_element(col.begin(),col.end());
   for(int o=0;o<32;o++)if(col[o]==prefer){
     K s=0;for(int x=0;x<32;x++)s+=mix(col[x]*5000+corr[o^x]);
     if(origins.empty()||s<sig0){sig0=s;origins.clear();}
     if(s==sig0)origins.push_back(o);
   }
   span[0]=0;for(int o:origins){rec(o,1,1);if(budget<=0)break;}
   need(best.map!=0,"representative failed");return best;
 }
};
struct Edge{int p;U map;};
struct Node{char turn;std::vector<Edge> edges;};
std::unordered_map<K,Rep> cache;
std::unordered_map<K,Node> dag;
std::vector<Edge> failpath;
uint64_t terminal_edges=0,edges=0;
int mode=1,max_budget=8;
struct Result{bool ok;U map;};
Rep canon(U A,U B){K z=key(A,B);auto i=cache.find(z);if(i!=cache.end())return i->second;Rep c=Canon(A,B,max_budget).run();if(cache.size()<2000000)cache.emplace(z,c);return c;}
Result dfs(U A,U B){
 need(!(A&B)&&(pc(A)==pc(B)||pc(A)==pc(B)+1),"illegal state");
 Stat s=score(A,B);bool maker=pc(A)==pc(B);U free=~(A|B);
 if(s.win)return {false,identity()};
 int mx=0;for(U q=free;q;q&=q-1)mx=std::max(mx,s.wt[lo(q)]);
 if(!free || (!maker&&s.phi<256) || (maker&&s.phi+mx<256))return {true,0};
 Rep r=canon(A,B);if(dag.count(r.z))return {true,r.map};
 A=U(r.z);B=U(r.z>>32);free=~(A|B);s=score(A,B);
 Node node={maker?'M':'B',{}};int best=-1;K rank=0;
 if(!maker)for(U q=free;q;q&=q-1){int p=lo(q);if(s.wt[p]>best||(mode==1&&s.wt[p]==best&&s.rank[p]>rank)){best=s.wt[p];rank=s.rank[p];}}
 for(U q=free;q;q&=q-1){int p=lo(q);if(!maker&&(s.wt[p]!=best||(mode==1&&s.rank[p]!=rank)))continue;
   Result child=maker?dfs(A|(U(1)<<p),B):dfs(A,B|(U(1)<<p));
   if(!child.ok){failpath.push_back({p,child.map});return {false,r.map};}
   ++edges;terminal_edges+=child.map==0;node.edges.push_back({p,child.map});
 }
 need(!node.edges.empty(),"empty nonterminal");dag.emplace(r.z,std::move(node));return {true,r.map};
}
int main(int argc,char**argv){
 if(argc<2||argc>4){std::cerr<<"usage: generator certificate [mode=1] [budget=8]\n";return 2;}
 if(argc>2)mode=atoi(argv[2]);
 if(argc>3)max_budget=atoi(argv[3]);
 need((mode==0||mode==1)&&max_budget>=1,"bad configuration");make_flats();
 Result r=dfs(0,0);
 if(!r.ok){
   std::array<int,32> cur{},next{};for(int x=0;x<32;x++)cur[x]=apply(r.map,x);
   std::reverse(failpath.begin(),failpath.end());
   std::cout<<"FAIL pure-weight mode "<<mode<<" actual moves:";
   for(auto e:failpath){std::cout<<" "<<cur[e.p];for(int x=0;x<32;x++)next[x]=cur[apply(e.map,x)];cur=next;}
   std::cout<<"\n";return 1;
 }
 std::vector<K> keys;for(auto &p:dag)keys.push_back(p.first);std::sort(keys.begin(),keys.end());
 std::ofstream out(argv[1]);need(bool(out),"output open");out<<"affine-potential-dag-v1\n";
 for(K k:keys){const auto &n=dag.at(k);out<<std::hex<<k<<" "<<n.turn;for(auto e:n.edges)out<<" "<<e.p<<" "<<e.map;out<<"\n";}
 need(bool(out),"output write");std::cout<<"PASS nodes="<<keys.size()<<" edges="<<edges<<" analytic terminal edges="<<terminal_edges<<"\n";
}
