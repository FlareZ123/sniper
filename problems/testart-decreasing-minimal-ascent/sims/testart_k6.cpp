#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using V=vector<int>;
struct Profile {V t,o,g;int E;};
long long nodes=0,pruned=0,surv=0;int k=6;bool stop=false;
// In compressed prefix rank order, a singleton may be a tail rank. Never delete it.
V w,c,ascs,lowprev,highprev;int d,special=-1;
bool lds_ok(){int a[7],n=0;for(int x:w){int j=lower_bound(a,a+n,-x)-a;if(j==n){a[n++]=-x;if(n==k)return false;}else a[j]=-x;}return true;}
bool intervals(int prev,int next,int a){
 if(c[prev]!=0||prev==special)return true;
 int l=prev,r=prev;while(l>0&&c[l-1]==0&&l-1!=special)l--;while(r+1<d&&c[r+1]==0&&r+1!=special)r++;
 // Only intervals containing the previously appended value, excluding next.
 for(int lo=l;lo<=prev;lo++)for(int hi=prev;hi<=r;hi++)if(next<lo||next>hi){
   int b=0,z=-1;for(int x:w)if(x<lo||x>hi){if(z>=0&&z<x)b++;z=x;}
   if(a-b<=hi-lo+1){pruned++;return false;}
 }
 return true;
}
bool delete_mask(uint64_t mask,const V&cap,int A){
 int a=0,prev=-1;for(int x:w){if(x==d)break;if(mask>>x&1)continue;if(prev>=0&&prev<x)a++;if(a<cap[x]-__builtin_popcountll(mask&((1ULL<<x)-1)))return false;prev=x;}
 return prev>=0&&a>=A-__builtin_popcountll(mask);
}
bool globally_minimal_possible(int A){
 V cap(d);for(int x=0;x<d;x++)cap[x]=x+k-1-(special>=0);int a=0,prev=-1;
 for(int x:w){if(x==d)break;if(prev>=0&&prev<x)a++;cap[x]=min(cap[x],a);prev=x;}
 for(int x=d-2;x>=0;x--)cap[x]=min(cap[x],cap[x+1]-1);
 uint64_t full=((1ULL<<d)-1)&~(special>=0?1ULL<<special:0ULL);
 for(int i=0;i<d;i++)if(full>>i&1)for(int j=i+1;j<d;j++)if(full>>j&1){uint64_t m=(1ULL<<i)|(1ULL<<j);if(delete_mask(m,cap,A))return false;}
 for(int i=0;i<d;i++)if(full>>i&1)for(int j=i+1;j<d;j++)if(full>>j&1)for(int h=j+1;h<d;h++)if(full>>h&1){uint64_t m=(1ULL<<i)|(1ULL<<j)|(1ULL<<h);if(delete_mask(m,cap,A))return false;}
 for(int i=0;i<d;i++)if(full>>i&1)for(int j=i+1;j<d;j++)if(full>>j&1)for(int h=j+1;h<d;h++)if(full>>h&1)for(int g=h+1;g<d;g++)if(full>>g&1){uint64_t m=(1ULL<<i)|(1ULL<<j)|(1ULL<<h)|(1ULL<<g);if(delete_mask(m,cap,A))return false;}
 return true;
}
void printword(){for(int x:w)cout<<x<<' ';cout<<"\n";}
void dfs(int i){
 nodes++;if(stop)return;
 if(i==(int)ascs.size()){
  assert(count(c.begin(),c.end(),0)==d);
  int prev=w.back();w.push_back(d);if(intervals(prev,d,ascs.back()+1)&&globally_minimal_possible(ascs.back())){
    surv++;cout<<"SURVIVOR d="<<d<<" special="<<special<<" : ";printword();cout.flush();stop=true;
  }w.pop_back();return;
 }
 int lo=0,hi=min(d-1,ascs[i]);
 if(i){if(ascs[i]>ascs[i-1])lo=w.back()+1;else hi=min(hi,w.back()-1);}
 if(lowprev[i]>=0)hi=min(hi,w[lowprev[i]]);
 if(highprev[i]>=0)hi=min(hi,w[highprev[i]]);
 for(int x=lo;x<=hi;x++)if(c[x]>0){
   int prev=i?w.back():-1;c[x]--;w.push_back(x);
   if((!i||intervals(prev,x,ascs[i]))&&lds_ok())dfs(i+1);
   w.pop_back();c[x]++;if(stop)return;
 }
}
void solve(const Profile&P){
 ascs.clear();lowprev.clear();highprev.clear();
 int A=0;auto add=[&](bool up,int lp,int hp){if(!ascs.empty()&&up)A++;ascs.push_back(A);lowprev.push_back(lp);highprev.push_back(hp);};
 int B=P.t.size();
 for(int j=0;j<B;j++){
  for(int z=0;z<P.g[j];z++)add(true,-1,-1);
  bool ov=j&&P.o[j-1];int oldl=-1,oldh=-1;
  if(ov){oldl=ascs.size()-1;}else{oldl=ascs.size();add(true,-1,-1);}
  oldh=ascs.size();add(true,-1,-1);
  for(int h=1;h<P.t[j];h++){
    int nl=ascs.size();add(false,oldl,-1);oldl=nl;
    int nh=ascs.size();add(true,-1,oldh);oldh=nh;
  }
 }
 for(int z=0;z<P.g[B];z++)add(true,-1,-1);
 int p=ascs.size(),D=(p-P.E)/2;assert(2*D+P.E==p);assert(ascs.back()+2-k==D);
 if(P.E==0){d=D;c.assign(d,2);special=-1;dfs(0);}
 else if(P.E==1){d=D;special=-1;for(int a=0;a<d&&!stop;a++){c.assign(d,2);c[a]=3;dfs(0);}d=D+1;for(int a=0;a<d&&!stop;a++){special=a;c.assign(d,2);c[a]=1;dfs(0);}}
 else assert(false);
}
int main(){int profiles=0;for(int B=1;B<=2*k-3&&!stop;B++)for(int mask=0;mask<(1<<(B-1))&&!stop;mask++){
 V o(B-1);for(int i=0;i<B-1;i++)o[i]=(mask>>i)&1;int O=__builtin_popcount(mask),Smax=2*(k-1)-2*B+O;if(Smax<0)continue;
 for(int S=0;S<=Smax&&!stop;S++){
  V t(B);auto rec=[&](auto&&self,int j,int T)->void{if(stop)return;if(j<0){if(2*T-O+S+k<=k*k+2*k-2)return;int E=Smax-S;assert(E<=1);V g(B+1);auto gaps=[&](auto&&gself,int i,int left)->void{if(stop)return;if(i==B){g[i]=left;int ss=S;for(int h=0;h<B;h++){ss-=g[h];int Q=0;for(int z=h;z<B-1;z++)Q+=o[z];if(2*t[h]+(h<B-1?o[h]*(t[h+1]-1):0)>2*(k+h+1-B)+Q-ss)return;}profiles++;cerr<<"profile "<<profiles<<" B="<<B<<" E="<<E<<" n="<<2*T-O+S+k<<" nodes="<<nodes<<" pruned="<<pruned<<" t=";for(int x:t)cerr<<x<<",";cerr<<" gaps=";for(int x:g)cerr<<x<<",";cerr<<" o=";for(int x:o)cerr<<x;cerr<<"\n";solve({t,o,g,E});return;}
   int cap=i>0&&o[i-1]?0:left;for(int z=0;z<=cap;z++){g[i]=z;gself(gself,i+1,left-z);}};gaps(gaps,0,S);return;}
   int Q=0;for(int z=j;z<B-1;z++)Q+=o[z];int rhs=2*(k+j+1-B)+Q;for(int a=2;a<=k;a++)if(2*a+(j<B-1?o[j]*(t[j+1]-1):0)<=rhs){t[j]=a;self(self,j-1,T+a);}};rec(rec,B-1,0);
 }
 }cerr<<"FINAL profiles="<<profiles<<" nodes="<<nodes<<" pruned="<<pruned<<" survivors="<<surv<<"\n";}
