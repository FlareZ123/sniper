#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int MAXB=14, P=1000003;
using Vec=array<int,MAXB>;
struct Basis {
  array<Vec,MAXB> a{};
  int occupied=0, b=0;
  Basis(int n=0):b(n){}
  bool add(Vec v){
    for(int i=0;i<b;i++) {
      if(v[i]==0) continue;
      if(!(occupied>>i&1)){a[i]=v;occupied|=1<<i;return true;}
      int p=a[i][i],q=v[i];
      for(int j=i;j<b;j++)v[j]=(int)(((int64_t)p*v[j]-(int64_t)q*a[i][j])%P);
    }
    return false;
  }
  int rank()const{return __builtin_popcount((unsigned)occupied);}
};
struct Row {Vec v{};uint32_t mask=0;int k=0;};
using Part=vector<int>;
struct Search {
  int t,b,m,D,E,limit,found=0,maxFound;
  uint64_t vectors=0,rowsTotal=0,rankFull=0,dfsNodes=0;
  vector<int> ks,offset,coffset;
  vector<vector<Part>> types;
  vector<Part> cur;
  vector<Row> rows;
  vector<int> chosen;
  Search(int t_,int d,int f):t(t_),b(t_-1),m(t_+1),D(d),maxFound(f),types(b+2){
    for(int k=2;k<=b+1;k++)if(k<=D){Part p;genParts(D,k,1,p,types[k]);}
  }
  void genParts(int rem,int k,int lo,Part &p,vector<Part>&out){
    if(k==0){if(!rem)out.push_back(p);return;}
    for(int a=lo;a*k<=rem;a++){p.push_back(a);genParts(rem-a,k-1,a,p,out);p.pop_back();}
  }
  void genRows(int j,int w,int nnz,uint32_t mask,Vec v){
    if(w==D){if(nnz>=2)rows.push_back({v,mask,nnz});return;}
    if(j==(int)ks.size())return;
    genRows(j+1,w,nnz,mask,v);
    const int k=ks[j];
    for(int i=0;i<k;i++){
      int val=D-cur[j][i];if(w+val>D)continue;
      Vec u=v;
      if(i==k-1)for(int z=0;z<k-1;z++)u[coffset[j]+z]=-1;
      else u[coffset[j]+i]=1;
      genRows(j+1,w+val,nnz+1,mask|(1u<<(offset[j]+i)),u);
    }
  }
  bool dfs(int start,int nnz,uint32_t once,uint32_t twice,const Basis& basis){
    ++dfsNodes;
    int d=chosen.size();
    if(d==b){
      found++;
      cout<<"CANDIDATE t="<<t<<" D="<<D<<" categories";for(auto &p:cur){cout<<" [";for(int a:p)cout<<a<<",";cout<<"]";}cout<<" rows";for(int j:chosen)cout<<" "<<rows[j].mask;cout<<" nnz="<<nnz<<"\n";
      cout.flush();return found>=maxFound;
    }
    if((int)rows.size()-start<b-d||nnz+2*(b-d)>limit)return false;
    for(int j=start;j<(int)rows.size();j++){
      auto &r=rows[j];
      if(r.mask&twice||nnz+r.k+2*(b-d-1)>limit)continue;
      Basis next=basis;if(!next.add(r.v))continue;
      chosen.push_back(j);bool stop=dfs(j+1,nnz+r.k,once|r.mask,twice|(once&r.mask),next);chosen.pop_back();if(stop)return true;
    }
    return false;
  }
  bool evaluate(){
    int g=D;for(auto &p:cur)for(int a:p)g=gcd(g,a);if(g!=1)return false;
    vectors++;
    // Deficit counts imply an edge with a root-neighbor endpoint is compulsory if
    // a category has >b/2 edges. The analytic bound is applied separately, not here.
    rows.clear();genRows(0,0,0,0,Vec{});rowsTotal+=rows.size();
    if((int)rows.size()<b)return false;
    Basis basis(b);for(auto &r:rows){basis.add(r.v);if(basis.rank()==b)break;}
    if(basis.rank()!=b)return false;
    rankFull++;
    // Shortest rows first gives strong nonzero-budget pruning; tie by edge mask.
    sort(rows.begin(),rows.end(),[](auto&a,auto&b){return a.k!=b.k?a.k<b.k:a.mask<b.mask;});
    chosen.clear();return dfs(0,0,0,0,Basis(b));
  }
  bool genVectors(int j,int lo){
    if(j==(int)ks.size())return evaluate();
    const auto &v=types[ks[j]];
    for(int i=lo;i<(int)v.size();i++){cur.push_back(v[i]);bool stop=genVectors(j+1,j+1<(int)ks.size()&&ks[j+1]==ks[j]?i:0);cur.pop_back();if(stop)return true;}
    return false;
  }
  bool evaluateShape(){
    E=accumulate(ks.begin(),ks.end(),0);limit=2*E-m;
    if(limit<2*b||E>=32)return false;
    offset.clear();coffset.clear();int u=0,v=0;for(int k:ks){offset.push_back(u);coffset.push_back(v);u+=k;v+=k-1;}
    uint64_t v0=vectors,r0=rowsTotal,f0=rankFull,d0=dfsNodes;int n0=found;
    bool stop=genVectors(0,0);
    cout<<"SHAPE t="<<t<<" D="<<D<<" k=";for(int k:ks)cout<<k<<",";cout<<" vectors="<<vectors-v0<<" rows="<<rowsTotal-r0<<" rankfull="<<rankFull-f0<<" dfs="<<dfsNodes-d0<<" found="<<found-n0<<"\n";cout.flush();
    return stop;
  }
  bool genShapes(int remaining,int maxPart){
    if(!remaining)return evaluateShape();
    for(int d=min(maxPart,remaining);d>=1;d--){ks.push_back(d+1);bool stop=genShapes(remaining-d,d);ks.pop_back();if(stop)return true;}
    return false;
  }
  void run(){
    assert(b<=MAXB&&b<31);
    // For admitted shapes the absolute determinant is bounded by the general
    // 2^b Hadamard bound, strictly less than P for b<=14.
    genShapes(b,b);
    cout<<"TOTAL t="<<t<<" D="<<D<<" vectors="<<vectors<<" rows="<<rowsTotal<<" rankfull="<<rankFull<<" dfs="<<dfsNodes<<" found="<<found<<"\n";cout.flush();
  }
};
int main(int argc,char**argv){if(argc<3){cerr<<"usage: cycle_frontier t D [maxCandidates]\n";return 2;}int t=atoi(argv[1]),D=atoi(argv[2]),n=argc>3?atoi(argv[3]):3;Search s(t,D,n);s.run();}
