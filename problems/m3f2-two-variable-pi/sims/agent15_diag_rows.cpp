// Exact coefficient rows for X diagonal and Y generic. C++17.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
using Row=vector<pair<int,int>>;
int main(int argc,char**argv){
 assert(argc==4); int n=atoi(argv[1]),a=atoi(argv[2]),b=atoi(argv[3]);
 assert(n>=1&&n<=4&&a>=0&&a<=15&&b>=1&&b<=7);
 vector<vector<int>> comps;vector<int> e(b+1);
 function<void(int,int)> C=[&](int i,int s){
  if(i==b){e[i]=s;comps.push_back(e);return;}
  for(int k=0;k<=s;k++){e[i]=k;C(i+1,s-k);}
 };C(0,a);
 vector<vector<int>> paths;vector<int> v(b+1);v[0]=0;
 function<void(int)> P=[&](int i){
  if(i==b+1){paths.push_back(v);return;}
  for(int j=0;j<n;j++){v[i]=j;P(i+1);}
 };P(1);
 // Encode Y monomial (3 bits per edge multiplicity) and endpoint.
 auto key=[&](const vector<int>&v,const vector<int>&perm){
  U k=U(perm[v.back()])<<(3*n*n);
  for(int i=0;i<b;i++)k+=U(1)<<(3*(perm[v[i]]*n+perm[v[i+1]]));
  return k;
 };
 vector<int> perm(n);for(int i=0;i<n;i++)perm[i]=i;
 map<U,vector<vector<int>>> groups;
 // Keep only canonical graphs under relabeling fixing start 0.
 // Every path with the selected graph is retained, including multiplicities.
 for(auto&v:paths){
  U k=key(v,perm),best=k;
  do{best=min(best,key(v,perm));}while(next_permutation(perm.begin()+1,perm.end()));
  if(k==best)groups[k].push_back(v);
 }
 set<Row> rows;size_t raw=0;int maxco=0;
 for(auto&[k,paths]:groups){
  map<unsigned,vector<int>> M;
  for(auto&v:paths)for(int j=0;j<int(comps.size());j++){
   unsigned w=0;
   // Four bits per exponent: no carry, since their total is a<=15.
   for(int i=0;i<=b;i++)w+=unsigned(comps[j][i])<<(4*v[i]);
   auto&row=M[w];if(row.empty())row.resize(comps.size());++row[j];
  }
  for(auto&[w,row]:M){
   Row s;for(int j=0;j<int(row.size());j++)if(row[j]){
    s.emplace_back(j,row[j]);maxco=max(maxco,row[j]);
   }
   assert(!s.empty());rows.insert(move(s));raw++;
  }
 }
 cerr<<"n,a,b "<<n<<","<<a<<","<<b<<" columns "<<comps.size()<<" groups "<<groups.size()
     <<" raw "<<raw<<" unique "<<rows.size()<<" maxco "<<maxco<<"\n";
 vector<Row> rs(rows.begin(),rows.end());
 sort(rs.begin(),rs.end(),[](auto&x,auto&y){return x.size()!=y.size()?x.size()<y.size():x<y;});
 cout<<comps.size()<<" "<<rs.size()<<"\n";
 for(auto&r:rs){for(auto[j,c]:r)cout<<j<<":"<<c<<" ";cout<<"\n";}
}
