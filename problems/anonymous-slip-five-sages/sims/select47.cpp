// Disjoint selection of residual zero anchors for exact support projection.
#include <array>
#include <vector>
#include <fstream>
#include <map>
#include <algorithm>
#include <tuple>
#include <iostream>
#include <cassert>
using namespace std;using ull=unsigned long long;using A=array<int,3>;
ull choose(int n,int k){if(k<0||k>n)return 0;ull a=1;for(int j=1;j<=k;j++)a=a*(n-j+1)/j;return a;}
int main(int argc,char**argv){assert(argc==3);vector<A>T;for(int a=0;a<6;a++)for(int b=0;b<6-a;b++)T.push_back({a,b,5-a-b});ifstream f(argv[1]);ofstream o(argv[2]);assert(f&&o);int id,k,z,d,c,idx;A m;int S[11],N[11];map<tuple<int,int,int>,ull>cnt;ull total=0,sel=0;while(f>>id>>k>>z>>d>>c>>idx){for(int&i:m)f>>i;for(int&i:S)f>>i;for(int&i:N)f>>i;assert(f);total++;tuple<ull,int,int,int,int,int>best{~0ull,99,99,99,99,99};bool has=false;
 for(int c=0;c<3;c++){int z=0,pure=0;for(int i=0;i<11;i++)if(T[S[i]][c]==0){z++;pure+=*max_element(T[S[i]].begin(),T[S[i]].end())==5;}for(int i=0;i<11;i++)if(!T[S[i]][c]){int eff=z-(pure==2&&*max_element(T[S[i]].begin(),T[S[i]].end())!=5);int k=N[i],d=100-5*k-m[c];assert(d>=0);ull orb=0;if(k==13&&eff==2)orb=1291;if(k==12&&eff==1)orb=487;if(k==11&&eff==1)orb=37785;if(k==13&&eff==3)orb=1000000;if(!orb)continue;has=true;best=min(best,tuple{orb*choose(100-5*k,d),-k,eff,d,c,i});}}
 if(!has)continue;auto [score,kk,zz,dd,cc,ii]=best;k=-kk;z=zz;d=dd;c=cc;idx=ii;sel++;cnt[{k,z,d}]++;o<<id<<' '<<k<<' '<<z<<' '<<d<<' '<<c<<' '<<idx;for(int x:m)o<<' '<<x;for(int x:S)o<<' '<<x;for(int x:N)o<<' '<<x;o<<'\n';}
 assert(f.eof());cout<<"total="<<total<<" selected="<<sel<<"\n";for(auto [k,n]:cnt){auto [a,b,c]=k;cout<<"k="<<a<<" z="<<b<<" d="<<c<<" n="<<n<<"\n";}}
