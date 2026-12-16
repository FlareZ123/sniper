// Relax compressed pure states to unordered gap<=2 cluster adjacency profiles.
// This pays entire parameter cells by an upper bound, not a history census.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=__uint128_t;
U F[41],C[41][41];string show(U a){if(!a)return "0";string s;while(a){s.push_back('0'+a%10);a/=10;}reverse(s.begin(),s.end());return s;}
int t,e,b,K,L,Amin,Amax;U target,maxv=0;uint64_t profiles=0,fail=0;vector<int> chosen,witness;
struct Profile {int len,A;vector<int>x,y,R;};vector<Profile> ps;
U bal(int u,int q){int a=u/q,r=u%q;U x=1;for(int i=0;i<q-r;i++)x*=F[a];for(int i=0;i<r;i++)x*=F[a+1];return x;}
U capped(int L,int cap,int r){if(!L)return r==0;if(cap<=0)return 0;r=max(r,(L+cap-1)/cap);if(r>L)return 0;if(cap==1)return 1;int a=(L-r)/(cap-1),s=(L-r)%(cap-1);U x=F[s+1];for(int i=0;i<a;i++)x*=F[cap];return x;}
void audit(){
 profiles++;U base=0;vector<U>extra(K,0);vector<int>bs(K,0);
 // The first pass allows every rank 1/2 consistent with adjacent positivity.
 // It uses the smaller k! for all suffixes, then adds a correction for each
 // possible terminal cluster. This maximizes over physical cluster order.
 auto go=[&](auto&&self,int i,int left,int x,int y,int R,int q,U den)->void{
  if(i<K){auto&p=ps[chosen[i]];for(int s=0;s<=min(p.len,left);s++){bs[i]=s;self(self,i+1,left-s,x+p.x[s],y+p.y[s],R+p.R[s],q+(s>0),den*F[s]);}return;}if(left||x+y>L||L>x+b||q==0)return;
  int u=b+x-L,o=t-L;if(u<0||u>=o||u>b-y)return;
  int capOdd=min(o-u,t/2)+b-u;
  U w=F[o]*capped(L,capOdd,e-2)*C[b-y][u]/bal(u,q);
  U even=(F[b]*F[t-b]/den)>>R;
  U small=min({w,even,F[t-e+1]}),large=min({w,even,F[t-e+2]});
  base+=small;for(int i=0;i<K;i++)if(bs[i])extra[i]+=large-small;
 };
 go(go,0,b,0,0,0,0,1);
 U bound=base+*max_element(extra.begin(),extra.end());
 if(bound>maxv){maxv=bound;witness=chosen;}
 if(bound>target){if(fail++<3){cerr<<"FAIL "<<show(bound)<<" target "<<show(target)<<" profiles";for(int i:chosen){auto&p=ps[i];cerr<<" ["<<p.len<<","<<p.A<<";";for(auto x:p.x)cerr<<x<<",";cerr<<";";for(auto y:p.y)cerr<<y<<",";cerr<<";";for(auto R:p.R)cerr<<R<<",";cerr<<"]";}cerr<<"\n";}}
}
void gen(int i,int rem,int adj,int minid){
 if(i==K){if(rem==0&&adj>=Amin&&adj<=Amax)audit();return;}
 int slots=K-i;
 if(rem<slots||adj>Amax||adj+rem-slots<Amin)return;
 for(int j=minid;j<(int)ps.size();j++){
  auto&p=ps[j];if(p.len*slots>rem)break;if(adj+p.A>Amax)continue;
  if(adj+p.A+rem-p.len-(slots-1)<Amin)continue;
  chosen.push_back(j);gen(i+1,rem-p.len,adj+p.A,j);chosen.pop_back();
 }
}
int main(int argc,char**argv){if(argc!=6)return 2;t=atoi(argv[1]);e=atoi(argv[2]);b=atoi(argv[3]);K=atoi(argv[4]);L=atoi(argv[5]);assert(t<=25&&t-K+1<=24&&b>0&&b<t&&b<=7&&K>0&&e>=4&&L<t);Amin=e+K-2;Amax=min(t-K,L+min(K,b));F[0]=1;for(int i=1;i<=t;i++)F[i]=F[i-1]*i;for(int i=0;i<=t;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 for(int m=1;m<=t-K+1;m++){
  set<vector<int>> seen;
  for(uint32_t mask=0;mask<(1U<<(m-1));mask++){
   int A=__builtin_popcount(mask);if(A>Amax)continue;
   Profile p{m,A,{},{},{}};vector<int>key={A};
   for(int s=0;s<=min(b,m);s++){
    int x=0,y=0,R=0,run=0;
    for(int j=0;j<m-s;j++)if(j==0||!(mask>>(j-1)&1)){R+=run/2;run=1;}else{run++;x++;}
    R+=run/2;for(int j=m-s+1;j<m;j++)y+=mask>>(j-1)&1;
    p.x.push_back(x);p.y.push_back(y);p.R.push_back(R);key.insert(key.end(),{x,y,R});
   }
   if(seen.insert(key).second)ps.push_back(move(p));
  }
 }
 target=F[t-e/2];gen(0,t,0,0);cout<<"t="<<t<<" e="<<e<<" b="<<b<<" K="<<K<<" L="<<L<<" types="<<ps.size()<<" profiles="<<profiles<<" max="<<show(maxv)<<" target="<<show(target)<<" failures="<<fail<<"\n";return fail!=0;}
