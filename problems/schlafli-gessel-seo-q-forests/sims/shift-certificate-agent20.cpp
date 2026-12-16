// Exact all-translation certificate for fixed B bands of the central q-SGS kernel.
// g++ -O3 -std=c++17 shift-certificate-agent20.cpp -lgmpxx -lgmp -o shiftcert
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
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
struct Template{vector<int>I,J,core;int delta,T;vector<Term> terms;};
int bmax=5,dmax=2;
int rootcount(int D){return D<0?0:((D+2)*(D+2))/4;}
vector<int> roots(int D){vector<int> r;for(int d=0;d<=D;d++)for(int k=0;k<=(D-d)/2;k++)r.push_back(d);return r;}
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
 int m=t.I.size();vector<int>P(m);iota(P.begin(),P.end(),0);
 do{
  vector<int> v(m);int val=0,inv=0;
  for(int a=0;a<m;a++){
   int i=t.I[a],j=t.J[P[a]];
   v[a]=(i==j&&binary_search(t.core.begin(),t.core.end(),i))?0:max(1,abs(i-j));val+=v[a];
   for(int c=0;c<a;c++)inv+=(P[c]>P[a]);
  }
  if(val>bmax)continue;
  vector<Factor> fac;
  function<void(int,int,int)> rec=[&](int a,int cost,int remain){
   if(a==m){t.terms.push_back({cost,(inv%2)?-1:1,fac});return;}
   for(int k=v[a];k<=v[a]+remain;k++){
    if(k)fac.push_back({t.I[a],t.J[P[a]],k});
    rec(a+1,cost+k,remain-(k-v[a]));
    if(k)fac.pop_back();
   }
  };rec(0,0,bmax-val);
 }while(next_permutation(P.begin(),P.end()));
}
Poly mul(const Poly&a,const Poly&b){Poly c(bmax+1);for(int i=0;i<=bmax;i++)if(a[i]!=0)for(int j=0;i+j<=bmax;j++)if(b[j]!=0)c[i+j]+=a[i]*b[j];return c;}
struct Factory{
 int N;Z q;vector<Z> pw,gh;vector<vector<Z>> qb;vector<vector<Poly>> cut,K;
 Factory(int n,const Z&Q):N(n),q(Q){
  int maxexp=N*bmax+bmax*bmax+4*bmax+8;
  pw.resize(maxexp+1);pw[0]=1;for(int i=1;i<=maxexp;i++)pw[i]=pw[i-1]*q;
  qb.assign(N+1,vector<Z>(bmax+1));qb[0][0]=1;
  for(int u=1;u<=N;u++){qb[u][0]=1;for(int l=1;l<=min(u,bmax);l++)qb[u][l]=qb[u-1][l]+pw[u-l]*qb[u-1][l-1];}
  gh.resize(bmax+1);gh[0]=1;for(int h=1;h<=bmax;h++)gh[h]=gh[h-1]*pw[h-1]*(pw[h]-1);
  cut.assign(bmax+1,vector<Poly>(N+1));
  for(int l=0;l<=bmax;l++)if(l<=N){cut[l][l]=Poly(bmax+1);cut[l][l][0]=1;
   for(int u=l+1;u<=N;u++){
    cut[l][u]=cut[l][u-1];Z z=pw[u-1]-1;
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
    Z z=pw[h]-1;for(int k=bmax;k>=1;k--)g[k]+=z*g[k-1];w*=pw[h+1]-1;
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
bool positive(const Z&z,unsigned long w){
 if(z<0)return false;if(z==0)return true;
 size_t len=mpz_sizeinbase(z.get_mpz_t(),2);
 for(size_t p=w-1;p<len;p+=w)if(mpz_tstbit(z.get_mpz_t(),p))return false;
 return true;
}
void printvec(const vector<int>&v){cout<<'[';for(int i:v)cout<<i<<',';cout<<']';}
void witness(const Z& z,unsigned long w){
 Z a=z,digit,half=Z(1)<<(w-1),base=Z(1)<<w;
 for(int i=0;a!=0;i++){
  mpz_fdiv_r_2exp(digit.get_mpz_t(),a.get_mpz_t(),w);if(digit>=half)digit-=base;
  if(digit<0){cout<<" negative r^"<<i<<" coefficient "<<digit;return;}
  a-=digit;mpz_tdiv_q_2exp(a.get_mpz_t(),a.get_mpz_t(),w);
 }
}
int main(int argc,char**argv){
 if(argc>1)bmax=stoi(argv[1]);if(argc>2)dmax=stoi(argv[2]);else dmax=bmax-3;
 int start=argc>3?stoi(argv[3]):0,finish=argc>4?stoi(argv[4]):100000000;
 auto ts=generate();int N=0;long long terms=0;map<int,int> counts;
 for(auto&t:ts){genterms(t);terms+=t.terms.size();counts[t.delta]++;N=max(N,bmax+rootcount(2*bmax-t.T)-1+max(t.I.back(),t.J.back()));}
 cerr<<"templates="<<ts.size()<<" terms="<<terms<<" max index="<<N<<" by delta";for(auto[k,v]:counts)cerr<<' '<<k<<':'<<v;cerr<<endl;
 Z bound=1;
 {Factory scalar(N,2);Poly maxima(bmax+1);for(int u=0;u<=N;u++)for(int v=max(0,u-bmax);v<=min(N,u+bmax);v++)for(int k=0;k<=bmax;k++)maxima[k]=max(maxima[k],scalar.at(u,v,k));
  Poly p(bmax+1);p[0]=1;Z fact=1;
  for(int m=1;m<=bmax+dmax;m++){p=mul(p,maxima);fact*=m;for(const Z& a:p){Z v=fact*a;bound=max(bound,v);}}
 }
 for(int d:roots(2*bmax+dmax))bound*=(Z(1)+(Z(1)<<d));
 unsigned long w=mpz_sizeinbase(bound.get_mpz_t(),2)+2;w=(w+63)/64*64;
 cerr<<"balanced packing width="<<w<<" bits; bound bit length="<<mpz_sizeinbase(bound.get_mpz_t(),2)<<endl;
 auto t0=chrono::steady_clock::now();Factory f(N,(Z(1)<<w)+1);
 cerr<<"entries prepared in "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<" sec"<<endl;
 long long checks=0,initial=0,transforms=0;map<int,int> passed;
 for(int h=start;h<min(finish,(int)ts.size());h++){
  auto&t=ts[h];int M=rootcount(2*bmax-t.T);vector<Poly> vals;vals.reserve(M);
  for(int n=0;n<bmax;n++){auto p=eval(t,n,f);for(int k=0;k<=bmax;k++){initial++;if(!positive(p[k],w)){cout<<"FAIL initial template="<<h<<" n="<<n<<" B="<<k;printvec(t.I);printvec(t.J);printvec(t.core);witness(p[k],w);cout<<endl;return 1;}}}
  for(int n=bmax;n<bmax+M;n++)vals.push_back(eval(t,n,f));
  for(int k=0;k<=bmax;k++){
   auto rs=roots(2*k-t.T);if(rs.empty()){for(auto&p:vals)assert(p[k]==0);continue;}
   vector<Z> a;for(size_t n=0;n<rs.size();n++)a.push_back(vals[n][k]);
   for(size_t j=0;j<rs.size();j++){
    checks++;
    if(!positive(a[0],w)){cout<<"FAIL transformed template="<<h<<" B="<<k<<" rootindex="<<j<<" lambda=q^"<<rs[j];printvec(t.I);printvec(t.J);printvec(t.core);witness(a[0],w);cout<<endl;return 1;}
    for(size_t i=0;i+1<a.size();i++){if(a[i]!=0)a[i]=a[i+1]-f.pw[rs[j]]*a[i];else a[i]=a[i+1];transforms++;}
    a.pop_back();
   }
  }
  passed[t.delta]++;
  if((h+1)%25==0||h+1==min(finish,(int)ts.size()))cerr<<"through template "<<h+1<<" checks="<<checks<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;
 }
 cout<<"PASS templates "<<start<<".."<<min(finish,(int)ts.size())-1<<" by delta";for(auto[k,v]:passed)cout<<' '<<k<<':'<<v;cout<<" initial="<<initial<<" transformed="<<checks<<" recurrence operations="<<transforms<<endl;
}
