#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <vector>
using namespace std;
using V=vector<int>;
void mix(V& a,mt19937_64& rng){for(int i=(int)a.size()-1;i>0;--i)swap(a[i],a[rng()%(i+1)]);}
struct Group {
 int p,d,r,a,n;V powa,iv;
 Group(int P,int D,int R):p(P),d(D),r(R),a(0),n(p*d){
  for(int x=2;x<p;++x){int y=x,c=1;while(y!=1){y=y*x%p;++c;}if(c==r){a=x;break;}}
  assert(a);powa.resize(d);powa[0]=1;for(int i=1;i<d;++i)powa[i]=powa[i-1]*a%p;assert(powa.back()*a%p==1);
  iv.resize(n);for(int x=0;x<n;++x){int i=x/p,u=x%p,j=(d-i)%d;iv[x]=j*p+(p-powa[j]*u%p)%p;}
 }
 int mul(int x,int y)const{return ((x/p+y/p)%d)*p+((x%p+powa[x/p]*(y%p))%p);}
 bool check(const V&A,const V&B)const{
  vector<bool>seen(n,false);
  for(int a:A)for(int b:B){int x=mul(a,b);if(seen[x])return false;seen[x]=true;}
  for(int b=0;b<n;++b){bool hit=false;for(int a:A)if(seen[mul(a,b)]){hit=true;break;}if(!hit)return false;}return true;
 }
 V diff(const V&A)const{vector<bool>seen(n,false);V D;for(int a:A)for(int b:A){int c=mul(iv[a],b);if(!seen[c]){seen[c]=true;D.push_back(c);}}return D;}
 V greedy(const V&D,mt19937_64& rng,int mode)const{
  vector<int>live(n),where(n);iota(live.begin(),live.end(),0);iota(where.begin(),where.end(),0);V B;
  int b=0;
  while(!live.empty()){
    B.push_back(b);
    for(int x:D){int y=mul(x,b),i=where[y];if(i<0)continue;int z=live.back();live[i]=z;where[z]=i;live.pop_back();where[y]=-1;}
    if(live.empty())break;
    if(mode==0)b=live[rng()%live.size()];
    else if(mode==1)b=*min_element(live.begin(),live.end());
    else if(mode==2)b=*max_element(live.begin(),live.end());
    else { // select from a row with minimal or maximal remaining availability
      V c(d);for(int x:live)++c[x/p];int j=-1;for(int i=0;i<d;++i)if(c[i]&&(j<0||(mode==3?c[i]<c[j]:c[i]>c[j])))j=i;
      b=-1;for(int x:live)if(x/p==j&&(b<0||(rng()&1)))b=x;
    }
  }
  return B;
 }
};
bool prime(int n){if(n<2)return false;for(int i=2;i*i<=n;++i)if(n%i==0)return false;return true;}
int satbound(int p){int z=3*p;for(int a=1;a<=p;++a)z=min(z,a+3*((p+a-1)/a)-2);return z;}
void printvec(const V&a){cout<<' ';for(size_t i=0;i<a.size();++i){if(i)cout<<',';cout<<a[i];}}
int main(){
 mt19937_64 rng(20261202);
 V D={6,8,9,10,14,15,21,25,35,49};for(int d=11;d<97;++d)if(prime(d))D.push_back(d);
 int total=0,maxtrials=0;
 for(int p=5;p<97;++p)if(prime(p))for(int d:D)for(int r=3;r<=gcd(d,p-1);++r)if(d%r==0&&(p-1)%r==0){
  Group g(p,d,r);
  for(int k=(p>=13?p/3+1:3);k<=min(p,satbound(p)-1);++k){
   bool ok=false;for(int trial=0;trial<10000&&!ok;++trial){
    V A;
    if(trial%12==11){V X(g.n);iota(X.begin(),X.end(),0);mix(X,rng);A.assign(X.begin(),X.begin()+k);}
    else {
      int s=max(1,k/2+((trial%7)-3));s=min(k-1,s);int t=k-s;
      V X(p),Y(p);iota(X.begin(),X.end(),0);iota(Y.begin(),Y.end(),0);
      if(trial%4==0){ // unshifted interval
      }else if(trial%4==1){int step=1+rng()%(p-1),step2=1+rng()%(p-1);for(int i=0;i<p;++i){X[i]=step*i%p;Y[i]=step2*i%p;}}
      else{mix(X,rng);mix(Y,rng);}
      A.insert(A.end(),X.begin(),X.begin()+s);for(int i=0;i<t;++i)A.push_back(Y[i]+p);
    }
    auto diff=g.diff(A);V lo,hi;for(int it=0;it<10;++it){auto b=g.greedy(diff,rng,it%5);if(lo.empty()||b.size()<lo.size())lo=b;if(b.size()>hi.size())hi=b;if(lo.size()<hi.size()){ok=true;break;}}
    if(ok){assert(g.check(A,lo)&&g.check(A,hi));sort(A.begin(),A.end());sort(lo.begin(),lo.end());sort(hi.begin(),hi.end());cout<<p<<' '<<d<<' '<<r<<' '<<k;printvec(A);printvec(lo);printvec(hi);cout<<'\n';++total;maxtrials=max(maxtrials,trial+1);}
   }
   if(!ok){cerr<<"FAILED "<<p<<' '<<d<<' '<<r<<' '<<k<<'\n';return 1;}
  }
 }
 assert(total==637);cerr<<"PASS "<<total<<" max trials "<<maxtrials<<'\n';
}
