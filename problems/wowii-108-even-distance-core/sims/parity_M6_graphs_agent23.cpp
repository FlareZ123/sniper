#include <bits/stdc++.h>
using namespace std; const int N=11,M=6; using U=unsigned; U a[N];int R;long long leaves=0,passed=0;vector<pair<int,int>> ee;
int pc(U x){return __builtin_popcount(x);}void add(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}void del(int i,int j){a[i]^=1u<<j;a[j]^=1u<<i;}
bool valid(){for(U s=1;s<(1u<<N);s++){U u=0,cover=s;int r=pc(s);bool ind=1;for(int i=0;i<N;i++)if(s>>i&1){if(a[i]&s){ind=0;break;}cover|=a[i];}if(!ind||cover!=((1u<<N)-1))continue;if(r<3||r>4)return 0;for(int i=0;i<N;i++)if(s>>i&1)if(pc(a[i])+1>M-r+1)return 0;}return 1;}
void rec(int i){if(i==(int)ee.size()){leaves++;if(!valid())return;passed++;for(int j=0;j<N;j++)cout<<a[j]<<' ';cout<<'\n';return;}auto [u,v]=ee[i];rec(i+1);if(pc(a[u])<3&&pc(a[v])<3){add(u,v);rec(i+1);del(u,v);}}
int main(){for(R=3;R<=4;R++){ee.clear();for(int i=R;i<N;i++)for(int j=i+1;j<N;j++)ee.push_back({i,j});int s=M-R+1;for(int overlap=0;overlap<2;overlap++){memset(a,0,sizeof(a));int k=R;for(int i=0;i<R;i++){int count=s-1;if(!overlap&&i==R-1)count--;if(overlap&&i==1){add(i,R);count--;}for(int j=0;j<count;j++)add(i,k++);}assert(k==N);rec(0);cerr<<R<<' '<<overlap<<' '<<leaves<<' '<<passed<<'\n';}}}
