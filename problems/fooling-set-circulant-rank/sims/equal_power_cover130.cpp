// Exact branch certificate for equal exponents, arbitrary ordered prime bases.
// A branch is pruned only by coefficientwise nonnegative cost or target infeasibility.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <climits>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <string>
using namespace std;
using I=int64_t;using Poly=vector<I>;using Pair=pair<int,int>;
struct Search{
 int a,n,D;bool even;array<int,3> base;array<array<int,3>,3> vars;
 vector<array<int,3>> v;vector<int> coeff;vector<I> budget;vector<vector<I>> w;
 vector<vector<Pair>> pairs;vector<uint8_t> in;vector<int> selected,order;
 unordered_set<string> seen;uint64_t nodes=0,prunes=0,exceptions=0,maxnodes;bool stop=false;
 int idx(int x,int y,int z)const{return (x*D+y)*D+z;}
 Poly unit(I c=1){Poly a(D*D*D);a[0]=c;return a;}
 Poly lin(const Poly& a,int c,array<int,3> m){Poly b(a.size());for(int x=0;x<D;++x)for(int y=0;y<D;++y)for(int z=0;z<D;++z){I q=a[idx(x,y,z)];if(!q)continue;b[idx(x,y,z)]+=c*q;int u[3]={x,y,z};for(int i=0;i<3;++i)if(m[i]){++u[i];if(u[i]>=D)abort();b[idx(u[0],u[1],u[2])]+=m[i]*q;--u[i];}}return b;}
 int code(int i,int j,int k)const{return (i*(a+1)+j)*(a+1)+k;}
 template<class F> void covered(int i,int j,F fn){array<int,3> lo,hi;for(int z=0;z<3;++z){int x=v[i][z],y=v[j][z];lo[z]=x==y?0:max(x,y);hi[z]=max(x,y);if(even&&z==0&&x==y&&x>0)--hi[z];}for(int x=lo[0];x<=hi[0];++x)for(int y=lo[1];y<=hi[1];++y)for(int z=lo[2];z<=hi[2];++z)fn(code(x,y,z));}
 bool paid(const vector<I>& x,int i=-1,int j=-1){for(size_t h=0;h<budget.size();++h)if(x[h]+(i<0?0:w[i][h])+(j<0?0:w[j][h])<budget[h])return false;return true;}
 Search(int a_,bool e,uint64_t m):a(a_),n((a+1)*(a+1)*(a+1)),D(3*a+1),even(e),v(n),w(n),pairs(n),in(n),maxnodes(m){if(a<1||a>7)abort();
  if(e){base={2,3,5};vars={{{0,0,0},{1,0,0},{1,1,0}}};}else{base={3,5,7};vars={{{1,0,0},{1,1,0},{1,1,1}}};}
  Poly pq=unit(),r=unit();for(int j=0;j<2;++j)for(int h=0;h<a;++h)pq=lin(pq,base[j],vars[j]);for(int h=0;h<a;++h)r=lin(r,base[2],vars[2]);Poly T=unit(-1);for(size_t i=0;i<T.size();++i)T[i]+=pq[i]+r[i];
  if(!even){Poly g=lin(lin(unit(),base[0]-2,vars[0]),base[2]-2,vars[2]);g[0]-=2;for(size_t i=0;i<T.size();++i)T[i]+=g[i];}
  for(int i=0;i<(int)T.size();++i){if(T[i]<0)abort();if(T[i]>0)coeff.push_back(i);}
  sort(coeff.begin(),coeff.end(),[&](int i,int j){return T[i]>T[j];});
  for(int i:coeff)budget.push_back(T[i]);
  vector<int> allowed;for(int i=0;i<n;++i){int b=a+1;v[i]={i/b/b,i/b%b,i%b};Poly p=unit();for(int j=0;j<3;++j)if(v[i][j]){p=lin(p,base[j]-1,vars[j]);for(int h=1;h<v[i][j];++h)p=lin(p,base[j],vars[j]);}for(int h:coeff)w[i].push_back(p[h]);if(!paid(w[i]))allowed.push_back(i);order.push_back(i);}
  sort(order.begin(),order.end(),[&](int i,int j){int x=v[i][0]+v[i][1]+v[i][2],y=v[j][0]+v[j][1]+v[j][2];return x!=y?x>y:i>j;});
  vector<I> zero(budget.size());uint64_t pc=0;for(size_t i=0;i<allowed.size();++i)for(size_t j=i;j<allowed.size();++j){int x=allowed[i],y=allowed[j];if(paid(zero,x,x==y?-1:y))continue;covered(x,y,[&](int t){pairs[t].push_back({x,y});++pc;});}
  cerr<<"a="<<a<<" even="<<even<<" n="<<n<<" allowed="<<allowed.size()<<" coefficients="<<coeff.size()<<" pair incidences="<<pc<<"\n";
 }
 bool shape(){if(!even){for(int i=0;i<n;++i){bool want=i!=0&&(v[i][2]==0||(!v[i][0]&&!v[i][1]));if(bool(in[i])!=want)return false;}return true;}
  for(int i=0;i<n;++i){auto [x,y,z]=v[i];if(z==0){if(y==0&&x<=1)continue;if(!in[i])return false;}else if(in[i]&&(x>1||y!=0))return false;}
  for(int z=0;z<=a;++z){if(in[code(0,0,z)]==in[code(1,0,z)])return false;}
  return true;
 }
 void add(int i,vector<uint8_t>& cv,vector<I>& cost){covered(i,i,[&](int t){cv[t]=1;});for(int j:selected)covered(i,j,[&](int t){cv[t]=1;});selected.push_back(i);in[i]=1;for(size_t h=0;h<cost.size();++h)cost[h]+=w[i][h];}
 void remove(int i,vector<I>&cost){if(selected.back()!=i)abort();selected.pop_back();in[i]=0;for(size_t h=0;h<cost.size();++h)cost[h]-=w[i][h];}
 void dfs(const vector<uint8_t>&cv,vector<I>&cost){if(stop)return;string key((n+7)/8,0);for(int i:selected)key[i/8]|=char(1u<<(i%8));if(!seen.insert(key).second)return;if(++nodes>maxnodes){stop=true;return;}if(nodes%100000==0)cerr<<"nodes="<<nodes<<" exceptions="<<exceptions<<"\n";
  vector<Pair> best;size_t bestn=SIZE_MAX;bool full=true;
  for(int t:order)if(!cv[t]){full=false;vector<Pair> opts;vector<uint8_t> singles(n);
   for(auto [i,j]:pairs[t]){if(in[i]&&in[j])abort();if(i==j||in[i]||in[j]){int k=in[i]?j:i;if(!singles[k]&&!paid(cost,k)){singles[k]=1;opts.push_back({k,-1});}}}
   if(opts.size()>=bestn)continue;
   for(auto [i,j]:pairs[t])if(i!=j&&!in[i]&&!in[j]&&!singles[i]&&!singles[j]&&!paid(cost,i,j)){opts.push_back({i,j});if(opts.size()>=bestn)break;}
   if(opts.empty()){++prunes;return;}if(opts.size()<bestn){bestn=opts.size();best=move(opts);if(bestn==1)break;}
  }
  if(full){++exceptions;if(!shape()){cerr<<"UNEXPECTED full cover, indices:";for(int i:selected)cerr<<i<<",";cerr<<"\n";stop=true;}return;}
  for(auto [i,j]:best){vector<uint8_t>next=cv;add(i,next,cost);if(j>=0)add(j,next,cost);dfs(next,cost);if(j>=0)remove(j,cost);remove(i,cost);if(stop)return;}
 }
 bool run(){vector<uint8_t>cv(n);vector<I>cost(budget.size());dfs(cv,cost);cerr<<"RESULT a="<<a<<" even="<<even<<" nodes="<<nodes<<" prunes="<<prunes<<" exceptions="<<exceptions<<" complete="<<!stop<<"\n";return !stop&&exceptions==(even?(uint64_t(1)<<a):1);}
};
int main(int argc,char**argv){int a=argc>1?atoi(argv[1]):3,e=argc>2?atoi(argv[2]):0;uint64_t m=argc>3?strtoull(argv[3],nullptr,10):10000000;Search s(a,e,m);return s.run()?0:1;}
