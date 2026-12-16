// Exact affine sparse-chart certificate, Agent 48.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <stdexcept>
#include <vector>
using namespace std;
struct DSU {
 vector<int> p;
 explicit DSU(int n):p(n){iota(p.begin(),p.end(),0);}
 int find(int x){while(p[x]!=x)x=p[x]=p[p[x]];return x;}
 bool join(int x,int y){x=find(x);y=find(y);if(x==y)return false;p[x]=y;return true;}
};
int main(int argc,char**argv){
 if(argc<2||argc>3)throw runtime_error("usage: verify degree [sample_count]");
 int r=stoi(argv[1]);if(r<3||r%2!=1)throw runtime_error("odd degree >=3 required");
 int m=(r+3)/2; uint64_t trials=argc==3?stoull(argv[2]):0;
 mt19937_64 rng(42);vector<int> t(r+1);iota(t.begin(),t.end(),0);
 uint64_t count=0;
 do{
   if(trials)shuffle(t.begin(),t.end(),rng);
   vector<vector<int>> qs(m,vector<int>(r));
   for(int i=0;i<m;i++){
     vector<bool> seen(r);int j=0;
     for(int x:t)if(x!=i){
       int y=x==r?i:(2*x-i+r)%r;
       assert(0<=y&&y<r&&!seen[y]);seen[y]=true;qs[i][j++]=y;
     }
     assert(j==r);
   }
   DSU uf(r);int seeds=0;
   for(int a=1;a<=r;a++)if(t[a]<m&&t[a-1]<m){uf.join(t[a],t[a-1]);seeds++;}
   assert(seeds>0);
   bool changed=true;
   while(changed){
     changed=false;
     for(int a=0;a<r;a++)for(int b=0;b<a;b++)if(uf.find(a)==uf.find(b))
       for(const auto&q:qs)changed|=uf.join(q[a],q[b]);
   }
   for(int a=1;a<r;a++)if(uf.find(a)!=uf.find(0)){
     cerr<<"FAIL order:";for(int x:t)cerr<<" "<<x;cerr<<"\n";return 1;
   }
   ++count;if(trials&&count==trials)break;
 }while(trials||next_permutation(t.begin(),t.end()));
 if(!trials){uint64_t expected=1;for(int i=2;i<=r+1;i++)expected*=i;assert(count==expected);}
 cout<<"PASS r="<<r<<" orders="<<count<<" "<<(trials?"sampled":"exhaustive")<<"\n";
}
