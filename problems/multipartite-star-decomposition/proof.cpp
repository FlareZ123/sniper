#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <map>
#include <climits>
using namespace std;
using V=vector<int>;
int N(const V&p){return accumulate(p.begin(),p.end(),0);}
int sigma(const V&p){return p.size()<2?0:2*N(p)-p[0]-p[1];}
V cut(V p,int i,int z){p[i]-=z;if(!p[i])p.erase(p.begin()+i);sort(p.rbegin(),p.rend());return p;}
bool minimal(const V&p,int k){
 int n=N(p),C=k*(k-1),s=sigma(p);if(s<k*k)return false;
 for(int i=0;i<(int)p.size();i++){
  if(i&&p[i]==p[i-1])continue;
  for(int z:{k,k+1})if(p[i]>=z&&sigma(cut(p,i,z))>=k*k)return false;
  if(n-p[i]>=C&&sigma(cut(p,i,p[i]))>=k*k)return false;
 }return true;
}
bool allowed(int d,int k){return d>=0&&d/k>=d%k;}
bool feasible(const V&p,const V&q,int k){
 int n=N(p);if((int)q.size()!=n)return false;int E=0,off=0,tot=0;
 for(int a:p){for(int j=0;j<a;j++){int x=q[off++];if(!allowed(x,k)||x>n-a)return false;tot+=x;}E+=a*(n-a);}
 if(2*tot!=E)return false;
 V dp(n+1,INT_MAX/4);dp[0]=0;off=0;int done=0;
 for(int a:p){V w(q.begin()+off,q.begin()+off+a);sort(w.begin(),w.end());V f(a+1);for(int i=1;i<=a;i++)f[i]=f[i-1]+2*w[i-1];for(int i=0;i<=a;i++)f[i]+=i*i;
  V nd(n+1,INT_MAX/4);for(int t=0;t<=done;t++)for(int i=0;i<=a;i++)nd[t+i]=min(nd[t+i],dp[t]+f[i]);dp.swap(nd);off+=a;done+=a;
 }for(int t=0;t<=n;t++)if(dp[t]<t*t)return false;return true;
}
V targets(const V&p,int k,bool restricted,bool sink){
 int n=N(p),L=sink?p[0]:0,s=n-L,E=0;
 vector<V> opts;V d;
 for(int j=sink?1:0;j<(int)p.size();j++){
  int a=p[j],deg=s-a;E+=a*deg;
  for(int i=0;i<a;i++){
   d.push_back(deg);V o;
   for(int q=0;q<=deg;q++)if(allowed(q+L,k)&&(!restricted||abs(2*q-deg)<=2*k+2||deg<k))o.push_back(q);
   if(o.empty())return {};
   opts.push_back(o);
  }
 }E/=2;
 V mn(s+1),mx(s+1);for(int i=s-1;i>=0;i--){mn[i]=mn[i+1]+opts[i].front();mx[i]=mx[i+1]+opts[i].back();}
 if(E<mn[0]||E>mx[0])return {};
 V dp(E+1,INT_MAX/4);dp[0]=0;vector<V> trace(s,V(E+1,-1));int lo=0,hi=0;
 for(int i=0;i<s;i++){
  int nl=max(lo+opts[i].front(),E-mx[i+1]),nh=min(hi+opts[i].back(),E-mn[i+1]);V nd(E+1,INT_MAX/4);
  for(int q:opts[i]){int cost=(2*q-d[i])*(2*q-d[i]);for(int t=max(lo,nl-q);t<=min(hi,nh-q);t++)if(dp[t]+cost<nd[t+q]){nd[t+q]=dp[t]+cost;trace[i][t+q]=q;}}
  dp.swap(nd);lo=nl;hi=nh;
 }if(dp[E]>=INT_MAX/4)return {};
 V q(n);int t=E;for(int i=s-1;i>=0;i--){int x=trace[i][t];assert(x>=0);q[i+L]=x+L;t-=x;}assert(t==0);return q;
}
V rounded(const V&p,int k){
 int n=N(p),E=0;V lo,hi;
 for(int a:p){int d=n-a,low=-1,high=-1;E+=a*d;
  for(int q=0;q<d;q++)if(allowed(q,k)&&allowed(q+1,k)){
   if(2*q<=d)low=q;
   if(2*q>=d&&high<0)high=q;
  }
  if(low<0||high<0)return {};
  for(int i=0;i<a;i++){lo.push_back(low);hi.push_back(high);}
 } E/=2;V q=lo;int t=N(q);if(t>E)return {};
 for(int i=0;i<n;i++){int delta=hi[i]-lo[i];if(t+delta<=E){q[i]=hi[i];t+=delta;}}
 if(E-t>n)return {};
 for(int i=0;t<E&&i<n;i++,t++)q[i]++;
 if(t!=E)return {};
 return q;
}
long long ncases=0,hard=0,fail=0;map<int,long long> hist;
void test(const V&p,int k){if(!minimal(p,k))return;ncases++;hist[N(p)]++;
 V q;
 if(k>=8){q=rounded(p,k);if(feasible(p,q,k))return;}
 q=targets(p,k,true,false);if(feasible(p,q,k))return;
 q=targets(p,k,false,false);if(feasible(p,q,k))return;
 hard++;q=targets(p,k,false,true);if(feasible(p,q,k))return;
 fail++;cout<<"FAIL "<<k<<" :";for(int a:p)cout<<' '<<a;cout<<endl;
}
void gen(int rem,int maxpart,int minpart,V&p,int k){if(!rem){test(p,k);return;}for(int a=min(rem,maxpart);a>=minpart;a--){p.push_back(a);gen(rem-a,a,minpart,p,k);p.pop_back();}}
void generate(int n,int k){
 int C=k*(k-1);
 for(int a=1;a<=min(C-1,n-1);a++)for(int b=1;b<=min(a,n-a);b++){
  int s=2*n-a-b;
  if(s<k*k||(a>=k&&s>=k*k+2*k))continue;
  int l=max(1,min(n-C,(s-k*k)/2)+1);
  if(b<l)continue;
  V p={a,b};gen(n-a-b,b,l,p,k);
 }
}
int main(int argc,char**argv){int a=argc>1?atoi(argv[1]):4,b=argc>2?atoi(argv[2]):a;for(int k=a;k<=b;k++){
 ncases=hard=fail=0;hist.clear();int C=k*(k-1),B=C+(k*k+1)/2+k-2;
 for(int n=2;n<=B;n++)generate(n,k);
 cout<<"k="<<k<<" B="<<B<<" cases="<<ncases<<" hard="<<hard<<" failed="<<fail<<endl;
 for(auto [n,c]:hist)cout<<n<<':'<<c<<' ';cout<<endl;if(fail)return 1;
 }}
