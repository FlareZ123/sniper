// Dense exact C6 profile cross-check; sparse_hull_books61.py proves constants without it.
#include <bits/stdc++.h>
using namespace std;using I=long long;using W=__int128_t;
I pw(I a,int b){I r=1;while(b--)r*=a;return r;}
I f(int d,I n){if(!n)return 0;if(d==1)return 1;I b=1;while(pw(b+1,d)<=n)b++;I v=pw(b,d);int t=0;while(t+1<d&&v/b*(b+1)<=n){v=v/b*(b+1);t++;}return t*(v/(b+1))+(d-t)*(v/b)+f(d-1,n-v);}
int main(int argc,char**argv){
 int k=argc>1?atoi(argv[1]):6;assert(k==6);
 I L=1;for(int j=1;j<k;j++)L+=pw(j,j);I K=pw(k,k-1),T=k*K+L,N=T+k*k-2*k,maxM=N-k*L;
 vector<I> g(maxM+1);vector<vector<I>> hull(maxM+1);vector<I> h;assert(L-f(k-1,L)==1);
 for(I n=L;n<=maxM;n++){g[n]=n-f(k-1,n);while(h.size()>1&&(W)(g[h.back()]-g[h[h.size()-2]])*(n-h.back())<=(W)(g[n]-g[h.back()])*(h.back()-h[h.size()-2]))h.pop_back();h.push_back(n);hull[n]=h;}
 auto possible=[&](I cap,int a,I e,I need){if(a==0)return e==0&&need<=0;if(cap<L||e<a*L||e>a*cap)return false;if(e==a*cap)return a*g[cap]>=need;const auto &hs=hull[cap];for(size_t i=1;i<hs.size();i++){I l=hs[i-1],r=hs[i];if(e<=a*r)return (W)(need-a*g[l])*(r-l)<=(W)(g[r]-g[l])*(e-a*l);}assert(false);return false;};
 long long nodes=0,total=0;vector<I> xs;I nMin=LLONG_MAX,nMax=0,smallMin=LLONG_MAX,smallMax=0,slackMax=0,holeMax=0,minLargeSum=LLONG_MAX;
 for(I e=T;e<=N;e++){
  long long cnt=0;
  for(int a=k+1;a<=e/L;a++){
   auto go=[&](auto&& self,int r,I rem,I cap,I need,I first)->void{
    nodes++;if(!possible(cap,r,rem,need))return;
    if(r==0){
      assert(rem==0&&need<=0&&a==k+1);cnt++;total++;
      if(e==T){assert(xs.back()==L);for(int j=0;j<k;j++)assert(xs[j]==K);assert(need==0);}
      I S=-need,largeSum=e-xs.back();nMin=min(nMin,xs[k-1]);nMax=max(nMax,xs[0]);smallMin=min(smallMin,xs.back());smallMax=max(smallMax,xs.back());slackMax=max(slackMax,S);holeMax=max(holeMax,k*(first+S)-largeSum);minLargeSum=min(minLargeSum,largeSum);return;}
    I lo=max(L,(rem+r-1)/r),hi=min(cap,rem-(r-1)*L);for(I x=lo;x<=hi;x++){I nn=need-g[x];if(possible(x,r-1,rem-x,nn)){xs.push_back(x);self(self,r-1,rem-x,x,nn,first);xs.pop_back();}}
   };
   I lo=max(L,(e+a-1)/a),hi=min(maxM,e-(a-1)*L);for(I m=lo;m<=hi;m++)if(possible(m,a-1,e-m,m+1-g[m])){xs.push_back(m);go(go,a-1,e-m,m,m+1-g[m],m);xs.pop_back();}
  }
  if(e==T)assert(cnt==1);
  cout<<e<<" count="<<cnt<<" nodes="<<nodes<<endl;
 }
 assert(total==4938&&nMin==7758&&nMax==7778&&smallMin==3414&&smallMax==3450&&slackMax==10&&holeMax==61&&minLargeSum==46638);
 cout<<"PASS total="<<total<<" large range="<<nMin<<".."<<nMax<<" small range="<<smallMin<<".."<<smallMax<<" slack="<<slackMax<<" hole="<<holeMax<<" minLargeSum="<<minLargeSum<<" nodes="<<nodes<<"\n";
}
