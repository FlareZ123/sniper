// Exact projection-cover certificate for hyperbolic concurrent unit wings, F17.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr unsigned full=(1u<<17)-1;
int md(int x){x%=17;return x<0?x+17:x;}
int pw(int x,int a){int r=1;while(a--)r=md(r*x);return r;}
unsigned shift(unsigned A,int k){k=md(k);if(!k)return A;return ((A<<k)|(A>>(17-k)))&full;}
vector<unsigned> masks(int n){vector<unsigned>A;for(unsigned x=0;x<=full;x++)if(__builtin_popcount(x)==n)A.push_back(x);return A;}
array<unsigned,17> images(int r=0,int t=0){array<unsigned,17>I{};for(int s=1;s<17;s++)if(s!=r&&s!=t)for(int b=0;b<17;b++)I[b]|=1u<<md(pw(s,15)-b*s);return I;}
long long nodes=0;unsigned C[17],adj[17];
bool dfs(unsigned sel,unsigned H,int need){nodes++;if(!need)return true;while(__builtin_popcount(sel)>=need){int j=__builtin_ctz(sel);sel&=sel-1;unsigned K=H&C[j];if(__builtin_popcount(K)>=9&&dfs(sel&adj[j],K,need-1))return true;}return false;}
int main(){
 auto I=images();for(int n:{5,9}){int mx=0;for(unsigned H:masks(n)){int cnt=0;for(unsigned u:I)cnt+=!(H&~u);mx=max(mx,cnt);}assert(mx==(n==5?3:1));cout<<"unpunctured missing="<<n<<" max="<<mx<<" PASS\n";}
 I=images(1);for(int m:{2,3}){auto H=masks(5+m),A=masks(m+1);int mx=0;for(unsigned a:A){unsigned u[17];for(int b=0;b<17;b++)u[b]=I[b]|shift(a,-b);for(unsigned h:H){int cnt=0;for(int b=0;b<17;b++)cnt+=!(h&~u[b]);mx=max(mx,cnt);}}assert(mx==(m==2?4:5));cout<<"one off m="<<m<<" pairs="<<1LL*H.size()*A.size()<<" max="<<mx<<" PASS\n";}
 auto A=masks(3);for(int r=2;r<17;r++){
  if(pw(r,15)<r)continue;I=images(1,r);vector<array<unsigned,17>>AA,BB;for(unsigned a:A){array<unsigned,17>u{},v{};for(int b=0;b<17;b++){u[b]=I[b]|shift(a,-b);v[b]=shift(a,-b*r);}AA.push_back(u);BB.push_back(v);}
  long long cases=0,pass=0,n0=nodes;for(auto&a:AA)for(auto&b:BB){cases++;unsigned mask=0;for(int j=0;j<17;j++){C[j]=a[j]|b[j];if(__builtin_popcount(C[j])>=9)mask|=1u<<j;}if(__builtin_popcount(mask)<7)continue;for(int j=0;j<17;j++)if(mask>>j&1){adj[j]=0;for(int k=j+1;k<17;k++)if((mask>>k&1)&&__builtin_popcount(C[j]&C[k])>=9)adj[j]|=1u<<k;}if(dfs(mask,full,7)){pass++;assert(r==16);int ai=&a-&AA[0],bi=&b-&BB[0];assert((ai==613&&bi==106)||(ai==665&&bi==0));}}
  assert(cases==462400&&pass==(r==16?2:0));cout<<"two off ratio="<<r<<" cases="<<cases<<" nodes="<<nodes-n0<<" pass="<<pass<<" PASS\n";
 }
}
