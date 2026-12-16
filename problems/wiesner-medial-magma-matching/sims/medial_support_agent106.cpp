// Exact necessary-condition support enumeration for n=17,18,m=7.
// All off-heavy mixed entries are 0/1, each support contains its heavy color.
// A repeated unordered color pair is forbidden. Star is color 0.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int m=7;
int n=17,R,a,e[m],s[m],cap;
long long nodes[m+1]={},leaves=0,orbits=0;
vector<array<int,m>> perms;
vector<int> opts[m][m];
int C2(int x){return x*(x-1)/2;}
int pop(int x){return __builtin_popcount((unsigned)x);}
int splitCost(int a){
 vector<int>w; for(int i=0;i<a;i++)for(int j=i+1;j<a;j++)w.push_back(i+j);
 sort(w.begin(),w.end());
 int q=a/m,b=a%m;
 int D=(m-b)*C2(q)+b*C2(q+1);
 q=C2(a)/m;b=C2(a)%m;
 return D+m*accumulate(w.begin(),w.begin()+q,0)+(b?b*w[q]:0);
}
int transform(int mask,const array<int,m>& p){
 int t=0;for(int z=0;z<m;z++)if(mask>>z&1)t|=1<<p[z];return t;
}
bool canonical(){
 for(auto& p:perms){
  int cur[m]={};for(int b=0;b<m;b++)cur[p[b]]=transform(s[b],p);
  for(int b=0;b<m;b++){if(cur[b]<s[b])return false;if(cur[b]>s[b])break;}
 }
 return true;
}
void rec(int i,int pairs){
 nodes[i]++;if(i==m){leaves++;if(!canonical())return;orbits++;return;}
 for(int x:opts[i][e[i]]){
  int p=0,k=0;for(int u=0;u<m;u++)for(int v=u+1;v<m;v++,k++)
   if((x>>u&1)&&(x>>v&1))p|=1<<k;
  if(p&pairs)continue;s[i]=x;rec(i+1,pairs|p);
 }
}
int np=0;
void profiles(int i,int paircost,int cost){
 if(paircost>C2(m))return;
 if(i==m){
  if(cost>cap)return;np++;perms.clear();
  array<int,m> p;iota(p.begin(),p.end(),0);
  do{bool ok=true;for(int j=0;j<m;j++)if(e[p[j]]!=e[j])ok=false;
     if(ok)perms.push_back(p);}while(next_permutation(p.begin()+1,p.end()));
  long long l=leaves,o=orbits;rec(0,0);
  cout<<"profile ";for(int j=0;j<m;j++)cout<<e[j];
  cout<<" leaves="<<leaves-l<<" orbits="<<orbits-o<<"\n";return;
 }
 for(e[i]=(i<=1?0:e[i-1]);e[i]<m;e[i]++)
  profiles(i+1,paircost+C2(e[i]+1),cost+C2(a-e[i]));
}
int main(int argc,char**argv){
 if(argc>1)n=atoi(argv[1]);assert(n==17||n==18);
 R=(n-1)/2;a=n-m;assert(R-m==1);
 cap=R*C2(a)-splitCost(a);
 for(int x=1;x<(1<<m);x++)for(int i=0;i<m;i++)if(x>>i&1)
  opts[i][pop(x)-1].push_back(x);
 profiles(0,0,0);
 cout<<"np="<<np<<" leaves="<<leaves<<" orbits="<<orbits<<" nodes=";
 for(int i=0;i<=m;i++)cout<<nodes[i]<<",";
 cout<<"\n";
}
