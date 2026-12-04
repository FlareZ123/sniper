#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using I=int64_t; using W=__int128_t;
const I S=I(1)<<54;
struct Rat { I a,b; };
bool lessrat(Rat a,Rat b){return W(a.a)*b.b<W(b.a)*a.b;}
struct Interval{Rat lo,hi; int x;};
int fact[13];
int rankperm(const int *a,int m){int r=0,seen=0;for(int i=0;i<m;i++){r+=(a[i]-__builtin_popcount(unsigned(seen&((1<<a[i])-1))))*fact[m-1-i];seen|=1<<a[i];}return r;}
int rankseq(const int*a,int m){int t[12];for(int i=0;i<m;i++){t[i]=0;for(int j=0;j<m;j++)t[i]+=a[j]<a[i];}return rankperm(t,m);}
string pat(const int*a,int k){string s;for(int i=0;i<k;i++){if(i)s+=",";s+=to_string(a[i]+1);}return s;}
struct Sol {vector<I> b;I span;int it;};
Sol solve(const vector<int>&inc,int n,int k,int z){
  vector<I> b(n,0),c(n);I span=0;int it=0;
  for(;it<5000;it++){
   I lo=numeric_limits<I>::max(),hi=numeric_limits<I>::min(),mn=numeric_limits<I>::max();
   for(int j=0;j<n;j++){
    I sm=0;auto in=&inc[size_t(j)*k];for(int l=0;l<k;l++)sm+=b[in[l]];
    I q=sm/k,rem=sm%k;c[j]=q+S*(j==z);mn=min(mn,c[j]);
    I rr=k*(b[j]-c[j])-rem;lo=min(lo,rr);hi=max(hi,rr);
   }
   span=hi-lo;
   if(span<=32*k)break;
   for(int j=0;j<n;j++){c[j]-=mn;assert(0<=c[j] && c[j]<=4*S);}
   b.swap(c);
  }
  assert(it<5000);return {move(b),span,it};
}
void run(int k){
 int m=k-1,n=fact[m];assert(k>=3 && k<=9);vector<int> inc(size_t(n)*k,-1), fill(n,0);int a[12];iota(a,a+m,0);
 for(int z=0;z<n;z++){
  assert(rankperm(a,m)==z);
  for(int r=0;r<k;r++){
   int t[12],drop=a[0]+(a[0]>=r);for(int i=1;i<m;i++){int v=a[i]+(a[i]>=r);t[i-1]=v-(v>drop);}t[m-1]=r-(r>drop);
   int x=rankperm(t,m); assert(fill[x]<k);inc[size_t(x)*k+fill[x]++]=z;
  }
  if(z+1<n)assert(next_permutation(a,a+m));
 }
 for(int x:fill)assert(x==k);
 if(k==9){
  int h=m/2;for(int i=0;i<h;i++){a[2*i]=i;a[2*i+1]=h+1+i;}a[k-1]=h;
  int u=rankseq(a,m),v=rankseq(a+1,m),b[12];b[0]=a[k-1];copy(a,a+m,b+1);int x=rankseq(b,m);assert(x==v);
  Sol U=solve(inc,n,k,u),V=solve(inc,n,k,v);I E=(max(U.span,V.span)*m*(m*(m-1)/2)+1)/2;
  I P=V.b[u]-V.b[x],Q=U.b[u]-U.b[x],D=2*k*S+P-Q;
  assert(k*S+P-E>0 && k*S-Q-E>0 && P+Q-2*E>0);
  cout<<"k=9 alternating "<<pat(a,k)<<" iterations "<<max(U.it,V.it)<<" E "<<E<<" interval "<<P+Q-2*E<<"/"<<D<<" "<<P+Q+2*E<<"/"<<D<<"\n";
  return;
 }
 vector<I> table(size_t(n/2)*n);I maxspan=0;int maxit=0;
 #pragma omp parallel for schedule(dynamic,4) reduction(max:maxspan,maxit)
 for(int z=0;z<n/2;z++){
  Sol r=solve(inc,n,k,z);maxit=max(maxit,r.it);maxspan=max(maxspan,r.span);
  copy(r.b.begin(),r.b.end(),table.begin()+size_t(z)*n);
 }
 // S-scaled error of any difference within one row is <= span*m*binom(m,2)/2.
 I E=(maxspan*m*(m*(m-1)/2)+1)/2;
 auto get=[&](int z,int x)->I{if(z>=n/2){z=n-1-z;x=n-1-x;}return table[size_t(z)*n+x];};
 auto interval=[&](int u,int v,int x,int y)->Interval{
  I P=get(v,u)-get(v,x),Q=get(y,u)-get(y,x),D=2*k*S+P-Q;
  assert(k*S+P-E>0 && k*S-Q-E>0 && D>0);
  return {{P+Q-2*E,D},{P+Q+2*E,D},x};
 };
 struct Case{string a,b; Interval rot; Rat optlo,opthi; int tails,edges;};
 vector<Case> cases;
 vector<pair<int,int>> ends;
 if(k>=4 && k<=7){int b[12];iota(b,b+k,0);do{ends.push_back({rankseq(b,m),rankseq(b+1,m)});}while(next_permutation(b,b+k));assert(int(ends.size())==fact[k]);}
 uint64_t nonpred=0;
 int ties=0,unqtail=0,unqedge=0,twoedge=0;
 iota(a,a+k,0);
 for(int ai=0;ai<fact[k]/2;ai++){
  int u=rankseq(a,m),v=rankseq(a+1,m),b[12];b[0]=a[k-1];copy(a,a+m,b+1);int x=rankseq(b,m);
  bool tie=(x==u || (k==3 && u!=v));
  Interval rot=interval(u,v,x,u);
  if(tie){ties++;assert(rot.lo.a<=0 && rot.hi.a>=0);}else assert(rot.lo.a>0);
  vector<pair<Interval,string>> candidates;
  int au[12];for(int i=0;i<m;i++){au[i]=0;for(int j=0;j<m;j++)au[i]+=a[j]<a[i];}
  for(int r=0;r<k;r++){
   b[0]=r;for(int i=0;i<m;i++)b[i+1]=au[i]+(au[i]>=r);
   if(equal(b,b+k,a))continue;
   int xx=rankseq(b,m),yy=rankseq(b+1,m);assert(yy==u);
   candidates.push_back({interval(u,v,xx,yy),pat(b,k)});
  }
  Rat optlo=candidates[0].first.lo,opthi=candidates[0].first.hi;string bestr;
  for(auto &c:candidates){if(lessrat(optlo,c.first.lo))optlo=c.first.lo;if(lessrat(opthi,c.first.hi))opthi=c.first.hi;}
  if(k>=4 && k<=7){for(int bi=0;bi<fact[k];bi++){if(bi==ai || ends[bi].second==u)continue;auto [xx,yy]=ends[bi];assert(lessrat(interval(u,v,xx,yy).hi,optlo));nonpred++;}}
  vector<int> tails;int ed=0;for(auto&c:candidates)if(!lessrat(c.first.hi,optlo)){tails.push_back(c.first.x);ed++;if(bestr.empty())bestr=c.second;else bestr+="/"+c.second;}
  sort(tails.begin(),tails.end());tails.erase(unique(tails.begin(),tails.end()),tails.end());
  unqtail+=tails.size()==1;unqedge+=ed==1;twoedge+=ed==2;
  if(tie)rot.x=-1;
  cases.push_back({pat(a,k),bestr,rot,optlo,opthi,int(tails.size()),ed});
  if(ai+1<fact[k]/2)assert(next_permutation(a,a+k));
 }
 Rat minrot={1,1},minopt={1,1};for(auto &c:cases){if(c.rot.x>=0&&lessrat(c.rot.hi,minrot))minrot=c.rot.hi;if(lessrat(c.opthi,minopt))minopt=c.opthi;}
 cout<<"k="<<k<<" n="<<n<<" maxspan="<<maxspan<<" E="<<E<<" iterations="<<maxit<<" cases="<<cases.size()<<" ties="<<ties<<" unique_tails="<<unqtail<<" unique_edges="<<unqedge<<" two_edges="<<twoedge<<"\n";
 for(auto&c:cases){
  if(c.rot.x>=0&&!lessrat(minrot,c.rot.lo))cout<<" rotation_min "<<c.a<<" interval "<<c.rot.lo.a<<"/"<<c.rot.lo.b<<" "<<c.rot.hi.a<<"/"<<c.rot.hi.b<<"\n";
  if(!lessrat(minopt,c.optlo))cout<<" minimax "<<c.a<<" replies "<<c.b<<" interval "<<c.optlo.a<<"/"<<c.optlo.b<<" "<<c.opthi.a<<"/"<<c.opthi.b<<" tails="<<c.tails<<"\n";
 }
 if(k>=4)assert(unqtail==int(cases.size()) && unqedge+twoedge==int(cases.size()));
 int rcount=0,ocount=0;for(auto&c:cases){rcount+=(c.rot.x>=0&&!lessrat(minrot,c.rot.lo));ocount+=!lessrat(minopt,c.optlo);}
 assert(rcount==1 && ocount==(k==3?2:1));
 cout<<" nonpred_checked="<<nonpred<<" rotation_min_reps="<<rcount<<" minimax_reps="<<ocount<<"\n"<<flush;
}
int main(int argc,char**argv){fact[0]=1;for(int i=1;i<13;i++)fact[i]=fact[i-1]*i;int from=argc>1?atoi(argv[1]):3,to=argc>2?atoi(argv[2]):9;for(int k=from;k<=to;k++)run(k);}
