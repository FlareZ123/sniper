#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
using namespace std;
constexpr int p=17,d=7;int inv[p],L[17][d+1],v[17];uint64_t nodes=0,valid=0;map<array<int,17>,uint64_t> hist;
int mod(int x){x%=p;return x<0?x+p:x;}
void go(int i,int N,int P){++nodes;if(i>d){int n=N,t=P;for(int x=d+1;x<17;x++){int s=0;for(int j=0;j<=d;j++)s+=L[x][j]*v[j];s=mod(s);if(s>8)s-=17;if(s< -5)return;v[x]=s;if(s<0)n-=s;else t+=s;if(n>5||t>22)return;}if(t-n!=17)return;array<int,17>a;copy(v,v+17,a.begin());sort(a.begin(),a.end());++hist[a];++valid;for(int x:v)cerr<<x<<" ";cerr<<"\n";return;}for(int x=-5;x<=(i?8:-1);x++){int n=N+max(0,-x),t=P+max(0,x);if(n<=5&&t<=22){v[i]=x;go(i+1,n,t);}}}
int main(){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;for(int x=0;x<p;x++)for(int j=0;j<=d;j++){int a=1;for(int k=0;k<=d;k++)if(j!=k)a=mod(a*(x-k)*inv[mod(j-k)]);L[x][j]=a;}go(0,0,0);cout<<"nodes "<<nodes<<" valid "<<valid<<" hist "<<hist.size()<<'\n';for(auto [h,c]:hist){int S=0,N=0;for(int x:h){S+=x*x;N+=max(0,-x);}cout<<"neg "<<N<<" square "<<S<<" count "<<c<<" :";for(int x:h)cout<<' '<<x;cout<<'\n';}}
