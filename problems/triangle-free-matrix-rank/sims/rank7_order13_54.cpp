// Exact triangle-free support enumeration at order 13, alpha <= 7.
// A54, independent continuation of exact n=10 and n=14 censuses.
#include <array>
#include <algorithm>
#include <set>
#include <map>
#include <numeric>
#include <functional>
#include <vector>
#include <string>
#include <iostream>
#include <fstream>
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
vector<Reach> needs(const G&g,int n,int r){
  vector<Reach> z;
  for(M s=1;s<=bits(n);s++)if(pc(s)==r&&!cyclic(g,s)){
    G r{};for(M x=s;x;x&=x-1){int i=lo(x);r[i]=g[i]&s;}
    for(M x=s;x;x&=x-1){int k=lo(x);for(M y=s;y;y&=y-1){int i=lo(y);if(r[i]&(1u<<k))r[i]|=r[k];}}
    z.push_back({s,r});
  }return z;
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
int acyclic_number(const G&g,M s){
 int a=0;
 for(M t=s;t;t=(t-1)&s)if(pc(t)>a&&!cyclic(g,t))a=pc(t);
 return a;
}
int min_alpha(int d){
 if(d<=3)return d;
 if(d<=4)return 3;
 if(d<=6)return 4;
 if(d<=8)return 5;
 return 6;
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
// Canonical form via individualization/refinement. Colors refine without
// ever merging prior classes; every member of first nonsingleton class tried.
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
G transpose(const G&g,int n){G h{};for(int i=0;i<n;i++)h[i]=inmask(g,n,i);return h;}
// Every cyclic oriented triangle-free 6-vertex graph has a shortest
// chordless directed cycle of length 4,5 or 6.
set<string> seed6(){
    set<string>S;
    for(int d=4;d<=6;d++){
        G g{};for(int i=0;i<d;i++)g[i]|=1u<<((i+1)%d);
        vector<pair<int,int>> free;
        for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(j>=d)free.push_back({i,j});
        function<void(size_t,G)> rec=[&](size_t k,G h){
            if(k==free.size()){
                assert(cyclic(h,bits(6)));if(triangle_free(h,6))S.insert(canon(h,6));return;
            }
            auto [i,j]=free[k];rec(k+1,h);G a=h;a[i]|=1u<<j;if(triangle_free(a,6))rec(k+1,a);
            G b=h;b[j]|=1u<<i;if(triangle_free(b,6))rec(k+1,b);
        };
        rec(0,g);
    }
    return S;
}
set<string> nextlayer(const set<string>&S,int n,int forbidden){
    set<string>T;
    for(const auto&s:S){
        G g=decode(s,n-1);
        for(M O=0;O<=bits(n-1);O++){
            M free=bits(n-1)^O;
            for(M I=free;;I=(I-1)&free){
                if(no_tri(g,I,O)){
                    G h=extend(g,n-1,I,O);if(allcyc(h,n,forbidden))T.insert(canon(h,n));
                }
                if(!I)break;
            }
        }
    }
    return T;
}

struct Search{
 int target,rank,mindeg,cap;
 bool four_cycles;
 bool transpose_output;
 array<uint64_t,15> visits{};
 uint64_t roots=0;
 set<string> out;
 bool ok(const G&g,int n) const {
  for(int i=0;i<n;i++){
   M I=inmask(g,n,i),O=g[i];int a=pc(I),b=pc(O);
   if(a>cap||b>cap||a+target-n<mindeg||b+target-n<mindeg)return false;
   if(four_cycles){
    if((a==4||mindeg==4)&&!local_cycle_subgraph(g,I))return false;
    if((b==4||mindeg==4)&&!local_cycle_subgraph(g,O))return false;
   }
   int u=max(acyclic_number(g,I),min_alpha(mindeg));
   int v=max(acyclic_number(g,O),min_alpha(mindeg));
   if(u+v>=rank)return false;
  }
  return true;
 }
 void terminal(const G&g,int n){
  assert(triangle_free(g,n)&&ok(g,n)&&allcyc(g,n,rank+1));
  out.insert(canon(g,n));if(transpose_output)out.insert(canon(transpose(g,n),n));
 }
 void dfs(const G&g,int n,int root){
  visits[n]++;
  if(n==target){terminal(g,n);return;}
  auto req=needs(g,n,rank);
  M allowedI=0,allowedO=0,mustI=0,mustO=0;
  for(int i=0;i<n;i++){
   int a=pc(inmask(g,n,i)),b=pc(g[i]);
   if(b<cap)allowedI|=1u<<i;if(a<cap)allowedO|=1u<<i;
   if(b+target-n==mindeg)mustI|=1u<<i;
   if(a+target-n==mindeg)mustO|=1u<<i;
  }
  if(root>=0){mustI|=1u<<root;allowedO&=~(1u<<root);}
  if((mustI&mustO)||(mustI&~allowedI)||(mustO&~allowedO))return;
  allowedI&=~mustO;allowedO&=~mustI;
  M freeO=allowedO&~mustO;
  for(M X=freeO;;X=(X-1)&freeO){
   M O=mustO|X;int b=pc(O);
   if(b<=cap&&b+target-1-n>=mindeg){
    M ban=O;for(M y=O;y;y&=y-1)ban|=g[lo(y)];
    if(!(mustI&ban)){
     M allow=allowedI&~ban,force=mustI;
     // Exact closure condition: each old acyclic rank-set must contain a
     // path from a new out-neighbor to a new in-neighbor. For fixed O, each
     // requirement becomes a hitting-set constraint on I.
     vector<M> hits;bool possible=true;
     for(const auto&v:req){
      M reach=0;
      for(M z=O&v.s;z;z&=z-1)reach|=v.r[lo(z)];
      reach&=allow;
      if(!reach){possible=false;break;}
      if(reach&force)continue;
      if(pc(reach)==1)force|=reach;else hits.push_back(reach);
      if(pc(force)>cap){possible=false;break;}
     }
     if(possible){
      // Any hit-set already met by forced vertices is redundant.
      hits.erase(remove_if(hits.begin(),hits.end(),[&](M h){return h&force;}),hits.end());
      sort(hits.begin(),hits.end(),[](M a,M b){return pc(a)<pc(b)||(pc(a)==pc(b)&&a<b);});
      vector<M> small;for(M h:hits){bool redundant=false;for(M s:small)if((s&h)==s){redundant=true;break;}if(!redundant)small.push_back(h);}
      M freeI=allow&~force;
      for(M Y=freeI;;Y=(Y-1)&freeI){
       M I=force|Y;int a=pc(I);
       if(a<=cap&&a+target-1-n>=mindeg){
        bool closes=true;for(M h:small)if(!(h&I)){closes=false;break;}
        if(closes){G h=extend(g,n,I,O);if(ok(h,n+1))dfs(h,n+1,root);}
       }
       if(!Y)break;
      }
     }
    }
   }
   if(!X)break;
  }
 }
 // A core on target-1-d vertices has alpha<=rank-1. Insert the root
 // as sink (incoming arbitrary), then insert its exactly d out-neighbors.
 void root_extend(const G&g,int k,int d){
  assert(k+1+d==target);
  for(M I=0;I<=bits(k);I++){
   int a=pc(I);if(a<mindeg||a>cap)continue;
   G h=extend(g,k,I,0);if(!ok(h,k+1))continue;
   roots++;dfs(h,k+1,k);
  }
 }
};

// Generate exactly all nine-vertex alpha<=6 cores obeying the inherited
// max-degree-four/C4-neighborhood restriction of the final mindeg>=3 case.
set<string> make9(){
 auto S6=seed6();assert(S6.size()==599);
 auto S7=nextlayer(S6,7,6);assert(S7.size()==207);
 auto S8=nextlayer(S7,8,6);assert(S8.size()==4);
 Search s{9,6,0,4,true,false};
 for(int d:{0,1,2}){
  const auto&S=d==0?S8:d==1?S7:S6;int k=8-d;
  for(const auto&code:S){auto g=decode(code,k);if(s.ok(g,k))s.root_extend(g,k,d);}
  cerr<<"core9 d "<<d<<" cumulative "<<s.out.size()<<" roots "<<s.roots<<endl;
 }
 return s.out;
}

vector<string> load(const string&name,int n){
 ifstream f(name);if(!f)throw runtime_error("cannot open "+name);
 vector<string> v;string s;while(f>>s){assert(s.size()==size_t(n*n));assert(s.find_first_not_of("01")==string::npos);v.push_back(s);}
 assert(set<string>(v.begin(),v.end()).size()==v.size());return v;
}
void print(const Search&s){
 cout<<"roots "<<s.roots<<"\n";for(int n=9;n<=13;n++)cout<<"n "<<n<<" visits "<<s.visits[n]<<"\n";
 cout<<"TYPES "<<s.out.size()<<"\n";for(auto&c:s.out)cout<<"TYPE "<<c<<"\n";
}
int main(int argc,char**argv){
 if(argc<2){cerr<<"usage: rank13 core9 | min2 cores10 [shard] | min3 cores9 [shard] | reg4 [shard]\n";return 2;}
 string mode=argv[1];
 if(mode=="core9"){
  auto S=make9();cout<<"CORES "<<S.size()<<"\n";for(auto&c:S)cout<<c<<"\n";return 0;
 }
 if(mode=="min2"||mode=="min3"){
  bool m2=mode=="min2";int k=m2?10:9,d=m2?2:3;
  auto cores=load(argv[2],k);if(m2)assert(cores.size()==57);
  int shard=argc>3?stoi(argv[3]):-1;
  int end=argc>4?stoi(argv[4]):shard+1;
  Search s{13,7,m2?2:3,m2?6:4,!m2,m2};
  for(int j=0;j<int(cores.size());j++)if(shard<0||(j>=shard&&j<end)){
   auto g=decode(cores[j],k);assert(triangle_free(g,k)&&allcyc(g,k,7));
   if(s.ok(g,k))s.root_extend(g,k,d);
   cerr<<"shard "<<j<<" cumulative "<<s.out.size()<<" roots "<<s.roots<<endl;
  }
  print(s);return 0;
 }
 if(mode=="reg4"){
  int shard=argc>2?stoi(argv[2]):-1;Search s{13,7,4,4,true,false};
  array<int,3>perm={1,2,3};int id=0;
  do{
   int cur=id++;if(shard>=0&&shard!=cur)continue;
   G g{};for(int i=0;i<4;i++){g[i+1]|=1;g[0]|=1u<<(5+i);g[i+1]|=1u<<(1+(i+1)%4);g[i+5]|=1u<<(5+(i+1)%4);}
   g[1]|=1u<<5;for(int i=1;i<4;i++)g[1+i]|=1u<<(5+perm[i-1]);
   assert(triangle_free(g,9)&&allcyc(g,9,8));if(s.ok(g,9))s.dfs(g,9,-1);
  }while(next_permutation(perm.begin(),perm.end()));
  print(s);return 0;
 }
 return 2;
}
