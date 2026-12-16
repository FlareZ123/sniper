// Agent 5: exact geometric T-target strategy on B6-B8 and B_n, n>=9. C++20.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using M=__uint128_t; using W=uint64_t;
M b(int i){return M(1)<<i;}
int pop(M m){return popcount(W(m))+popcount(W(m>>64));}
int first(M m){assert(m);return W(m)?countr_zero(W(m)):64+countr_zero(W(m>>64));}
bool single(M m){return m&&!(m&(m-1));}
struct Sig { vector<M> bad,edges; M h=0; auto operator<=>(const Sig&)const=default; };
struct State {Sig s; int count; vector<int> next;};
struct Tactic {M wins=0; bool done=false; array<M,81> after{};};
struct Template {M need,free; int kind,center; auto operator<=>(const Template&)const=default;};
struct Record {M x=0,o=0;int sid=-1,r=0;bool answer=false;};
struct Square{array<int,4> vs; int side; M mask;};
struct Mixed{M inner; vector<int> outside;};
struct Game{
 int n,N,H,quietmax; M all;
 vector<Square> squares;
 vector<Mixed> mixed;
 vector<vector<array<int,2>>> comp;
 vector<vector<Template>> goals;
 vector<State> st;
 vector<int> one,two,ord,outs,nearid,farid;
 vector<Record> cache;
 uint64_t nodes=0,quiet=0,hits=0,goalforks=0,badforks=0;
 int quietrad=1,tempo_max=3;
 Game(int n_):n(n_),N(n*n),H(2*n-1),quietmax(1),all(b(N)-1),comp(N*N),goals(N),cache(1<<20){
  // Geometric generation of all possible square complements of a pair.
  for(int a=0;a<N;++a)for(int c=a+1;c<N;++c){
   int x=a/n,y=a%n,u=c/n,v=c%n;
   auto push=[&](int i,int j,int k,int l){if(i>=0&&i<n&&j>=0&&j<n&&k>=0&&k<n&&l>=0&&l<n){int f=i*n+j,g=k*n+l;assert(f!=g&&f!=a&&f!=c&&g!=a&&g!=c);comp[a*N+c].push_back({f,g});comp[c*N+a].push_back({f,g});}};
   if(x==u){int d=abs(v-y);for(int s:{-d,d})push(x+s,y,u+s,v);}
   else if(y==v){int d=abs(u-x);for(int s:{-d,d})push(x,y+s,u,v+s);}
   else if(abs(x-u)==abs(y-v))push(x,v,u,y);
  }
  for(int i=0;i<n;++i)for(int j=0;j<n;++j)for(int d=1;i+d<n&&j+d<n;++d){array<int,4> v={i*n+j,(i+d)*n+j,i*n+j+d,(i+d)*n+j+d};M m=0;for(int z:v)m|=b(z);squares.push_back({v,d,m});}
  // Enumerate adjacent-square T targets (centre already held, stem last).
  for(size_t i=0;i<squares.size();++i)for(size_t j=i+1;j<squares.size();++j){auto a=squares[i],c=squares[j];M common=a.mask&c.mask;int k=pop(common);if(k!=2)continue;
   for(int f:a.vs)if(!(common&b(f)))for(int g:c.vs)if(!(common&b(g))){
    M need=(a.mask|c.mask)&~(b(f)|b(g));M share=common;
    int type=5,center=-1;
    if(k==2){ // shared edge: degree-three vertex in the four occupied sites is the T centre
     type=3;assert(a.side==c.side&&pop(need)==4);
     for(M u=need;u;u&=u-1){int z=first(u),degree=0;for(M v=need&~b(z);v;v&=v-1){int w=first(v);if(abs(z/n-w/n)+abs(z%n-w%n)==a.side)++degree;}if(degree==3){center=z;type=1;}}
    }else if(a.side==c.side)type=4;
    if(type==1)for(;share;share&=share-1){int z=first(share);if(center!=z)goals[z].push_back({need&~b(z),b(f)|b(g),1,center});}
   }
  }
  for(auto&v:goals){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
  // Internal square weights give a fixed deterministic ordering; not a pruning rule.
  vector<int> weight(N);for(auto&s:squares)for(int z:s.vs)++weight[z];ord.resize(N);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[&](int a,int c){return weight[a]>weight[c];});
  build_states();
 }
 Sig signature(int p=-1,int q=-1){Sig s;for(auto&m:mixed){int c=0;for(int z:m.outside)c+=(z==p||z==q);int in=pop(m.inner);if(in==2){if(c==1)s.bad.push_back(m.inner);if(c==2)s.edges.push_back(m.inner);}else if(in==1&&c==2)s.h|=m.inner;}
  for(auto*v:{&s.bad,&s.edges}){sort(v->begin(),v->end());v->erase(unique(v->begin(),v->end()),v->end());}return s;}
 void build_states(){
  st.push_back({{},0,{}});
  if(n<9)return;
  for(int i=0;i<H;++i)for(int j=0;j<H;++j)if(i>=n||j>=n)outs.push_back(i*H+j);
  for(int i=0;i<H;++i)for(int j=0;j<H;++j)for(int d=1;i+d<H&&j+d<H;++d){Mixed m{0,{}};for(auto [x,y]:{pair{i,j},pair{i+d,j},pair{i,j+d},pair{i+d,j+d}}){if(x<n&&y<n)m.inner|=b(x*n+y);else m.outside.push_back(x*H+y);}if(m.inner&&!m.outside.empty()){assert(pop(m.inner)<=2);mixed.push_back(m);}}
  for(int z:outs){nearid.push_back(st.size());one.push_back(st.size());st.push_back({signature(z),1,{}});}
  // Profile order empty, rows, columns, differences -(n-1)..n-1.
  for(int j=0;j<4*n;++j){farid.push_back(st.size());one.push_back(st.size());st.push_back({{},1,{}});}
  auto inprofile=[&](int j,int z){int x=z/n,y=z%n;if(j==0)return false;if(j<=n)return x==j-1;if(j<=2*n)return y==j-n-1;return x-y==j-3*n;};
  auto nearhaz=[&](int z,int c){int x=z/H,y=z%H,u=c/n,v=c%n;return (x==u&&x+abs(y-v)>=H)||(y==v&&y+abs(x-u)>=H);};
  map<Sig,int> seen;
  auto id2=[&](Sig s){if(auto it=seen.find(s);it!=seen.end())return it->second;int a=st.size();seen[s]=a;two.push_back(a);st.push_back({s,2,{}});return a;};
  for(size_t i=0;i<outs.size();++i)for(size_t j=i+1;j<outs.size();++j){int k=id2(signature(outs[i],outs[j]));st[nearid[i]].next.push_back(k);st[nearid[j]].next.push_back(k);}
  for(size_t i=0;i<outs.size();++i){int u=nearid[i],z=outs[i];Sig s=st[u].s;int v=id2(s);st[u].next.push_back(v);for(int f:farid)st[f].next.push_back(v);
   for(int c=0;c<N;++c)if(nearhaz(z,c)){Sig t=s;t.h|=b(c);v=id2(t);st[u].next.push_back(v);for(int j=0;j<(int)farid.size();++j)if(inprofile(j,c))st[farid[j]].next.push_back(v);}}
  int empty=id2({});for(int j=0;j<(int)farid.size();++j){int u=farid[j];st[u].next.push_back(empty);for(int c=0;c<N;++c)if(inprofile(j,c)){Sig s;s.h=b(c);int v=id2(s);st[u].next.push_back(v);}}
  st[0].next=one;size_t nt=0;for(int v:one){auto&l=st[v].next;sort(l.begin(),l.end());l.erase(unique(l.begin(),l.end()),l.end());nt+=l.size();}
  cout<<"ABSTRACTION R "<<n<<" one "<<one.size()<<" two "<<two.size()<<" transitions "<<nt<<endl;
 }
 Tactic tactics(M x,M o){Tactic t;for(M u=x;u;u&=u-1){int a=first(u);for(M v=u&(u-1);v;v&=v-1){int c=first(v);for(auto [f,g]:comp[a*N+c]){M m=b(f)|b(g);if(m&o)continue;M y=m&~x;if(!y)t.done=true;else if(single(y))t.wins|=y;else{t.after[f]|=b(g);t.after[g]|=b(f);}}}}return t;}
 static W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
 W hash(M x,M o,int sid,int r){return mix(W(x))^rotl(mix(W(x>>64)),11)^rotl(mix(W(o)),23)^rotl(mix(W(o>>64)),37)^mix(sid*16+r);}
 // Tactical legality, including exact pessimistic outside threats.
 bool legal_state(M x,M o,int sid,Tactic&tx,M&legal){
  const auto&s=st[sid].s;tx=tactics(x,o);auto to=tactics(o,x);
  if(to.done)return false;for(M e:s.edges)if((o&e)==e)return false;
  if(tx.wins||tx.done){legal=0;return true;}
  if(o&s.h)return false;for(M e:s.bad)if((e&o)==e)return false;
  M ow=to.wins;for(M e:s.edges)if(single(e&o)&&!(e&x))ow|=e&~o;
  if(ow&&!single(ow))return false;
  legal=all&~(x|o);if(ow)legal&=ow;return true;
 }
 bool finish_T(M x,M o,int r,int sid,int c,const Template&t,const Tactic&tx,M legal){
  // The target centre was held before the suffix. All missing target arms
  // except c (the perpendicular final arm) must force unique blocks.
  if(t.need&o||t.free&(x|o)||(x|o)&b(c)||r<2)return false;
  M miss=t.need&~x;
  if(pop(miss)>r-2)return false;
  if(!miss)return bool(legal&b(c)); // two unoccupied target holes give a fork
  for(M u=miss&legal;u;u&=u-1){int z=first(u);M f=tx.after[z];if(!single(f))continue;
   M xx=x|b(z),oo=o|f;Tactic nx;M le;if(!legal_state(xx,oo,sid,nx,le))continue;
   if(nx.done||nx.wins)return true;
   if(finish_T(xx,oo,r-1,sid,c,t,nx,le))return true;
  }
  return false;
 }
 bool pure(M x,M o,int r,int sid,int tempo){
  ++nodes;assert(!(x&o));Tactic tx;M legal;
  if(!legal_state(x,o,sid,tx,legal))return false;
  if(tx.done)return true;if(r<1)return false;if(tx.wins)return true;if(r==1)return false;
  // Separate exact cache namespace for each remaining tempo budget.
  int keyr=r+16*tempo;auto &z=cache[hash(x,o,sid,keyr)&(cache.size()-1)];
  if(z.x==x&&z.o==o&&z.sid==sid&&z.r==keyr){++hits;return z.answer;}
  auto done=[&](bool a){z={x,o,sid,keyr,a};return a;};
  for(int c:ord)if(!((x|o)&b(c)))for(const auto&t:goals[c]){
   if(t.kind!=1||!(x&b(t.center)))continue;
   if(finish_T(x,o,r,sid,c,t,tx,legal)){++goalforks;return done(true);}
  }
  if(r<=2||tempo==0)return done(false);
  for(int c:ord)if((legal&b(c))&&single(tx.after[c])&&pure(x|b(c),o|tx.after[c],r-1,sid,tempo-1))return done(true);
  return done(false);
 }
 bool win(M x,M o,int r,int sid){
  if(pure(x,o,r,sid,tempo_max))return true;
  if(pop(x)!=2||st[sid].count>=2||!quietmax||r<3)return false;
  Tactic tx;M legal;if(!legal_state(x,o,sid,tx,legal))return false;
  auto to=tactics(o,x);
  for(int c:ord)if((legal&b(c))&&!tx.after[c]){
   if(quietrad<99){bool near=false;for(M t=x;t;t&=t-1){int a=first(t);if(max(abs(a/n-c/n),abs(a%n-c%n))<=quietrad)near=true;}if(!near)continue;}
   ++quiet;M xx=x|b(c);auto nx=tactics(xx,o);assert(!nx.wins&&!nx.done);bool ok=true;
   for(int pass=0;pass<3&&ok;++pass)for(int d:ord)if(!((xx|o)&b(d))){int p=to.after[d]?0:nx.after[d]?1:2;if(p==pass&&!pure(xx,o|b(d),r-1,sid,tempo_max)){ok=false;break;}}
   if(ok)for(int t:st[sid].next)if(!pure(xx,o,r-1,t,tempo_max)){ok=false;break;}
   if(ok)return true;
  }
  return false;
 }
 bool first_inside(int a,int c,int z,int turns){if(c==z)return false;M x=b(a)|b(c),o=b(z);for(int d:ord)if(!((x|o)&b(d))&&!win(x,o|b(d),turns-2,0))return false;for(int t:one)if(!win(x,o,turns-2,t))return false;return true;}
 bool first_out(int a,int c,int sid,int turns){M x=b(a)|b(c);for(int d:ord)if(!(x&b(d))&&!win(x,b(d),turns-2,sid))return false;for(int t:st[sid].next)if(!win(x,0,turns-2,t))return false;return true;}
 int second(int row,int col){
  int a=(n-1)/2;int x=row-a,y=col-a,u=abs(x),v=abs(y),sx=(x>0)-(x<0),sy=(y>0)-(y<0),dx=0,dy=0;
  assert(x||y);
  if(n<9){
   if(n==6&&u==2&&v==2){dx=dy=1;}
   else if(u==v){dx=-sx;dy=-sy;}
   else {bool horizontal=u<v;if(n==6&&min(u,v)==2&&max(u,v)==3)horizontal=!horizontal;if(horizontal)dy=-sy;else dx=-sx;}
  }else if(!u||!v){int d=max(u,v)==1?2:1;dx=-d*sx;dy=-d*sy;}
  else if(abs(u-v)==1){bool horizontal=u<v;if(max(u,v)==3)horizontal=!horizontal;if(horizontal)dy=-2*sy;else dx=-2*sx;}
  else {dx=-sx;dy=-sy;}
  assert(a+dx>=0&&a+dx<n&&a+dy>=0&&a+dy<n);return (a+dx)*n+a+dy;
 }
 bool fixed(int turns){int a=((n-1)/2)*(n+1),cnt=0;
  for(int z=0;z<N;++z)if(z!=a){int c=second(z/n,z%n);if(!first_inside(a,c,z,turns)){cout<<"FAIL inner "<<z/n<<","<<z%n<<" second "<<c/n<<","<<c%n<<" nodes "<<nodes<<endl;return false;}++cnt;}
  for(int sid:one){int row,col;if(sid<=int(outs.size())){row=outs[sid-1]/H;col=outs[sid-1]%H;}else{int j=sid-int(outs.size())-1;assert(j>=0&&j<4*n);if(j==0){row=4*H;col=2*H;}else if(j<=n){row=j-1;col=4*H;}else if(j<=2*n){row=4*H;col=j-n-1;}else {row=4*H+j-3*n;col=4*H;}}
   int c=second(row,col);if(!first_out(a,c,sid,turns)){cout<<"FAIL outer "<<sid<<" representative "<<row<<","<<col<<" second "<<c/n<<","<<c%n<<" nodes "<<nodes<<endl;return false;}++cnt;
  }
  cout<<"PASS fixed R "<<n<<" turns "<<turns<<" tempo "<<tempo_max<<" reply types "<<cnt<<" nodes "<<nodes<<" quiet trials "<<quiet<<" goal lines "<<goalforks<<endl;return true;
 }

};
int main(int argc,char**argv){
 if(argc==1){for(int n:{6,7,8,9}){Game g(n);g.tempo_max=n==9?1:3;if(!g.fixed(n<9?8:7))return 1;}return 0;}
 int n=atoi(argv[1]);assert(n>=6&&n<=9);Game g(n);g.tempo_max=n==9?1:3;if(argc>2)g.tempo_max=atoi(argv[2]);if(argc>3)g.quietmax=atoi(argv[3]);assert(g.tempo_max>=0&&g.tempo_max<=7);return !g.fixed(n<9?8:7);
}
