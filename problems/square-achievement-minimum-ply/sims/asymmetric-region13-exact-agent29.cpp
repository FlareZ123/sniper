// Agent29: exact finite minimum and fixed all-size lower, C++20.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=__uint128_t; using W=uint64_t;
U bit(int c){return U(1)<<c;} int pc(U u){return popcount(W(u))+popcount(W(u>>64));}
int idx(U u){assert(u);return W(u)?countr_zero(W(u)):64+countr_zero(W(u>>64));}
bool single(U u){return u&&!(u&(u-1));}
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
int tr9(int c,int s){int i=c/9,j=c%9;if(s&1)swap(i,j);if(s&2)i=8-i;if(s&4)j=8-j;return 9*i+j;}
U tr9(U p,int s){U q=0;for(;p;p&=p-1)q|=bit(tr9(idx(p),s));return q;}
const vector<int> witness={0,2,4,6,8,18,20,22,24,26,31,32,33,36,38,39,40,41,42,44,48,49,50,51,54,56,57,58,59,60,62,72,74,76,78,80};
U embed(int R,int s,int di=0,int dj=0){U p=0;for(int c:witness){int z=tr9(c,s);p|=bit((z/9+di)*R+z%9+dj);}return p;}
template<int R> struct Game{
 static constexpr int N=R*R; static_assert(N<128); static constexpr U all=(U(1)<<N)-1;
 struct Pairs{array<array<unsigned char,2>,2> z{};int k=0;};
 struct Tac{U win=0;array<U,N> next{};};
 struct Entry{U x=0,o=0;int gen=0;unsigned char r=0,ans=0;};
 array<Pairs,N*N> pairs{};array<int,N> order{},weight{};vector<Entry> tt;
 U P=all;bool strong=false;int gen=0;uint64_t nodes=0;
 Game():tt(size_t(1)<<20){
  for(int i=0;i<R;i++)for(int j=0;j<R;j++)for(int d=1;i+d<R&&j+d<R;d++){
   int a[]={i*R+j,(i+d)*R+j,i*R+j+d,(i+d)*R+j+d};
   for(int u=0;u<4;u++){++weight[a[u]];for(int v=u+1;v<4;v++){
    int z[2],k=0;for(int w=0;w<4;w++)if(w!=u&&w!=v)z[k++]=a[w];
    for(auto [s,t]:{pair{a[u],a[v]},pair{a[v],a[u]}}){auto&p=pairs[s*N+t];assert(p.k<2);p.z[p.k++]={(unsigned char)z[0],(unsigned char)z[1]};}
   }}
  }
  iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int a,int b){return weight[a]>weight[b];});
 }
 Tac tactics(U x,U o){Tac t;for(U a=x;a;a&=a-1)for(U b=a&(a-1);b;b&=b-1){const auto&p=pairs[idx(a)*N+idx(b)];for(int k=0;k<p.k;k++){auto[u,v]=p.z[k];U A=bit(u),B=bit(v);if(o&(A|B))continue;if((x&A)&&(x&B))continue;if(x&A)t.win|=B;else if(x&B)t.win|=A;else {t.next[u]|=B;t.next[v]|=A;}}}return t;}
 W hash(U x,U o,int r){return mix(W(x))^rotl(mix(W(x>>64)),11)^rotl(mix(W(o)),23)^rotl(mix(W(o>>64)),37)^mix(r);}
 bool win(U x,U o,int r){++nodes;if(r<=0)return false;W h=hash(x,o,r)&(tt.size()-1);auto&e=tt[h];if(e.gen==gen&&e.x==x&&e.o==o&&e.r==r)return e.ans;
  auto finish=[&](bool v){tt[h]={x,o,gen,(unsigned char)r,(unsigned char)v};return v;};
  auto tx=tactics(x,o);if(tx.win&P)return finish(true);if(r==1)return finish(false);auto to=tactics(o,x);if(to.win&&!single(to.win))return finish(false);
  U legal=P&~(x|o);if(to.win)legal&=to.win;U quiet=0;
  for(int c:order)if(legal&bit(c)){U t=tx.next[c]|tx.win;if(strong&&(t&~P))continue;t&=P;if(t&&!single(t))return finish(true);if(!t)quiet|=bit(c);}
  if(r==2)return finish(false);
  for(int c:order)if(legal&bit(c)){U t=tx.next[c]|tx.win;if(strong&&(t&~P))continue;t&=P;if(single(t)&&win(x|bit(c),o|t,r-1))return finish(true);}
  for(int c:order)if(quiet&bit(c)){U xx=x|bit(c);auto nx=tactics(xx,o);bool ok=true;
   for(int pass=0;pass<3&&ok;pass++)for(int d:order)if(!((xx|o)&bit(d))){int p=to.next[d]?0:nx.next[d]?1:2;if(p==pass&&!win(xx,o|bit(d),r-1)){ok=false;break;}}
   if(ok)return finish(true);
  }return finish(false);
 }
 bool branch(int x,int o,U p,bool st=false){assert(x!=o);if(!(p&bit(x)))return false;P=p;strong=st;++gen;return win(bit(x),bit(o),6);}
 bool root(int x,U p,bool st){for(int o:order)if(o!=x&&!branch(x,o,p,st))return false;return true;}
};
int main(){
 Game<9> g;constexpr U all=Game<9>::all;
 const vector<pair<int,int>> openings={{30,41},{31,48},{20,31},{21,40},{22,39},{10,20},{11,21},{12,40},{13,30},{0,10},{1,11},{2,12},{3,40},{4,40}};
 set<int> reps={40};for(auto[x,o]:openings){reps.insert(x);assert(!g.branch(x,o,all));}for(int x=0;x<81;x++){int z=x;for(int s=0;s<8;s++)z=min(z,tr9(x,s));assert(reps.count(z));}assert(reps.size()==15);cout<<"OPENINGS 14 PASS"<<endl;
 U M=bit(40);for(auto[x,o]:{pair{4,57},pair{20,50},pair{22,50},pair{31,58}}){assert(!g.branch(40,o,all^bit(x)));for(int s=0;s<8;s++)M|=bit(tr9(x,s));}assert(pc(M)==17);cout<<"MANDATORY 17 PASS"<<endl;
 const vector<vector<int>> cuts={
 {30,32,26},{30,32,62},{30,32,74},{30,32,78},{30,32,80},{30,33,26},{30,33,62},{30,33,74},{30,33,78},{30,33,80},{30,50,80},{30,51,0},{30,51,74},{30,51,78},{30,51,80},{20,50,0},{21,72,74},{21,72,78},{21,74,0},{21,74,8},{22,47,50},{22,48,50},
 {58,6,13,52,69},{58,21,33,47,52},{58,23,29,50},{22,33,48,61,69,70}};
 set<U> E,H;U V=0;array<U,81> adj{};
 for(auto row:cuts){U d=0;for(size_t i=1;i<row.size();i++)d|=bit(row[i]);assert(!(d&M));assert(!g.branch(40,row[0],all^d));for(int s=0;s<8;s++){U e=tr9(d,s);if(pc(e)==2){E.insert(e);V|=e;}else H.insert(e);}}
 assert(E.size()==164&&H.size()==32&&pc(V)==24);for(U e:E){int a=idx(e),b=idx(e&(e-1));adj[a]|=bit(b);adj[b]|=bit(a);}cout<<"CUTS "<<cuts.size()<<" pair="<<E.size()<<" higher="<<H.size()<<" V="<<pc(V)<<" PASS"<<endl;
 vector<int> outside;for(int i=0;i<81;i++)if(!((M|V)&bit(i)))outside.push_back(i);assert(outside.size()==40);
 array<uint64_t,25> hist{};array<array<uint64_t,25>,2> totals{},survive{};set<U> survivors;
 auto eval=[&](U d){++hist[pc(d)];U base=M|(V^d);for(int K:{35,36}){int k=K-pc(base);if(k<0||k>40)continue;auto add=[&](auto&&self,int j,int left,U p)->void{if(!left){++totals[K-35][pc(d)];for(U h:H)if(!(h&p))return;++survive[K-35][pc(d)];if(K==36)survivors.insert(p);return;}for(int i=j;i<=40-left;i++)self(self,i+1,left-1,p|bit(outside[i]));};add(add,0,k,base);}};
 auto indep=[&](auto&&self,U left,U d)->void{if(!left){eval(d);return;}int a=idx(left);left^=bit(a);self(self,left,d);self(self,left&~adj[a],d|bit(a));};indep(indep,V,0);
 const array<uint64_t,9> expected={1,24,112,204,237,180,82,20,2};for(int i=0;i<25;i++)assert(hist[i]==(i<9?expected[i]:0));
 cout<<"INDEPENDENT";for(int i=0;i<=8;i++)cout<<" "<<hist[i];cout<<endl;
 for(int K:{35,36}){cout<<"SIZE "<<K;for(int i=0;i<25;i++)if(totals[K-35][i])cout<<" d="<<i<<":"<<totals[K-35][i]<<"/"<<survive[K-35][i];cout<<endl;}
 assert(accumulate(totals[0].begin(),totals[0].end(),uint64_t(0))==2442);assert(accumulate(survive[0].begin(),survive[0].end(),uint64_t(0))==0);
 assert(accumulate(totals[1].begin(),totals[1].end(),uint64_t(0))==38820);assert(accumulate(survive[1].begin(),survive[1].end(),uint64_t(0))==4);
 set<U> orbit;for(int s=0;s<8;s++)orbit.insert(embed(9,s));assert(orbit.size()==4&&orbit==survivors);assert(g.root(40,embed(9,0),true));cout<<"B9 STRONG 36 unique D4 orbit PASS"<<endl;
 {Game<10> h;for(int s:{0,2,4,6})assert(h.root(44,embed(10,s),true));cout<<"B10 fixed embeddings STRONG PASS"<<endl;}
 {Game<11> h;for(int s:{0,2,4,6}){int o=tr9(22,s);assert(!h.branch(48,(o/9)*11+o%9,embed(11,s),false));}cout<<"B11 all four fixed embeddings WEAK FAIL"<<endl;}
}
