// Exact normalized active-determinant certificate: sparse permutation products.
// g++ -O3 -std=c++17 sgs8.cpp -pthread -lgmpxx -lgmp -o sgs8
#include <gmpxx.h>
#include <algorithm>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <mutex>
#include <numeric>
#include <thread>
#include <vector>
using namespace std;
using Z=mpz_class;
using Poly=vector<Z>;
struct Factor{int i,j,v;};
struct Perm{int cost,sign; vector<Factor> fac; vector<int> surplus;};
struct Shape{vector<int>I,J,core,down,balanced;int delta; vector<Perm> perms;bool split=false; int mincost;};
int bmax=8,dmax=5;
int rootcount(int D){return D<0?0:((D+2)*(D+2))/4;}
vector<int> roots(const Shape&t,int k){vector<int> r;int D=2*k-t.delta,P=k-t.delta;if(P<0)return r;for(int d=0;d<=D;d++)for(int j=0;j<=min(P,(D-d)/2);j++)r.push_back(d);return r;}
vector<Shape> generate(){
 vector<Shape> ts;
 for(int m=1;m<=bmax+dmax;m++)for(int p=0;p<=min(m,dmax);p++){
  const int N=m+p;vector<int> lab,flow;
  function<void(int,int,int,int,int,int)> labels=[&](int R,int C,int B,int f,int c,int mincost){
   if(mincost>dmax)return;
   if(R+C+B==0){
    if(f||m-c>bmax)return;
    int gmax=(bmax-m+c)/2+1;
    vector<int> v{0};
    function<void(int,int)> gaps=[&](int a,int cost){
     if(a==N-1){Shape t;t.delta=cost;
      for(int k=0;k<N;k++){if(lab[k]!=-1)t.I.push_back(v[k]);if(lab[k]!=1)t.J.push_back(v[k]);if(lab[k]==0&&flow[k]!=0)t.core.push_back(v[k]);}
      if(t.J<t.I)return;
      for(int a=0;a<N-1;a++)if(!flow[a])t.balanced.push_back(v[a]);
      for(int a=0;a<N-1;a++)if(flow[a]<0)for(int h=v[a];h<v[a+1];h++)for(int k=0;k<-flow[a];k++)t.down.push_back(h);
      ts.push_back(move(t));return;
     }
     int maxgap=flow[a]?(dmax-cost)/abs(flow[a]):gmax;
     for(int g=1;g<=maxgap;g++){v.push_back(v.back()+g);gaps(a+1,cost+g*abs(flow[a]));v.pop_back();}
    };gaps(0,0);return;
   }
   auto push=[&](int l,int rr,int cc,int bb){lab.push_back(l);flow.push_back(f+l);labels(rr,cc,bb,f+l,c+(l==0&&f!=0),mincost+abs(f+l));lab.pop_back();flow.pop_back();};
   if(R)push(1,R-1,C,B);if(C)push(-1,R,C-1,B);if(B)push(0,R,C,B-1);
  };labels(p,p,m-p,0,0,0);
 }
 return ts;
}
void prepare(Shape&t){
 int m=t.I.size();vector<int>P(m),v(m),minval(m+1,0);vector<vector<int>> val(m,vector<int>(m));
 for(int a=m-1;a>=0;a--){for(int j=0;j<m;j++)val[a][j]=(t.I[a]==t.J[j]&&binary_search(t.core.begin(),t.core.end(),t.I[a]))?0:max(1,abs(t.I[a]-t.J[j]));minval[a]=minval[a+1]+*min_element(val[a].begin(),val[a].end());}
 vector<bool> crossed(t.balanced.size()); t.mincost=bmax+1;
 function<void(int,int,int,int)> walk=[&](int a,int mask,int cost,int inv){
  if(cost+minval[a]>bmax)return;
  if(a==m){
   for(size_t h=0;h<t.balanced.size();h++)if(!crossed[h])for(int j=0;j<m;j++)if((t.I[j]<=t.balanced[h])!=(t.J[P[j]]<=t.balanced[h])){crossed[h]=true;break;}
   Perm p;p.cost=cost;p.sign=inv%2?-1:1;t.mincost=min(t.mincost,cost);
   vector<int> down;
   for(int j=0;j<m;j++){int u=t.I[j],w=t.J[P[j]];p.fac.push_back({min(u,w),max(u,w),v[j]});for(int h=w;h<u;h++)down.push_back(h);}
   sort(down.begin(),down.end());set_difference(down.begin(),down.end(),t.down.begin(),t.down.end(),back_inserter(p.surplus));
   assert(down.size()==t.down.size()+p.surplus.size());
   // Higher valuation factors first reduce intermediate polynomial length.
   sort(p.fac.begin(),p.fac.end(),[](auto a,auto b){return a.v>b.v;});
   t.perms.push_back(move(p));return;
  }
  for(int j=0;j<m;j++)if(!(mask&(1<<j))&&cost+val[a][j]+minval[a+1]<=bmax){P[a]=j;v[a]=val[a][j];walk(a+1,mask|(1<<j),cost+v[a],inv+__builtin_popcount((unsigned)mask>>(j+1)));}
 };walk(0,0,0,0);
 t.split=!t.perms.empty()&&find(crossed.begin(),crossed.end(),false)!=crossed.end();
}
struct Factory{
 int N;Z q;vector<Z> pw,gh;vector<vector<Z>> qb;vector<vector<Poly>> cut,K;vector<Z> U0,U1;
 Factory(int n,const Z&Q,bool majorant=false):N(n),q(Q){
  int maxexp=N*bmax+bmax*bmax+4*bmax+8;
  pw.resize(maxexp+1);pw[0]=1;for(int i=1;i<=maxexp;i++)pw[i]=pw[i-1]*q;
  qb.assign(N+1,vector<Z>(bmax+1));qb[0][0]=1;
  for(int u=1;u<=N;u++){qb[u][0]=1;for(int l=1;l<=min(u,bmax);l++)qb[u][l]=qb[u-1][l]+pw[u-l]*qb[u-1][l-1];}
  auto qm=[&](int h)->Z{return majorant?Z(h?2:0):Z(pw[h]-1);};
  gh.resize(bmax+1);gh[0]=1;for(int h=1;h<=bmax;h++)gh[h]=gh[h-1]*pw[h-1]*qm(h);
  cut.assign(bmax+1,vector<Poly>(N+1));
  for(int l=0;l<=bmax;l++)if(l<=N){cut[l][l]=Poly(bmax+1);cut[l][l][0]=1;
   for(int u=l+1;u<=N;u++){cut[l][u]=cut[l][u-1];Z z=qm(u-1);for(int j=1;j<=bmax;j++)if(cut[l][u-1][j-1]!=0)cut[l][u][j]+=z*cut[l][u-1][j-1];}}
  K.assign(N+1,vector<Poly>(bmax+1,Poly(bmax+1)));
  for(int u=0;u<=N;u++)for(int v=u;v<=min({N,u+bmax,2*u});v++){
   int d=v-u;Poly& out=K[u][d];
   for(int l=d;l<=min(u,bmax);l++)for(int h=0;h<=min(l,u-l);h++){
    int t=d+h;if(t>l)continue;
    Z w=pw[l*(l-1)/2+(u-h)*(l-t)]*qb[u][l]*qb[l][h]*qb[u-l][h]*gh[h]*qb[l][t];
    for(int j=0;j+l<=bmax;j++)if(cut[l][u][j]!=0)out[l+j]+=w*cut[l][u][j];}}
  for(int h=0;h<N;h++){U0.push_back(pw[h]*qm(h+1));U1.push_back(qm(h));}
  qb.clear();cut.clear();gh.clear();
 }
 const Z& at(int u,int v,int k)const{assert(0<=u&&u<=v&&v<=N&&v-u<=bmax);return K[u][v-u][k];}
};
Poly eval(const Shape&t,int n,const Factory&f){
 Poly a(bmax+1);
 for(const auto&p:t.perms){
  int cap=bmax-p.cost;
  Poly z(cap+1);z[0]=1;
  for(auto e:p.fac){Poly next(cap+1);for(int i=0;i<=cap;i++)if(z[i]!=0)for(int j=0;j+i<=cap;j++){const Z& y=f.at(n+e.i,n+e.j,e.v+j);if(y!=0)next[i+j]+=z[i]*y;}z.swap(next);}
  Z w=1;for(int h:p.surplus){int j=n+h;for(int k=cap;k>=1;k--)z[k]+=f.U1[j]*z[k-1];w*=f.U0[j];}
  if(p.sign<0)w=-w;for(int k=0;k<=cap;k++)if(z[k]!=0)a[k+p.cost]+=w*z[k];
 }
 return a;
}
// All coefficients bounded by the l1 majorant. Balanced radix recovery.
vector<Z> unpack(const Z&z,unsigned long w){
 if(z==0)return {};Z absz=z>=0?z:-z;size_t len=0;
 size_t limbs=(mpz_sizeinbase(absz.get_mpz_t(),2)+63)/64,chunk=w/64;
 vector<uint64_t> a(limbs+chunk+1,0);mpz_export(a.data(),&len,-1,8,0,0,absz.get_mpz_t());
 size_t groups=(len+chunk-1)/chunk;Z base=Z(1)<<w,half=Z(1)<<(w-1),c;int carry=0;
 vector<Z> p;p.reserve(groups+1);
 for(size_t i=0;i<groups;i++){mpz_import(c.get_mpz_t(),chunk,-1,8,0,0,a.data()+i*chunk);c+=carry;if(c>=half){c-=base;carry=1;}else carry=0;p.push_back(z>=0?c:-c);}
 if(carry)p.push_back(z>=0?Z(1):Z(-1));while(!p.empty()&&p.back()==0)p.pop_back();return p;
}
thread_local long long qpos=0,zeros=0,peelsteps=0,maxpeel=0,monomial_success=0,monomial_fallback=0;
bool shifted_positive(vector<Z> a){size_t n=a.size();for(size_t lo=0;lo<n;lo++){bool ok=true;for(size_t i=lo;i<n;i++)if(a[i]<0){ok=false;break;}if(ok){qpos++;peelsteps+=lo;maxpeel=max(maxpeel,(long long)lo);return true;}for(size_t i=n-1;i>lo;i--)a[i-1]+=a[i];if(a[lo]<0)return false;}return true;}
bool positive(const Z&z,unsigned long w){if(z==0){zeros++;return true;}if(z<0)return false;auto a=unpack(z,w);size_t v=0;while(v<a.size()&&a[v]==0)v++;if(v&&v<a.size()){if(shifted_positive(vector<Z>(a.begin()+v,a.end()))){monomial_success++;return true;}monomial_fallback++;}return shifted_positive(move(a));}
void printvec(const vector<int>&v){cout<<'[';for(int i:v)cout<<i<<',';cout<<']';}
int main(int argc,char**argv){
 if(argc>1)bmax=stoi(argv[1]);if(argc>2)dmax=stoi(argv[2]);else dmax=bmax-3;
 int start=argc>3?stoi(argv[3]):0,finish=argc>4?stoi(argv[4]):100000000;
 auto ts=generate();int N=0;long long perms=0,nontrivial=0,split=0,empty=0;map<int,int> counts,countsNontrivial;
 for(auto&t:ts){prepare(t);counts[t.delta]++;if(t.perms.empty()){empty++;continue;}if(t.split){split++;t.perms.clear();continue;}perms+=t.perms.size();nontrivial++;countsNontrivial[t.delta]++;N=max(N,bmax+(int)roots(t,bmax).size()-1+max(t.I.back(),t.J.back()));}
 cerr<<"templates="<<ts.size()<<" irreducible permutations="<<perms<<" max index="<<N<<" by delta";for(auto[k,v]:counts)cerr<<' '<<k<<':'<<v;cerr<<endl;cerr<<"nontrivial="<<nontrivial<<" split="<<split<<" empty="<<empty<<" by delta";for(auto[k,v]:countsNontrivial)cerr<<' '<<k<<':'<<v;cerr<<endl;
 if(finish==0)return 0;
 ts.erase(remove_if(ts.begin(),ts.end(),[](const Shape&t){return t.split||t.perms.empty();}),ts.end());
 // Compute a coefficientwise l1 majorant for the *normalized* determinants.
 // All entries in scalar factory are majorants with each q^h -> 1, q^h-1 -> 2 (except h=0 -> 0).
 // The sum of norms of the signed permutation terms bounds every coefficient.
 // For every upper entry use its maximum coefficient norm over all finite indices, separately by displacement.
 // Each surplus cut contributes 2(1+2B), and its count is <= bmax/2.
 Z bound=1;
 {Factory scalar(N,1,true);vector<Poly> maxima(bmax+1,Poly(bmax+1));for(int u=0;u<=N;u++)for(int v=u;v<=min(N,u+bmax);v++)for(int k=0;k<=bmax;k++)maxima[v-u][k]=max(maxima[v-u][k],scalar.at(u,v,k));
  for(auto&t:ts){Poly sum(bmax+1);for(auto&p:t.perms){int cap=bmax-p.cost;Poly z(cap+1);z[0]=1;
    for(auto e:p.fac){Poly next(cap+1);for(int i=0;i<=cap;i++)for(int j=0;j+i<=cap;j++)next[i+j]+=z[i]*maxima[e.j-e.i][e.v+j];z.swap(next);}
    for(int h:p.surplus){for(int k=cap;k>=1;k--)z[k]+=2*z[k-1];for(Z& x:z)x*=2;}
    for(int k=0;k<=cap;k++)sum[k+p.cost]+=z[k];
   }for(auto&x:sum)bound=max(bound,x);}
 }
 bound <<= rootcount(2*bmax); // every E-q^d step at most doubles the coefficient l1 norm
 unsigned long w=mpz_sizeinbase(bound.get_mpz_t(),2)+2;w=(w+63)/64*64;
 cerr<<"balanced packing width="<<w<<" bits; bound bit length="<<mpz_sizeinbase(bound.get_mpz_t(),2)<<endl;
 auto t0=chrono::steady_clock::now();Factory f(N,Z(1)<<w);
 cerr<<"entries prepared in "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<" sec"<<endl;
 const int end=min(finish,(int)ts.size()),nt=argc>5?stoi(argv[5]):4;const double budget=argc>6?stod(argv[6]):1e9;
 const auto workstart=chrono::steady_clock::now();
 struct Stats{long long checks=0,initial=0,transforms=0,qpos=0,zeros=0,mono=0,fallback=0,peel=0,maxpeel=0;map<int,int> passed;};
 vector<Stats> stats(nt);atomic<int> next(start);atomic<bool> failed(false);mutex out;
 auto worker=[&](int tid){auto& st=stats[tid];while(!failed.load()){
   if(chrono::duration<double>(chrono::steady_clock::now()-workstart).count()>budget)break;
   int h=next.fetch_add(1);if(h>=end)break;const auto&t=ts[h];int M=roots(t,bmax).size();vector<Poly> vals;vals.reserve(M);
   auto failure=[&](const char*label,int n,int k,const Z&z){lock_guard<mutex> lk(out);failed=true;cout<<"FAIL "<<label<<" template="<<h<<" index="<<n<<" B="<<k;printvec(t.I);printvec(t.J);printvec(t.core);cout<<endl;};
   for(int n=0;n<bmax;n++){auto p=eval(t,n,f);for(int k=0;k<=bmax;k++){st.initial++;if(!positive(p[k],w)){failure("initial",n,k,p[k]);return;}}}
   for(int n=bmax;n<bmax+M;n++)vals.push_back(eval(t,n,f));
   for(int k=0;k<=bmax;k++){auto rs=roots(t,k);if(rs.empty()){for(auto&p:vals)assert(p[k]==0);continue;}vector<Z> a;for(size_t n=0;n<rs.size();n++)a.push_back(vals[n][k]);
    for(size_t j=0;j<rs.size();j++){st.checks++;if(!positive(a[0],w)){failure("transformed",j,k,a[0]);return;}for(size_t i=0;i+1<a.size();i++){if(a[i]!=0)a[i]=a[i+1]-(a[i]<<(w*rs[j]));else a[i]=a[i+1];st.transforms++;}a.pop_back();}}
   st.passed[t.delta]++;{lock_guard<mutex> lk(out);cerr<<"PASS template "<<h<<" delta="<<t.delta<<endl;}}
   st.qpos=qpos;st.zeros=zeros;st.mono=monomial_success;st.fallback=monomial_fallback;st.peel=peelsteps;st.maxpeel=maxpeel;};
 vector<thread> threads;for(int i=0;i<nt;i++)threads.emplace_back(worker,i);for(auto&th:threads)th.join();if(failed)return 1;
 Stats total;for(auto&s:stats){total.checks+=s.checks;total.initial+=s.initial;total.transforms+=s.transforms;total.qpos+=s.qpos;total.zeros+=s.zeros;total.mono+=s.mono;total.fallback+=s.fallback;total.peel+=s.peel;total.maxpeel=max(total.maxpeel,s.maxpeel);for(auto[k,v]:s.passed)total.passed[k]+=v;}
 int stop=min(end,next.load()),ncompleted=0;for(auto[k,v]:total.passed)ncompleted+=v;assert(ncompleted==stop-start);
 cout<<"PASS templates "<<start<<".."<<stop-1<<" by delta";for(auto[k,v]:total.passed)cout<<' '<<k<<':'<<v;cout<<" initial="<<total.initial<<" transformed="<<total.checks<<" recurrence operations="<<total.transforms<<" q-positive="<<total.qpos<<" zero="<<total.zeros<<" monomial-success="<<total.mono<<" monomial-fallback="<<total.fallback<<" peelsteps="<<total.peel<<" maxpeel="<<total.maxpeel<<endl;
}
