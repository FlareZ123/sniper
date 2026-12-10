#include <iostream>
#include <map>
#include <array>
#include <vector>
using namespace std;
int rk(vector<int> a){int p[4]={},n=0;for(int x:a)while(x){int i=31-__builtin_clz(x);if(p[i])x^=p[i];else{p[i]=x;n++;break;}}return n;}
vector<int> row(int x){return{x&15,(x>>4)&15,(x>>8)&15};}
vector<int> col(int x){vector<int> v;for(int j=0;j<4;j++)v.push_back(((x>>j)&1)|(((x>>(4+j))&1)<<1)|(((x>>(8+j))&1)<<2));return v;}
int ev(int x,int t){int y=0;for(int j=0;j<3;j++)y|=(__builtin_parity(((x>>(4*j))&15)&t)<<j);return y;}
int main(){int ranks[4096];for(int i=0;i<4096;i++)ranks[i]=rk(row(i));int R=33;map<array<int,3>,long long> cnt;map<array<int,3>,array<int,3>> wit;for(int S=1;S<4096;S++){if(S==R||S>(S^R)||ranks[S]>2||ranks[S^R]>2)continue;for(int T=1;T<4096;T++){if(T==R||T==S||T==(R^S)||T>(T^R)||T>(T^S)||T>(T^S^R))continue;int a[7]={R,S,R^S,T,T^R,T^S,T^S^R},n1=0;bool ok=true;for(int x:a){if(ranks[x]>2)ok=false;if(ranks[x]==1)n1++;}if(!ok)continue;auto u=row(R),v=col(R);for(int x:{S,T}){for(int j:row(x))u.push_back(j);for(int j:col(x))v.push_back(j);}int dr=rk(u);if(dr<3||rk(v)!=3)continue;bool comp=false;for(int h=1;h<8&&!comp;h++)for(int l=1;l<16&&!comp;l++){bool good=true;for(int t=1;t<16;t++)if(!__builtin_parity(l&t))for(int x:{R,S,T}){int y=ev(x,t);if(y&&y!=h)good=false;}if(good)comp=true;}array<int,3> k={dr,n1,comp};cnt[k]++;wit[k]={R,S,T};}}
for(auto &[k,c]:cnt){cout<<k[0]<<" "<<k[1]<<" "<<k[2]<<" "<<c<<" WIT ";for(int x:wit[k])cout<<x<<" ";cout<<"\n";}}
