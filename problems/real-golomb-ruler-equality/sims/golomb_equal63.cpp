#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
constexpr int K=16; constexpr I LIM=I(1)<<31;
using V=array<I,K>;
struct Col{V a{}; I b=0;};
struct Dist{V a{}; int l,r;};
struct Basis{array<V,K> m{}; array<int,K> ids{}; I d=1;};
struct Solver{
 int n,k,T; vector<Col> cols; vector<Dist> dist; vector<Col> rel;
 vector<Dist> sums; vector<int> lo,hi; // index of each interval comparison's first and second distance
 vector<array<int,3>> signedrels; // relation id and interval pair
 I nodes=0,pivots=0,cuts=0,leaves=0,unbounded=0,maxd=1,largestM=1; int maxdepth=0;
 I nodeLimit=0; int splitDepth=0,splitIndex=-1; bool upperCuts=true,pairCuts=true,verbose=false, equality=false; int strong=0;
 set<V> minimizers; I equalLeaves=0, extrema=0, affineLeaves=0;
 bool failed=false; vector<int> path; vector<int> baseBounds{0,0,1,3,6,11,17,25,34,44,55,72,85,106};
 vector<I> values; vector<int> order;
 chrono::steady_clock::time_point started=chrono::steady_clock::now();
 Solver(int n_,int t):n(n_),k(n-1),T(t){if(k<2||k>K||n>int(baseBounds.size())||T<=0||T>10000)throw runtime_error("range");}
 I safe(W a){if(a>numeric_limits<I>::max()||a<numeric_limits<I>::min())throw runtime_error("int64 overflow");return I(a);}
 I exactM(W a,I d){if(d<=0||a%d!=0)throw runtime_error("nonexact inverse");W x=a/d;if(x>LIM||x< -LIM)throw runtime_error("matrix bound");return I(x);}
 int add(Col c){if(c.b< -10000||c.b>10000)throw runtime_error("rhs bound");for(int j=0;j<k;j++)if(c.a[j]<-400||c.a[j]>400)throw runtime_error("column bound");cols.push_back(c);return (int)cols.size()-1;}
 I dot(const V&a,const V&b){I v=0;for(int j=0;j<k;j++)v+=a[j]*b[j];return v;}
 void init(Basis& B){
  for(int j=0;j<k;j++){Col c;c.a[j]=1;B.ids[j]=add(c);B.m[j][j]=1;}
  // all intervals, each a distinct positive distance; lower bounds for subrulers
  for(int l=0;l<k;l++)for(int r=l+1;r<=k;r++){
   Dist x{};x.l=l;x.r=r;for(int j=l;j<r;j++)x.a[j]=1;dist.push_back(x);
   Col c;c.a=x.a;c.b= (r-l+1<n?baseBounds[r-l+1]:n*(n-1)/2); add(c);
  }
  // branch only on disjoint intervals; all nonnested overlaps reduce to these
  for(int a=0;a<k;a++)for(int b=a+1;b<=k;b++)for(int c=b;c<k;c++)for(int d=c+1;d<=k;d++){
   Col x;for(int j=a;j<b;j++)x.a[j]=1;for(int j=c;j<d;j++)x.a[j]=-1;x.b=1;rel.push_back(x);
  }
  // reflect to require last gap >= first gap+1
  Col sym;sym.a[k-1]=1;sym.a[0]=-1;sym.b=1;add(sym);
  // global packing on all gaps and all distances (valid without order)
  for(int m=1;m<=k;m++){
   // all intervals of length at most m
   Col c;I count=0;for(auto &x:dist)if(x.r-x.l<=m){count++;for(int j=0;j<k;j++)c.a[j]+=x.a[j];}c.b=count*(count+1)/2;add(c);
  }
  for(int l=0;l<=k;l++)for(int r=l;r<=k;r++){
   Dist x{};x.l=l;x.r=r;for(int j=0;j<k;j++)x.a[j]=(j<l)+(j<r);sums.push_back(x);
  }
  order.resize(max(dist.size(),sums.size()));values.resize(order.size());
 }
 V primal(const Basis&B){V g{};for(int i=0;i<k;i++){I cost=cols[B.ids[i]].b;for(int j=0;j<k;j++)g[j]+=cost*B.m[i][j];}return g;}
 I rowsum(const V&v){I s=0;for(int j=0;j<k;j++)s+=v[j];return s;}
 void assertBasis(const Basis&B,const V* objective=nullptr){
  // exact feasibility and inverse validation, run for every terminal proof leaf
  if(B.d<=0)throw runtime_error("bad determinant");
  for(int i=0;i<k;i++){
   if((objective?dot(B.m[i],*objective):rowsum(B.m[i]))<0)throw runtime_error("negative multiplier");
   for(int j=0;j<k;j++)if(dot(B.m[i],cols[B.ids[j]].a)!=(i==j?B.d:0))throw runtime_error("bad inverse");
  }
 }
 // solve the dual max b*y subject to A*y=1, y>=0 (unit slack columns included).
 // return 1 if an EXACT target certificate is found, 0 if optimum < T.
 // Exact lexicographic ratios (first RHS 1, then infinitesimal coordinate perturbations)
 // prevent cycling. Branching and cut choice may affect runtime, never correctness.
 int solve(Basis&B,V&g,const V* objective=nullptr){
  for(;;){
   g=primal(B);I num=objective?dot(g,*objective):rowsum(g);
   if(!objective&&(num>I(T)*B.d||(!equality&&num==I(T)*B.d))){assertBasis(B);leaves++;return 1;}
   if(!objective&&equality&&num==I(T)*B.d){
    bool full=true;for(int i=0;i<k;i++)if(rowsum(B.m[i])<=0)full=false;
    if(full){assertBasis(B);equalLeaves++;leaves++;record(g,B.d);return 1;}
   }
   I best=0;int ent=-1;
   for(int i=0;i<(int)cols.size();i++){
    const Col& c=cols[i];I rc=B.d*c.b-dot(g,c.a);
    if(rc>best){best=rc;ent=i;}
   }
   if(ent<0){if(objective)assertBasis(B,objective);return 0;}
   V w{};for(int i=0;i<k;i++)w[i]=dot(B.m[i],cols[ent].a);
   int r=-1;I sr=0;
   for(int i=0;i<k;i++)if(w[i]>0){
    I s=objective?dot(B.m[i],*objective):rowsum(B.m[i]);if(s<0)throw runtime_error("infeasible basis");
    bool better=(r<0);
    if(r>=0){W a=W(s)*w[r],b=W(sr)*w[i];if(a<b)better=true;else if(a==b){for(int j=0;j<k;j++){W u=W(B.m[i][j])*w[r],v=W(B.m[r][j])*w[i];if(u<v){better=true;break;}if(u>v)break;}}}
    if(better){r=i;sr=s;}
   }
   if(r<0){ // unbounded dual direction: y_enter=1, y_basis=-B^-1*a >=0
    assertBasis(B,objective);if(best<=0)throw runtime_error("bad ray");
    for(int i=0;i<k;i++)if(w[i]>0)throw runtime_error("bad ray sign");
    // exact ray check: sum of columns with weights d, -w equals zero
    for(int j=0;j<k;j++){W s=W(B.d)*cols[ent].a[j];for(int i=0;i<k;i++)s-=W(w[i])*cols[B.ids[i]].a[j];if(s!=0)throw runtime_error("bad ray equality");}
    if(!objective){unbounded++;leaves++;}return 1;
   }
   const V old=B.m[r];I wd=w[r],d=B.d;if(wd>LIM)throw runtime_error("det bound");
   for(int i=0;i<k;i++)if(i!=r)for(int j=0;j<k;j++){B.m[i][j]=exactM(W(wd)*B.m[i][j]-W(w[i])*old[j],d);largestM=max(largestM,abs(B.m[i][j]));}
   B.ids[r]=ent;B.d=wd;maxd=max(maxd,wd);pivots++;
  }
 }
 // A cut is an exact universal consequence of unit-separated positive distances.
 // for r smallest: sum d >= r(r+1)/2. For r largest below L: sum(L-d)>=r(r-1)/2.
 // The second uses L itself among the differences; one may have distance L.
 bool packing(const V&g,I d){
  for(int i=0;i<(int)dist.size();i++){values[i]=dot(g,dist[i].a);order[i]=i;}
  sort(order.begin(),order.begin()+dist.size(),[&](int a,int b){return values[a]<values[b]||(values[a]==values[b]&&a<b);});
  Col c, bestc;I val=0, best=0;int m=0;
  for(int ii=0;ii<(int)dist.size();ii++){int id=order[ii];m++;val+=values[id];for(int j=0;j<k;j++)c.a[j]+=dist[id].a[j];c.b=I(m)*(m+1)/2;I v=c.b*d-val;if(v>best){best=v;bestc=c;}}
  if(upperCuts){
   Col q;I L=rowsum(g),z=0;int r=0;for(int ii=int(dist.size())-1;ii>=0;ii--){
    int id=order[ii];r++;z+=L-values[id];for(int j=0;j<k;j++)q.a[j]+=1-dist[id].a[j];q.b=I(r)*(r-1)/2;I v=q.b*d-z;if(v>best){best=v;bestc=q;}
   }
  }
  if(pairCuts){
   for(int i=0;i<(int)sums.size();i++){values[i]=dot(g,sums[i].a);order[i]=i;}
   sort(order.begin(),order.begin()+sums.size(),[&](int a,int b){return values[a]<values[b]||(values[a]==values[b]&&a<b);});
   Col q;I v=0;int m=0;
   for(int ii=0;ii<(int)sums.size();ii++){int id=order[ii];m++;v+=values[id];for(int j=0;j<k;j++)q.a[j]+=sums[id].a[j];q.b=I(m)*(m-1)/2;I z=q.b*d-v;if(z>best){best=z;bestc=q;}}
   q=Col{};v=0;m=0;I L=rowsum(g);
   for(int ii=int(sums.size())-1;ii>=0;ii--){int id=order[ii];m++;v+=2*L-values[id];for(int j=0;j<k;j++)q.a[j]+=2-sums[id].a[j];q.b=I(m)*(m-1)/2;I z=q.b*d-v;if(z>best){best=z;bestc=q;}}
  }
  if(best>0){add(bestc);cuts++;return true;}return false;
 }
 // Score the actual first dual pivot in both orientations. Double is heuristic only.
 double gain(const Basis&B,const Col&c,I violation,int sign){
  I sr=0,wr=1;bool found=false;
  for(int i=0;i<k;i++){I w=sign*dot(B.m[i],c.a);if(w>0){I s=rowsum(B.m[i]);if(!found||W(s)*wr<W(sr)*w){found=true;sr=s;wr=w;}}}
  if(!found)return 1e100;return double(violation)*double(sr)/(double(B.d)*double(wr));
 }
 int choose(const V&g,const Basis&B){
  I d=B.d;int id=-1;I best=d;
  if(!strong){for(int i=0;i<(int)rel.size();i++){I s=abs(dot(g,rel[i].a));if(s<best){best=s;id=i;if(!s)break;}}return id;}
  vector<pair<I,int>> v;v.reserve(rel.size());
  for(int i=0;i<(int)rel.size();i++){I s=dot(g,rel[i].a);if(abs(s)<d)v.push_back({s,i});}
  if(v.empty())return -1;
  int m=min(strong,int(v.size()));
  auto cmp=[](auto a,auto b){return abs(a.first)<abs(b.first)||(abs(a.first)==abs(b.first)&&a.second<b.second);};
  if(m<int(v.size()))nth_element(v.begin(),v.begin()+m,v.end(),cmp);
  double maxscore=-1;
  for(int j=0;j<m;j++){auto [s,i]=v[j];double a=gain(B,rel[i],d-s,1),b=gain(B,rel[i],d+s,-1);double score=(min(a,b)+0.01)*(max(a,b)+0.01);if(score>maxscore){maxscore=score;id=i;}}
  return id;
 }
 // Test every constraint, independent of the search's chosen order.
 bool literal(const V&g,I d){
  if(d<=0)return false;vector<I> v;for(auto &x:dist)v.push_back(dot(g,x.a));sort(v.begin(),v.end());
  if(v.empty()||v[0]<d)return false;for(int i=1;i<(int)v.size();i++)if(v[i]-v[i-1]<d)return false;return true;
 }
 void record(const V&g,I d){
  if(!literal(g,d))return;
  if(rowsum(g)!=I(T)*d)throw runtime_error("wrong equality length");
  V x{};for(int j=0;j<k;j++){if(g[j]%d){cerr<<"NONINTEGRAL MINIMIZER denominator="<<d<<" gaps=";for(int l=0;l<k;l++)cerr<<g[l]<<",";cerr<<"\n";failed=true;return;}x[j]=g[j]/d;}
  if(minimizers.insert(x).second){cerr<<"MINIMIZER gaps=";for(int j=0;j<k;j++)cerr<<x[j]<<",";cerr<<"\n";}
 }
 // For an optimum valid ruler g/d with L=T, either prove entire capped
 // polytope singleton, find a separation to branch on, or exhibit a
 // genuinely nonintegral minimizer (possibly along a chamber segment).
 int face(const V&g,const Basis&B){
  assertBasis(B);record(g,B.d);if(failed)return -1;
  // Current dual proves all feasible length <=T points have length T.
  for(int j=0;j<k;j++){
   bool fixed=true;for(int i=0;i<k;i++)if(rowsum(B.m[i])==0&&B.m[i][j])fixed=false;
   if(fixed)continue; // e_j in span of positive-multiplier rows
   for(int sign:{1,-1}){
    size_t m=cols.size();Basis C;V ob{};ob[j]=sign;
    for(int i=0;i<k;i++){C.ids[i]=i;C.m[i][i]=1;}
    if(sign<0){Col c;c.a[j]=-1;c.b=-T;C.ids[j]=add(c);C.m[j][j]=-1;}
    V p;extrema++;if(solve(C,p,&ob))throw runtime_error("empty equality polytope");
    if(dot(p,ob)*W(B.d)>dot(g,ob)*W(C.d))throw runtime_error("bad extremum");
    if(p[j]*W(B.d)==g[j]*W(C.d)){cols.resize(m);continue;}
    if(rowsum(p)!=I(T)*C.d)throw runtime_error("bad cap");
    int st=strong;strong=0;int id=choose(p,C);strong=st;
    if(id>=0){cols.resize(m);return id;}
    if(!literal(p,C.d))throw runtime_error("literal mismatch");
    record(p,C.d);if(failed){cols.resize(m);return -1;}
    for(int i=0;i<(int)rel.size();i++)if((dot(p,rel[i].a)>0)!=(dot(g,rel[i].a)>0)){cols.resize(m);return i;}
    // Distinct points in same chamber; interpolation is a nonintegral minimizer.
    cerr<<"NONTRIVIAL OPTIMAL SEGMENT denominators="<<B.d<<","<<C.d<<" gaps=";
    for(int i=0;i<k;i++)cerr<<g[i]<<",";cerr<<" -> ";for(int i=0;i<k;i++)cerr<<p[i]<<",";cerr<<"\n";
    failed=true;cols.resize(m);return -1;
   }
  }
  affineLeaves++;leaves++;return -1;
 }
 void report(){double sec=chrono::duration<double>(chrono::steady_clock::now()-started).count();cerr<<"n="<<n<<" T="<<T<<" nodes="<<nodes<<" leaves="<<leaves<<" cuts="<<cuts<<" pivots="<<pivots<<" rays="<<unbounded<<" depth="<<maxdepth<<" maxd="<<maxd<<" maxM="<<largestM<<" equality-leaves="<<equalLeaves<<" affine-leaves="<<affineLeaves<<" extrema="<<extrema<<" minimizers="<<minimizers.size()<<" seconds="<<sec<<"\n";}
 void dfs(Basis B,int depth){
  if(failed)return;if(nodeLimit&&nodes>=nodeLimit){failed=true;cerr<<"NODE LIMIT\n";return;}
  if(splitIndex>=0&&depth==splitDepth){int x=0;for(int j=0;j<splitDepth;j++)x=(x<<1)|path[j];if(x!=splitIndex)return;}
  size_t mark=cols.size();nodes++;maxdepth=max(maxdepth,depth);if(verbose&&nodes%100000==0)report();V g;
  for(;;){if(solve(B,g)){cols.resize(mark);return;}if(!packing(g,B.d))break;}
  int id=choose(g,B);if(id<0&&equality&&rowsum(g)==I(T)*B.d){id=face(g,B);if(id<0){cols.resize(mark);return;}}if(id<0){cerr<<"COUNTEREXAMPLE denominator="<<B.d<<" gaps=";for(int j=0;j<k;j++)cerr<<g[j]<<",";cerr<<"\n";failed=true;cols.resize(mark);return;}
  Col c=rel[id];size_t childmark=cols.size();
  for(int sign:{1,-1}){Col q=c;for(int j=0;j<k;j++)q.a[j]*=sign;add(q);path.push_back(sign==-1);dfs(B,depth+1);path.pop_back();cols.resize(childmark);if(failed)break;}
  cols.resize(mark);
 }
};
int main(int argc,char**argv){try{
 if(argc<3){cerr<<"usage n target [node-limit] [upper-cuts 0/1] [split-depth split-index]\n";return 2;}Solver s(stoi(argv[1]),stoi(argv[2]));s.verbose=true;
 if(argc>3)s.nodeLimit=stoll(argv[3]);if(argc>4)s.upperCuts=stoi(argv[4]);if(argc>7)s.strong=stoi(argv[7]);if(argc>8)s.pairCuts=stoi(argv[8]);if(argc>9)s.equality=stoi(argv[9]);if(argc>6){s.splitDepth=stoi(argv[5]);s.splitIndex=stoi(argv[6]);if(s.splitDepth<0||s.splitDepth>20||s.splitIndex< -1||s.splitIndex>=(1<<s.splitDepth))throw runtime_error("bad split");}
 Basis b;s.init(b);if(s.equality){Col c;for(int j=0;j<s.k;j++)c.a[j]=-1;c.b=-s.T;s.add(c);}s.dfs(b,0);s.report();cout<<(s.failed?"INCOMPLETE":"PASS")<<" n="<<s.n<<" target="<<s.T<<" split="<<s.splitDepth<<":"<<s.splitIndex<<"\n";return s.failed?1:0;
 }catch(const exception&e){cerr<<"ERROR "<<e.what()<<"\n";return 2;}}
