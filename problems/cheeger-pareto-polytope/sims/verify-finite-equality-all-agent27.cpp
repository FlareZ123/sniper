// Exact all-parameter Cheeger-Pareto equality certificate, Agent27.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <cstdio>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using F=array<int,4>;
int main(){
 set<F> functions;
 for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++)for(int d=0;d<4;d++)
  if(a!=0&&b!=1&&c!=2&&d!=3)functions.insert({a,b,c,d});
 assert(functions.size()==81);
 int reps=0;long long total=0;
 while(!functions.empty()){
  F f=*functions.begin(),p={0,1,2,3};set<F> orbit;
  do{F g{};for(int i=0;i<4;i++)g[p[i]]=p[f[i]];orbit.insert(g);}while(next_permutation(p.begin(),p.end()));
  for(auto g:orbit)assert(functions.erase(g)==1);
  vector<pair<int,int>> ext;
  for(int i=0,k=8;i<4;i++)for(int j=i+1;j<4;j++,k++){
   ext.push_back({2*i+(f[i]==j),k});ext.push_back({2*j+(f[j]==i),k});ext.push_back({k,14});
  }
  assert(ext.size()==18);
  int count=0; long long minE=0,minM=0;
  for(int code=0;code<14348907;code++){ // 3^15
   int x=code,k=0,d=0,a[15],v[15];
   for(int i=0;i<15;i++){a[i]=x%3;x/=3;k+=(a[i]==2);d+=(a[i]==1);}
   if(!d){if(k>7)continue;}
   else if(2*k>=15||2*(k+d)<=15)continue;
   int D=d?2*d:1,num=d?15-2*k:0;
   for(int i=0;i<15;i++)v[i]=a[i]==2?D:a[i]==1?num:0;
   long long C=0,S=0;
   for(int i=0;i<4;i++){int b=v[2*i]+v[2*i+1]; C+=2LL*b*(2*D-b);S+=b;}
   for(int i=8;i<15;i++){C+=2LL*v[i]*(D-v[i]);S+=v[i];}
   for(auto [i,j]:ext)C+=1LL*D*abs(v[i]-v[j]);
   long long E=C-S*D,M=C-6LL*v[14]*D;
   if(E<0||M<0){printf("FAIL code=%d k=%d d=%d E=%lld M=%lld\n",code,k,d,E,M);return 1;}
   minE=min(minE,E);minM=min(minM,M);++count;
  }
  assert(count==11833237);
  printf("rep %d%d%d%d orbit=%zu profiles=%d minE=%lld minM=%lld PASS\n",f[0],f[1],f[2],f[3],orbit.size(),count,minE,minM);
  ++reps;total+=count;
 }
 assert(reps==6&&total==70999422);
 printf("PASS %d representatives, %lld exact rational profiles\n",reps,total);
}
