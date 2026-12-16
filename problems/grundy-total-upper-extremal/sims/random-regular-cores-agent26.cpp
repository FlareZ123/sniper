#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
using namespace std;
using U=__uint128_t;
U bit[20][20]; int d,n,t,s; int best; set<pair<int,U>> minimizers; long long tried=0,legal=0; vector<vector<int>> xs,ys;
int count(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
void printU(U v){if(v>=10)printU(v/10);cout<<int(v%10);}
void gen(vector<int> a,vector<vector<int>>& out,int b0,int b1,int i0,int i1){sort(a.begin(),a.end());do{int lastb=-1,lasti=-1;bool ok=1;for(int z:a){if(z>=b0&&z<b1){if(z<lastb){ok=0;break;}lastb=z;}if(z>=i0&&z<i1){if(z<lasti){ok=0;break;}lasti=z;}}if(ok)out.push_back(a);}while(next_permutation(a.begin(),a.end()));}
void consider(U h,U g,const vector<int>& x,const vector<int>& y){++tried;for(int i=0;i<d;i++){if(x[i]==y[i])return;g|=bit[x[i]][y[i]];for(int j=i+1;j<d;j++)h|=bit[x[i]][y[j]];}if(h&g)return;int ex=count(h)-n;if(ex>best)return;for(int i=0;i<n;i++){int deg=0;for(int j=0;j<n;j++)if(h&bit[i][j])++deg;if(deg>d)return;}++legal;if(ex<best){best=ex;minimizers.clear();}minimizers.insert({n,h});}
void bits(){int z=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)bit[i][j]=bit[j][i]=U(1)<<z++;}
int main(int argc,char**argv){if(argc!=2)return 2;d=atoi(argv[1]);if(d<3||d>8)return 2;best=999;if(d%2==0){n=d+1;bits();U h=0;vector<int>x,y;for(int i=1;i<n;i++){h|=bit[0][i];x.push_back(i);y.push_back(i);}do{consider(h,0,x,y);}while(next_permutation(y.begin(),y.end()));}
for(t=1;t<=d-1;t++){if(d%2&&t==1)continue;s=d-t-1;n=d+t+1; if(n*(n-1)/2>128)return 3;bits();U h=bit[0][1],g=0;vector<int>x={1},y={0};for(int i=2;i<s+2;i++){h|=bit[0][i]|bit[1][i];x.push_back(i);y.push_back(i);}int A=s+2,B=A+t;for(int i=0;i<t;i++){h|=bit[0][A+i]|bit[1][B+i];g|=bit[1][A+i]|bit[0][B+i];y.push_back(A+i);x.push_back(B+i);}xs.clear();ys.clear();gen(x,xs,B,B+t,2,s+2);gen(y,ys,A,A+t,0,0);for(auto& xx:xs)for(auto& yy:ys)consider(h,g,xx,yy);cerr<<"d="<<d<<" t="<<t<<" best="<<best<<" xs="<<xs.size()<<" ys="<<ys.size()<<" mins="<<minimizers.size()<<"\n";}
cout<<d<<" "<<best<<" "<<tried<<" "<<legal<<" "<<minimizers.size()<<"\n";for(auto [nn,m]:minimizers){cout<<nn<<" ";printU(m);cout<<"\n";}}
