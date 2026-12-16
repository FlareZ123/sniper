// Exact conditional rank-one BGGH whole-envelope atom screen (Agent 7).
// C++17; stdin rows: m M u N1 N2 ... (A125 actual-24-63.tsv format).
// No search cutoff is interpreted as exclusion. Only integer arithmetic.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <tuple>
#include <utility>
#include <vector>
using namespace std;
using ll=long long;
int F(int n){return 1+(n+1)*(n+1)/4;}
int Q(int n){return n*(n+1)/2;}
int cd(int a,int b){assert(b>0);return a<=0?0:(a+b-1)/b;}
int Z(int c,int C){assert(c>=0&&C>0);int v=c/C,r=c%C;return max(c+1,1+(C-r)*(F(v)-1)+r*(F(v+1)-1));}
bool prime(int h){if(h<2)return false;for(int d=2;d*d<=h;++d)if(h%d==0)return false;return true;}
int mod(int x,int h){x%=h;return x<0?x+h:x;}
struct Div{int h,q,am,B;bool isp;};
struct Row{
 int m,M,u,N,e,d,alpha,p,s;vector<Div>D;
 Row(int m_,int M_,int u_,int N_):m(m_),M(M_),u(u_),N(N_),e(m+u+1),d(M-N),alpha(N-F(m-1)),p((m-u)/2),s((m+u)/2){
  assert(m>=24&&M%2==0&&u>0&&u<=m&&(m-u)%2==0&&N>=M/2&&N<M&&N<F(m)&&N>F(m-1));
  for(int h=2;h<M;++h)if(M%h==0){int q=M/h,am=-1;for(int a=0;a<m&&a<=(h%2?h-1:h/2-1);++a)if(F(a)<h&&q*F(a)<=N)am=a;D.push_back({h,q,am,m,prime(h)});}
  for(auto &d0:D)for(auto &z:D)if(z.h%d0.h==0){int h=z.h,q=z.q,C=h%2?h:h/2;for(int a=0;a<=z.am;++a){int L=h%2?F(a):max(F(a),h/2);if(q*L>N)continue;int z0=min(q,(N-q*L)/(h-L)+1),c=0;while(c<=m&&Z(c,C)<z0)++c;d0.B=min(d0.B,m-a-c);}}
 }
 int budget(int h)const{if(h==M)return m;for(auto &d0:D)if(d0.h==h)return d0.B;assert(false);return -1;}
 // Balanced top-K marginal cap across k selected oriented odd bins.
 int maxbins(const Div&z,int a,int k)const{
  int h=z.h,B=z.B,cap=B>=2?h-F(a):h;
  if(cap<=0)return 0;
  int U=min(k*cap,m-a);if(k>=2&&B>=4)U=min(U,k*(h/2)+1);
  if(!z.isp||B<2)return U;
  int K=B/2,lo=0,hi=U;
  auto ok=[&](int T){int v=T/k,r=T%k,left=K,gain=0;for(int x=v;x>0&&left;--x){int n=0;if((v-x)%2==0)n+=r;if((v-1-x)%2==0&&x<=v-1)n+=k-r;int t=min(left,n);gain+=t*x;left-=t;}return gain<h-F(a);};
  while(lo<hi){int mid=(lo+hi+1)/2;if(ok(mid))lo=mid;else hi=mid-1;}return lo;
 }
 int gap()const{
  int answer=M;
  for(auto &z:D){int h=z.h,q=z.q,best=q;if(q<=3)continue;
   for(int a=0;a<=z.am;++a){int o=min(2*a+1,a+u+1);for(int eps=0;eps<=(q%2==0);++eps){
    int hi=min(s,(q-2-eps)/2);if(hi<1)continue;
    auto enough=[&](int k){int C=1+eps+2*k;if(h%2==0)return min(C*h/2+1,min(o,h/2+1)+eps*(h/2+1)+k*h)>=e;return (eps?h:min(o,h))+2*maxbins(z,a,k)>=e;};
    if(!enough(hi))continue;
    int lo=1;while(lo<hi){int mid=(lo+hi)/2;if(enough(mid))hi=mid;else lo=mid+1;}best=min(best,1+eps+2*lo);
   }}
   if(best<q)answer=min(answer,(best-1)*h);
  }
  return answer;
 }
 // Uses Vosper, exact symmetric ball parity (at most one remaining loss).
 // If actual |2E|>=D2, these shell capacities are lower bounds.
 bool boundary_ok(int D2)const{
  int prev=0,k0=0;ll W=0,total=0;for(int j=1;j<=M;++j){int k;
   if(j==1)k=e-1;
   else if(prev>=M-2)k=M-1;
   else if(j==2)k=min(M-1,D2-1);
   else k=max(prev,min(M-2,D2-1+(j-2)*(e+1)-(D2%2)));
   int t=min(k,2*d-1);W+=1LL*j*(t-k0);k0=t;
   if(1LL*d*(t-d+1)>1LL*alpha*W)return false;
   total+=1LL*(k-prev)*min(d,j*alpha);prev=k;
   if(k==M-1)return total>=1LL*d*N;
  }assert(false);return false;
 }
 int doubling()const{int lo=min(M-1,2*e),hi=M;if(!boundary_ok(lo))return lo-1;while(lo<hi){int mid=(lo+hi+1)/2;if(boundary_ok(mid))lo=mid;else hi=mid-1;}return lo;}
 bool nofull()const{for(auto &z:D)if(z.h%2&&z.h<=e&&z.B<2)return false;return true;}
};
struct Run{int j,i,n;};
struct Group{
 int h,q,c,M,t;vector<int> negs;vector<vector<int>> shifts;
 Group(int h_,int q_,int c_):h(h_),q(q_),c(c_),M(h*q),t(-1),negs(M),shifts(M){
  assert(gcd(gcd(h,q),c)%2==1);
  for(int x=0;x<M;++x){int j=x/h,i=x%h;negs[x]=(j?q-j:0)*h+mod(-i-(j?c:0),h);if(x&&negs[x]==x){assert(t<0);t=x;}}
  assert(t>=0);
 }
 int add(int x,int y)const{int j=x/h+y/h;return (j%q)*h+((x%h+y%h+(j>=q?c:0))%h);}
 const vector<int>&shift(int x){auto&a=shifts[x];if(a.empty()){a.resize(M);for(int y=0;y<M;++y)a[y]=add(x,y);}return a;}
 Run negative(Run x)const{int last=x.j*h+mod(x.i+x.n-1,h),z=negs[last];return {z/h,z%h,x.n};}
 int intervals(const vector<Run>&r)const{
  vector<tuple<int,int,int>>v;v.reserve(2*r.size());for(auto x:r){int a=mod(x.i,h),n=min(h,x.n);if(a+n<=h)v.emplace_back(x.j,a,a+n);else{v.emplace_back(x.j,a,h);v.emplace_back(x.j,0,a+n-h);}}
  sort(v.begin(),v.end());int ans=0,j=-1,b=0;for(auto [k,l,u]:v){if(k!=j){j=k;b=0;}if(u>max(l,b))ans+=u-max(l,b);b=max(b,u);}return ans;
 }
 int doubles(const vector<Run>&r)const{vector<Run>v;for(size_t a=0;a<r.size();++a)for(size_t b=a;b<r.size();++b){int j=r[a].j+r[b].j;v.push_back({j%q,mod(r[a].i+r[b].i+(j>=q?c:0),h),min(h,r[a].n+r[b].n-1)});}return intervals(v);}
};
struct Support{vector<uint8_t>a;int n;Support(int M):a(M),n(1){a[0]=1;}};
Support extend(Group&g,const Support&A,int x){Support B=A;auto&sh=g.shift(x);for(int y=0;y<g.M;++y)if(A.a[y]&&!B.a[sh[y]]){B.a[sh[y]]=1;++B.n;}return B;}
// All prime-order elements, one representative per cyclic prime subgroup.
vector<int> prime_generators(Group&g){vector<int>out;vector<uint8_t>seen(g.M);for(int x=1;x<g.M;++x)if(!seen[x]){int k=1,y=x;while(y){y=g.add(y,x);++k;}if(!prime(k))continue;out.push_back(x);y=x;while(y){seen[y]=1;y=g.add(y,x);}}return out;}
bool periodic(Group&g,const Support&A,const vector<int>&pg){if(A.n==g.M)return true;for(int x:pg){auto&sh=g.shift(x);bool same=true;for(int y=0;y<g.M;++y)if(A.a[y]!=A.a[sh[y]]){same=false;break;}if(same)return true;}return false;}
// A valid antisymmetric intact paired half: weak BGGH triangular theorem;
// even cardinality is strong, and the s<=3 cases are elementary.
int paired_lower(int n){return max(F(n),Q(n)+(n%2==0||n<=3));}
struct Stats{ll shapes=0,doubles=0,legal=0,base=0,nodes=0,hits=0,cuts=0;};
struct Search{
 const Row&r;int D2,runs,baseExact=-1;Stats st;bool stop=false;ll nodeLimit;
 Search(const Row&r_,int D2_,ll lim):r(r_),D2(D2_),runs(D2-2*r.e+2),nodeLimit(lim){}
 bool dfs(Group&g,const vector<int>&cand,const vector<int>&pg,int i,int left,const Support&A){
  if(++st.nodes>nodeLimit){++st.cuts;return true;}
  if(A.n+paired_lower(left)-1>r.N)return false;
  if(left==0){if(!periodic(g,A,pg)){++st.hits;return true;}return false;}
  if(int(cand.size())-i<left)return false;
  if(A.n<F(r.m-left))return false; // a proper actual subset of S
  if(periodic(g,A,pg))return false;
  for(int j=i;j<=int(cand.size())-left;++j){auto B=extend(g,A,g.negs[cand[j]]);if(dfs(g,cand,pg,j+1,left-1,B))return true;}
  return false;
 }
 bool shape(Group&g,const vector<Run>&v){
  ++st.shapes;if(g.intervals(v)!=r.e||g.doubles(v)>D2)return false;++st.doubles;
  vector<uint8_t>E(g.M);for(auto z:v)for(int a=0;a<z.n;++a)E[z.j*g.h+mod(z.i+a,g.h)]=1;
  if(!E[0]||E[g.t])return false;
  vector<int>dirs,cand;for(int x=1;x<g.M;++x)if(E[x]){
   if(!E[g.negs[x]])return false;
   int y=g.add(x,g.t);if(E[y]&&y!=g.negs[x])return false;
   if(x<g.negs[x]){dirs.push_back(x);if(y!=g.negs[x])cand.push_back(x);}
  }
  if(int(dirs.size())!=r.s||int(cand.size())<r.p)return false;
  ++st.legal;Support A(g.M);
  for(int x:dirs){A=extend(g,A,x);if(A.n+paired_lower(r.p)-1>r.N)return false;}
  if((baseExact>=0&&A.n!=baseExact)||(r.p>0&&A.n<F(r.s))||A.n+paired_lower(r.p)-1>r.N)return false;
  ++st.base;auto pg=prime_generators(g);
  if(periodic(g,A,pg))return false;
  return dfs(g,cand,pg,0,r.p,A);
 }
 // Enumerate all presentations generated by one run step and a generator
 // of the cyclic run quotient. At most four runs => at most one reflected
 // pair and at most one even invariant run (in addition to the central run).
 bool run(){
  assert(runs>=2&&runs<=4);
  for(int h=2;h<=r.M;++h)if(r.M%h==0){int q=r.M/h,g0=gcd(h,q);
   // h=2 cannot be an atom direction: at most one full 2-coset,
   // hence boundary at least e-2>4.
   if(h==2)continue;
   for(int c=0;c<g0;++c)if(gcd(g0,c)%2==1){Group g(h,q,c);
    for(int a=0;a<=r.s;++a){int central=2*a+1;if(central>=h)continue;
     for(int w=0;w<=r.s-a;++w){int b=r.s-a-w;if(!w&&!b)continue;if(1+(w>0)+2*(b>0)>runs)continue;if(2*w>=h||b>=h)continue;
      vector<Run>v{{0,mod(-a,h),central}};
      vector<int>ej;if(!w)ej={-1};else{ej={0};if(q%2==0)ej.push_back(q/2);}
      for(int je:ej){vector<int>ei;if(!w)ei={-1};else for(int i=0;i<h;++i)if(mod(2*i+(je?c:0)+2*w-1,h)==0)ei.push_back(i);
       for(int ie:ei){if(w)v.push_back({je,ie,2*w});
        if(!b){if(gcd(q,max(0,je))==1&&shape(g,v))return true;}
        else{
         vector<int>pj{1%q};if(w&&q%2==0&&(q/2)%2==1&&je==q/2)pj.push_back(2%q);
         for(int j:pj)if(gcd(gcd(q,j),max(0,je))==1)for(int i=0;i<h;++i){Run z{j,i,b},nz=g.negative(z);if(tie(z.j,z.i)>tie(nz.j,nz.i))continue;v.push_back(z);v.push_back(nz);if(shape(g,v))return true;v.pop_back();v.pop_back();}
        }
        if(w)v.pop_back();
       }
      }
     }
    }
   }
  }
  return false;
 }
};
int main(int argc,char**argv){ll lim=argc>1?atoll(argv[1]):2000000;ll rows=0,ns=0,closed=0,closedN=0,atomRows=0,atomN=0,boundaryN=0,skipN=0;Stats all;
 string line;while(getline(cin,line)){if(line.empty()||line[0]=='#')continue;istringstream in(line);int m,M,u,N;if(!(in>>m>>M>>u))return 2;vector<int>left;bool atom=false;int count=0;while(in>>N){++ns;++count;Row r(m,M,u,N);int gap=r.gap();if(r.e>M/2||gap<=r.e+1){left.push_back(N);++skipN;continue;}int D2=r.doubling();if(D2<2*r.e){++boundaryN;continue;}int mu=D2-2*r.e;
  if(mu>2||D2>M-2||gap<=D2-r.e||r.e>=M-(mu+4)*(mu+3)/2||!r.nofull()){left.push_back(N);++skipN;continue;}
  atom=true;++atomN;Search s(r,D2,lim);bool unresolved=s.run();if(unresolved)left.push_back(N);auto z=s.st;all.shapes+=z.shapes;all.doubles+=z.doubles;all.legal+=z.legal;all.base+=z.base;all.nodes+=z.nodes;all.hits+=z.hits;all.cuts+=z.cuts;
  cerr<<"atom "<<m<<' '<<M<<' '<<u<<' '<<N<<" gap="<<gap<<" D2="<<D2<<" shapes="<<z.shapes<<" dbl="<<z.doubles<<" legal="<<z.legal<<" base="<<z.base<<" nodes="<<z.nodes<<" hit="<<z.hits<<" cut="<<z.cuts<<" closed="<<!unresolved<<'\n';
 }
 ++rows;if(atom)++atomRows;closedN+=count-left.size();if(left.empty())++closed;else{cout<<m<<'\t'<<M<<'\t'<<u;for(int n:left)cout<<'\t'<<n;cout<<'\n';}
 }
 cerr<<"SUMMARY rows="<<rows<<" N="<<ns<<" closed="<<closed<<" closedN="<<closedN<<" atomRows="<<atomRows<<" atomN="<<atomN<<" boundaryN="<<boundaryN<<" skippedN="<<skipN<<" shapes="<<all.shapes<<" doubles="<<all.doubles<<" legal="<<all.legal<<" base="<<all.base<<" nodes="<<all.nodes<<" hits="<<all.hits<<" cuts="<<all.cuts<<'\n';
 return 0;
}
