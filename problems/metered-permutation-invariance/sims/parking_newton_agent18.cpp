#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
struct W{ I A=0,B=0; };
W operator+(W x,W y){return {x.A+y.A,x.B+y.B};}
W operator-(W x,W y){return {x.A-y.A,x.B-y.B};}
W operator*(W x,int c){return {x.A*c,x.B*c};}
int powi(int x,int t){int z=1;for(int i=0;i<t;i++){assert(z<=INT32_MAX/x);z*=x;}return z;}
string str(I x){if(x==0)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+x%10);x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
struct Layer {int t,L,B,tailN;vector<W> v;Layer(int t_,int L_):t(t_),L(L_),B(L+1),tailN(powi(B,t-1)),v(powi(B,t)){}
 int empty()const{return v.size()-1;}
};
// Digits oldest first, least significant digit first. Sentinel is L.
bool decode(int id,int t,int L,array<int,8>&q,int& sent){sent=0;int B=L+1;for(int j=0;j<t;j++){q[j]=id%B;id/=B;if(q[j]==L)sent++;else for(int k=0;k<j;k++)if(q[k]==q[j])return false;}return true;}
Layer init(int t,int n){Layer a(t,min(t,n));array<int,8>q;int sent;for(int i=0;i<(int)a.v.size();i++)if(decode(i,t,a.L,q,sent)){int r=0;while(r<a.L&&find(q.begin(),q.begin()+t,r)!=q.begin()+t)r++;a.v[i]={1,r};}return a;}
Layer stepLayer(const Layer& a,int n){int t=a.t,K=a.L,L=min(n,K+t);Layer b(t,L);int B=b.B,C=a.B,tailN=b.tailN,p=a.tailN;assert(L<256);array<int,8>q;int sent;array<bool,256>occ{};array<int,256>vac{};array<W,256>weights{};array<int,256>g{};
 for(int id=0;id<tailN;id++){
   if(!decode(id,t-1,L,q,sent))continue;
   int tail=0,base=1;for(int j=0;j<t-1;j++){tail+=min(K,q[j])*base;base*=C;if(q[j]<L)occ[q[j]]=true;}assert(base==p);
   W inf=a.v[tail+K*p];W total=inf*(n-L);int nv=0;
   for(int x=0;x<L;x++)if(!occ[x]){vac[nv++]=x;weights[x]=a.v[tail+min(x,K)*p];}
   for(int i=0;i<nv;i++){int x=vac[i];g[x]=(i+1<nv?vac[i+1]:L)-x;total=total+weights[x]*g[x];}
   int off=id*B;b.v[off+L]=total;
   for(int i=0;i<nv;i++){int x=vac[i];W y=i?weights[vac[i-1]]:W{};b.v[off+x]=total+(y-weights[x])*g[x];}
   for(int j=0;j<t-1;j++)if(q[j]<L)occ[q[j]]=false;
 }
 return b;
}
I lo(W w,int t,int n,int mode){return mode==0?(n-t+1)*w.B-t*w.A:(n-t+1)*w.B-(t-1)*w.A;}
I hi(W w,int t,int n){return t*w.A-(n-t)*w.B;}
bool good(W w,int t,int n,int mode){return w.A>0 && lo(w,t,n,mode)>=(mode?1:0) && (mode==1 || hi(w,t,n)>=0);}
// mode 1 only strict weaker lower bound (adjacent comparison).
struct Check {size_t states=0,bad=0;I minLo=0,minHi=0;};
Check check(const Layer&a,int n,int mode,bool allProjected=false){Check s;array<int,8>q;int sent;for(int id=0;id<(int)a.v.size();id++){if(!decode(id,a.t,a.L,q,sent)||(!allProjected&&sent>n-a.L))continue;W w=a.v[id];I l=lo(w,a.t,n,mode),h=hi(w,a.t,n);if(s.states==0||l<s.minLo)s.minLo=l;if(s.states==0||h<s.minHi)s.minHi=h;s.states++;if(!good(w,a.t,n,mode))s.bad++;}return s;}
// From an empty state at horizon h=k+j, enumerate j initial successes, then
// use the stored k-step layer. j<=t-1 for the prefix checks.
W prefix_more(const Layer&a,int n,int j,array<int,8>q){if(!j){int idx=0,p=1;for(int i=0;i<a.t;i++){idx+=min(q[i],a.L)*p;p*=a.B;}return a.v[idx];}
 int L=min(n,a.L+j*a.t),K=min(n,a.L+(j-1)*a.t);array<bool,256>occ{};for(int i=0;i<a.t;i++)if(q[i]<L)occ[q[i]]=true;
 array<int,8>tail=q;for(int i=0;i+1<a.t;i++)tail[i]=min(q[i+1],K);tail[a.t-1]=K;W total{};
 if(n>L)total=prefix_more(a,n,j-1,tail)*(n-L);
 for(int x=0;x<L;){if(occ[x]){x++;continue;}int y=x+1;while(y<L&&occ[y])y++;tail[a.t-1]=min(x,K);total=total+prefix_more(a,n,j-1,tail)*(y-x);x=y;}
 return total;
}
W prefix_more(const Layer&a,int n,int j){array<int,8>q{};fill(q.begin(),q.end(),min(n,a.L+j*a.t));return prefix_more(a,n,j,q);}
// Exact arithmetic safety: bound all transfer weights and difference operations.
void safety(int n,int maxh,int t){I b=1,lim=(I(1)<<125);for(int i=0;i<maxh;i++){assert(b<lim/n);b*=n;}assert(b<lim/(t*(n+1)));}
int run_finite(int t,int n,int mode,int maxh,bool verbose){
 // The single-hole case is exactly periodic and is checked separately.
 int lim=n==t+1?t+n-1:maxh+t-1;safety(n,lim,t);auto a=init(t,n);int k=-1;for(int h=0;h<=lim;h++){
  if(h>=t){if(!good(a.v[a.empty()],t,n,mode)){cerr<<"prefix fails t="<<t<<" n="<<n<<" h="<<h<<" lo="<<str(lo(a.v[a.empty()],t,n,mode))<<" hi="<<str(hi(a.v[a.empty()],t,n))<<'\n';return -1;}}
  if(n>t+1&&h>=t&&h<=maxh){auto c=check(a,n,mode);if(verbose)cout<<"h="<<h<<" L="<<a.L<<" states="<<c.states<<" bad="<<c.bad<<" lo="<<str(c.minLo)<<" hi="<<str(c.minHi)<<endl;
   if(!c.bad){k=h;for(int j=1;j<t;j++)assert(good(prefix_more(a,n,j),t,n,mode));break;}}
  if(h<lim && (n==t+1||h<maxh))a=stepLayer(a,n);else break;
 }
 if(n==t+1){cout<<"one-hole t="<<t<<" n="<<n<<" period "<<n<<" PASS\n";return 0;}
 cout<<"t="<<t<<" n="<<n<<" k="<<k<<(k>=0?" PASS":" FAIL")<<endl;return k;
}

struct Pair { I l=0,h=0; };
Pair scores(W w,int t,int n,int mode){return {lo(w,t,n,mode),hi(w,t,n)};}
bool diffs_good(Pair *x,int d,int mode){
 // In the Newton/binomial basis, the coefficients are the leading
 // elements of successive forward difference rows.
 for(int j=0;j<=d;j++){
   if(x[0].l<(j==0&&mode?1:0)||(mode!=1&&x[0].h<0))return false;
   for(int i=0;i<d-j;i++){x[i].l=x[i+1].l-x[i].l;x[i].h=x[i+1].h-x[i].h;}
 }
 return true;
}
int run_symbolic(int t,int N,int k,int mode){
 assert(N>=(t+k)*t);int deg=k+1,md=t+k,ns=powi((k+1)*t+1,t),L=(k+1)*t;
 // A coefficient of a forward difference is at most 2^md times a
 // sample bound. Check this by multiplication without overflow.
 I bound=1,cap=I(1)<<124;for(int j=0;j<md;j++){assert(bound<cap/(N+md));bound*=N+md;}assert(bound<cap/(t+1));bound*=t+1;for(int j=0;j<=md+2;j++){assert(bound<cap/2);bound*=2;}
 vector<Pair> evals(size_t(ns)*(deg+1));
 vector<vector<Pair>> pref(k);for(int m=t;m<t+k;m++)pref[m-t].resize(m+2);
 for(int z=0;z<=md;z++){
   int n=N+z;auto a=init(t,n);
   for(int h=0;h<=k;h++){
     if(h>=t && z<=h+1)pref[h-t][z]=scores(a.v[a.empty()],t,n,mode);
     if(h<k)a=stepLayer(a,n);
   }
   assert(a.L==L&&int(a.v.size())==ns);
   if(z<=deg){
     for(int id=0;id<ns;id++)evals[size_t(id)*(deg+1)+z]=scores(a.v[id],t,n,mode);
   }
   for(int j=1;j<t;j++){int m=k+j;if(z<=m+1)pref[m-t][z]=scores(prefix_more(a,n,j),t,n,mode);}
   cout<<"symbolic sample n="<<n<<" complete"<<endl;
 }
 size_t states=0,bad=0;array<int,8>q;int sent;vector<Pair> tmp(deg+1);
 for(int id=0;id<ns;id++)if(decode(id,t,L,q,sent)){
   states++;auto *x=&evals[size_t(id)*(deg+1)];
   copy(x,x+deg+1,tmp.begin());
   if(!diffs_good(tmp.data(),deg,mode)){bad++;if(bad<=4)cout<<"state diff FAIL id="<<id<<" Nlo="<<str(x[0].l)<<" Nhi="<<str(x[0].h)<<endl;}
 }
 for(int m=t;m<t+k;m++)if(!diffs_good(pref[m-t].data(),m+1,mode)){bad++;cout<<"prefix diff FAIL m="<<m<<endl;}
 cout<<"symbolic t="<<t<<" N="<<N<<" k="<<k<<" states="<<states<<" prefixes="<<k<<" failures="<<bad<<endl;
 return bad!=0;
}
int main(int argc,char**argv){assert(argc>=5);string kind=argv[1];int t=stoi(argv[2]),mode=stoi(argv[3]),n=stoi(argv[4]);int maxh=argc>5?stoi(argv[5]):20;
 if(kind=="symbolic")return run_symbolic(t,n,maxh,mode);
 if(kind=="probe")return run_finite(t,n,mode,maxh,true)<0;
 if(kind=="range"){int end=argc>6?stoi(argv[6]):n;for(int m=n;m<=end;m++)if(run_finite(t,m,mode,maxh,false)<0)return 1;return 0;}
 assert(false);
}
