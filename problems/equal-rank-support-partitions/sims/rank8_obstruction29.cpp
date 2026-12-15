// Agent29 candidate rank-eight obstruction: exhaustive literal support splits.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t; using V=uint16_t;
const vector<string> M={
"000100001101100000",
"010001101000010101",
"010110101001100101",
"011110110000100001",
"100000001111101000",
"100001110000001000",
"111001001110010000",
"111010000010000000",
"110111101001000100",
"111111110000000000",
"001000010110111011",
"000001110000011111",
"000101001101010110",
"001101010100010010",
"011010000010010111",
"000110000001000110",
"000110110001101111"
};
void check_rank_factor(){
  const int J[8]={0,1,2,3,4,5,6,8};
  const int Y[8][18]={
  {1,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,-1,-1,-1},
  {0,1,0,0,0,0,0,-1,0,-1,-1,-1,-1,-1,-2,-1,-2,-1},
  {0,0,1,0,0,0,0,1,0,1,1,0,1,1,1,0,1,1},
  {0,0,0,1,0,0,0,0,0,0,-1,0,0,-1,-1,-1,-1,-1},
  {0,0,0,0,1,0,0,0,0,0,1,1,0,1,1,2,2,1},
  {0,0,0,0,0,1,0,0,0,0,0,0,-1,1,0,1,1,0},
  {0,0,0,0,0,0,1,1,0,0,0,0,1,0,1,0,0,1},
  {0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1}};
  for(int i=0;i<17;i++)for(int j=0;j<18;j++){
    assert(M[i][j]=='0'||M[i][j]=='1');
    int x=0; for(int k=0;k<8;k++)x+=(M[i][J[k]]-'0')*Y[k][j];
    assert(x==M[i][j]-'0');
  }
  cout<<"integer rank-eight factorization verified\n";
}
// Canonical binary reduced echelon basis in at most ten coordinates.
struct Basis{
  array<V,10>b{};int r=0;
  bool add(V x){
    for(int i=9;i>=0;i--)if(x>>i&1){
      if(b[i])x^=b[i];
      else{
        if(r==6)return false;
        for(int j=i-1;j>=0;j--)if(x>>j&1)x^=b[j];
        for(int j=i+1;j<10;j++)if(b[j]>>i&1)b[j]^=x;
        b[i]=x;r++;return true;
      }
    }
    return true;
  }
};
// Actual integer subcolumns reduced modulo three, stored as two bitplanes.
struct T{U one=0,two=0;};
T add3(T a,T b){
  U z=~(a.one|a.two),w=~(b.one|b.two);
  return {(a.one&w)|(z&b.one)|(a.two&b.two),
          (a.two&w)|(z&b.two)|(a.one&b.one)};
}
T neg(T a){return {a.two,a.one};}
struct Tri{
  array<T,18>b{};int r=0;
  bool add(U x){
    T v{x,0};
    for(int i=17;i>=0;i--){
      U k=1u<<i;if(!((v.one|v.two)&k))continue;
      if(b[i].one)v=add3(v,v.one&k?neg(b[i]):b[i]);
      else{
        if(r==6)return false;
        if(v.two&k)v=neg(v);
        for(int j=i-1;j>=0;j--){
          U q=1u<<j;
          if(v.one&q)v=add3(v,neg(b[j]));
          else if(v.two&q)v=add3(v,b[j]);
        }
        for(int j=i+1;j<18;j++){
          if(b[j].one&k)b[j]=add3(b[j],neg(v));
          else if(b[j].two&k)b[j]=add3(b[j],v);
        }
        b[i]=v;r++;return true;
      }
    }
    return true;
  }
};
struct Key{
  array<V,20>x;array<U,72>y;
  bool operator==(const Key&o)const{return x==o.x&&y==o.y;}
};
struct Hash{
  size_t operator()(const Key&k)const{
    uint64_t h=0x9e3779b97f4a7c15ull;
    for(auto x:k.x)h=(h^(x+0x9e3779b9))*0xbf58476d1ce4e5b9ull;
    for(auto x:k.y)h=(h^(x+0x9e3779b9))*0xbf58476d1ce4e5b9ull;
    return h^(h>>31);
  }
};
vector<string> transpose(const vector<string>&a){
  vector<string>b(a[0].size(),string(a.size(),'0'));
  for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)a[0].size();j++)b[j][i]=a[i][j];
  return b;
}
struct Col{V c;vector<pair<V,U>>opts;int j;U actual;};
uint64_t states=0;
vector<V>chosen;
vector<unordered_set<Key,Hash>>cache;
vector<Col>opts;
bool dfs(int i,Basis a,Basis b,Tri c,Tri d){
  if(i==(int)opts.size())return true;
  states++;
  Key k;bool sw=b.b<a.b;
  const auto&A=(sw?b.b:a.b),&B=(sw?a.b:b.b);
  copy(A.begin(),A.end(),k.x.begin());copy(B.begin(),B.end(),k.x.begin()+10);
  const auto&C=(sw?d.b:c.b),&D=(sw?c.b:d.b);
  for(int j=0;j<18;j++){
    k.y[2*j]=C[j].one;k.y[2*j+1]=C[j].two;
    k.y[36+2*j]=D[j].one;k.y[37+2*j]=D[j].two;
  }
  if(cache[i].count(k))return false;
  auto&col=opts[i];
  for(auto [x,v]:col.opts){
    V y=col.c^x;
    if(i==0 && x>y)continue; // interchange whole colors once
    Basis aa=a,bb=b;
    if(aa.add(x)&&bb.add(y)){
      Tri cc=c,dd=d;
      if(!cc.add(v)||!dd.add(col.actual^v))continue;
      chosen[i]=x;
      if(dfs(i+1,aa,bb,cc,dd))return true;
    }
  }
  cache[i].insert(k);return false;
}
struct Space{
  int n,k;U basis[32]{};V co[32]{};
  vector<int>free;vector<U>actual;
  Space(const vector<U>&cs,int n):n(n){
    int r=0;
    for(U x:cs){
      U orig=x;V z=0;
      while(x){
        int i=31-__builtin_clz(x);
        if(basis[i]){x^=basis[i];z^=co[i];}
        else{assert(r<8);basis[i]=x;co[i]=z^(1u<<r);actual.push_back(orig);r++;break;}
      }
    }
    assert(r==8);
    for(int i=0;i<n;i++)if(!basis[i])free.push_back(i);
    k=free.size();
  }
  pair<V,U> project(U x)const{
    V z=0;
    for(int i=n-1;i>=0;i--)if((x>>i&1)&&basis[i]){
      x^=basis[i];z^=co[i];
    }
    U q=0;for(int i=0;i<k;i++)if(x>>free[i]&1)q|=1u<<i;
    return {z,q};
  }
  U lift(V z,U q)const{
    U x=0;for(int i=0;i<8;i++)if(z>>i&1)x^=actual[i];
    for(int i=0;i<k;i++)if(q>>i&1)x^=1u<<free[i];
    return x;
  }
};
int main(int argc,char**argv){
  assert(argc==4);
  string orientation=argv[1];
  assert(orientation=="columns"||orientation=="rows");
  int shard=atoi(argv[2]), nshards=atoi(argv[3]);
  assert(nshards>0&&shard>=0&&shard<nshards);
  check_rank_factor();
  auto a=orientation=="columns"?M:transpose(M);
  int n=a.size(),m=a[0].size();
  vector<U>cs;
  for(int j=0;j<m;j++){
    U c=0;for(int i=0;i<n;i++)if(a[i][j]=='1')c|=1u<<i;
    cs.push_back(c);
  }
  Space W(cs,n);int Q=1<<W.k;
  // Enumerate every literal subcolumn once, bucket by its quotient.
  vector<vector<vector<V>>> all(m,vector<vector<V>>(Q));
  vector<V>cv;
  for(int j=0;j<m;j++){
    U c=cs[j];auto [z,q]=W.project(c);assert(q==0);cv.push_back(z);
    U x=c;
    while(true){
      auto[u,v]=W.project(x);assert(W.lift(u,v)==x);
      all[j][v].push_back(u);
      if(x==0)break;x=(x-1)&c;
    }
  }
  uint64_t total=uint64_t(Q-1)*(Q-2)/6, ordinal=0, done=0;
  // Every 2-plane has three nonzero vectors p<q<p^q. Check exactly one pair.
  // Assign ordinal mod nshards, an exhaustive disjoint sharding.
  for(int p=1;p<Q;p++)for(int q=p+1;q<Q;q++)if(q<(p^q)){
    uint64_t id=ordinal++;
    if(id%uint64_t(nshards)!=uint64_t(shard))continue;
    opts.clear();
    for(int j=0;j<m;j++){
      Col c{cv[j],{},j,cs[j]};
      for(int t=0;t<4;t++){
        int h=(t&1?p:0)^(t&2?q:0);
        for(V z:all[j][h])c.opts.push_back({V(z|(t<<8)),W.lift(z,h)});
      }
      opts.push_back(move(c));
    }
    stable_sort(opts.begin(),opts.end(),[](auto&a,auto&b){return a.opts.size()<b.opts.size();});
    cache.clear();cache.resize(m);chosen.resize(m);
    if(dfs(0,Basis{},Basis{},Tri{},Tri{})){
      cerr<<"MODULAR SPLIT "<<orientation<<" plane "<<p<<","<<q<<" ordinal "<<id<<" states "<<states<<"\n";
      vector<U>reds(m);
      for(int i=0;i<m;i++){
        V z=chosen[i];int h=(z&256?p:0)^(z&512?q:0);
        reds[opts[i].j]=W.lift(z&255,h);
      }
      for(int i=0;i<n;i++){
        for(int j=0;j<m;j++)cerr<<((reds[j]>>i)&1);
        cerr<<"\n";
      }
      return 1;
    }
    done++;
    if(done%1000==0)cout<<orientation<<" shard "<<shard<<" checked "<<done<<" states "<<states<<endl;
  }
  assert(ordinal==total);
  uint64_t expected=total/uint64_t(nshards)+(uint64_t(shard)<total%uint64_t(nshards));
  assert(done==expected);
  cout<<"PASS "<<orientation<<" shard "<<shard<<"/"<<nshards<<" checked "<<done<<" of "<<total<<" planes; "<<states<<" states\n";
  return 0;
}
