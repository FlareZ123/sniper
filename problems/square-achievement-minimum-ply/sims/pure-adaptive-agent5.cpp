// Agent 5: independent literal-square pure strategy and lower-bound checks.
// C++20. No board-size extrapolation or external solver.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using M=uint64_t;
M bit(int i){return M(1)<<i;}
int first(M s){assert(s);return countr_zero(s);}
bool one(M s){return s&&!(s&(s-1));}
struct Record{M x=0,o=0;int r=0,mode=-1;bool result=false;};
struct Tactic{M win=0;bool done=false;array<M,64> f{};};
M mix(M x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
struct Game{
 int n,N; M all;vector<M> sq,forbid;vector<Record> cache;
 uint64_t nodes=0;
 Game(int n_):n(n_),N(n*n),all((M(1)<<N)-1),cache(1<<20){
  set<M> bad;
  for(int x=0;x<2*n-1;++x)for(int y=0;y<2*n-1;++y)for(int d=1;x+d<2*n-1&&y+d<2*n-1;++d){M m=0;int in=0;for(auto [i,j]:{pair{x,y},pair{x+d,y},pair{x,y+d},pair{x+d,y+d}})if(i<n&&j<n){m|=bit(i*n+j);++in;}if(in==4)sq.push_back(m);else if(in==2)bad.insert(m);else assert(in!=3);}
  forbid.assign(bad.begin(),bad.end());
 }
 Tactic tac(M x,M o){Tactic t;for(M s:sq)if(!(s&o)){M m=s&~x;int p=popcount(m);if(!p)t.done=true;else if(p==1)t.win|=m;else if(p==2){int a=first(m),b=first(m&(m-1));t.f[a]|=bit(b);t.f[b]|=bit(a);}}return t;}
 // mode 0: exact finite board; 1: one unknown outside stone, union of
 // all forbid-pairs; 2: relaxed opponent (ignore O wins/threats).
 bool force(M x,M o,int r,int mode){++nodes;assert(!(x&o));Tactic t=tac(x,o),u=tac(o,x);
  if(mode!=2&&u.done)return false;if(t.done)return true;if(!r)return false;if(t.win)return true;if(r==1)return false;
  M legal=all&~(x|o);if(mode!=2){if(u.win&&!one(u.win))return false;if(u.win)legal&=u.win;}
  if(mode==1)for(M s:forbid)if((o&s)==s)return false;
  auto&c=cache[(mix(x)^rotl(mix(o),27)^mix(4*r+mode))&(cache.size()-1)];
  if(c.x==x&&c.o==o&&c.r==r&&c.mode==mode)return c.result;
  auto save=[&](bool v){c={x,o,r,mode,v};return v;};
  for(M q=legal;q;q&=q-1){int z=first(q);if(t.f[z]&&!one(t.f[z]))return save(true);}
  if(r>2)for(M q=legal;q;q&=q-1){int z=first(q);if(one(t.f[z])&&force(x|bit(z),o|t.f[z],r-1,mode))return save(true);}
  return save(false);
 }
 bool second_all(int a,int c,int z,int turns,int mode){if(c==z||c==a)return false;M x=bit(a)|bit(c),o=bit(z);for(M q=all&~(x|o);q;q&=q-1)if(!force(x,o|bit(first(q)),turns-2,mode))return false;return true;}
 bool open_all(int turns,int mode){int winning=0;
  for(int a=0;a<N;++a){bool ok=true;for(int z=0;z<N&&ok;++z)if(z!=a){bool found=false;for(int c=0;c<N&&!found;++c)if(c!=a&&c!=z)found=second_all(a,c,z,turns,mode);if(!found)ok=false;}if(ok){++winning;cout<<"winning first "<<a<<endl;}}
  cout<<"all openings R="<<n<<" turns="<<turns<<" mode="<<mode<<" winners="<<winning<<" nodes="<<nodes<<endl;return winning!=0;
 }
 int second(int z){int a=(n-1)/2,x=z/n-a,y=z%n-a,u=abs(x),v=abs(y);int s=n==7&&max(u,v)==2?1:-1;assert(x||y);return a*(n+1)+(u>=v?n*s*((x>0)-(x<0)):s*((y>0)-(y<0)));}
 bool adaptive(int turns){int a=(n-1)/2*(n+1),count0=0,count1=0;int def=a+n;
  for(int z=0;z<N;++z)if(z!=a){int c=second(z);if(!second_all(a,c,z,turns,0)){cout<<"inside fail "<<z<<" "<<c<<endl;return false;}++count0;
   if(!force(bit(a)|bit(c),bit(z),6,1)){cout<<"inside-first robust fail "<<z<<" "<<c<<endl;return false;}++count1;}
  for(int d=0;d<N;++d)if(d!=a&&d!=def){if(!force(bit(a)|bit(def),bit(d),6,1)){cout<<"outside-first robust fail "<<d<<endl;return false;}++count1;}
  cout<<"adaptive PASS R="<<n<<" turns="<<turns<<" all inside first="<<count0<<" one-outside histories="<<count1<<" union forbid-pairs="<<forbid.size()<<" nodes="<<nodes<<endl;return true;
 }
 int fixed_second(int z){
  int a=(n-1)/2*(n+1),c=a+1;
  if(n==6){if(z==8||z==9)c=a+n;else if(z==15)c=a-1;else if(z==20||z==21)c=a-n;}
  else {if(z==8||z==10||z==11||z==31||z==32||z==39)c=a-n;else if(z==17||z==38)c=a+n;else if(z==18||z==22||z==25||z==36)c=a-1;}
  return c;
 }
 bool fixed_upper(int turns){int a=(n-1)/2*(n+1),def=a+1,cnt=0,exc=0;
  for(int z=0;z<N;++z)if(z!=a){int c=fixed_second(z);exc+=c!=def;if(!second_all(a,c,z,turns,0)||!force(bit(a)|bit(c),bit(z),6,1))return false;++cnt;}
  for(int d=0;d<N;++d)if(d!=a&&d!=def){if(!force(bit(a)|bit(def),bit(d),6,1))return false;++cnt;}
  cout<<"fixed-default PASS R="<<n<<" exceptions="<<exc<<" first and one-outside checks="<<cnt<<endl;assert(exc==(n==6?5:12));return true;
 }
 // Verify the two explicit both-outside lines in the empty inside position.
 // The manuscript proves robustness to the actual outside pair analytically.
 void two_lines(bool transpose){int a=(n-1)/2*(n+1),shift=(n-6);auto cell=[&](int r,int c){if(transpose)swap(r,c);return (r+shift)*n+c+shift;};
  const vector<vector<pair<int,int>>> lines={{{3,1},{4,2},{3,3}},{{2,1},{2,3},{1,2}}};
  const vector<vector<pair<int,int>>> blocks={{{2,1},{4,1}},{{3,1},{3,3}}};
  for(int k=0;k<2;++k){M x=bit(a)|bit(a+(transpose?1:n)),o=0;for(int j=0;j<3;++j){auto [r,c]=lines[k][j];int z=cell(r,c);assert(!((x|o)&bit(z)));x|=bit(z);auto tx=tac(x,o);assert(!tac(o,x).win);if(j<2){auto [u,v]=blocks[k][j];M f=bit(cell(u,v));assert(tx.win==f);o|=f;}else assert(popcount(tx.win)>=2);}}
  cout<<"both-outside two lines PASS R="<<n<<" transpose="<<transpose<<endl;
 }
 void pair_min(int turns,int expected){int best=-1,n_best=0;vector<int> hist(N+1);
  for(int a=0;a<N;++a)for(int c=a+1;c<N;++c){M x=bit(a)|bit(c);M bad=0;M av=all&~x;
   for(M q=av;q;q&=q-1){int z=first(q);for(M w=q&(q-1);w;w&=w-1){int d=first(w);if(!force(x,bit(z)|bit(d),turns-2,0))bad|=bit(z)|bit(d);}}
   int safe=popcount(av&~bad);++hist[safe];if(safe>best){best=safe;n_best=1;}else if(safe==best)++n_best;
  }
  cout<<"pair census R="<<n<<" turns="<<turns<<" safe max="<<best<<" optimum pairs="<<n_best<<" exceptions="<<N-1-best<<" nodes="<<nodes<<endl;
  assert(best==expected);
 }
};
int main(int argc,char**argv){
 if(argc>1&&string(argv[1])=="lower"){Game g5(5);assert(!g5.open_all(13,2));Game g6(6);assert(!g6.open_all(8,0));g6.pair_min(18,30);Game g7(7);g7.pair_min(8,36);g7.pair_min(25,43);return 0;}
 for(int n:{6,7}){Game g(n);if(!g.adaptive(n==6?9:8)||!g.fixed_upper(n==6?9:8))return 1;g.two_lines(false);g.two_lines(true);}
}
