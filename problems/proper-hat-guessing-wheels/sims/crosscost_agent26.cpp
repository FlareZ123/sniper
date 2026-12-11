#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr int INF=1000000;
int canon[65536], idx[65536];
int transpose(int x){int y=0;for(int a=0;a<4;a++)for(int b=0;b<4;b++)if(x>>(4*a+b)&1)y|=1<<(4*b+a);return y;}
int main(){
 vector<array<int,16>> perms;array<int,4> p{0,1,2,3};
 do{array<int,16> t{};for(int j=0;j<16;j++)for(int k=0;k<4;k++)if(j>>k&1)t[j]|=1<<p[k];perms.push_back(t);}while(next_permutation(p.begin(),p.end()));
 vector<int> states;
 for(int x=0;x<65536;x++){int best=65536;for(auto &t:perms){array<int,4> a;for(int i=0;i<4;i++)a[i]=t[(x>>(4*i))&15];sort(a.begin(),a.end());int y=0;for(int i=0;i<4;i++)y|=a[i]<<(4*i);best=min(best,y);}canon[x]=best;if(x==best){idx[x]=states.size();states.push_back(x);}}
 int N=states.size();assert(N==317);cout<<"states "<<N<<'\n';vector<vector<int>> E(N,vector<int>(N,INF));vector<int> start(N,INF),end(N,INF);
 for(int i=0;i<N;i++){int x=states[i],y=transpose(x),active=0,cost=0;bool ok=true;for(int j=0;j<4;j++){int n=__builtin_popcount((y>>(4*j))&15);if(n<2)ok=false;cost+=n==2;if(n)active|=1<<j;}if(ok)start[i]=cost;ok=true;cost=0;for(int j=0;j<4;j++){int n=__builtin_popcount((x>>(4*j))&15);if(n>2)ok=false;cost+=n==2;}if(ok)end[i]=cost;
  array<int,16> w;w.fill(INF);for(int s=0;s<16;s++)if((s&active)==s){int b=active^s,v=0;bool good=true;for(int a=0;a<4;a++){int n=__builtin_popcount(((x>>(4*a))&15)&b);if(n>2)good=false;v+=n==2;}if(good)w[s]=v;}
  for(int a=0;a<16;a++)if(w[a]<INF)for(int b=a;b<16;b++)if(w[b]<INF)for(int c=b;c<16;c++)if(w[c]<INF)for(int d=c;d<16;d++)if(w[d]<INF){int z=transpose(a|(b<<4)|(c<<8)|(d<<12));int j=idx[canon[z]];E[i][j]=min(E[i][j],w[a]+w[b]+w[c]+w[d]);}
 }
 auto relax=[&](const vector<int>&D,bool keep){vector<int> next=keep?D:vector<int>(N,INF);for(int i=0;i<N;i++)for(int j=0;j<N;j++)next[j]=min(next[j],D[i]+E[i][j]);return next;};
 auto finish=[&](const vector<int>&D){int best=INF;for(int i=0;i<N;i++)best=min(best,D[i]+end[i]);return best;};
 vector<int> D=start;for(int m=2;m<=40;m++){int best=finish(D);assert(best==8);cout<<m<<" "<<best<<'\n';D=relax(D,false);}
 auto d1=relax(start,true),d2=relax(d1,true);assert(d2==relax(d2,true));assert(finish(d2)==8);
 cout<<"fixed point 2; global "<<finish(d2)<<'\n';
 for(int i=0;i<N;i++){assert(d2[i]<=start[i]);assert(d2[i]+end[i]>=8);for(int j=0;j<N;j++)assert(d2[j]<=d2[i]+E[i][j]);}
}
