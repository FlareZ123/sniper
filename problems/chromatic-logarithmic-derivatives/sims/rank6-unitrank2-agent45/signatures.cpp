#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std;
using Poly=array<int,16>;
using Coef=array<int,7>;
using Edge=pair<int,int>;
int pc(int x){return __builtin_popcount((unsigned)x);}
int binom(int n,int k){int a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
struct DS{array<int,10> p;DS(){iota(p.begin(),p.end(),0);}int root(int x){while(x!=p[x])x=p[x];return x;}bool join(int a,int b){a=root(a);b=root(b);if(a==b)return 0;p[a]=b;return 1;}};
struct Canon{
 int k;const vector<int>& a;vector<int> nonzero;
 Canon(int k,const vector<int>&a):k(k),a(a){for(int s=0;s<(1<<k);s++)if(a[s])nonzero.push_back(s);}
 using P=vector<vector<int>>;
 P refine(P P0){
  while(1){P out;vector<uint64_t> part(1<<k);for(int s:nonzero){uint64_t t=0;for(int c=0;c<(int)P0.size();c++){int m=0;for(int i:P0[c])m+=(s>>i)&1;t|=uint64_t(m)<<(4*c);}part[s]=t;}
   for(auto&C:P0){map<vector<pair<int,uint64_t>>,vector<int>> bins;for(int i:C){vector<pair<int,uint64_t>> b;for(int s:nonzero)if(s>>i&1)b.push_back({a[s],part[s]});sort(b.begin(),b.end());bins[move(b)].push_back(i);}for(auto&kv:bins)out.push_back(move(kv.second));}
   if(out.size()==P0.size())return out;P0=move(out);
  }
 }
 bool swapauto(int i,int j){int x=(1<<i)|(1<<j);for(int s:nonzero)if(((s>>i)^(s>>j))&1)if(a[s]!=a[s^x])return false;return true;}
 vector<int> rec(P P0){P0=refine(move(P0));int cut=-1;for(int i=0;i<(int)P0.size();i++)if(P0[i].size()>1&&(cut<0||P0[i].size()<P0[cut].size()))cut=i;
  if(cut<0){vector<int> key(1<<k);for(int s=0;s<(1<<k);s++){int t=0;for(int i=0;i<k;i++)if(s>>i&1)t|=1<<P0[i][0];key[s]=a[t];}return key;}
  auto cell=P0[cut];bool full=true;for(int i=1;i<(int)cell.size();i++)if(!swapauto(cell[0],cell[i])){full=false;break;}
  if(full){P q;for(int i=0;i<(int)P0.size();i++)if(i==cut){for(int x:cell)q.push_back({x});}else q.push_back(P0[i]);return rec(move(q));}
  vector<int> best;for(int i:cell){P q=P0;q[cut]={i};vector<int> rem;for(int j:cell)if(j!=i)rem.push_back(j);q.insert(q.begin()+cut+1,rem);auto r=rec(move(q));if(best.empty()||r<best)best=move(r);}return best;
 }
 vector<int> run(){vector<int> p(k);iota(p.begin(),p.end(),0);return rec({p});}
};
struct Rec{long long mult=0;int core=0,unit=0;};
int main(int argc,char**argv){
 int target=argc>1?atoi(argv[1]):2;map<Poly,int> polyd;vector<Poly> polys(1);polyd[Poly{}]=0;
 for(int n=6;n<=10;n++){
  ifstream f("kernels-"+to_string(n)+".txt");int C,v,p;f>>C>>v>>p;assert(v==n&&p==n+5);vector<map<vector<int>,Rec>> tables(16);vector<long long> cnt(16);
  for(int id=0;id<C;id++){
   vector<Edge>E(p);for(auto&e:E)f>>e.first>>e.second;int B=1<<p;vector<Coef> mob(B);vector<int> nullity(B),parallel(p);for(int i=0;i<p;i++)for(int j=0;j<p;j++)if(i!=j&&E[i]==E[j])parallel[i]|=1<<j;
   for(int s=0;s<B;s++) {DS ds;int rank=0;for(int t=s;t;t&=t-1){int i=__builtin_ctz((unsigned)t);rank+=ds.join(E[i].first,E[i].second);}int b=pc(s)-rank;assert(b<=6);nullity[s]=b;for(int j=0;j<=b;j++)mob[s][j]=(j%2?-1:1)*binom(b,j);}
   for(int i=0;i<p;i++)for(int s=0;s<B;s++)if(s>>i&1)for(int j=0;j<=6;j++)mob[s][j]-=mob[s^(1<<i)][j];
   vector<pair<int,Poly>> sparse;for(int s=0;s<B;s++){Poly q{};for(int j=0;j<=6;j++)if(mob[s][j]){assert(pc(s)>=j);q[pc(s)-j]+=mob[s][j];}if(q!=Poly{})sparse.push_back({s,q});}
   for(int u=0;u<B;u++){
    int k=p-pc(u);if(k<6||nullity[u]!=target)continue;bool simple=true;for(int t=u;t;t&=t-1){int i=__builtin_ctz((unsigned)t);if(parallel[i]&u){simple=false;break;}}if(!simple)continue;
    int b=(B-1)^u;vector<int> small(B);for(int s=0;s<B;s++){int q=0,r=0;for(int t=b;t;t&=t-1){int i=__builtin_ctz((unsigned)t);if(s>>i&1)q|=1<<r;r++;}small[s]=q;}
    vector<Poly> rows(1<<k);for(auto&kv:sparse){auto&r=rows[small[kv.first]];for(int j=0;j<=p;j++)r[j]+=kv.second[j];}
    vector<int> a(1<<k);for(int s=0;s<(1<<k);s++){auto it=polyd.find(rows[s]);if(it==polyd.end()){int x=polys.size();polys.push_back(rows[s]);polyd[rows[s]]=x;a[s]=x;}else a[s]=it->second;}
    auto key=Canon(k,a).run();auto&rec=tables[k][key];if(!rec.mult){rec.core=id;rec.unit=u;}rec.mult++;cnt[k]++;
   }
  }
  for(int k=6;k<=p;k++)if(cnt[k]){
   cout<<"CENSUS "<<n<<" "<<k<<" "<<cnt[k]<<" "<<tables[k].size()<<endl;
   ofstream out("sig-r"+to_string(target)+"-"+to_string(n)+"-"+to_string(k)+".txt");out<<tables[k].size()<<" "<<n<<" "<<k<<"\n";int id=0;for(auto&kv:tables[k]){auto&key=kv.first;auto&rec=kv.second;int terms=0;for(int s=0;s<(1<<k);s++)if(key[s])for(int j=0;j<=p;j++)if(polys[key[s]][j])terms++;
    out<<id++<<" "<<rec.mult<<" "<<rec.core<<" "<<rec.unit<<" "<<terms;for(int s=0;s<(1<<k);s++)if(key[s])for(int j=0;j<=p;j++)if(polys[key[s]][j])out<<" "<<s<<" "<<j<<" "<<polys[key[s]][j];out<<"\n";
   }
  }
 }
}
