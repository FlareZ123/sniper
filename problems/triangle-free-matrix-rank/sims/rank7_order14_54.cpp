// Exact extension of the four k=6,n=8 cyclic-cover support types.
// No numerical linear algebra.  C++17; all masks have at most 11 bits.
#include <array>
#include <algorithm>
#include <set>
#include <map>
#include <numeric>
#include <functional>
#include <vector>
#include <string>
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
  while(s){M t=s;for(M u=s;u;u&=u-1){int i=lo(u);if(!(g[i]&s)){s^=1u<<i;break;}}
    if(t==s)return true;
  }return false;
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

M inmask(const G&g,int n,int v){
    M s=0;for(int i=0;i<n;i++)if(g[i]&(1u<<v))s|=1u<<i;return s;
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
// Individualization-refinement canonical form. Refine via in/out color counts;
// branch on every vertex of the first nonsingleton color class.
string canon(const G&g,int n){
 string best;
 function<void(vector<int>)> rec=[&](vector<int> c){
  for(;;){
   int k=*max_element(c.begin(),c.end())+1;
   vector<vector<int>> s(n,vector<int>(1+2*k));
   for(int i=0;i<n;i++){s[i][0]=c[i];for(int j=0;j<n;j++){
    if(g[i]>>j&1)s[i][1+c[j]]++;
    if(g[j]>>i&1)s[i][1+k+c[j]]++;
   }}
   auto t=s;sort(t.begin(),t.end());t.erase(unique(t.begin(),t.end()),t.end());
   vector<int> d(n);for(int i=0;i<n;i++)d[i]=lower_bound(t.begin(),t.end(),s[i])-t.begin();
   if(c==d)break;c=d;
  }
  int k=*max_element(c.begin(),c.end())+1;
  if(k==n){vector<int> p(n);for(int i=0;i<n;i++)p[c[i]]=i;
   string s;for(int i:p)for(int j:p)s+=char('0'+((g[i]>>j)&1));if(best.empty()||s<best)best=s;return;}
  vector<int> count(k);for(int x:c)count[x]++;
  int b=0;while(count[b]==1)b++;
  for(int i=0;i<n;i++)if(c[i]==b){auto d=c;d[i]=k;rec(d);}
 };
 rec(vector<int>(n));return best;
}
G decode(const string&s,int n){G g{};assert(s.size()==size_t(n*n));for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(s[i*n+j]=='1')g[i]|=1u<<j;return g;}
bool ok(const G&g,int n,int mindeg){
 for(int i=0;i<n;i++){
  M I=inmask(g,n,i),O=g[i];int a=pc(I),b=pc(O);
  if(a>4||b>4||a+14-n<mindeg||b+14-n<mindeg)return false;
  if((a==4||mindeg==4)&&!local_cycle_subgraph(g,I))return false;
  if((b==4||mindeg==4)&&!local_cycle_subgraph(g,O))return false;
 }
 return true;
}
const string cores[]={
"0000000001000010001000010001000100001000001001000010010000101000100100110001000010100010000111100000",
"0000000011000000010100000010100000010100000001100001100000001001000000100010000001001000000011000000",
"0000000011000000010100000010100000010100000001100011100000001101000000101010000001011000000011100000",
"0000000011000000110001000100000100100000101000000010010000000000110001000011001000110010000011000100",
"0000000011000010000100010000101000000100100000100001100000000001010000000011000001000011000010001100",
"0000000011000011000000010100001100000000101000000010000011000001100001000110001001100010000110000100",
"0000000101000000011001000100001000100000001000001000010000010011000000000011100010000110000100101000",
"0000000101000000101000001001000000101000110000000000001000111010010000010101000010110000000111000000",
"0000000101000001010001000000101000100000001001000010000010000011000000000010101000010100010100101000",
"0000000110001000100000000101000100000001010001000010010000000000010011000110100000111000001010100000",
"0000001000000001000000011000000100000010100000010000101000100011000100010100000110001000011110000000",
"0000001000000100001001000100000000110000001000001010000001000001100100010010000110000100011011000000",
"0000001010000010001010000000010010001000100000010001010000000100000100001001000000010001010000111000",
"0000001100000010000100001000100000101000100001000000000001110110010000011100000011010000001011000000",
"0000001100001100000000000001010000001010010000000101000000100010110000000111000010101000001001010000",
"0000001100100000000110000000100010000100010000100000011000000001000010000010000101000101000010011000",
"0000010001000001001000001001000000101000110000000000110000000110100010100110000110100101000101011000",
"0000010100000010010001000000011000000010100000100001000010000011000000000000101100101100000001110000",
"0000100001000010010000010000100100001000001001000000010001011000100010101000100011000100000111000000",
"0000100001000100001001000001001000001000001001000001010000010010100010100101000010001001000110001000",
"0000100010000010010001000010001000010000000001100000100001000001000010100000100101000100010011100000",
"0000100100000011000001000000101000001000000000101010000000010010010000010000100100010101000011100000",
"0000101000000011000001000000101000000100000000011010000000010100000001001001100000010110000011100000",
"0000101000001100000000000010010000100010001001000001000000100001010100010010000110100001001001010000",
"0000110000001100000000000100010000100010001000010000010010000100100001010001001010100010001001000100",
"0001000001001000000110000000100100000010000100010000100010000100100000100001000000000011000000110010",
"0001000010001000010010000010000100010000001100000000100000110001000101100011000001001010001100100000",
"0001000100001000100010000100000100100000011000000110010000011010000010010100001000111100001100001100",
"0001001000001000010000000110000010100000010000001010001000000000100101000101001010100000010101010000"
};
array<uint64_t,15> visits{};set<string> out;
void dfs(const G&g,int n,int root,int mindeg){
 visits[n]++;
 if(n==14){
  assert(triangle_free(g,n)&&ok(g,n,mindeg)&&allcyc(g,n,8));
  out.insert(canon(g,n));return;
 }
 auto req=needs(g,n);
 M allowedI=0,allowedO=0,mustI=0,mustO=0;
 for(int i=0;i<n;i++){
  int a=pc(inmask(g,n,i)),b=pc(g[i]);
  if(b<4)allowedI|=1u<<i;if(a<4)allowedO|=1u<<i;
  if(b+14-n==mindeg)mustI|=1u<<i;
  if(a+14-n==mindeg)mustO|=1u<<i;
 }
 if(root>=0){mustI|=1u<<root;allowedO&=~(1u<<root);}
 if((mustI&mustO)||(mustI&~allowedI)||(mustO&~allowedO))return;
 allowedI&=~mustO;allowedO&=~mustI;
 M freeO=allowedO&~mustO;
 for(M X=freeO;;X=(X-1)&freeO){
  M O=mustO|X;int b=pc(O);
  if(b<=4&&b+13-n>=mindeg){
   M ban=O;for(M y=O;y;y&=y-1)ban|=g[lo(y)];
   if(!(mustI&ban)){
    M freeI=allowedI&~(ban|mustI);
    for(M Y=freeI;;Y=(Y-1)&freeI){
     M I=mustI|Y;int a=pc(I);
     if(a<=4&&a+13-n>=mindeg){
      G h=extend(g,n,I,O);
      if(ok(h,n+1,mindeg)&&closes(req,I,O))dfs(h,n+1,root,mindeg);
     }
     if(!Y)break;
    }
   }
  }
  if(!X)break;
 }
}
int main(int argc,char**argv){
 int shard=argc>1?atoi(argv[1]):-1;
 // Shards 0..28: root with outdegree three. Shards 29..34: all degrees four.
 for(int c=0;c<29;c++){
  if(shard>=0&&shard!=c)continue;
  auto g=decode(cores[c],10);assert(triangle_free(g,10)&&allcyc(g,10,7));
  for(M I=1;I<=bits(10);I++){
   if(pc(I)<3||pc(I)>4)continue;
   G h=extend(g,10,I,0);if(ok(h,11,3))dfs(h,11,10,3);
  }
 }
 array<int,3>perm={1,2,3};int id=29;
 do{
  int cur=id++;if(shard>=0&&shard!=cur)continue;
  G g{};for(int i=0;i<4;i++){g[i+1]|=1;g[0]|=1u<<(5+i);g[i+1]|=1u<<(1+(i+1)%4);g[i+5]|=1u<<(5+(i+1)%4);}
  g[1]|=1u<<5;for(int i=1;i<4;i++)g[1+i]|=1u<<(5+perm[i-1]);
  assert(triangle_free(g,9)&&ok(g,9,4)&&allcyc(g,9,8));dfs(g,9,-1,4);
 }while(next_permutation(perm.begin(),perm.end()));
 for(int i=9;i<=14;i++)cout<<"shard "<<shard<<" n "<<i<<" visits "<<visits[i]<<"\n";
 cout<<"TYPES "<<out.size()<<"\n";
 for(auto&s:out)cout<<"TYPE "<<s<<"\n";
}
