#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using U=__uint128_t;
using W=boost::multiprecision::cpp_int;
using V=array<U,4>;
using Vs=vector<V>;
string fmt(U x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
U plus2(U a,U b){if(a>~U(0)-b)throw overflow_error("add");return a+b;}
U times(U a,U b){if(b&&a>~U(0)/b)throw overflow_error("multiply");return a*b;}
W big(U u){return (W(uint64_t(u>>64))<<64)+uint64_t(u);}
W powi(W a,unsigned n){W y=1;for(;n;n>>=1,a*=a)if(n&1)y*=a;return y;}
bool ge(V const&a,V const&b){for(int i=0;i<4;i++)if(a[i]<b[i])return false;return true;}
// Static bounding-box dominance test over deduplicated points.  Unlike the
// original replay, no sorted-sweep, Fenwick tree, or 2D skyline is used.
struct KD {
 struct Node {V low,high;size_t l,r;int a=-1,b=-1;};
 Vs &p; vector<Node> nodes;
 KD(Vs&v):p(v){nodes.reserve(2*v.size()/16+4);build(0,p.size(),0);}
 int build(size_t l,size_t r,int dep){int ix=nodes.size();nodes.push_back({{}, {},l,r});
  if(r-l<=16){V lo=p[l],hi=lo;for(size_t i=l+1;i<r;i++)for(int j=0;j<4;j++){lo[j]=min(lo[j],p[i][j]);hi[j]=max(hi[j],p[i][j]);}nodes[ix].low=lo;nodes[ix].high=hi;return ix;}
  int ax=dep%4;size_t m=(l+r)/2;
  nth_element(p.begin()+l,p.begin()+m,p.begin()+r,[ax](V const&x,V const&y){if(x[ax]!=y[ax])return x[ax]<y[ax];return x<y;});
  int a=build(l,m,dep+1),b=build(m,r,dep+1);
  nodes[ix].a=a;nodes[ix].b=b;for(int j=0;j<4;j++){nodes[ix].low[j]=min(nodes[a].low[j],nodes[b].low[j]);nodes[ix].high[j]=max(nodes[a].high[j],nodes[b].high[j]);}return ix;
 }
 bool query(V const&x,int ix=0) const {auto const&n=nodes[ix];if(!ge(n.high,x))return false;
  if(ge(n.low,x)&&(n.r-n.l>1||n.low!=x))return true;
  if(n.a<0){for(size_t i=n.l;i<n.r;i++)if(p[i]!=x&&ge(p[i],x))return true;return false;}
  return query(x,n.b)||query(x,n.a);
 }
};
Vs pareto(Vs p){if(p.empty())return p;sort(p.begin(),p.end());p.erase(unique(p.begin(),p.end()),p.end());KD kd(p);Vs out;for(V const&x:p)if(!kd.query(x))out.push_back(x);return out;}
V single(V t){return {t[2],t[1],t[0],t[3]};}
V forest(V a,V b){return {times(a[0],b[0]),plus2(times(a[1],b[0]),times(a[0],b[1])),plus2(a[2],b[2]),plus2(plus2(a[3],b[3]),times(a[2],b[2]))};}
V root(V f){return {plus2(f[0],f[1]),f[0],f[2],f[3]};}
V unary(V t){return root(single(t));}
U count(V t){return plus2(t[0],t[3]);}
U join(V a,V b){return plus2(plus2(plus2(times(a[0],b[2]),times(a[1],b[1])),times(a[2],b[0])),plus2(a[3],b[3]));}
void push(Vs&x,V v){x.push_back(v);if(x.size()>=250000)x=pareto(move(x));}
void cp(Vs &a,Vs const&b){a.insert(a.end(),b.begin(),b.end());}
U maxcount(Vs const&vs){U x=0;for(auto v:vs)x=max(x,count(v));return x;}
const W lo("132471795724474"),hi("132471795724475"),den("100000000000000");
void norms(Vs const&a,int n,unsigned numerator,unsigned denominator){
 // upper d = 2*hi/den + den^2/lo^2; independently clear each denominator.
 W dnum=2*hi*lo*lo+den*den*den;
 W scale=powi(den,2*n), bound=W(numerator)*powi(lo,2*n+5);
 for(V v:a){W A=big(v[0]),B=big(v[1]),C=big(v[2]);W q=A*A*den*den+B*B*lo*den+C*C*lo*lo;
  if(W(denominator)*dnum*q*scale>=bound)throw runtime_error("norm bound n="+to_string(n));}
}
void small(Vs const&a,int n){W d=powi(den*10000,n), b=powi(lo*9961,n);for(V v:a)if(big(plus2(v[1],v[2]))*d>b)throw runtime_error("small bound");}
U powu(U a,int k){U b=1;while(k--)b=times(b,a);return b;}
U radius_expected(int n){if(n<4)return 1;if(n<=18)return U(n-1)*(n-2)/2;if(n==22)return 348;int k=(n+3)/5,a=5*k-(n-1);return plus2(times(powu(3,a),powu(4,k-a)),3*a+6*(k-a));}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):159;assert(N>=3&&N<=200);assert(lo*lo*lo-lo*den*den-den*den*den<0);assert(hi*hi*hi-hi*den*den-den*den*den>0);
 vector<Vs> F(N+1),R(N+1),B(N+1),H(N+1);F[0]={{1,0,0,0}};V path={1,1,0,0};
 auto start=chrono::steady_clock::now();cout<<"n,M,path,nonpath,diam_ge5,R,B,F,H\n";
 for(int n=1;n<=N;n++){
  if(n>1)path=unary(path);
  if(n>1){Vs b;for(auto t:B[n-1])b.push_back(unary(t)); // unary extension of branched tree
   // A root with two or more children: a smallest child has size <= (n-1)/2.
   for(int i=1;i<=(n-1)/2;i++)for(auto t:R[i])for(auto f:F[n-1-i])push(b,root(forest(single(t),f)));
   B[n]=pareto(move(b));
  }
  Vs r=B[n];r.push_back(path);R[n]=pareto(move(r));
  U non=0;for(auto v:B[n-1])non=max(non,count(unary(v)));
  U best=maxcount(R[n]), p=count(path);assert(best==max(non,p));
  bool pw=(n<=3||(77<=n&&n<=79)||n>=82);assert(best==(pw?p:radius_expected(n)));
  if(pw)assert(non<p);else assert(non==best&&p<best);
  if(n<=76)small(R[n],n);else {norms(R[n],n,100001,100000);norms(B[n],n,999,1000);}
  U dm=0;
  if(n<=81){ // Root height >=2 iff there is a nonleaf child.
   Vs h;
   for(int i=2;i<n;i++)for(auto t:R[i])for(auto f:F[n-1-i])push(h,root(forest(single(t),f)));
   H[n]=pareto(move(h));
   // Diameter >=5 iff an edge has both rooted sides of height >=2.
   for(int i=3;i<=n/2;i++)for(auto a:H[i])for(auto b:H[n-i])dm=max(dm,join(a,b));
   if(!pw)assert(dm<best);
  }
  Vs f;for(auto t:R[n])f.push_back(single(t));
  for(int i=1;i<=n/2;i++)for(auto t:R[i])for(auto g:F[n-i])push(f,forest(single(t),g));
  F[n]=pareto(move(f));
  cout<<n<<","<<fmt(best)<<","<<fmt(p)<<","<<fmt(non)<<","<<fmt(dm)<<","<<R[n].size()<<","<<B[n].size()<<","<<F[n].size()<<","<<H[n].size()<<endl;
  if(n%10==0)cerr<<n<<" "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" sec\n";
 }
 cerr<<"PASS independent KD dominance finite recurrence, norm bounds and strict path/diameter checks\n";
}
