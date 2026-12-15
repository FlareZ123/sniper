// Agent29 rank-eight obstruction: two directional projected exact exclusions.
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
"00111000001110111000111",
"00100100001101110000101",
"00110001101000001010111",
"00110110101001110010111",
"00111110110000110000111",
"10000000001111110100101",
"10000001110000000100101",
"11111001001110011000101",
"10010010101011110110111",
"11011010000010010000001",
"10011010110010110100111",
"11110111101001010010101",
"11111111110000010000101",
"00000000001111111111111",
"00001000010110111101111",
"00000001110000001111111",
"01100101001101011011101",
"01101101010100011001101",
"01011010000010011011011",
"01000110000001010011001",
"00000110110001110111111",
"01111111110000011011111",
"11000001001111011111101",
"11001001010110011101101",
"11011011110010011111111",
"11000111110001010111101",
"00100100001101110000100"
};
void check_rank_factor(){
  array<U,27> b{}; int r=0;
  for(int j=0;j<23;j++){
    U x=0; for(int i=0;i<27;i++)if(M[i][j]=='1')x|=1u<<i;
    for(int i=26;i>=0;i--)if(x>>i&1){
      if(b[i])x^=b[i];
      else{b[i]=x;r++;break;}
    }
  }
  assert(r==9);
  cout<<"mod-two rank-nine border candidate verified\n";
}
// Canonical binary reduced echelon basis in at most twelve coordinates.
struct Basis{
  array<V,12>b{};int r=0;
  bool add(V x){
    for(int i=11;i>=0;i--)if(x>>i&1){
      if(b[i])x^=b[i];
      else{
        if(r==7)return false;
        for(int j=i-1;j>=0;j--)if(x>>j&1)x^=b[j];
        for(int j=i+1;j<12;j++)if(b[j]>>i&1)b[j]^=x;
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
        if(r==7)return false;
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
  array<V,24>x;array<U,72>y;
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
  copy(A.begin(),A.end(),k.x.begin());copy(B.begin(),B.end(),k.x.begin()+12);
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
        else{assert(r<9);basis[i]=x;co[i]=z^(1u<<r);actual.push_back(orig);r++;break;}
      }
    }
    assert(r==9);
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
    U x=0;for(int i=0;i<9;i++)if(z>>i&1)x^=actual[i];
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
  // A cap-seven split has joint dimensions C+R<=23 over F2.
  // C<=11: restrict to 18 rows (rank 9), quotient dimension 9.
  // C>=12: R<=11; restrict to 17 columns (rank 9), quotient dimension 8.
  vector<string>a;
  if(orientation=="columns"){
    for(int i:{1,2,3,4,5,6,7,9,11,12,14,15,16,17,18,19,20})a.push_back(M[i]);
    a.push_back(M[26]);
  }else{
    auto t=transpose(M);
    for(int j:{0,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,22})a.push_back(t[j]);
  }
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
  vector<array<int,3>> extensions;
  if(orientation=="columns"){
    for(int p=1;p<Q;p++)for(int q=p+1;q<Q;q++)if(q<(p^q))extensions.push_back({p,q,0});
    assert(extensions.size()==uint64_t(Q-1)*(Q-2)/6 && extensions.size()==43435);
  }else{
    struct Hash256 {
      size_t operator()(const array<uint64_t,4>&a)const {
        uint64_t h=0x9e3779b97f4a7c15ull;
        for(auto x:a)h=(h^(x+0x9e3779b9))*0xbf58476d1ce4e5b9ull;
        return h^(h>>31);
      }
    };
    unordered_set<array<uint64_t,4>,Hash256> seen;
    for(int p=1;p<Q;p++)for(int q=p+1;q<Q;q++)for(int r=q+1;r<Q;r++){
      if(r==(p^q))continue;
      array<uint64_t,4> mask{};
      for(int t=0;t<8;t++){
        int h=(t&1?p:0)^(t&2?q:0)^(t&4?r:0);
        mask[h/64]|=1ull<<(h%64);
      }
      if(seen.insert(mask).second)extensions.push_back({p,q,r});
    }
    assert(extensions.size()==97155);
  }
  uint64_t total=extensions.size(),ordinal=0,done=0;
  for(auto ext:extensions){
    int p=ext[0],q=ext[1],r=ext[2];
    uint64_t id=ordinal++;
    if(id%uint64_t(nshards)!=uint64_t(shard))continue;
    opts.clear();
    for(int j=0;j<m;j++){
      Col c{cv[j],{},j,cs[j]};
      for(int t=0;t<(orientation=="columns"?4:8);t++){
        int h=(t&1?p:0)^(t&2?q:0)^(t&4?r:0);
        for(V z:all[j][h])c.opts.push_back({V(z|(t<<9)),W.lift(z,h)});
      }
      opts.push_back(move(c));
    }
    sort(opts.begin(),opts.end(),[](auto&a,auto&b){return a.opts.size()<b.opts.size();});
    cache.clear();cache.resize(m);chosen.resize(m);
    if(dfs(0,Basis{},Basis{},Tri{},Tri{})){
      cerr<<"MODULAR SPLIT "<<orientation<<" plane "<<p<<","<<q<<" ordinal "<<id<<" states "<<states<<"\n";
      vector<U>reds(m);
      for(int i=0;i<m;i++){
        V z=chosen[i];int t=z>>9;
        int h=(t&1?p:0)^(t&2?q:0)^(t&4?r:0);
        reds[opts[i].j]=W.lift(z&511,h);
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
  cout<<"PASS "<<orientation<<" shard "<<shard<<"/"<<nshards<<" checked "<<done<<" of "<<total<<" extensions; "<<states<<" states\n";
  return 0;
}
