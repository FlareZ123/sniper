// Exact all-translation normalized active Gram certificate with fixed G-cutoff.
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
using Z=mpz_class;using VI=vector<int>;using Poly=vector<Z>;
struct Factor{int i,j,v;bool active;};
struct Perm{int cost,sign; vector<Factor> fac;VI surplus;};
struct Shape{VI I,J,core,down,balanced;int delta,mu;vector<Perm> perms;bool split=false;};
int bmax=9,dmax=4,known_excess=5,cutoff=9;unsigned long W;
Z sh(const Z&z,int d){assert(d>=0);return z<<(W*d);}
Z qm(int h,bool majorant){assert(h>=0);return majorant?Z(h?2:0):Z(sh(Z(1),h)-1);}
void printvec(const VI&v){cout<<'[';for(int i:v)cout<<i<<',';cout<<']';}
vector<Shape> generate(){
 vector<Shape> ts;map<int,long long> bydelta,bym,bycore;long long words=0;
 for(int m=1;m<=bmax;m++)for(int p=0;p<=min(m,dmax);p++){
  const int N=m+p;VI lab,flow;
  function<void(int,int,int,int,int,int)> labels=[&](int R,int C,int B,int f,int c,int mincost){
   if(mincost>dmax)return;
   if(R+C+B==0){
    if(f)return;int a=m-p-c;if(mincost+a>=bmax)return;
    if(c<=4&&bmax<=m+known_excess-c)return;
    int first_nonzero=0;while(first_nonzero<N&&lab[first_nonzero]==0)first_nonzero++;if(first_nonzero<N&&lab[first_nonzero]<0)return;
    words++;
    VI gap(N-1,1);vector<int> ub,bal;for(int i=0;i<N-1;i++)if(flow[i])ub.push_back(i);else bal.push_back(i);
    function<void(int,int)> unbalanced=[&](int j,int delta){
      if(delta>dmax||delta+a>=bmax)return;
      if(j<(int)ub.size()){
        int i=ub[j],w=abs(flow[i]);for(int g=1;delta+(g-1)*w<=dmax&&delta+(g-1)*w+a<bmax;g++){gap[i]=g;unbalanced(j+1,delta+(g-1)*w);}gap[i]=1;return;
      }
      int mu=delta+a;for(int i:bal)if(bmax-mu<(lab[i]!=0)+(lab[i+1]!=0))return;
      function<void(int)> balanced=[&](int j){
        if(j<(int)bal.size()){
          int i=bal[j],gmax=(bmax-mu-(lab[i]!=0)-(lab[i+1]!=0))/2+1;
          for(int g=1;g<=gmax;g++){gap[i]=g;balanced(j+1);}gap[i]=1;return;
        }
        Shape t;t.delta=delta;t.mu=mu;int v=0;
        for(int i=0;i<N;i++){if(lab[i]!=-1)t.I.push_back(v);if(lab[i]!=1)t.J.push_back(v);if(lab[i]==0&&flow[i]!=0)t.core.push_back(v);if(i+1<N){if(flow[i]==0)t.balanced.push_back(v);if(flow[i]<0)for(int h=v;h<v+gap[i];h++)for(int k=0;k<-flow[i];k++)t.down.push_back(h);v+=gap[i];}}
        ts.push_back(move(t));bydelta[delta]++;bym[m]++;bycore[c]++;
      };balanced(0);
    };unbalanced(0,mincost);return;
   }
   auto push=[&](int l,int rr,int cc,int bb){lab.push_back(l);flow.push_back(f+l);labels(rr,cc,bb,f+l,c+(l==0&&f!=0),mincost+abs(f+l));lab.pop_back();flow.pop_back();};
   if(R)push(1,R-1,C,B);if(C)push(-1,R,C-1,B);if(B)push(0,R,C,B-1);
  };labels(p,p,m-p,0,0,0);
 }
 cerr<<"analytic remaining="<<ts.size()<<" words="<<words<<" by delta";for(auto[k,v]:bydelta)cerr<<' '<<k<<':'<<v;cerr<<" by order";for(auto[k,v]:bym)cerr<<' '<<k<<':'<<v;cerr<<" by core";for(auto[k,v]:bycore)cerr<<' '<<k<<':'<<v;cerr<<endl;
 return ts;
}
void prepare(Shape&t){
 int m=t.I.size();VI P(m),v(m),minval(m+1,0);vector<VI> val(m,VI(m));
 for(int a=m-1;a>=0;a--){for(int j=0;j<m;j++)val[a][j]=(t.I[a]==t.J[j]&&binary_search(t.core.begin(),t.core.end(),t.I[a]))?0:max(1,abs(t.I[a]-t.J[j]));minval[a]=minval[a+1]+*min_element(val[a].begin(),val[a].end());}
 vector<bool> crossed(t.balanced.size());
 function<void(int,int,int,int)> walk=[&](int a,int mask,int cost,int inv){
  if(cost+minval[a]>bmax)return;
  if(a==m){
   for(size_t h=0;h<t.balanced.size();h++)if(!crossed[h])for(int j=0;j<m;j++)if((t.I[j]<=t.balanced[h])!=(t.J[P[j]]<=t.balanced[h])){crossed[h]=true;break;}
   Perm p;p.cost=cost;p.sign=inv%2?-1:1;VI down;
   assert(cost>=t.mu);
   for(int j=0;j<m;j++){int u=t.I[j],w=t.J[P[j]];p.fac.push_back({min(u,w),max(u,w),v[j],u==w&&v[j]==1});for(int h=w;h<u;h++)down.push_back(h);}
   sort(down.begin(),down.end());set_difference(down.begin(),down.end(),t.down.begin(),t.down.end(),back_inserter(p.surplus));
   assert(down.size()==t.down.size()+p.surplus.size());sort(p.fac.begin(),p.fac.end(),[](auto a,auto b){return a.v>b.v;});t.perms.push_back(move(p));return;
  }
  for(int j=0;j<m;j++)if(!(mask&(1<<j))&&cost+val[a][j]+minval[a+1]<=bmax){P[a]=j;v[a]=val[a][j];walk(a+1,mask|(1<<j),cost+v[a],inv+__builtin_popcount((unsigned)mask>>(j+1)));}
 };walk(0,0,0,0);
 t.split=!t.perms.empty()&&find(crossed.begin(),crossed.end(),false)!=crossed.end();
}
struct Factory{
 int N;bool majorant;vector<vector<Z>> qb;vector<vector<Poly>> cut,orig,fixed;vector<Poly> pos_orig,pos_fixed;vector<Z> U0,U1;
 Factory(int n,bool maj=false):N(n),majorant(maj){
  qb.assign(N+1,vector<Z>(bmax+1));qb[0][0]=1;
  for(int u=1;u<=N;u++){qb[u][0]=1;for(int l=1;l<=min(u,bmax);l++)qb[u][l]=qb[u-1][l]+sh(qb[u-1][l-1],u-l);}
  vector<Z> gh(bmax+1);gh[0]=1;for(int h=1;h<=bmax;h++)gh[h]=sh(gh[h-1]*qm(h,maj),h-1);
  cut.assign(bmax+1,vector<Poly>(N+1));
  for(int l=0;l<=bmax;l++)if(l<=N){cut[l][l]=Poly(bmax+1);cut[l][l][0]=1;
   for(int u=l+1;u<=N;u++){cut[l][u]=cut[l][u-1];Z z=qm(u-1,maj);for(int j=1;j<=bmax;j++)if(cut[l][u-1][j-1]!=0)cut[l][u][j]+=z*cut[l][u-1][j-1];}}
  orig.assign(N+1,vector<Poly>(bmax+1,Poly(bmax+1)));fixed=orig;pos_orig.assign(N+1,Poly(bmax+1));pos_fixed=pos_orig;
  for(int u=0;u<=N;u++)for(int v=u;v<=min({N,u+bmax,2*u});v++){
   int d=v-u;Poly& out=orig[u][d];Poly& fx=fixed[u][d];
   for(int l=d;l<=min(u,bmax);l++){
    Z wsum=0;for(int h=0;h<=min(l,u-l);h++){int t=d+h;if(t>l)continue;
     Z w=qb[u][l]*qb[l][h]*qb[u-l][h]*gh[h]*qb[l][t];wsum+=sh(w,l*(l-1)/2+(u-h)*(l-t));}
    for(int j=0;j+l<=bmax;j++){
     if(cut[l][u][j]!=0){Z z=wsum*cut[l][u][j];out[l+j]+=z;if(d==0&&l>0)pos_orig[u][l+j]+=z;}
     if(cut[l][cutoff][j]!=0){Z z=wsum*cut[l][cutoff][j];fx[l+j]+=z;if(d==0&&l>0)pos_fixed[u][l+j]+=z;}
    }
   }
  }
  for(int h=0;h<N;h++){U0.push_back(sh(qm(h+1,maj),h));U1.push_back(qm(h,maj));}
  qb.clear();cut.clear();
 }
 const Z& at(int u,int v,int k,bool active,bool f)const{assert(0<=u&&u<=v&&v<=N&&v-u<=bmax);if(active){assert(u==v);return f?pos_fixed[u][k]:pos_orig[u][k];}return f?fixed[u][v-u][k]:orig[u][v-u][k];}
};
Poly eval(const Shape&t,int n,const Factory&f,bool fixed){
 Poly a(bmax+1);
 for(const auto&p:t.perms){int cap=bmax-p.cost;Poly z(cap+1);z[0]=1;
  for(auto e:p.fac){Poly next(cap+1);for(int i=0;i<=cap;i++)if(z[i]!=0)for(int j=0;j+i<=cap;j++){const Z& y=f.at(n+e.i,n+e.j,e.v+j,e.active,fixed);if(y!=0)next[i+j]+=z[i]*y;}z.swap(next);}
  Z w=1;for(int h:p.surplus){int j=n+h;if(!fixed)for(int k=cap;k>=1;k--)z[k]+=f.U1[j]*z[k-1];w*=f.U0[j];}
  if(p.sign<0)w=-w;for(int k=0;k<=cap;k++)if(z[k]!=0)a[k+p.cost]+=w*z[k];
 }return a;
}
vector<Z> unpack(const Z&z,unsigned long w){
 if(z==0)return {};assert(z>0);size_t len=0;
 size_t limbs=(mpz_sizeinbase(z.get_mpz_t(),2)+63)/64,chunk=w/64;
 vector<uint64_t> a(limbs+chunk+1,0);mpz_export(a.data(),&len,-1,8,0,0,z.get_mpz_t());
 size_t groups=(len+chunk-1)/chunk;Z base=Z(1)<<w,half=Z(1)<<(w-1),c;int carry=0;
 vector<Z> p;p.reserve(groups+1);
 for(size_t i=0;i<groups;i++){mpz_import(c.get_mpz_t(),chunk,-1,8,0,0,a.data()+i*chunk);c+=carry;if(c>=half){c-=base;carry=1;}else carry=0;p.push_back(c);}
 if(carry)p.push_back(1);while(!p.empty()&&p.back()==0)p.pop_back();return p;
}
bool qpositive(const vector<Z>&a){return all_of(a.begin(),a.end(),[](auto&x){return x>=0;});}
Z evalpoly(vector<Z> a,Z x){if(a.empty())return 0;while(a.size()>1){size_t m=(a.size()+1)/2;for(size_t i=0;i<m;i++){if(2*i+1<a.size())a[i]=a[2*i]+x*a[2*i+1];else if(i!=2*i)a[i]=move(a[2*i]);}a.resize(m);if(m>1)x*=x;}return a[0];}
bool taylor(vector<Z> a,int &bad){int d=0;while(!qpositive(a)){
 Z sum=0;for(auto&x:a)sum+=x;if(sum<0){bad=d;return false;}
 if(d>=48&&sum!=0){Z norm=0;for(auto&x:a)norm+=abs(x);int bits=((mpz_sizeinbase(norm.get_mpz_t(),2)+a.size()+2+63)/64)*64;Z x=(Z(1)<<bits)+1;Z val=evalpoly(move(a),x);if(val<0){bad=-1;return false;}auto b=unpack(val,bits);for(size_t i=0;i<b.size();i++)if(b[i]<0){bad=d+i;return false;}return true;}
 for(int j=(int)a.size()-2;j>=0;j--)a[j]+=a[j+1];a.erase(a.begin());d++;
 }return true;
}
bool positive(const Z&z,int&bad){if(z<0){bad=-1;return false;}auto a=unpack(z,W);if(qpositive(a))return true;int cut=0;while(cut<(int)a.size()&&a[cut]==0)cut++;if(cut>0){vector<Z>b(a.begin()+cut,a.end());if(taylor(move(b),bad))return true;}return taylor(move(a),bad);}
int main(int argc,char**argv){
 if(argc>1)bmax=stoi(argv[1]);dmax=argc>2?stoi(argv[2]):bmax-5;known_excess=argc>3?stoi(argv[3]):5;cutoff=argc>4?stoi(argv[4]):bmax;assert(cutoff>=bmax);
 int start=argc>5?stoi(argv[5]):0,finish=argc>6?stoi(argv[6]):100000000,nt=argc>7?stoi(argv[7]):4;
 auto ts=generate();int N=0;long long perms=0,split=0,empty=0;map<int,int> counts;
 for(auto&t:ts){prepare(t);if(t.perms.empty()){empty++;continue;}if(t.split){split++;t.perms.clear();continue;}perms+=t.perms.size();counts[t.delta]++;N=max(N,cutoff+2*bmax-t.delta+max(t.I.back(),t.J.back()));}
 ts.erase(remove_if(ts.begin(),ts.end(),[](const Shape&t){return t.split||t.perms.empty();}),ts.end());
 cerr<<"irreducible="<<ts.size()<<" perms="<<perms<<" N="<<N<<" split="<<split<<" empty="<<empty<<" by delta";for(auto[k,v]:counts)cerr<<' '<<k<<':'<<v;cerr<<endl;if(finish==0)return 0;
 Z bound=1;W=0;
 {Factory scalar(N,true);vector<Poly> maxima(bmax+1,Poly(bmax+1));for(int u=0;u<=N;u++)for(int v=u;v<=min(N,u+bmax);v++)for(int k=0;k<=bmax;k++){maxima[v-u][k]=max({maxima[v-u][k],scalar.at(u,v,k,false,false),scalar.at(u,v,k,false,true)});}
  for(auto&t:ts){Poly sum(bmax+1);for(auto&p:t.perms){int cap=bmax-p.cost;Poly z(cap+1);z[0]=1;
    for(auto e:p.fac){Poly next(cap+1);for(int i=0;i<=cap;i++)for(int j=0;j+i<=cap;j++)next[i+j]+=z[i]*maxima[e.j-e.i][e.v+j];z.swap(next);}
    for(int h:p.surplus){for(int k=cap;k>=1;k--)z[k]+=2*z[k-1];for(Z& x:z)x*=2;}
    for(int k=0;k<=cap;k++)sum[k+p.cost]+=z[k];
   }for(auto&x:sum)bound=max(bound,x);}
 }
 bound<<=2*bmax+1;W=((mpz_sizeinbase(bound.get_mpz_t(),2)+2+63)/64)*64;
 cerr<<"packing width="<<W<<" bound bits="<<mpz_sizeinbase(bound.get_mpz_t(),2)<<endl;
 auto t0=chrono::steady_clock::now();Factory f(N);cerr<<"entries prepared "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<" sec"<<endl;
 int end=min(finish,(int)ts.size());atomic<int> next(start);mutex out;
 struct Stats{long long initial=0,transforms=0,fail=0,done=0;};vector<Stats> stats(nt);
 auto worker=[&](int tid){auto& st=stats[tid];while(true){int h=next.fetch_add(1);if(h>=end)break;const auto&t=ts[h];bool ok=true;
  auto fail=[&](const char*type,int n,int k,int r){lock_guard<mutex> lk(out);cout<<"FAIL "<<type<<" template="<<h<<" index="<<n<<" B="<<k<<" r="<<r<<" delta="<<t.delta<<" I=";printvec(t.I);cout<<" J=";printvec(t.J);cout<<" core=";printvec(t.core);cout<<endl;st.fail++;ok=false;};
  for(int n=0;n<cutoff&&ok;n++){auto p=eval(t,n,f,false);for(int k=t.mu;k<=bmax;k++){st.initial++;int bad;if(!positive(p[k],bad)){fail("initial",n,k,bad);break;}}}
  if(ok){int M=2*bmax-t.delta+1;vector<Poly> vals;for(int n=cutoff;n<cutoff+M;n++)vals.push_back(eval(t,n,f,true));
   for(int k=t.mu;k<=bmax&&ok;k++){int D=2*k-t.delta;vector<Z> a;for(int i=0;i<=D;i++)a.push_back(vals[i][k]);
    for(int j=0;j<=D;j++){st.transforms++;int bad;if(!positive(a[0],bad)){fail("transformed",j,k,bad);break;}for(int i=0;i+1<(int)a.size();i++)a[i]=a[i+1]-sh(a[i],j);a.pop_back();}
   }
  }
  st.done++;{lock_guard<mutex> lk(out);cerr<<(ok?"PASS":"FAILED")<<" template "<<h<<" delta="<<t.delta<<" order="<<t.I.size()<<endl;}
 }};
 vector<thread> threads;for(int i=0;i<nt;i++)threads.emplace_back(worker,i);for(auto&th:threads)th.join();Stats tot;for(auto&s:stats){tot.initial+=s.initial;tot.transforms+=s.transforms;tot.fail+=s.fail;tot.done+=s.done;}
 assert(tot.done==end-start);cout<<"TOTAL b="<<bmax<<" d="<<dmax<<" known="<<known_excess<<" cutoff="<<cutoff<<" range="<<start<<":"<<end<<" initial="<<tot.initial<<" transformed="<<tot.transforms<<" failures="<<tot.fail<<endl;return tot.fail?1:0;
}
