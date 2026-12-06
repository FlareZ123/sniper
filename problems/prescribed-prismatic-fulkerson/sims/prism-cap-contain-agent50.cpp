#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
#include <map>
#include <set>
using namespace std;
using U=uint64_t;
using S=array<int,4>;
vector<int> pairs;
int pi[32],st[10][10][10][10];
vector<array<int,5>> perms;
S canon(S s) {
 S out={32,32,32,32};
 for(auto p:perms){
  S t={0,0,0,0};
  for(int j=0;j<4;j++)for(int k=0;k<5;k++)if((s[j]>>k)&1)t[j]|=1<<p[k];
  out=min(out,t);
 }
 return out;
}
vector<array<int,2>> paths(const vector<int>& a){
 vector<array<int,2>> ans;
 for(int i=0;i<10;i++){
  int x=pairs[i];bool ok=true;
  for(int c:a){if((x>>c)&1){ok=false;break;}x=31^(x|(1<<c));}
  if(ok)ans.push_back({i,pi[x]});
 }
 return ans;
}
vector<U> cap[2]={
 {0x7c0000000ULL,0x68030181cULL,0x7bdf45898ULL,0x680c0061cULL,0x6fbc49e58ULL,0x7aff48658ULL,0x6df345e98ULL},
 {0xfe000ULL,0x95ee06bULL,0x90e74f3ULL,0x95fc18bULL,0x90f95d3ULL,0xe01e0ULL}};
bool done(U m,int p){for(U a:cap[p])if((a&m)==a)return true;return false;}
int main(int argc,char**argv){
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)pairs.push_back((1<<i)|(1<<j));
 for(int i=0;i<10;i++)pi[pairs[i]]=i;
 array<int,5> p={0,1,2,3,4};do{perms.push_back(p);}while(next_permutation(p.begin()+1,p.end()));
 set<S> all;for(int a:pairs)for(int b:pairs)for(int c:pairs)for(int d:pairs)if((a^b^c^d)==30)all.insert(canon({a,b,c,d}));
 map<S,int> idx;int id=0;for(auto s:all)idx[s]=id++;assert(id==35);
 for(int a=0;a<10;a++)for(int b=0;b<10;b++)for(int c=0;c<10;c++)for(int d=0;d<10;d++){
  if((pairs[a]^pairs[b]^pairs[c]^pairs[d])==30)st[a][b][c][d]=idx.at(canon({pairs[a],pairs[b],pairs[c],pairs[d]}));
  else st[a][b][c][d]=-1;
 }
 int m=atoi(argv[1]);assert(7<=m&&m<=13);
 int i0=argc>3?atoi(argv[3]):0,i1=argc>3?i0+1:m+1;
 struct Ass {array<unsigned char,13>a;U red;int nz;};
 int half=m/2, other=m-half;
 auto tabulate=[&](int n){
   int pow5=1;for(int j=0;j<n;j++)pow5*=5;
   vector<U> tab(pow5);
   for(int e=0;e<pow5;e++){
     int code=e;vector<int>s(n);for(int j=n-1;j>=0;j--){s[j]=code%5;code/=5;}
     for(auto z:paths(s))tab[e]|=U(z[1]+1)<<(4*z[0]);
   }
   return tab;
 };
 auto TL=tabulate(half),TR=tabulate(other);
 vector<vector<array<unsigned char,13>>> inputs(m+1);
 FILE*f=fopen(argv[2],"r");assert(f);
 int alive;
 while(fscanf(f,"%d",&alive)==1){
   array<unsigned char,13>b{};
   for(int j=0;j<m;j++){int x;assert(fscanf(f,"%d",&x)==1);b[j]=x;}
   for(int i=0;i<=m;i++)if(alive>>i&1)inputs[i].push_back(b);
 }
 fclose(f);
 U total=0,fail=0,tries=0;
 for(int i=i0;i<i1;i++){
   map<int,U> tab;
   auto dfs=[&](auto&&self,int pos,int code,int mx,int start,int edge)->void {
     if(pos==m+1){tab[code]|=U(edge+1)<<(4*start);return;}
     if(pos==i){
       if(!(pairs[edge]&1))self(self,pos+1,code,mx,start,pi[31^(pairs[edge]|1)]);
       return;
     }
     for(int c=0;c<=min(mx+1,4);c++)if(!(pairs[edge]>>c&1))
       self(self,pos+1,5*code+c,max(mx,c),start,pi[31^(pairs[edge]|(1<<c))]);
   };
   for(int j=0;j<10;j++)dfs(dfs,0,0,0,j,j);
   vector<Ass> A;
   for(auto [key,t]:tab){
     int code=key;Ass a{};a.red=t;
     for(int j=m-1;j>=0;j--){a.a[j]=code%5;a.nz+=a.a[j]!=0;code/=5;}
     A.push_back(a);
   }
   stable_sort(A.begin(),A.end(),[](auto const&a,auto const&b){return a.nz<b.nz;});
   U locfail=0,loctry=0;
   for(auto&b:inputs[i]){
     U mask=0;int t=0;
     for(auto&a:A){
       t++;
       int e=0,g=0;
       for(int j=0;j<half;j++)e=5*e+a.a[b[j]];
       U l=TL[e];if(!l)continue;
       for(int j=half;j<m;j++)g=5*g+a.a[b[j]];
       U r=TR[g];if(!r)continue;
       while(l){
         int j=__builtin_ctzll(l)/4;int v=(l>>(4*j))&15;l&=~(15ULL<<(4*j));
         int k=(r>>(4*(v-1)))&15;if(!k)continue;
         U red=a.red;
         while(red){
           int u=__builtin_ctzll(red)/4;int w=(red>>(4*u))&15;red&=~(15ULL<<(4*u));
           int z=st[u][w-1][j][k-1];assert(z>=0);mask|=1ULL<<z;
         }
       }
       if(done(mask,m%2))break;
     }
     loctry+=t;
     if(!done(mask,m%2)){
       locfail++;printf("FAIL x=%d mask=%llx b=",i,(unsigned long long)mask);for(int j=0;j<m;j++)printf("%d,",b[j]);puts("");
     }
   }
   printf("m=%d x=%d assignments=%zu cases=%zu fail=%llu avg=%g\n",m,i,A.size(),inputs[i].size(),(unsigned long long)locfail,double(loctry)/max<size_t>(1,inputs[i].size()));fflush(stdout);
   total+=inputs[i].size();fail+=locfail;tries+=loctry;
 }
 printf("m=%d total=%llu fail=%llu\n",m,(unsigned long long)total,(unsigned long long)fail);
}
