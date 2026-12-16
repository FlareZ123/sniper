#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using namespace std;

// Exhaustive target-only census in a product of cyclic groups. The only
// symmetries removed are translation, independent unit multiplication in
// cyclic coordinates, and permutations within the two doubled pairs.
int main(int argc,char**argv){
 if(argc<2){cerr<<"usage: abelian_targets n1,n2,... [output.jsonl]\n";return 2;}
 vector<int> mods; string token; stringstream in(argv[1]);
 while(getline(in,token,',')){int m=stoi(token);if(m<2)return 2;mods.push_back(m);}
 int n=1;for(int m:mods)n*=m;
 if(n>4096){cerr<<"order cap4096\n";return 2;}
 vector<vector<int>> coords(n,vector<int>(mods.size()));
 for(int x=0;x<n;++x){int v=x;for(size_t i=0;i<mods.size();++i){coords[x][i]=v%mods[i];v/=mods[i];}}
 vector<int> add(n*n),sub(n*n);
 for(int x=0;x<n;++x)for(int y=0;y<n;++y){int a=0,b=0,w=1;for(size_t i=0;i<mods.size();++i){a+=((coords[x][i]+coords[y][i])%mods[i])*w;b+=((coords[x][i]-coords[y][i]+mods[i])%mods[i])*w;w*=mods[i];}add[x*n+y]=a;sub[x*n+y]=b;}
 auto plus=[&](int x,int y){return add[x*n+y];};
 auto minus=[&](int x,int y){return sub[x*n+y];};
 ofstream out(argc>2?argv[2]:"abelian_candidates129.jsonl");
 auto start=chrono::steady_clock::now();
 vector<unsigned> mark(n,0);unsigned epoch=0;
 uint64_t assignments=0,sidon=0,passed=0;int roots=0;
 array<int,6>s;
 auto packing=[&](){
  ++epoch;if(epoch==0){fill(mark.begin(),mark.end(),0);epoch=1;}
  auto put=[&](int x){if(mark[x]==epoch)return false;mark[x]=epoch;return true;};
  if(!put(0))return false;
  for(int i=0;i<6;++i)for(int j=0;j<6;++j)if(i!=j)
   if(!put(minus(s[i],s[j])))return false;
  ++sidon;
  for(int i=0;i<6;++i)for(int j=i+1;j<6;++j)
   for(int k=0;k<6;++k)if(k!=i&&k!=j)
    for(int l=k+1;l<6;++l)if(l!=i&&l!=j)
     if(!put(minus(plus(s[i],s[j]),plus(s[k],s[l]))))return false;
  return true;
 };
 for(int t=0;t<n;++t){
  int f=plus(t,t);if(f==0)continue;
  // Every coordinate of nonzero f is unit-equivalent to gcd(f_i,mod_i).
  bool canonical=true;for(size_t i=0;i<mods.size();++i)
   if(coords[f][i]&&mods[i]%coords[f][i]){canonical=false;break;}
  if(!canonical)continue;++roots;
  for(int a=1;a<n;++a)if(a!=f)
   for(int b=a+1;b<n;++b)if(b!=f){
    int ab_t=minus(plus(a,b),t);
    for(int d=1;d<n;++d)if(d!=f&&d!=a&&d!=b){
     int e=minus(ab_t,d);
     if(e<=d||e==f||e==a||e==b)continue;
     ++assignments;s={a,b,0,d,e,f};
     if(!packing())continue;++passed;
     out<<"{\"mods\":[";for(size_t i=0;i<mods.size();++i){if(i)out<<",";out<<mods[i];}out<<"],\"labels\":[";
     for(int i=0;i<6;++i){if(i)out<<",";out<<s[i];}out<<"]}\n";
    }
   }
 }
 double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();
 cout<<"{\"mods\":[";for(size_t i=0;i<mods.size();++i){if(i)cout<<",";cout<<mods[i];}
 cout<<"],\"n\":"<<n<<",\"normalized_roots\":"<<roots<<",\"assignments\":"<<assignments<<",\"sidon\":"<<sidon<<",\"passing\":"<<passed<<",\"elapsed_seconds\":"<<sec<<"}"<<endl;
}
