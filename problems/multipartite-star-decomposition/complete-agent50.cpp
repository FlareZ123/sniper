// Exact residual verification for Lee's multipartite threshold, all 4<=k<=17.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using V=vector<int>;
int N(const V&p){return accumulate(p.begin(),p.end(),0);}
bool allowed(int d,int k){return d>=0&&d/k>=d%k;}
// Check ALL orientation cut inequalities by min-plus DP, independent of proposal method.
bool verify(const V&p,const V&q,int k){
 int n=N(p),E=0,off=0,tot=0;
 if(q.size()!=(size_t)n)return false;
 for(int a:p){for(int j=0;j<a;j++){int x=q[off++];if(!allowed(x,k)||x>n-a)return false;tot+=x;}E+=a*(n-a);}
 if(2*tot!=E)return false;
 V dp(n+1,1000000000);dp[0]=0;off=0;int done=0;
 for(int a:p){
  V w(q.begin()+off,q.begin()+off+a);sort(w.begin(),w.end());V f(a+1);
  for(int i=1;i<=a;i++)f[i]=f[i-1]+2*w[i-1];
  for(int i=0;i<=a;i++)f[i]+=i*i;
  V nd(n+1,1000000000);
  for(int t=0;t<=done;t++)for(int i=0;i<=a;i++)nd[t+i]=min(nd[t+i],dp[t]+f[i]);
  dp.swap(nd);off+=a;done+=a;
 }
 for(int t=0;t<=n;t++)if(dp[t]<t*t)return false;
 return true;
}
// First proposal: largest part is a sink; find shifted scores by DP.
V sink(const V&p,int k){
 int A=p[0],s=N(p)-A,E=0;vector<V>opts;V d;
 for(int j=1;j<(int)p.size();j++){
  int a=p[j],deg=s-a;E+=a*deg;
  for(int i=0;i<a;i++){d.push_back(deg);V o;for(int q=0;q<=deg;q++)if(allowed(q+A,k))o.push_back(q);if(o.empty())return {};opts.push_back(o);}
 }
 E/=2;V dp(E+1,1000000000);dp[0]=0;vector<V>trace(s,V(E+1,-1));
 for(int i=0;i<s;i++){V nd(E+1,1000000000);for(int q:opts[i])for(int t=0;t+q<=E;t++)if(dp[t]<1000000000){int c=dp[t]+(2*q-d[i])*(2*q-d[i]);if(c<nd[t+q]){nd[t+q]=c;trace[i][t+q]=q;}}dp.swap(nd);}
 if(dp[E]>=1000000000)return {};
 V q(N(p));for(int i=s-1,t=E;i>=0;i--){int x=trace[i][t];q[i+A]=x+A;t-=x;}return q;
}
// Second proposal: order residual parts, then transfer k edges to each of h active A vertices.
V reverse_order(const V&p,int k){
 int A=p[0],s=N(p)-A;V idx(p.size()-1);iota(idx.begin(),idx.end(),1);V off(p.size());
 for(int i=1;i<(int)p.size();i++)off[i]=off[i-1]+p[i-1];
 do{
  V c(s);int cur=A;for(int j:idx){for(int u=0;u<p[j];u++)c[off[j]-A+u]=cur;cur+=p[j];}
  for(int h=0;h<=min(A,2*k);h++){
   if(h&&s<k)break;int T=h*k;vector<V>opts;int mn=0,mx=0;bool ok=true;
   for(int v:c){V o;for(int r=0;r<=min(h,v);r++)if(allowed(v-r,k))o.push_back(r);if(o.empty()){ok=false;break;}mn+=o.front();mx+=o.back();opts.push_back(o);}
   if(!ok||T<mn||T>mx)continue;
   vector<V>trace(s,V(T+1,-1));vector<bool>dp(T+1);dp[0]=true;
   for(int i=0;i<s;i++){vector<bool>nd(T+1);for(int r:opts[i])for(int t=0;t+r<=T;t++)if(dp[t]&&!nd[t+r]){nd[t+r]=true;trace[i][t+r]=r;}dp.swap(nd);}
   if(!dp[T])continue;
   V q(N(p));for(int i=0;i<h;i++)q[i]=k;
   for(int i=s-1,t=T;i>=0;i--){int r=trace[i][t];q[i+A]=c[i]-r;t-=r;}return q;
  }
 }while(next_permutation(idx.begin(),idx.end(),[&](int a,int b){return p[a]>p[b];}));
 return {};
}
long long tested=0,sinks=0,hard=0,fail=0;int K;
void test(V p){
 ++tested;auto q=sink(p,K);if(!q.empty()&&verify(p,q,K)){++sinks;return;}
 q=reverse_order(p,K);if(!q.empty()&&verify(p,q,K)){++hard;return;}
 ++fail;cerr<<"FAIL k="<<K<<" parts:";for(int a:p)cerr<<" "<<a;cerr<<endl;
}
void rec(V&p,int rem,int maxp){
 if(!rem){test(p);return;}
 for(int a=min(rem,maxp);a>=1;--a){p.push_back(a);rec(p,rem-a,a);p.pop_back();}
}
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):4,hi=argc>2?atoi(argv[2]):17;
 if(lo<4||hi>17||lo>hi)return 2;
 for(K=lo;K<=hi;K++){
  tested=sinks=hard=fail=0;int C=K*(K-1);
  for(int r=0;r<=(K<=8?2*K:9);r++)for(int B=1;B+r<=2*K+1;B++)for(int A=max(B,K*K-B-2*r);A<C;A++){V p={A,B};rec(p,r,B);}
  cout<<"k="<<K<<" cases="<<tested<<" sink="<<sinks<<" reversal="<<hard<<" fail="<<fail<<endl;
  if(fail)return 1;
 }
 return 0;
}
