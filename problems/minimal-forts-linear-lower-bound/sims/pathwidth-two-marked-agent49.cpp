#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <fstream>
#include <limits>
using namespace std;
using U=uint64_t;
using V=vector<U>;
struct Row{V v,y;array<U,2> bits{};int n;};
int K,O;vector<int> perm,accept;
vector<vector<array<int,2>>> T;
array<vector<V>,2>B,init;
array<vector<vector<Row>>,2> levels;
U checked(__uint128_t x){assert(x<=numeric_limits<U>::max());return (U)x;}
V swapv(const V&v){V w(K);for(int i=0;i<K;i++)w[i]=v[perm[i]];return w;}
V canon(const V&v){V w=swapv(v);return min(v,w);}
V step(const V&v,int op,bool marked){
 V w(K);
 for(int i=0;i<K;i++)if(v[i])for(int b=0;b<2;b++){int j=T[i][op][b];if(j>=0)w[j]=checked((__uint128_t)w[j]+(__uint128_t)v[i]*(marked?3-b:1));}
 return canon(w);
}
Row row(V v,int n,int p,bool proj=true){
 Row r; r.v=move(v);r.n=n;
 for(int i=0;i<K;i++)if(r.v[i])r.bits[i/64]|=1ULL<<(i%64);
 if(proj){
  r.y.resize(B[p].size());
  for(int i=0;i<K;i++)if(r.v[i])for(size_t b=0;b<B[p].size();b++)r.y[b]=checked((__uint128_t)r.y[b]+(__uint128_t)r.v[i]*B[p][b][i]);
 }
 return r;
}
bool dom(const Row&v,const Row&w){
 if((w.bits[0]&~v.bits[0])||(w.bits[1]&~v.bits[1]))return false;
 for(int i=0;i<K;i++)if(w.v[i]>v.v[i])return false;
 return true;
}
bool diffok(const Row&v,const Row&w,U k){
 if(!dom(v,w))return false;
 assert(v.y.size()==w.y.size());
 for(size_t i=0;i<v.y.size();i++)if((__uint128_t)w.y[i]+k>v.y[i])return false;
 return true;
}
vector<Row> orientations(const vector<V>&vs,int n,int p,bool proj=true){
 vector<Row>out;
 for(const V&v:vs){out.push_back(row(v,n,p,proj));V w=swapv(v);if(w!=v)out.push_back(row(move(w),n,p,proj));}
 return out;
}
vector<V> prune(vector<V>vs,int n,int p){
 sort(vs.begin(),vs.end(),[](const V&a,const V&b){U A=accumulate(a.begin(),a.end(),U(0)),B=accumulate(b.begin(),b.end(),U(0));return A!=B?A<B:a<b;});
 vector<V>keep;vector<Row>ors;
 for(V&v:vs){
  Row r=row(v,n,p,false);
  bool ok=true;for(const Row&w:ors)if(dom(r,w)){ok=false;break;}
  if(ok){keep.push_back(v);ors.push_back(move(r));V w=swapv(v);if(w!=v)ors.push_back(row(move(w),n,p,false));}
 }
 return keep;
}
U output(const V&v){U out=0;for(int i=0;i<K;i++)if(accept[i])out=checked((__uint128_t)out+v[i]);return out;}
int main(int argc,char**argv){
 if(argc<2)return 2;
 ifstream in(argv[1]);assert(in);
 in>>K>>O;assert(K==125&&O==12);
 perm.resize(K);for(int&i:perm){in>>i;assert(i>=0&&i<K);}
 for(int i=0;i<K;i++)assert(perm[perm[i]]==i);
 accept.resize(K);for(int&i:accept){in>>i;assert(i==0||i==1);}
 T.resize(K,vector<array<int,2>>(O));for(auto&v:T)for(auto&t:v)for(int&i:t){in>>i;assert(i>=-1&&i<K);}
 for(int p=0;p<2;p++){int b;in>>b;assert(b==(p?213:1014));B[p].resize(b,V(K));for(auto&v:B[p])for(U&x:v)in>>x;int l;in>>l;assert(l==(p?4:2));init[p].resize(l,V(K));for(auto&v:init[p])for(U&x:v)in>>x;}
 assert(in);
 int limit=argc>=3?stoi(argv[2]):18;assert(limit>=2&&limit<=30);
 auto colback=[&](const V&b,int op,bool mark){V a(K);for(int i=0;i<K;i++)for(int x=0;x<2;x++){int j=T[i][op][x];if(j>=0)a[i]=checked((__uint128_t)a[i]+(__uint128_t)b[j]*(mark?3-x:1));}return a;};
 auto covered=[&](const V&v,int p){for(const V&b:B[p]){bool ok=true;for(int i=0;i<K;i++)if(b[i]>v[i]){ok=false;break;}if(ok)return true;}return false;};
 V a(K);for(int i=0;i<K;i++)a[i]=accept[i];assert(covered(a,1));
 for(int p=0;p<2;p++)for(const V&b:B[p])for(int op=0;op<O;op++)assert(covered(colback(b,op,false),p));
 for(const V&b:B[1])for(int op=0;op<O;op++)assert(covered(colback(b,op,true),0));
 array<vector<vector<V>>,2> keep;
 for(int p=0;p<2;p++){
  keep[p].resize(limit+1);levels[p].resize(limit+1);
  set<V>C;for(const V&v:init[p])C.insert(canon(v));
  keep[p][2]=prune(vector<V>(C.begin(),C.end()),2,p);
  levels[p][2]=orientations(keep[p][2],2,p);
 }
 for(const V&v:keep[1][2])assert(output(v)>=1);
 for(int n=3;n<=limit;n++){
  array<set<V>,2>C;
  for(int p=0;p<2;p++)for(const V&v:keep[p][n-1])for(int op=0;op<O;op++)C[p].insert(step(v,op,false));
  for(const V&v:keep[0][n-1])for(int op=0;op<O;op++)C[1].insert(step(v,op,true));
  array<size_t,2>red{};
  for(int p=0;p<2;p++){
   vector<V> rem;
   for(const V&v:C[p]){
    Row r=row(v,n,p);
    bool ok=false;
    for(int s=n-1;s>=2&&!ok;s--)for(const Row&w:levels[p][s])if(diffok(r,w,n-s)){ok=true;break;}
    if(ok)red[p]++;else rem.push_back(v);
   }
   keep[p][n]=prune(move(rem),n,p);
   levels[p][n]=orientations(keep[p][n],n,p);
  }
  U low=numeric_limits<U>::max();for(const V&v:keep[1][n])low=min(low,output(v));
  cout<<n<<" cand "<<C[0].size()<<" "<<C[1].size()<<" red "<<red[0]<<" "<<red[1]<<" keep "<<keep[0][n].size()<<" "<<keep[1][n].size()<<" min "<<(low==numeric_limits<U>::max()?string("--"):to_string(low))<<endl;
  if(low!=numeric_limits<U>::max()&&low<(U)(n-1)){cout<<"COUNTEREXAMPLE at "<<n<<endl;return 3;}
  if(keep[0][n].empty()&&keep[1][n].empty()){cout<<"PASS closes "<<n<<endl;return n==18?0:5;}
 }
 cout<<"OPEN"<<endl;return 4;
}
