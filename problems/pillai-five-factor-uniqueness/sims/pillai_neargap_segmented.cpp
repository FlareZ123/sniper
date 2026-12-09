#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std; using U=__uint128_t; using V=uint64_t;
U N,AMax,DMax;vector<unsigned>P;vector<bool>isp;int k;vector<unsigned>ps;
string str(U x){if(!x)return"0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
U parse(string s){U x=0;for(char c:s)x=x*10+(c-'0');return x;}
U powi(U q,int r){U a=1;while(r--)a*=q;return a;}
U gcd128(U a,U b){if(a<=UINT64_MAX&&b<=UINT64_MAX)return std::gcd(V(a),V(b));while(b){U t=a%b;a=b;b=t;}return a;}
V root(U n,int r){V q=(V)powl((long double)n,1.L/r);while(powi(q+1,r)<=n)++q;while(powi(q,r)>n)--q;return q;}
bool compat(U A,U B,unsigned q){return B%q&&gcd128(A,2*U(q)-1)==1;}
array<V,25>states;V tasks;
void dfs(U A,U B,int r,size_t lo){
 states[r]++;
 if(lo>=P.size())return;
 V cap=root(AMax/A,r-2);
 if(P[lo]>cap)return;
 U Q=1,R=1;int got=0;size_t first=P.size();
 for(size_t i=lo;i<P.size()&&got<r;i++){
  unsigned q=P[i];if(!compat(A,B,q))continue;
  if(first==P.size())first=i;
  if(got<r-2&&Q>AMax/A/q)return;
  Q*=q;R*=2*U(q)-1;got++;
 }
 assert(got==r);
 V step=ps.empty()||ps[0]==2?2:8,res=step==2?0:2;
 U L=B*R/(A*Q)+1;L+=(res+step-L%step)%step;
 U H=(B*(U(1)<<r)-1)/A;H-=(H+step-res)%step;
 if(L>H)return;
 V m=P[first];
 auto ok=[&](V q,U c){return B*powi(2*U(q)-1,r)<c*A*powi(q,r);};
 auto top=[&](V low,V high,U c){if(low>high||!ok(low,c))return V(0);if(ok(high,c))return high;while(low+1<high){V mid=(low+high)/2;if(ok(mid,c))low=mid;else high=mid;}return low;};
 if(r==3){
  for(U c=L;c<=H;c+=step){
   if(gcd128(c,B)!=1)continue;
   if(c%3==0&&ps[0]!=3)continue;
   U D0=8*B-c*A;
   V low=max<U>(m,4*B/D0+1),high=min<U>(cap,(4*B+DMax)/D0);
   high=top(low,high,c);if(!high)continue;
   auto take=[&](unsigned q){if(!compat(A,B,q)||gcd128(c,2*U(q)-1)!=1)return;
    U A1=A*q,B1=B*(2*U(q)-1),D=4*B1-c*A1;
    assert(A1<=AMax&&D>0&&D<=DMax&&D==D0*q-4*B);
    U minX=max<U>(q+1,2*B1/D+1);
    if(minX>(N/A1)/minX)return;
    U K=4*B1*B1-D*(B1+1);assert(K>0);
    cout<<"TASK "<<k<<" "<<str(A1)<<" "<<str(B1)<<" "<<str(c)<<" "<<str(D)<<" "<<str(K);for(auto p:ps)cout<<" "<<p;cout<<" "<<q<<"\n";tasks++;
   };
   if(low<isp.size()){auto a=lower_bound(P.begin()+first,P.end(),low),b=upper_bound(a,P.end(),min<V>(high,isp.size()-1));for(;a!=b;++a)take(*a);}
   low=max<V>(low,isp.size());
   if(low<=high){assert(high<=UINT32_MAX&&U(P.back())*P.back()>=high);
    for(V a=low;a<=high;){V b=min<V>(high,a+999999);vector<bool>s(b-a+1,true);for(V p:P){if(p*p>b)break;V z=max(p*p,((a+p-1)/p)*p);for(V j=z;j<=b;j+=p)s[j-a]=false;}for(V j=a;j<=b;j++)if(s[j-a])take((unsigned)j);a=b+1;}
   }
  }
  return;
 }
 U D=(U(1)<<r)*B-H*A;
 cap=min<U>(cap,(r*(U(1)<<(r-1))*B-1)/D);
 cap=top(m,cap,H);if(!cap)return;
 assert(cap<isp.size());
 for(size_t i=first;i<P.size()&&P[i]<=cap;i++){
  unsigned q=P[i];if(!compat(A,B,q))continue;
  ps.push_back(q);dfs(A*q,B*(2*U(q)-1),r-1,i+1);ps.pop_back();
 }
}
int main(int argc,char**argv){N=parse(argv[1]);DMax=parse(argv[2]);int lo=atoi(argv[3]),hi=atoi(argv[4]);unsigned small[]={2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67};U maxA=0;vector<U>bounds;for(int j=lo;j<=hi;j++){U a=1,b=1;for(int i=0;i<j;i++){a*=small[i];b*=2*U(small[i])-1;}U c=b/a+1;c+=c%2;U z=root(4*DMax*DMax*N/(c*c),3);bounds.push_back(z);maxA=max(maxA,z);}V cap=max(root(maxA/30,2),root(maxA/770,2))+10000;cerr<<"sieve "<<cap<<endl;assert(cap<100000000);isp.assign(cap+1,true);isp[0]=isp[1]=false;for(V i=2;i<=cap/i;i++)if(isp[i])for(V j=i*i;j<=cap;j+=i)isp[j]=false;for(unsigned i=2;i<=cap;i++)if(isp[i])P.push_back(i);for(k=lo;k<=hi;k++){AMax=bounds[k-lo];states={};tasks=0;dfs(1,1,k,0);cerr<<"k="<<k<<" Amax="<<str(AMax)<<" states=";for(int r=k;r>=3;r--)cerr<<states[r]<<",";cerr<<" tasks="<<tasks<<endl;}}
