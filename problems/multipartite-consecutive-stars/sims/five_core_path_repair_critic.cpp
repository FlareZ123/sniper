#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using V=array<int,5>;
using R=array<int,5>;
bool legal(int x){return x==0||x==3||x==4||x>=6;}
// All emission/omission choices of zero, one or two sources with distinct missing labels.
bool feasible(V s,int m){
 bool ok=true;for(int x:s)ok&=legal(x);if(ok)return true;
 for(int i=0;i<m;i++)for(int j=-1;j<m;j++){
  if(j>=0&&j<=i)continue;
  V t=s;for(int v=0;v<5;v++)t[v]-=(v!=i)+(j>=0&&v!=j);
  for(int a=-1;a<5;a++){if(a==i)continue;for(int b=-1;b<5;b++){if(j<0&&b!=-1)continue;if(j>=0&&b==j)continue;
   bool good=true;for(int v=0;v<5;v++)good&=legal(t[v]+(a==v)+(b==v));if(good)return true;
  }}
 }return false;
}
int main(){
 vector<pair<int,int>> edges;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)edges.push_back({i,j});
 for(int m=2;m<=5;m++){
  vector<V> hard;int cls[2]={};
  for(int code=0;code<7776;code++){
   int z=code;V s;for(int &x:s){x=4+z%6;z/=6;}
   if(feasible(s,m))continue;
   int a=0,b=0,r=0,labelsA=0,labelsB=0;
   for(int i=0;i<5;i++){a+=s[i]==5;b+=s[i]==6;r+=s[i]==4||s[i]==7;if(i<m){labelsA+=s[i]==5;labelsB+=s[i]==6;}}
   int c=-1;if(b==0&&a==2&&r==3&&m==2&&labelsA==2)c=0;
   else if(a==1&&b==3&&r==1&&labelsB==m)c=1;
   if(c<0){cerr<<"unexpected hard pattern\n";return 1;}cls[c]++;hard.push_back(s);
  }
  long long profiles=0,one=0;
  for(int mask=0;mask<59049;mask++){
   R g{},in{},out{};int z=mask;
   for(auto [u,v]:edges){int x=z%3;z/=3;if(x==0)continue;if(x==2)swap(u,v);g[u]|=1<<v;out[u]++;in[v]++;}
   R reach=g;for(int k=0;k<5;k++)for(int i=0;i<5;i++)if(reach[i]>>k&1)reach[i]|=reach[k];
   for(V s:hard){bool valid=true;for(int i=0;i<5;i++){int a=s[i]-out[i],D=s[i]+in[i],b=m-(i<m);if(a<b||D<6||(D==6&&a!=b)){valid=false;break;}}if(!valid)continue;
    profiles++;bool solved=false;
    for(int u=0;u<5&&!solved;u++)for(int v=0;v<5&&!solved;v++)if(u!=v&&(reach[u]>>v&1)){
      V t=s;t[u]--;t[v]++;if(feasible(t,m)){solved=true;one++;}
    }
    if(!solved){cerr<<"failure m="<<m<<" mask="<<mask<<" scores=";for(int v:s)cerr<<v<<',';cerr<<'\n';return 2;}
   }
  }
  cout<<"m="<<m<<" hard="<<hard.size()<<" classes="<<cls[0]<<','<<cls[1]<<" oriented profiles="<<profiles<<" one transfer="<<one<<" PASS\n";
 }
}
