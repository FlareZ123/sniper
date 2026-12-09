#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
ll floor_div(ll a,ll b){assert(b>0);ll q=a/b,r=a%b;return q-(r<0);}
ll ceil_div(ll a,ll b){return -floor_div(-a,b);}
ll invmod(ll a,ll m){if(m==1)return 0;ll r=a,s=m,x=1,y=0;while(s){ll q=r/s,t=r-q*s;r=s;s=t;t=x-q*y;x=y;y=t;}assert(r==1);return (x%m+m)%m;}
struct PairTest{
 int u,v,m,p,g,U,V,inv;
 PairTest(int u_,int v_,int m_,int p_):u(u_),v(v_),m(m_),p(p_){g=gcd(u,v);U=u/g;V=v/g;inv=invmod(U,V);}
 bool self_collision()const{return V<=m && U<=p;}
 bool contains(ll h)const{
  if(h==0)return true;if(h<0)h=-h;if(h%g)return false;h/=g;
  ll i=(h*inv)%V,j=(h-U*i)/V;
  ll lo=max(ceil_div(-m-i,V),ceil_div(j-p,U));
  ll hi=min(floor_div(m-i,V),floor_div(j+p,U));
  return lo<=hi;
 }
 bool inevitable(int t,int span)const{
  if(g>=t)return false;int B=max(u,v),C=min(u,v),Mb=u>v?m:p,Mc=u>v?p:m;
  int s=(t+g-1)/g,j=(B/g)/s,i=(span+C*j)/B;
  return j<=Mc && i<=Mb;
 }
};
struct Search{
 int a,target,cap,prodmax;vector<int> cnt,ws;vector<bool> used;ll profiles=0,nodes=0,leaves=0;bool printbad;
 Search(int a_,int target_,bool printbad_=true):a(a_),target(target_),cap(a-1),prodmax(a*(2*a-2)+1),used(a+1),printbad(printbad_){}
 int max_remaining(int i){int z=0,w=a;for(int j=i;j<(int)cnt.size();j++){while(w&&used[w])w--;if(!w)return -1;z+=cnt[j]*w;w--;}return z;}
 bool remaining_equal(int i){return cnt[i]==cnt.back();}
 void weights(int i,int n,int largest,int threshold,const PairTest* pt,const vector<int>&tail){
  int d=cnt.size();int max_n=n+max_remaining(i);if(max_n<threshold||2*largest>=max_n)return;
  if(i==d){if(!used[a]||2*largest>=n)return;for(int h=0;h<d;h++){int other=0;for(int j=0;j<d;j++)if(h!=j)other=max(other,ws[j]);if(cnt[h]>=other)return;}
   leaves++;if(printbad){cerr<<"SURVIVE "<<a<<" "<<n<<" counts";for(int x:cnt)cerr<<" "<<x;cerr<<" weights";for(int x:ws)cerr<<" "<<x;cerr<<"\n";}return;
  }
  nodes++;
  int m=cnt[i];int upper=(i&&cnt[i-1]==m)?ws.back()-1:a;
  int lower=1;if(!used[a]&&remaining_equal(i)){lower=a;if(upper<a)return;}
  for(int w=upper;w>=lower;w--){if(used[w]||(w==a&&m>=a-1))continue;
   used[w]=true;ws.push_back(w);
   int nn=n+m*w,lg=max(largest,m*w);
   if(i==0){weights(i+1,nn,lg,threshold,nullptr,tail);}
   else if(i==1){PairTest pair(ws[0],w,cnt[0],m);if(!pair.self_collision()){
    int Q=0,prod=1;for(int k=2;k<d;k++){Q+=cnt[k];prod*=cnt[k]+1;}
    if(!pair.inevitable(3,a)&&!pair.inevitable(4,2*a)&&!(Q>=3&&pair.inevitable(6,3*a))&&!pair.inevitable(prod,a*Q))weights(i+1,nn,lg,threshold,&pair,tail);
   }}else{
    assert(pt);bool bad=false;
    for(int j=1;j<=m&&!bad;j++)for(int x:tail){for(int y:tail){if(pt->contains(j*w+x-y)){bad=true;break;}}if(bad)break;}
    if(!bad){vector<int> nt;nt.reserve(tail.size()*(m+1));for(int j=0;j<=m;j++)for(int x:tail)nt.push_back(j*w+x);weights(i+1,nn,lg,threshold,pt,nt);}
   }
   ws.pop_back();used[w]=false;
  }
 }
 void process(int T,int P){int d=cnt.size();if(d<4||d>a)return;int th=max(target,P-1);if(a*T<th||2*a*(T-cnt[0])<=th)return;int mx=0;for(int j=0;j<d;j++)mx+=(a-j)*cnt[j];if(mx<th)return;
  if(a>=9&&cnt[1]>=(a+2)/3)return;
  if(a>=32&&cnt[1]>=(a+3)/4+1)return;
  int Q=T-cnt[0]-cnt[1];if(Q>=3&&a>=75&&cnt[1]>=(a+4)/5+2)return;
  if(Q>=3&&a>=108&&cnt[1]>=(a+5)/6+2)return;
  profiles++;weights(0,0,0,th,nullptr,vector<int>{0});
 }
 void enumerate(int maxcount,int T,int P){
  if(cnt.size()>=4)process(T,P);
  for(int m=min({maxcount,2*a-2-T,prodmax/P-1});m>=1;m--){cnt.push_back(m);enumerate(m,T+m,P*(m+1));cnt.pop_back();}
 }
 void run(){enumerate(cap,0,1);cout<<a<<" "<<target<<" "<<profiles<<" "<<nodes<<" "<<leaves<<"\n";}
};
int main(int argc,char**argv){int lo=argc>1?stoi(argv[1]):6,hi=argc>2?stoi(argv[2]):190;for(int a=lo;a<=hi;a+=2){int t=a==6?1:a*a/2+a/2;Search s(a,t);s.run();assert(s.leaves==0);}}
