// Exact finite witnesses for PSL(2,q) right-index instability.
// C++17; no external dependencies. Deterministic bounded search plus literal checks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <stdexcept>
#include <vector>
using namespace std;
using Mat=array<int,4>;
struct Field {
  int q,p,f; vector<int> mod, neg, inv; vector<vector<int>> ad,mu;
  vector<int> digits(int x,int n) const {vector<int> a(n);for(int &v:a){v=x%p;x/=p;}return a;}
  int enc(vector<int> a)const{int x=0;for(auto it=a.rbegin();it!=a.rend();++it)x=x*p+*it;return x;}
  vector<int> rem(vector<int>a,const vector<int>& b)const{
    int d=int(b.size())-1;for(int i=int(a.size())-1;i>=d;--i){int c=a[i];for(int j=0;j<=d;++j)a[i-d+j]=(a[i-d+j]+p*p-c*b[j])%p;}a.resize(d);return a;
  }
  Field(int Q):q(Q){p=2;while(q%p)++p;int r=q;f=0;while(r%p==0){r/=p;++f;}assert(r==1);
    if(f>1){for(int code=1;code<q;++code){auto a=digits(code,f);if(!a[0])continue;a.push_back(1);bool ok=true;int pd=1;
       for(int d=1;d<=f/2;++d){pd*=p;for(int i=0;i<pd;++i){auto b=digits(i,d);b.push_back(1);auto r=rem(a,b);if(all_of(r.begin(),r.end(),[](int v){return v==0;}))ok=false;}}
       if(ok){mod=a;break;}}
       assert(!mod.empty());}
    ad.assign(q,vector<int>(q));mu=ad;neg.assign(q,-1);inv=neg;
    for(int a=0;a<q;++a)for(int b=0;b<q;++b){if(f==1){ad[a][b]=(a+b)%p;mu[a][b]=a*b%p;}else{auto A=digits(a,f),B=digits(b,f);vector<int>C(f),D(2*f-1);for(int i=0;i<f;++i){C[i]=(A[i]+B[i])%p;for(int j=0;j<f;++j)D[i+j]=(D[i+j]+A[i]*B[j])%p;}ad[a][b]=enc(C);mu[a][b]=enc(rem(D,mod));}if(ad[a][b]==0)neg[a]=b;if(mu[a][b]==1)inv[a]=b;}
    for(int i=0;i<q;++i){assert(neg[i]>=0);if(i)assert(inv[i]>=0);}
  }
};
struct Group {
 Field F; int q,n,e,t,h,h2; vector<Mat> g; vector<int> id,iv;vector<array<int,3>> cosets;
 Mat canon(Mat A)const{Mat B;for(int i=0;i<4;++i)B[i]=F.neg[A[i]];return min(A,B);}
 int code(Mat a)const{return ((a[0]*q+a[1])*q+a[2])*q+a[3];}
 int index(Mat a)const{int i=id[code(canon(a))];assert(i>=0);return i;}
 int prod(int a,int b)const{
  const auto &x=g[a],&y=g[b]; const auto &M=F.mu,&A=F.ad;
  return index({A[M[x[0]][y[0]]][M[x[1]][y[2]]],A[M[x[0]][y[1]]][M[x[1]][y[3]]],A[M[x[2]][y[0]]][M[x[3]][y[2]]],A[M[x[2]][y[1]]][M[x[3]][y[3]]]});
 }
 Group(int Q):F(Q),q(Q){id.assign(q*q*q*q,-1);
  for(int a=0;a<q;++a)for(int b=0;b<q;++b)for(int c=0;c<q;++c)for(int d=0;d<q;++d){
   if(F.ad[F.mu[a][d]][F.neg[F.mu[b][c]]]!=1)continue;Mat x={a,b,c,d};if(x!=canon(x))continue;id[code(x)]=g.size();g.push_back(x);}
  n=g.size();assert(n==q*(q*q-1)/(F.p==2?1:2));e=index({1,0,0,1});t=index({0,F.neg[1],1,0});h=prod(t,index({1,1,0,1}));h2=prod(h,h);assert(prod(h2,h)==e&&prod(t,t)==e&&h!=e&&t!=e);
  iv.resize(n);for(int i=0;i<n;++i){auto a=g[i];iv[i]=index({a[3],F.neg[a[1]],F.neg[a[2]],a[0]});assert(prod(i,iv[i])==e);}
  vector<char> seen(n);for(int i=0;i<n;++i)if(!seen[i]){array<int,3> c={i,prod(i,h),prod(i,h2)};for(int j:c){assert(!seen[j]);seen[j]=1;}cosets.push_back(c);}
 }
 vector<int> diff(const vector<int>&a)const{vector<char> mark(n);for(int i:a)for(int j:a)mark[prod(iv[i],j)]=1;vector<int>d;for(int i=0;i<n;++i)if(mark[i])d.push_back(i);return d;}
 vector<int> greedy(const vector<int>&d,const vector<int>&start,const vector<int>&order)const{
  vector<char> covered(n);vector<int>b;auto add=[&](int x){assert(!covered[x]);b.push_back(x);for(int v:d)covered[prod(v,x)]=1;};
  for(int x:start){if(covered[x])return {};add(x);}for(int x:order)if(!covered[x])add(x);return b;
 }
 bool check(const vector<int>&a,const vector<int>&b,const vector<int>&d)const{
  vector<char> selected(n),covered(n);for(int x:a){if(x<0||x>=n||selected[x])return false;selected[x]=1;}if(d!=diff(a))return false;
  for(int x:b){if(x<0||x>=n||covered[x])return false;for(int v:d)covered[prod(v,x)]=1;}return all_of(covered.begin(),covered.end(),[](char c){return c==1;});
 }
};
uint64_t mix(uint64_t x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
void printvec(const vector<int>&v){cout<<v.size();for(int x:v)cout<<' '<<x;cout<<'\n';}
int cutoff(int q){switch(q){case 8:return 39;case 11:return 47;case 13:return 60;case 16:return 99;case 17:return 88;case 19:return 89;case 23:return 120;case 25:return 135;case 27:return 155;case 29:return 172;case 31:return 179;case 37:return 239;case 41:return 284;case 47:return 344;default:throw runtime_error("invalid q");}}
int main(int argc,char**argv){if(argc<2)return 2;int q=stoi(argv[1]);Group G(q);int K=cutoff(q);int from=argc>=3?stoi(argv[2]):2,to=argc>=4?stoi(argv[3]):K-1;vector<int> order(G.n),blocks(G.cosets.size());iota(order.begin(),order.end(),0);iota(blocks.begin(),blocks.end(),0);int worst=0;
 for(int k=from;k<=to;++k){bool ok=false;mt19937_64 rng(mix(uint64_t(q)*100000+k));for(int trial=0;trial<1000&&!ok;++trial){vector<int>a;
   shuffle(blocks.begin(),blocks.end(),rng);vector<char> used(G.n);
   for(int bi:blocks){auto c=G.cosets[bi];shuffle(c.begin(),c.end(),rng);for(int x:c){if(trial%3!=1&&used[G.prod(x,G.t)])continue;a.push_back(x);used[x]=1;break;}if(int(a.size())==k)break;}
   if(int(a.size())!=k)continue;
   if(trial%3==2){shuffle(order.begin(),order.end(),rng);a.assign(order.begin(),order.begin()+k);}
   auto d=G.diff(a);if(d.size()==size_t(G.n))continue;
   vector<int> b,c;shuffle(order.begin(),order.end(),rng);b=G.greedy(d,{},order);if(b.empty())continue;
   for(int j=0;j<12;++j){shuffle(order.begin(),order.end(),rng);vector<int> start;if(j==0)start={G.e,G.t};if(j==1)start={G.e,G.h,G.h2};c=G.greedy(d,start,order);if(!c.empty()&&c.size()!=b.size()){assert(G.check(a,b,d)&&G.check(a,c,d));cout<<q<<' '<<k<<' '<<trial<<' '<<d.size()<<'\n';printvec(a);printvec(b);printvec(c);ok=true;worst=max(worst,trial);break;}}
  }if(!ok){cerr<<"FAIL q="<<q<<" k="<<k<<'\n';return 1;}}
 cerr<<"PASS q="<<q<<" k="<<from<<".."<<to<<" max_trial="<<worst<<'\n';
}
