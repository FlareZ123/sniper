// Exact all-translation certificate for fixed B bands of the central q-SGS kernel.
// g++ -O3 -std=c++17 shift-certificate-cut-agent20.cpp -pthread -lgmpxx -lgmp -o shiftcert_cut
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <tuple>
#include <thread>
#include <atomic>
#include <mutex>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using Z=mpz_class;
using Poly=vector<Z>;
struct Factor{int i,j,k;};
struct Term{int b,sgn;vector<Factor> fac;};
struct Template{vector<int>I,J,core,downcuts,balanced;int delta,T;bool split=false;vector<Term> terms;};
int bmax=5,dmax=2;
int rootcount(int D){return D<0?0:((D+2)*(D+2))/4;}
vector<int> roots(int D){vector<int> r;for(int d=0;d<=D;d++)for(int k=0;k<=(D-d)/2;k++)r.push_back(d);return r;}
int down(const Template&t){return (t.delta-t.T)/2;}
vector<int> tightroots(const Template&t,int k){
 vector<int> r;int D=2*k-t.delta,P=k-t.delta;
 if(P<0)return r;
 for(int d=0;d<=D;d++)for(int j=0;j<=min(P,(D-d)/2);j++)r.push_back(d);
 return r;
}
vector<Template> generate(){
 vector<Template> ts;
 for(int m=1;m<=bmax+dmax;m++)for(int p=0;p<=min(m,dmax);p++){
  const int N=m+p;vector<int> lab,flow;
  function<void(int,int,int,int,int,int)> labels=[&](int R,int C,int B,int f,int c,int mincost){
   if(mincost>dmax)return;
   if(R+C+B==0){
    if(f||m-c>bmax)return;
    int gmax=(bmax-m+c)/2+1;
    vector<int> v{0};
    function<void(int,int)> gaps=[&](int a,int cost){
     if(a==N-1){
      Template t;t.delta=cost;t.T=0;
      for(int k=0;k<N;k++){
       if(lab[k]!=-1)t.I.push_back(v[k]);
       if(lab[k]!=1)t.J.push_back(v[k]);
       if(lab[k]==0&&flow[k]!=0)t.core.push_back(v[k]);
      }
      t.T=accumulate(t.J.begin(),t.J.end(),0)-accumulate(t.I.begin(),t.I.end(),0);
      if(t.J<t.I)return; // normalized determinant is invariant under transpose
      for(int a=0;a<N-1;a++)if(!flow[a])t.balanced.push_back(v[a]);
      for(int a=0;a<N-1;a++)if(flow[a]<0)for(int h=v[a];h<v[a+1];h++)for(int k=0;k<-flow[a];k++)t.downcuts.push_back(h);
      ts.push_back(move(t));return;
     }
     int maxgap=flow[a]?(dmax-cost)/abs(flow[a]):gmax;
     for(int g=1;g<=maxgap;g++){
      v.push_back(v.back()+g);gaps(a+1,cost+g*abs(flow[a]));v.pop_back();
     }
    };gaps(0,0);return;
   }
   auto push=[&](int l,int rr,int cc,int bb){lab.push_back(l);flow.push_back(f+l);labels(rr,cc,bb,f+l,c+(l==0&&f!=0),mincost+abs(f+l));lab.pop_back();flow.pop_back();};
   if(R)push(1,R-1,C,B);if(C)push(-1,R,C-1,B);if(B)push(0,R,C,B-1);
  };labels(p,p,m-p,0,0,0);
 }
 return ts;
}
void genterms(Template& t){
 int m=t.I.size();vector<int>P(m),v(m),minval(m+1,0);vector<vector<int>> val(m,vector<int>(m));
 for(int a=m-1;a>=0;a--){for(int j=0;j<m;j++)val[a][j]=(t.I[a]==t.J[j]&&binary_search(t.core.begin(),t.core.end(),t.I[a]))?0:max(1,abs(t.I[a]-t.J[j]));minval[a]=minval[a+1]+*min_element(val[a].begin(),val[a].end());}
 vector<Factor> fac;vector<bool> crossed(t.balanced.size());
 function<void(int,int,int,int)> perms=[&](int a,int mask,int cost,int inv){
  if(cost+minval[a]>bmax)return;
  if(a==m){
   for(size_t h=0;h<t.balanced.size();h++)if(!crossed[h])for(int j=0;j<m;j++)if((t.I[j]<=t.balanced[h])!=(t.J[P[j]]<=t.balanced[h])){crossed[h]=true;break;}
   function<void(int,int,int)> rec=[&](int j,int sum,int remain){
    if(j==m){t.terms.push_back({sum,(inv%2)?-1:1,fac});return;}
    for(int k=v[j];k<=v[j]+remain;k++){
     if(k)fac.push_back({t.I[j],t.J[P[j]],k});
     rec(j+1,sum+k,remain-(k-v[j]));if(k)fac.pop_back();
    }
   };rec(0,0,bmax-cost);return;
  }
  for(int j=0;j<m;j++)if(!(mask&(1<<j))&&cost+val[a][j]+minval[a+1]<=bmax){P[a]=j;v[a]=val[a][j];perms(a+1,mask|(1<<j),cost+v[a],inv+__builtin_popcount((unsigned)mask>>(j+1)));}
 };perms(0,0,0,0);
 t.split=!t.terms.empty()&&find(crossed.begin(),crossed.end(),false)!=crossed.end();
}
Poly mul(const Poly&a,const Poly&b){Poly c(bmax+1);for(int i=0;i<=bmax;i++)if(a[i]!=0)for(int j=0;i+j<=bmax;j++)if(b[j]!=0)c[i+j]+=a[i]*b[j];return c;}
struct Factory{
 int N;Z q;vector<Z> pw,gh;vector<vector<Z>> qb;vector<vector<Poly>> cut,K;
 Factory(int n,const Z&Q,bool majorant=false):N(n),q(Q){
  int maxexp=N*bmax+bmax*bmax+4*bmax+8;
  pw.resize(maxexp+1);pw[0]=1;for(int i=1;i<=maxexp;i++)pw[i]=pw[i-1]*q;
  qb.assign(N+1,vector<Z>(bmax+1));qb[0][0]=1;
  for(int u=1;u<=N;u++){qb[u][0]=1;for(int l=1;l<=min(u,bmax);l++)qb[u][l]=qb[u-1][l]+pw[u-l]*qb[u-1][l-1];}
  auto qm=[&](int h)->Z{return majorant?Z(h?2:0):Z(pw[h]-1);};
  gh.resize(bmax+1);gh[0]=1;for(int h=1;h<=bmax;h++)gh[h]=gh[h-1]*pw[h-1]*qm(h);
  cut.assign(bmax+1,vector<Poly>(N+1));
  for(int l=0;l<=bmax;l++)if(l<=N){cut[l][l]=Poly(bmax+1);cut[l][l][0]=1;
   for(int u=l+1;u<=N;u++){
    cut[l][u]=cut[l][u-1];Z z=qm(u-1);
    for(int j=1;j<=bmax;j++)if(cut[l][u-1][j-1]!=0)cut[l][u][j]+=z*cut[l][u-1][j-1];
   }
  }
  K.assign(N+1,vector<Poly>(2*bmax+1,Poly(bmax+1)));
  for(int u=0;u<=N;u++)for(int v=u;v<=min({N,u+bmax,2*u});v++){
   int d=v-u;Poly& out=K[u][bmax+d];
   for(int l=d;l<=min(u,bmax);l++)for(int h=0;h<=min(l,u-l);h++){
    int t=d+h;if(t>l)continue;
    Z w=pw[l*(l-1)/2+(u-h)*(l-t)]*qb[u][l]*qb[l][h]*qb[u-l][h]*gh[h]*qb[l][t];
    for(int j=0;j+l<=bmax;j++)if(cut[l][u][j]!=0)out[l+j]+=w*cut[l][u][j];
   }
  }
  for(int u=0;u<=N;u++)for(int v=max(0,u-bmax);v<u;v++){
   Poly g(bmax+1);g[0]=1;Z w=pw[(u*(u-1)-v*(v-1))/2];
   for(int h=v;h<u;h++){
    Z z=qm(h);for(int k=bmax;k>=1;k--)g[k]+=z*g[k-1];w*=qm(h+1);
   }
   Poly a=mul(g,K[v][bmax+u-v]);for(Z& x:a)x*=w;K[u][bmax+v-u]=move(a);
  }
  qb.clear();cut.clear();gh.clear();
 }
 const Z& at(int u,int v,int k)const{assert(0<=u&&u<=N&&0<=v&&v<=N&&abs(u-v)<=bmax);return K[u][bmax+v-u][k];}
};
Poly eval(const Template&t,int n,const Factory&f){
 Poly a(bmax+1);
 for(const auto& term:t.terms){
  Z z=1;for(const auto&e:term.fac){const Z& v=f.at(n+e.i,n+e.j,e.k);if(v==0){z=0;break;}z*=v;}
  if(term.sgn==1)a[term.b]+=z;else a[term.b]-=z;
 }
 return a;
}
// Recover signed q coefficients from packed evaluation with a proven l1 bound.
vector<Z> unpack(const Z&z,unsigned long w){
 if(z==0)return {};Z absz=z>=0?z:-z;size_t len=0;
 size_t limbs=(mpz_sizeinbase(absz.get_mpz_t(),2)+63)/64,chunk=w/64;
 vector<uint64_t> a(limbs+chunk+1,0);mpz_export(a.data(),&len,-1,8,0,0,absz.get_mpz_t());
 size_t groups=(len+chunk-1)/chunk;Z base=Z(1)<<w,half=Z(1)<<(w-1),c;int carry=0;
 vector<Z> p;p.reserve(groups+1);
 for(size_t i=0;i<groups;i++){
  mpz_import(c.get_mpz_t(),chunk,-1,8,0,0,a.data()+i*chunk);c+=carry;
  if(c>=half){c-=base;carry=1;}else carry=0;
  p.push_back(z>=0?c:-c);
 }
 if(carry)p.push_back(z>=0?Z(1):Z(-1));
 while(!p.empty()&&p.back()==0)p.pop_back();return p;
}
thread_local long long qpos=0,qmixed=0,zeros=0,failures=0;
// Taylor peeling: P(q)=P(1)+(q-1)Q(q), Q coefficients are suffix sums.
thread_local long long peelsteps=0,maxpeel=0;
bool shifted_positive(vector<Z> a){
 size_t n=a.size();
 for(size_t lo=0;lo<n;lo++){
  bool ok=true;for(size_t i=lo;i<n;i++)if(a[i]<0){ok=false;break;}
  if(ok){qpos++;peelsteps+=lo;maxpeel=max(maxpeel,(long long)lo);return true;}
  for(size_t i=n-1;i>lo;i--)a[i-1]+=a[i];
  if(a[lo]<0)return false;
 }
 return true;
}
thread_local long long monomial_success=0,monomial_fallback=0;
bool positive(const Z&z,unsigned long w){
 if(z==0){zeros++;return true;}
 if(z<0){failures++;return false;}
 auto a=unpack(z,w);size_t v=0;while(v<a.size()&&a[v]==0)v++;
 if(v&&v<a.size()){
  if(shifted_positive(vector<Z>(a.begin()+v,a.end()))){monomial_success++;return true;}
  monomial_fallback++;
 }
 if(shifted_positive(move(a)))return true;
 failures++;return false;
}
void printvec(const vector<int>&v){cout<<'[';for(int i:v)cout<<i<<',';cout<<']';}
void witness(const Z& z,unsigned long w){
 Z a=z,digit,half=Z(1)<<(w-1),base=Z(1)<<w;
 for(int i=0;a!=0;i++){
  mpz_fdiv_r_2exp(digit.get_mpz_t(),a.get_mpz_t(),w);if(digit>=half)digit-=base;
  if(digit<0){cout<<" negative q^ (pre-shift) "<<i<<" coefficient "<<digit;return;}
  a-=digit;mpz_tdiv_q_2exp(a.get_mpz_t(),a.get_mpz_t(),w);
 }
}
int main(int argc,char**argv){
 if(argc>1)bmax=stoi(argv[1]);if(argc>2)dmax=stoi(argv[2]);else dmax=bmax-3;
 int start=argc>3?stoi(argv[3]):0,finish=argc>4?stoi(argv[4]):100000000;
 auto ts=generate();int N=0;long long terms=0,nontrivial=0,split=0,empty=0;map<int,int> counts,countsNontrivial;
 for(auto&t:ts){genterms(t);terms+=t.terms.size();counts[t.delta]++;if(t.terms.empty()){empty++;continue;}if(t.split){split++;continue;}nontrivial++;countsNontrivial[t.delta]++;N=max(N,bmax+(int)tightroots(t,bmax).size()-1+max(t.I.back(),t.J.back()));}
 cerr<<"templates="<<ts.size()<<" terms="<<terms<<" max index="<<N<<" by delta";for(auto[k,v]:counts)cerr<<' '<<k<<':'<<v;cerr<<endl;cerr<<"nontrivial="<<nontrivial<<" split="<<split<<" empty="<<empty<<" by delta";for(auto[k,v]:countsNontrivial)cerr<<' '<<k<<':'<<v;cerr<<endl;
 if(finish==0)return 0;
 ts.erase(remove_if(ts.begin(),ts.end(),[](const Template&t){return t.split||t.terms.empty();}),ts.end());
 Z bound=1;
 {Factory scalar(N,1,true);Poly maxima(bmax+1);for(int u=0;u<=N;u++)for(int v=max(0,u-bmax);v<=min(N,u+bmax);v++)for(int k=0;k<=bmax;k++)maxima[k]=max(maxima[k],scalar.at(u,v,k));
  Poly p(bmax+1);p[0]=1;Z fact=1;
  for(int m=1;m<=bmax+dmax;m++){p=mul(p,maxima);fact*=m;for(const Z& a:p){Z v=fact*a;bound=max(bound,v);}}
 }
 bound <<= rootcount(2*bmax+dmax);
 unsigned long w=mpz_sizeinbase(bound.get_mpz_t(),2)+2;w=(w+63)/64*64;
 cerr<<"balanced packing width="<<w<<" bits; bound bit length="<<mpz_sizeinbase(bound.get_mpz_t(),2)<<endl;
 auto t0=chrono::steady_clock::now();Factory f(N,Z(1)<<w);
 cerr<<"entries prepared in "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<" sec"<<endl;
 const int end=min(finish,(int)ts.size()),nt=argc>5?stoi(argv[5]):4;
 const double budget=argc>6?stod(argv[6]):1e9;
 const auto workstart=chrono::steady_clock::now();
 struct Stats{long long checks=0,initial=0,transforms=0,qpos=0,zeros=0,mono=0,fallback=0,peel=0,maxpeel=0;map<int,int> passed;};
 vector<Stats> stats(nt);atomic<int> next(start);atomic<bool> failed(false);mutex out;
 auto worker=[&](int tid){auto& st=stats[tid];
  while(!failed.load()){
   if(chrono::duration<double>(chrono::steady_clock::now()-workstart).count()>budget)break;
   int h=next.fetch_add(1);if(h>=end)break;
   const auto&t=ts[h];int M=tightroots(t,bmax).size();vector<Poly> vals;vals.reserve(M);
   auto normeval=[&](int n){
    auto p=eval(t,n,f);if(t.downcuts.empty())return p;
    Z d=1;int exp=0;
    for(int h:t.downcuts){int j=n+h;exp+=j;d*=f.pw[j+1]-1;}
    for(Z&z:p){assert(mpz_divisible_2exp_p(z.get_mpz_t(),w*exp));mpz_tdiv_q_2exp(z.get_mpz_t(),z.get_mpz_t(),w*exp);assert(mpz_divisible_p(z.get_mpz_t(),d.get_mpz_t()));mpz_divexact(z.get_mpz_t(),z.get_mpz_t(),d.get_mpz_t());}
    for(int h:t.downcuts){Z g=f.pw[n+h]-1;for(int k=1;k<=bmax;k++)p[k]-=g*p[k-1];}
    return p;
   };
   auto failure=[&](const char*label,int n,int k,const Z&z){lock_guard<mutex> lk(out);failed=true;cout<<"FAIL "<<label<<" template="<<h<<" index="<<n<<" B="<<k;printvec(t.I);printvec(t.J);printvec(t.core);witness(z,w);cout<<endl;};
   for(int n=0;n<bmax;n++){auto p=normeval(n);for(int k=0;k<=bmax;k++){st.initial++;if(!positive(p[k],w)){failure("initial",n,k,p[k]);return;}}}
   for(int n=bmax;n<bmax+M;n++)vals.push_back(normeval(n));
   for(int k=0;k<=bmax;k++){
    auto rs=tightroots(t,k);if(rs.empty()){for(auto&p:vals)assert(p[k]==0);continue;}
    vector<Z> a;for(size_t n=0;n<rs.size();n++)a.push_back(vals[n][k]);
    for(size_t j=0;j<rs.size();j++){
     st.checks++;
     if(!positive(a[0],w)){failure("transformed",j,k,a[0]);return;}
     for(size_t i=0;i+1<a.size();i++){if(a[i]!=0)a[i]=a[i+1]-(a[i]<<(w*rs[j]));else a[i]=a[i+1];st.transforms++;}
     a.pop_back();
    }
   }
   st.passed[t.delta]++;
   {lock_guard<mutex> lk(out);cerr<<"PASS template "<<h<<" delta="<<t.delta<<endl;}
  }
  st.qpos=qpos;st.zeros=zeros;st.mono=monomial_success;st.fallback=monomial_fallback;st.peel=peelsteps;st.maxpeel=maxpeel;
 };
 vector<thread> threads;for(int i=0;i<nt;i++)threads.emplace_back(worker,i);for(auto&th:threads)th.join();
 if(failed)return 1;
 Stats total;for(auto&s:stats){total.checks+=s.checks;total.initial+=s.initial;total.transforms+=s.transforms;total.qpos+=s.qpos;total.zeros+=s.zeros;total.mono+=s.mono;total.fallback+=s.fallback;total.peel+=s.peel;total.maxpeel=max(total.maxpeel,s.maxpeel);for(auto[k,v]:s.passed)total.passed[k]+=v;}
 int stop=min(end,next.load());int ncompleted=0;for(auto[k,v]:total.passed)ncompleted+=v;assert(ncompleted==stop-start);
 cout<<"PASS templates "<<start<<".."<<stop-1<<" by delta";for(auto[k,v]:total.passed)cout<<' '<<k<<':'<<v;cout<<" initial="<<total.initial<<" transformed="<<total.checks<<" recurrence operations="<<total.transforms<<" q-positive="<<total.qpos<<" zero="<<total.zeros<<" monomial-success="<<total.mono<<" monomial-fallback="<<total.fallback<<" peelsteps="<<total.peel<<" maxpeel="<<total.maxpeel<<endl;

}
