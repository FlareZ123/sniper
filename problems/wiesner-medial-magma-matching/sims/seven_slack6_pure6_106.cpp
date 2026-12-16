#include <array>
#include <algorithm>
#include <iostream>
#include <vector>
using namespace std;using A=array<int,7>;using Mat=array<A,7>;
int C(int x){return x*(x-1)/2;}
int ov(const A&a,const A&b){int s=0;for(int z=0;z<7;z++)s+=min(a[z],b[z]);return s;}
A H;vector<A> cand[7];Mat g;int solutions=0;int nodes=0;
void gen(int b,int z,A&x,int e){if(z==7){if(e>6)return;x[b]=12-e;A f=x;f[0]+=7;if(ov(H,f)<=9)cand[b].push_back(x);return;}if(z==b){gen(b,z+1,x,e);return;}for(int k=0;k<=2;k++){if(z==0&&k>1)continue;x[z]=k;gen(b,z+1,x,e+k);}}
void dfs(int b,int M,int E,int star){nodes++;if(M>341||star>1)return;if(b==7){if(M==341&&E>=12&&star==1){solutions++;for(int h:H)cout<<h<<' ';cout<<" E="<<E<<" g=";for(auto&r:g)for(int x:r)cout<<' '<<x;cout<<'\n';}return;}for(auto&r:cand[b]){bool ok=true;for(int j=0;j<b;j++)if(ov(r,g[j])>2)ok=false;if(ok){int m=0;for(int x:r)m+=C(x);g[b]=r;dfs(b+1,M+m,E+12-r[b],star+(b?r[0]:0));}}}
int main(){for(A h:{A{6,1,1,2,3,3,3},A{6,1,2,2,2,3,3},A{6,2,2,2,2,2,3}}){H=h;for(int b=0;b<7;b++){cand[b].clear();A x{};gen(b,0,x,0);}solutions=nodes=0;dfs(0,0,0,0);cerr<<"H";for(int x:H)cerr<<' '<<x;cerr<<" solutions="<<solutions<<" nodes="<<nodes<<endl;}}
