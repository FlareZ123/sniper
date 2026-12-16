#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using V=vector<int>;

// A source's delay is charged on departure; target delay is not charged.
static pair<int,int> ball(const V&w,int i,int r){
 int l=i,h=i,c=0;
 while(l>0 && c+w[l]<=r){c+=w[l];--l;}
 c=0;while(h+1<(int)w.size()&&c+w[h]<=r){c+=w[h];++h;}
 return {l,h};
}
static bool check(const V&w,int B, const V& centers,const V& radii){
 vector<bool> got(w.size());
 for(size_t j=0;j<centers.size();++j){
  auto [l,h]=ball(w,centers[j],radii[j]);
  for(int i=l;i<=h;++i) got[i]=true;
 }
 return count(got.begin(),got.end(),false)<=B-(int)centers.size();
}
static bool constructive(const V&w,int B){
 int n=w.size(),d=n-B;
 if(d<=0) return true;
 if(d==1){
  for(int i=0;i<n;++i)if(w[i]<B)return check(w,B,{i},{B-1});
  return false;
 }
 int t=(d+1)/2;
 int start=d%2?0:1; // at most one endpoint for odd savings
 for(int residue=0;residue<3;++residue){
  V v;
  for(int i=start+residue;i<n-1;i+=3)v.push_back(i);
  if((int)v.size()<t)continue;
  sort(v.begin(),v.end(),[&](int i,int j){return w[i]<w[j];});
  v.resize(t);V r(t); bool ok=true;
  for(int i=0;i<t;++i){r[i]=B-t+i;if(w[v[i]]>r[i])ok=false;}
  if(ok){assert(check(w,B,v,r));return true;}
 }
 return false;
}
// Independent exact subset DP. For every current prefix, try all balls
// containing the next uncovered vertex; no residue-class restriction.
static bool exact(const V&w,int B){
 int n=w.size(); if(n<=B)return true; assert(B<20);
 vector<V> step(B,V(n+1,n));
 for(int r=0;r<B;++r){
  for(int p=0;p<n;++p){int far=p;
   for(int i=0;i<n;++i){auto [l,h]=ball(w,i,r);if(l<=p&&p<=h)far=max(far,h);}
   step[r][p]=far+1;
  }
 }
 V dp(1<<B,-1);dp[0]=0;
 for(int mask=0;mask<(1<<B);++mask){
  if(dp[mask]==n)return true;
  if(dp[mask]<0)continue;
  for(int r=0;r<B;++r)if(!(mask>>r&1))dp[mask|1<<r]=max(dp[mask|1<<r],step[r][dp[mask]]);
 }
 return false;
}
static uint64_t checked=0, dpchecked=0;
static void enumerate(V&w,int B,int L,int n,int left){
 if((int)w.size()==n){
  ++checked; bool a=constructive(w,B);
  if(B==2){ // boundary exception: two residue classes have no interior center
   assert(exact(w,B)); ++dpchecked;
  }else if(!a){cerr<<"constructive failure B="<<B<<" L="<<L<<" n="<<n<<"\n";for(int x:w)cerr<<x<<' ';cerr<<'\n';abort();}
  if(checked%127==0 && B<=8){assert(exact(w,B));++dpchecked;}
  return;
 }
 int rem=n-(int)w.size()-1;
 for(int v=L;v<=B&&v+rem*L<=left;++v){w.push_back(v);enumerate(w,B,L,n,left-v);w.pop_back();}
}
int main(){
 V w;
 for(int B=2;B<=8;++B){
  auto old=checked;
  for(int L=(B+1)/2;L<=B;++L){
   int U=min(B*(B+1),L*(3*B-2*L+1))-1;
   for(int n=B+1;n*L<=U;++n)enumerate(w,B,L,n,U);
   V w1(B+1,B),w2(3*B-2*L+1,L);
   assert(!exact(w1,B));assert(!exact(w2,B));
  }
  cout<<"high B="<<B<<" exhaustive capped words: "<<checked-old<<'\n';
 }
 for(int B=6;B<=7;++B){
  auto old=checked;
  for(int L=(B+2)/3;2*L<B;++L){
   int U=B*B+L-1;
   for(int n=B+1;n<=2*B+1&&n*L<=U;++n)enumerate(w,B,L,n,U);
  }
  cout<<"medium B="<<B<<" exhaustive capped words: "<<checked-old<<'\n';
 }
 mt19937 rng(20261206);uint64_t randomchecked=0,terminalchecked=0;
 for(int B=9;B<=400;++B){
  for(int rep=0;rep<300;++rep){
   int L=(B+2)/3+(rng()%(B-(B+2)/3+1));
   bool high=2*L>=B;
   int U=high?min(B*(B+1),L*(3*B-2*L+1))-1:B*B+L-1;
   int maxn=U/L;if(!high)maxn=min(maxn,2*B+1);
   if(maxn<=B)continue;
   int n=B+1+rng()%(maxn-B);w.assign(n,L);int rem=U-n*L;
   for(int i=0;i<2*n&&rem>0;++i){int j=rng()%n;int x=rng()%(min(rem,B-L)+1);w[j]+=x;rem-=x;}
   assert(constructive(w,B));++randomchecked;
   if(high){
    int m=(B*B-1)/L+1;if(m<=B)continue;
    n=B+1+rng()%(m-B);w.assign(n,L);w.back()=B;rem=B*B-1-(n-1)*L;
    for(int i=0;i<2*n&&rem>0;++i){int j=rng()%(n-1);int x=rng()%(min(rem,B-L)+1);w[j]+=x;rem-=x;}
    assert(constructive(w,B));++terminalchecked;
   }
  }
 }
 cout<<"TOTAL exhaustive="<<checked<<" independent exact DP="<<dpchecked<<" random constructive="<<randomchecked<<" high-terminal random="<<terminalchecked<<'\n';
}
