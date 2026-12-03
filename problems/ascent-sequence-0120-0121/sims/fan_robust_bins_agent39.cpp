// Robust finite-bin nonlinear lower transfer for the saturated fan model.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <limits>
#include <map>
#include <unordered_map>
#include <utility>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Key=uint64_t; using W=uint64_t; using Wide=__uint128_t;
const W D=1000000000ULL;
struct Edge{uint32_t dst,w;};
struct State{int n=0;array<int,12>b{},h{};};
struct Weights{
  int m,p; vector<W> unif,diag,below;vector<vector<W>> off,leq;
  Weights(int m,int p):m(m),p(p),unif(m),diag(m),below(m+2),off(m,vector<W>(m)),leq(m,vector<W>(m)){
    using boost::multiprecision::cpp_int;
    auto power=[&](int x){W y=1;for(int k=0;k<p;++k)y*=x;return y;};
    W den=power(m);vector<W> A(m+1);for(int j=0;j<=m;++j)A[j]=den-power(m-j);
    for(int j=0;j<m;++j){
      W delta=A[j+1]-A[j];unif[j]=(W)((Wide)D*delta/den);below[j]=(W)((Wide)D*A[j]/den);
      if(!j){diag[j]=unif[j];continue;}
      cpp_int a=A[j+1]+A[j],b=A[j+1]-A[j],a2=a*a,b2=b*b,a4=a2*a2,b4=b2*b2;
      cpp_int Lden=15*a4*a,Lnum=30*b*a4+10*b*b2*a2+6*b*b4;
      cpp_int Uden=Lden*7*(a2-b2), Unum=Lnum*7*(a2-b2)+30*b*b4*b2;
      cpp_int num=cpp_int(D)*(delta*Uden-A[j]*Unum);assert(num>=0);
      diag[j]=(num/(den*Uden)).convert_to<W>();
      for(int k=0;k<j;++k)off[j][k]=(cpp_int(D)*(A[k+1]-A[k])*Lnum/(den*Lden)).convert_to<W>();
      for(int k=0;k<=j;++k)leq[j][k]=(cpp_int(D)*A[k]*Lnum/(den*Lden)).convert_to<W>();
    }
    below[m]=below[m+1]=D;
  }
};
using Pair=pair<Key,W>;using Alt=vector<Pair>;using Group=vector<Alt>;
struct Operator{
  int m,cap;Weights w;
  vector<Key> states;unordered_map<Key,uint32_t> ids;
  struct Row{uint64_t lin,group;};
  vector<Row> row;vector<Edge> linear,gedges;
  vector<uint64_t> groups,alts;
  Operator(int m,int cap,int p):m(m),cap(cap),w(m,p){}
  Key encode(const State&s){Key q=0;for(int i=s.n-1;i>=0;--i){int t=s.h[i]<0?0:s.h[i]==i+1?2:1;if(t==1)assert(i+1<s.n&&s.h[i+1]==s.h[i]);q=(q<<7)|(Key)((s.b[i]+1)*4+t);}return q;}
  State decode(Key q){State s;array<int,12>tag{};while(q){int x=q&127;q>>=7;s.b[s.n]=x/4-1;tag[s.n]=x%4;++s.n;}for(int i=s.n-1;i>=0;--i){if(tag[i]==0)s.h[i]=-1;else if(tag[i]==2)s.h[i]=i+1;else{assert(i+1<s.n&&s.h[i+1]>i+1);s.h[i]=s.h[i+1];}}assert(s.n>=2&&s.b[s.n-2]==m&&s.b[s.n-1]==m+1&&s.h[s.n-2]==s.n-1&&s.h[s.n-1]==-1);return s;}
  uint32_t get(Key q){assert(q);auto [it,b]=ids.emplace(q,(uint32_t)states.size());if(b)states.push_back(q);return it->second;}
  // p1,p2 give gaps of new labels n,n+1 in the OLD sorted list.
  // gap -1 means absent. If the gaps coincide, insert n then n+1.
  Key move(const State&s,int x,int y,int p1=-1,int b1=0,int p2=-1,int b2=0){
    int n=s.n;array<int,14> b{},rank{},inv{};for(int i=0;i<n;++i)b[i]=s.b[i];
    int N=0;for(int k=0;k<=n;++k){if(k==p1){inv[N++]=n;b[n]=b1;}if(k==p2){inv[N++]=n+1;b[n+1]=b2;}if(k<n)inv[N++]=k;}
    for(int i=0;i<N;++i)rank[inv[i]]=i;
    assert(rank[x]<rank[y]);
    for(int i=0;i<n;++i)if(rank[i]>=rank[x]&&rank[i]<rank[y]&&s.h[i]>=0&&rank[s.h[i]]<rank[y])return 0;
    if(N-rank[x]>cap+2)return 0;
    State t;array<int,14>newpos{};newpos.fill(-1);
    for(int j=rank[x];j<N;++j){int i=inv[j];newpos[i]=t.n;t.b[t.n++]=b[i];}
    for(int j=rank[x];j<N;++j){int i=inv[j];int ht=rank[i]<rank[y]?y:i>=n?-1:s.h[i];assert(ht<0||newpos[ht]>=0);t.h[newpos[i]]=ht<0?-1:newpos[ht];}
    return encode(t);
  }
  static void push(Alt&a,Key q,W w){if(q&&w)a.push_back({q,w});}
  static void canonical(Alt&a){sort(a.begin(),a.end());size_t out=0;for(size_t k=0;k<a.size();){size_t l=k+1;W w=a[k].second;while(l<a.size()&&a[l].first==a[k].first)w+=a[l++].second;a[out++]={a[k].first,w};k=l;}a.resize(out);}
  void emit(Alt&a,vector<Edge>&edges){canonical(a);for(auto [q,w]:a){assert(w<=numeric_limits<uint32_t>::max());edges.push_back({get(q),(uint32_t)w});}}
  void emit_group(Group&g,Alt&lin){
    if(g.empty())return;for(auto&a:g){if(a.empty())return;canonical(a);}sort(g.begin(),g.end());g.erase(unique(g.begin(),g.end()),g.end());
    if(g.size()==1){lin.insert(lin.end(),g[0].begin(),g[0].end());return;}
    for(auto&a:g){emit(a,gedges);alts.push_back(gedges.size());}groups.push_back(alts.size()-1);
  }
  void rowgen(Key key){
    auto s=decode(key);int n=s.n;array<int,32>lo{},hi{};
    for(int j=0;j<m;++j){lo[j]=lower_bound(s.b.begin(),s.b.begin()+n,j)-s.b.begin();hi[j]=upper_bound(s.b.begin(),s.b.begin()+n,j)-s.b.begin();}
    Alt lin;
    for(int x=0;x<n;++x)for(int y=x+1;y<n;++y)push(lin,move(s,x,y),w.below[s.b[x]]);
    for(int j=0;j<m;++j){
      Group g;
      for(int q=lo[j];q<=hi[j];++q){Alt a;for(int y=q;y<n;++y)push(a,move(s,n,y,q,j),w.unif[j]);g.push_back(std::move(a));}
      emit_group(g,lin);g.clear();
      for(int q=lo[j];q<=hi[j];++q){Alt a;for(int x=0;x<q;++x)push(a,move(s,x,n,q,j),w.leq[j][s.b[x]]);g.push_back(std::move(a));}
      emit_group(g,lin);g.clear();
      for(int i=0;i<=j;++i){W wt=i==j?w.diag[j]:w.off[j][i];if(!wt)continue;
        for(int p=lo[i];p<=hi[i];++p)for(int q=lo[j];q<=hi[j];++q)if(p<=q){Alt a;push(a,move(s,n,n+1,p,i,q,j),wt);g.push_back(std::move(a));}
        emit_group(g,lin);g.clear();
      }
    }
    emit(lin,linear);row.push_back({linear.size(),groups.size()-1});
  }
  void build(){State init;init.n=2;init.b[0]=m;init.b[1]=m+1;init.h[0]=1;init.h[1]=-1;get(encode(init));row.push_back({0,0});groups.push_back(0);alts.push_back(0);
    for(size_t i=0;i<states.size();++i){rowgen(states[i]);if(i%100000==99999)cerr<<"built "<<i+1<<" / "<<states.size()<<" states\n";}
    cerr<<"m="<<m<<" p="<<w.p<<" cap="<<cap<<" states="<<states.size()<<" linear="<<linear.size()<<" groups="<<groups.size()-1<<" alt edges="<<gedges.size()<<"\n";
  }
  template<class V,class S> S value(size_t i,const vector<V>&v){S sum=0;for(size_t e=row[i].lin;e<row[i+1].lin;++e)sum+=(S)linear[e].w*v[linear[e].dst];for(size_t g=row[i].group;g<row[i+1].group;++g){S mn=0;bool first=true;for(size_t a=groups[g];a<groups[g+1];++a){S x=0;for(size_t e=alts[a];e<alts[a+1];++e)x+=(S)gedges[e].w*v[gedges[e].dst];if(first||x<mn)mn=x;first=false;}assert(!first);sum+=mn;}return sum;}
  W certify(int iters){size_t N=states.size();vector<double>v(N,1.0),z(N);
    for(int k=0;k<iters;++k){double mx=0,lo=1e100,hi=0;
#ifdef _OPENMP
#pragma omp parallel for reduction(max:mx,hi) reduction(min:lo)
#endif
      for(size_t i=0;i<N;++i){z[i]=value<double,double>(i,v)/D;mx=max(mx,z[i]);lo=min(lo,z[i]/v[i]);hi=max(hi,z[i]/v[i]);}for(size_t i=0;i<N;++i)v[i]=z[i]/mx;if(k<4||k%10==9||k==iters-1)cerr<<"iter "<<k+1<<" ratios ["<<setprecision(12)<<lo<<", "<<hi<<"] root="<<v[0]<<"\n";}
    const W SCALE=1000000000000ULL;vector<W>q(N);for(size_t i=0;i<N;++i){assert(isfinite(v[i])&&v[i]>0);q[i]=max<W>(1,(W)(v[i]*SCALE));}
    W bound=1000000000ULL;
#ifdef _OPENMP
#pragma omp parallel for reduction(min:bound)
#endif
    for(size_t i=0;i<N;++i){Wide sum=value<W,Wide>(i,q);W r=(W)(sum*1000000/((Wide)D*q[i]));bound=min(bound,r);}
    cout<<"EXACT CERTIFIED lambda >= "<<bound<<"/1000000 = "<<setprecision(12)<<bound/1000000.0<<"\n";
    cout<<"m="<<m<<" p="<<w.p<<" cap="<<cap<<" states="<<N<<" linear="<<linear.size()<<" groups="<<groups.size()-1<<" alt edges="<<gedges.size()<<" vector min="<<*min_element(q.begin(),q.end())<<" max="<<*max_element(q.begin(),q.end())<<"\n";
    return bound;
  }
};
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):12,cap=argc>2?atoi(argv[2]):5,it=argc>3?atoi(argv[3]):120,p=argc>4?atoi(argv[4]):2;assert(m>=2&&m<=29&&cap>=0&&cap<=7&&p>=1&&p<=4);Operator a(m,cap,p);a.build();W bound=a.certify(it);if(m==12&&cap==5&&it==120&&p==2){assert(bound>=6098400);cout<<"Target 6.0984 PASS\n";}}
