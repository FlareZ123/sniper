#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std;
using ll=long long;
bool ok(int q,int k){return q>=0 && q%k<=q/k;}
int down(int q,int k){int d=0;while(!ok(q-d,k))++d;return d;}
int up(int q,int k){int d=0;while(!ok(q+d,k))++d;return d;}
// All d_i lie in [l,h] according to a balanced orientation of B.
bool shift(int a,int r,int k,const vector<int>& P){
 if(!ok(r,k))return false;
 int mn=(r-P.front())/2,mx=(r-P.back()+1)/2;
 for(int x=0;x<=a;++x){bool good=true;for(int d=mn;d<=mx;++d)if(!ok(a-x+d,k)){good=false;break;}if(good)return true;}
 return false;
}
bool matrix_test(int a,int r,int k,const vector<int>& P,int mode){
 if(r<k+1 || a<k-1)return false;
 for(int m=a;m>=k-1;--m){
  int lo=0,hi=0,pref=0;bool good=true;
  for(int p:P){
   int l=(r-p)/2,h=(r-p+1)/2;
   if(mode==1)l=h=pref; // whole-part order, largest first
   if(mode==2)l=h=r-pref-p; // reverse whole-part order
   pref+=p;
   int x=max(down(a+l,k),down(a+h,k));
   int y=max(up(a+l-m,k),up(a+h-m,k));
   if(x>m||y>m){good=false;break;}
   lo+=p*x;hi+=p*(m-y);
  }
  if(good&&lo<=(k+1)*m&&hi>=k*m)return true;
 }
 return false;
}
struct Node{int p,i,d,s;};
bool hakimi(const vector<Node>& V,int k,ll E){
 ll sum=0;vector<vector<int>> parts;
 for(auto x:V){if(!ok(x.s,k)||x.s>x.d)return false;sum+=x.s;if((int)parts.size()<=x.p)parts.resize(x.p+1);parts[x.p].push_back(x.s);}
 if(sum!=E)return false;
 vector<int> inc;for(auto& part:parts){sort(part.begin(),part.end());for(int j=0;j<(int)part.size();j++)inc.push_back(2*part[j]+2*j+1);}
 sort(inc.begin(),inc.end());ll t=0;for(int j=0;j<(int)inc.size();j++){t+=inc[j];if(t<(ll)(j+1)*(j+1))return false;}
 return true;
}
bool scores(int a,int r,int k,const vector<int>& P,int mode){
 vector<int> Q{a};Q.insert(Q.end(),P.begin(),P.end());int n=a+r;
 ll E=(ll)n*n;for(int p:Q)E-=(ll)p*p;E/=2;
 vector<Node> V;ll base=0;for(int j=0;j<(int)Q.size();j++)for(int i=0;i<Q[j];i++){int d=n-Q[j],s=k*(d/(2*k));V.push_back({j,i,d,s});base+=s;}
 int q=(E-base)/k,res=(E-base)%k;
 vector<int> order(n);iota(order.begin(),order.end(),0);
 auto key=[&](int t){auto x=V[t];int rem=x.d%(2*k);int tie=0;
  if(mode%4==0)tie=x.i*100+x.p;
  if(mode%4==1)tie=x.p*100+x.i;
  if(mode%4==2)tie=x.i*100-x.p;
  if(mode%4==3)tie=-x.p*100+x.i;
  return tuple<int,int,int>(mode/4==0?-rem:mode/4==1?-x.d:mode/4==2?rem:-(x.d-2*x.s),tie,t);
 };
 sort(order.begin(),order.end(),[&](int x,int y){return key(x)<key(y);});
 for(int v:order){if(q==0)break;if(V[v].s+k<=V[v].d){V[v].s+=k;--q;}}
 if(q)return false;
 sort(order.begin(),order.end(),[&](int x,int y){auto X=V[x],Y=V[y];return tuple<int,int,int>(2*X.s-X.d,X.i,X.p)<tuple<int,int,int>(2*Y.s-Y.d,Y.i,Y.p);});
 for(int v:order){if(!res)break;if(V[v].s>=k&&V[v].s+1<=V[v].d&&ok(V[v].s+1,k)){V[v].s++;--res;}}
 if(res)return false;
 return hakimi(V,k,E);
}
ll cnt[10];vector<int> P;int K,A,R;
void leaf(){
 cnt[0]++;
 if(shift(A,R,K,P)){cnt[1]++;return;}
 if(matrix_test(A,R,K,P,0)){cnt[2]++;return;}
 if(matrix_test(A,R,K,P,1)||matrix_test(A,R,K,P,2)){cnt[3]++;return;}
 for(int mode=0;mode<16;mode++)if(scores(A,R,K,P,mode)){cnt[4]++;return;}
 cnt[5]++;cout<<K<<" "<<A;for(int p:P)cout<<" "<<p;cout<<"\n";
}
void rec(int r,int maxp){if(!r){leaf();return;}for(int p=min(r,maxp);p>=1;--p){P.push_back(p);rec(r-p,p);P.pop_back();}}
int main(int argc,char**argv){
 int k0=argc>1?atoi(argv[1]):4,k1=argc>2?atoi(argv[2]):11;
 bool all=true;
 if(k0<3 || k1>11 || k0>k1)return 2;
 for(K=k0;K<=k1;K++){fill(begin(cnt),end(cnt),0);for(R=K;R<=4*K+1;R++)for(A=1;A<K*(K-1);A++){int b=min({A,R,A+2*R-K*K});if(b<=0)continue;
  if(R>=K+1&&A>=K-1&&(ll)R*(K-1)<=(ll)(K+1)*A&&(ll)R*(A-(K-1))>=(ll)K*A){cnt[6]++;continue;} // one scalar (A,R) regime covers all partitions
  if(R==K&&A>=K*(K-2)) {cnt[7]++;continue;}
  if(R==K+1&&K>=6&&A>=K*(K-3)){cnt[7]++;continue;}
  rec(R,b);
 }
 cerr<<"k="<<K<<" partition tests="<<cnt[0]<<" shift="<<cnt[1]<<" matrix-balanced="<<cnt[2]<<" matrix-parts="<<cnt[3]<<" scores="<<cnt[4]<<" fail="<<cnt[5]<<" coarse matrix profiles="<<cnt[6]<<" uniform shift profiles="<<cnt[7]<<"\n";
 all=all && cnt[5]==0 && cnt[0]==cnt[1]+cnt[2]+cnt[3]+cnt[4]+cnt[5];
 }
 return all?0:1;
}
