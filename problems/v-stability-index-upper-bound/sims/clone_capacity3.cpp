// Literal generator recursion, independent of the aggregate-cap theorem.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
int main(){
 int d,e,t,m;
 while(cin>>d>>e>>t>>m){
  vector<int>w(m);for(int &x:w)cin>>x;
  int L=d;L=gcd(L,e);for(int x:w)L=gcd(L,x);L=d/L;
  int a=d/e,R=L-a+t*(a-1),K=R+2,n=m+t,side=d*K+1;
  vector<size_t>stride(n,1);for(int j=1;j<n;j++)stride[j]=stride[j-1]*side;
  size_t N=stride.back()*side;
  if(N>100000000){cerr<<"grid too large: "<<N<<"\n";return 2;}
  vector<vector<int>> gen;
  for(int j=0;j<n;j++){vector<int>g(n);g[j]=d;gen.push_back(g);}
  for(int i=0;i<t;i++){vector<int>g(n);for(int j=0;j<m;j++)g[j]=w[j];g[m+i]=e;gen.push_back(g);}
  vector<size_t>delta;for(auto&g:gen){size_t s=0;for(int j=0;j<n;j++)s+=g[j]*stride[j];delta.push_back(s);}
  vector<uint16_t>cap(N);vector<int>x(n,0);
  for(size_t p=0;p<N;p++){
   unsigned c=0;
   for(size_t i=0;i<gen.size();i++){
    bool ok=true;for(int j=0;j<n;j++)if(gen[i][j]>x[j]){ok=false;break;}
    if(ok)c=max(c,unsigned(cap[p-delta[i]])+1);
   }
   cap[p]=c;
   for(int j=0;j<n;j++){if(++x[j]<side)break;x[j]=0;}
  }
  vector<set<int>>D(K+1);size_t count=0;
  fill(x.begin(),x.end(),0);
  for(size_t p=0;p<N;p++){
   int k=cap[p]+1;
   if(k<=K){
    bool ok=true;for(int j=0;j<n;j++)if(x[j]==side-1||cap[p+stride[j]]!=k){ok=false;break;}
    if(ok){int E=accumulate(x.begin(),x.end(),0)-d*k+1;assert(E>=0);D[k].insert(E);count++;}
   }
   for(int j=0;j<n;j++){if(++x[j]<side)break;x[j]=0;}
  }
  cout<<"CASE "<<d<<" "<<e<<" "<<t<<" "<<m<<" "<<R<<" "<<K<<" "<<N<<" "<<count<<"\n";
  for(int k=1;k<=K;k++){cout<<k;for(int E:D[k])cout<<" "<<E;cout<<"\n";}
 }
}
