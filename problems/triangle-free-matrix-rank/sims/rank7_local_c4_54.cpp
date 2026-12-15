// Exact order-15 support classification under alpha <= 7.
// Every candidate is 4-in,4-out regular, with every in/out neighborhood
// inducing a directed C4. See rank7-local-c4-agent54.md for reductions.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using M=unsigned;
using G=array<M,15>;
int pc(M x){return __builtin_popcount(x);}
int lo(M x){return __builtin_ctz(x);}
M bits(int n){return (1u<<n)-1;}
bool cyclic(const G&g,M s){
  while(s){M t=s;for(M u=s;u;u&=u-1){int i=lo(u);if(!(g[i]&s)){s^=1u<<i;break;}}if(t==s)return true;}
  return false;
}
bool allcyc(const G&g,int n,int k){
  for(M s=1;s<=bits(n);s++)if(pc(s)==k&&!cyclic(g,s))return false;
  return true;
}
bool triangle_free(const G&g,int n){
  for(int i=0;i<n;i++)for(M x=g[i];x;x&=x-1){
    int j=lo(x);if(g[j]&(1u<<i))return false;
    for(M y=g[j];y;y&=y-1)if(g[lo(y)]&(1u<<i))return false;
  }return true;
}
struct Reach{M s;G r;};
vector<Reach> needs(const G&g,int n){
  vector<Reach> z;
  for(M s=1;s<=bits(n);s++)if(pc(s)==7&&!cyclic(g,s)){
    G r{};for(M x=s;x;x&=x-1){int i=lo(x);r[i]=g[i]&s;}
    for(M x=s;x;x&=x-1){int k=lo(x);for(M y=s;y;y&=y-1){int i=lo(y);if(r[i]&(1u<<k))r[i]|=r[k];}}
    z.push_back({s,r});
  }return z;
}
bool closes(const vector<Reach>&req,M I,M O){
  for(const auto&v:req){bool ok=false;
    for(M x=O&v.s;x;x&=x-1)if(v.r[lo(x)]&I){ok=true;break;}
    if(!ok)return false;
  }return true;
}
bool no_tri(const G&g,M I,M O){
  for(M x=O;x;x&=x-1)if(g[lo(x)]&I)return false;
  return true;
}
G extend(const G&g,int n,M I,M O){
  G h=g;h[n]=O;for(M x=I;x;x&=x-1)h[lo(x)]|=1u<<n;return h;
}
bool local_cycle_subgraph(const G&g,M s){
  int d=pc(s);if(d>4)return false;
  int arcs=0;
  for(M x=s;x;x&=x-1){
    int i=lo(x),out=pc(g[i]&s),in=0;
    for(M y=s;y;y&=y-1)if(g[lo(y)]&(1u<<i))in++;
    if(in>1||out>1)return false;
    arcs+=out;
  }
  return d<3||(d==3?arcs==2:arcs==4);
}
bool local_ok(const G&g,int n){
  for(int i=0;i<n;i++){
    M I=0;for(int j=0;j<n;j++)if(g[j]&(1u<<i))I|=1u<<j;
    int a=pc(I),b=pc(g[i]);
    if(a>4||b>4||a+(15-n)<4||b+(15-n)<4)return false;
    if(!local_cycle_subgraph(g,I)||!local_cycle_subgraph(g,g[i]))return false;
  }return true;
}
struct Pattern{M I,O;int code;};
vector<Pattern> patterns;
array<uint64_t,16> counts{};
uint64_t terminal=0, noncirculant=0;
G circ(){G g{};for(int i=0;i<15;i++)for(int s:{1,2,4,8})g[i]|=1u<<((i+s)%15);return g;}
bool is_circulant(const G&g){
  G h=circ();
  // v=0, in-cycle 1..4 and out-cycle 5..8. Any isomorphism can send v to 0
  // by a translation of the target. Then only 4x4 cycle rotations and
  // the 6! nonneighbor permutations are possible.
  array<int,4> I={14,13,11,7},O={1,2,4,8};
  // I above follows reverse powers: 14->13? diff14? incorrect orientation
  // so construct actual cyclic order by following the unique successor.
  for(int a=0;a<4;a++){
    int u=I[a];int t=lo(h[u]&((1u<<14)|(1u<<13)|(1u<<11)|(1u<<7)));
    if(a<3)I[a+1]=t;else assert(t==I[0]);
  }
  array<int,6>N{};int z=0;M used=1;
  for(int i:I)used|=1u<<i;for(int i:O)used|=1u<<i;
  for(int i=1;i<15;i++)if(!(used>>i&1))N[z++]=i;
  assert(z==6);
  for(int a=0;a<4;a++)for(int b=0;b<4;b++){
    array<int,15>p{};for(int i=0;i<4;i++){p[1+i]=I[(a+i)%4];p[5+i]=O[(b+i)%4];}
    bool ok=true;for(int i=0;i<9;i++)for(int j=0;j<9;j++)if(bool(g[i]>>j&1)!=bool(h[p[i]]>>p[j]&1))ok=false;
    if(!ok)continue;
    auto q=N;do{
      for(int i=0;i<6;i++)p[9+i]=q[i];
      ok=true;for(int i=0;i<15&&ok;i++)for(int j=0;j<15;j++)if(bool(g[i]>>j&1)!=bool(h[p[i]]>>p[j]&1)){ok=false;break;}
      if(ok)return true;
    }while(next_permutation(q.begin(),q.end()));
  }
  return false;
}
void print(const G&g){for(int i=0;i<15;i++){for(int j=0;j<15;j++)cout<<((g[i]>>j)&1);cout<<"\n";}}
void dfs(const G&g,int n,int floorcode){
  counts[n]++;
  if(n==15){
    assert(triangle_free(g,n)&&local_ok(g,n)&&allcyc(g,n,8));
    terminal++;if(!is_circulant(g)){noncirculant++;if(noncirculant<=10){cout<<"noncirculant "<<noncirculant<<"\n";print(g);}}
    return;
  }
  auto req=needs(g,n);
  int k=n-9;
  for(auto p:patterns){
    if(p.code<floorcode)continue;
    // Degree deficits at seed vertices bound which incidence patterns can be used.
    if(!no_tri(g,p.I,p.O))continue;
    int b=1;for(int i=0;i<k;i++)b*=3;
    for(int q=0;q<b;q++){
      int t=q;M I=p.I,O=p.O;
      for(int i=9;i<n;i++){int a=t%3;t/=3;if(a==1)I|=1u<<i;if(a==2)O|=1u<<i;}
      if(pc(I)>4||pc(O)>4||pc(I)+(14-n)<4||pc(O)+(14-n)<4)continue;
      if(!no_tri(g,I,O))continue;
      G h=extend(g,n,I,O);
      if(!local_ok(h,n+1)||!closes(req,I,O))continue;
      dfs(h,n+1,p.code);
    }
  }
}
int main(int argc,char**argv){
  // Optional shard 0..5, one matching permutation with first image fixed.
  int shard=argc>1?atoi(argv[1]):-1;
  G h=circ();assert(triangle_free(h,15)&&local_ok(h,15)&&allcyc(h,15,8));
  array<int,3>perm={1,2,3};int id=0;
  do{
    int cur=id++;if(shard>=0&&cur!=shard)continue;
    G g{};
    // 0 center; 1..4 incoming cycle; 5..8 outgoing cycle.
    for(int i=0;i<4;i++){g[1+i]|=1u<<0;g[0]|=1u<<(5+i);g[1+i]|=1u<<(1+(i+1)%4);g[5+i]|=1u<<(5+(i+1)%4);}
    g[1]|=1u<<5;for(int i=1;i<4;i++)g[1+i]|=1u<<(5+perm[i-1]);
    assert(triangle_free(g,9)&&local_ok(g,9)&&allcyc(g,9,8));
    patterns.clear();int lim=1;for(int i=0;i<8;i++)lim*=3;
    for(int c=0;c<lim;c++){
      M I=0,O=0;int t=c;
      for(int i=1;i<=8;i++){int a=t%3;t/=3;if(a==1)I|=1u<<i;if(a==2)O|=1u<<i;}
      if(pc(I)>4||pc(O)>4||!no_tri(g,I,O))continue;
      G e=extend(g,9,I,O);if(local_ok(e,10))patterns.push_back({I,O,c});
    }
    counts.fill(0);terminal=noncirculant=0;
    cout<<"shard "<<cur<<" pattern "<<patterns.size()<<endl;
    dfs(g,9,0);
    for(int n=9;n<=15;n++)cout<<"n "<<n<<" count "<<counts[n]<<"\n";
    cout<<"terminal "<<terminal<<" noncirculant "<<noncirculant<<endl;
  }while(next_permutation(perm.begin(),perm.end()));
}
