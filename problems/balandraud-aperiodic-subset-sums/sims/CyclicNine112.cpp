#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;using I=unsigned long long;
int F(int m){return 1+(m+1)*(m+1)/4;}
int pc(U x){return __builtin_popcountll((I)x)+__builtin_popcountll((I)(x>>64));}
int N,m,cap[8],cnt[8];I nodes;U moveby(U x,int h,int v){U y=0;for(int a=0;a<N;a++){unsigned z=(x>>(9*a))&511;y|=U(((z<<v)|(z>>(9-v)))&511)<<(9*(a^h));}return y;}
bool period(U x,int c){if(c%2==0)for(int h=1;h<N;h++)if(moveby(x,h,0)==x)return true;return c%3==0&&moveby(x,0,3)==x;}
int A(int q){int a=-1;while(q*F(a+1)<F(m))a++;return a;}
void go(int i,int j,U x){nodes++;int t=pc(x);if(t>=min(F(m),9*N)||period(x,t)||(j&&t+F(m-j)-1>=min(F(m),9*N)))return;if(j==m){cerr<<"BAD "<<N<<' '<<m<<endl;exit(1);}if(i==N*4||j+2*(N*4-i)<m)return;int h=i/4,v=i%4+1;for(int k=0;k<=2&&j+k<=m&&cnt[h]+k<=cap[h];k++){if(k)x|=moveby(x,h,v);cnt[h]+=k;bool ok=true; // every binary-subspace cut obeys quotient cap
for(int beta=1;beta<N;beta++){int a=0;for(int b=0;b<N;b++)if(!__builtin_parity(beta&b))a+=cnt[b];if(a>A(2)){ok=false;break;}}
if(ok)go(i+1,j+k,x);cnt[h]-=k;}}
int main(){for(auto [n,sz]:vector<pair<int,int>>{{4,10},{4,11},{8,15},{8,16}}){N=n;m=sz;for(int h=0;h<N;h++)cap[h]=h?min(8,A(N/2)):min(4,A(N));nodes=0;go(0,0,1);cout<<"PASS N="<<N<<" m="<<m<<" nodes="<<nodes<<endl;}}
