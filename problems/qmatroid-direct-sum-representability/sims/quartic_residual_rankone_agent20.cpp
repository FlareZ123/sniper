// Complete residual rank-one lane: degree-nine quartic places whose canonical
// three-space is E-independent. Previously settled E-dependent places and both
// diagonal models are omitted. Use exact pinned quartic_rankone.cpp as a library.
#include "quartic_rankone_library.hpp"
#include <thread>
#include <mutex>
static const int expectedP[29]={216504,216733,216733,216682,217153,217474,217760,217669,217580,217785,108542,108542,108528,108426,108426,108552,108540,108668,108448,108448,72232,72392,54264,54330,36184,36108,36140,27178,9084};
static const int expectedL[29]={1696,1651,1735,1752,1715,1812,1790,1795,1732,1743,1688,1658,1680,1658,1762,1730,1730,1734,1728,1730,1668,1728,1696,1744,1674,1746,1638,1728,1608};
static const int expectedT[29]={31,33,33,34,37,38,40,41,44,45,28,28,32,36,36,36,40,42,48,48,26,36,32,40,32,50,54,48,64};
static const int expectedG[29]={1,1,1,1,1,1,1,1,1,1,2,2,2,2,2,2,2,2,2,2,3,3,4,4,6,6,6,8,24};
static const int expectedE[29]={21,22,22,22,24,24,25,26,28,28,20,20,22,24,24,23,26,27,31,31,19,23,22,24,22,31,35,30,42};
bool e_dependent(const BigField& F,int x,int y){
 int u=sub9(F.pow(x,125),x),v=sub9(F.pow(y,125),y);
 assert(u||v);if(!u||!v)return true;
 int t=F.mul(v,F.inverse(u));return F.pow(t,125)==t;
}
struct Count{uint64_t total=0,eligible=0,excluded=0,holes=0,visits=0;};
int main(int argc,char**argv){
 assert(argc>=2);int ci=atoi(argv[1])-1;assert(ci>=0&&ci<29);
 int threads=argc>2?atoi(argv[2]):2;assert(threads>0&&threads<=32);
 int limit=argc>3?atoi(argv[3]):INT_MAX;
 BigField F;Field k2(2,{2,0}),k3(3,{1,0,1});
 Vec f(curves[ci].begin(),curves[ci].end());
 auto S=getplaces(k2,f),T=getplaces(k3,f);auto G=automorphisms(f);
 assert((int)T.size()==expectedT[ci]&&(int)G.size()==expectedG[ci]);
 auto all=points(F,f,G,S.size(),T.size());assert((int)all.size()==expectedP[ci]);
 vector<pair<int,int>> pts;int skipped=0;
 for(auto [e,h]:all){if(e_dependent(F,F.ex[e],F.ex[h]))skipped++;else pts.emplace_back(e,h);}
 assert(skipped*expectedG[ci]>=expectedL[ci]&&skipped<=expectedL[ci]);
 if(expectedG[ci]==1)assert(skipped==expectedL[ci]);
 cout<<"FILTER curve="<<ci+1<<" all="<<all.size()<<" skipped="<<skipped<<" points="<<pts.size()<<" T="<<T.size()<<" good="<<expectedE[ci]<<endl;
 vector<Mat>Cnum;for(auto&t:T)Cnum.push_back(numerator_space(t,f));
 const int hi=min(limit,(int)pts.size());
 vector<Count> counts(threads);vector<thread> pool;mutex out;
 for(int s=0;s<threads;s++)pool.emplace_back([&,s]{
  Mark marker;Count& c=counts[s];int lo=(int64_t)hi*s/threads,end=(int64_t)hi*(s+1)/threads;
  for(int i=lo;i<end;i++){
   auto [e,h]=pts[i];int x=F.ex[e],y=F.ex[h];auto mons=F.mon3(x,y);Quotient Q(F,x,y);int ec=0;
   for(int t=0;t<(int)T.size();t++){
    c.total++;vector<int>C;for(auto&u:Cnum[t])C.push_back(F.eval(u,mons));Mat rows;
    for(int u:C){rows.push_back(dg(u,9));rows.push_back(dg(F.mul(u,x),9));}
    if(matrank(rows,9)!=9)continue;
    c.eligible++;ec++;auto B=F.dual(C);int z=marker.run(F,Q,B,c.visits,0);
    if(z){c.holes+=z;lock_guard<mutex> lk(out);cout<<"HOLES curve="<<ci+1<<" P="<<i<<" t="<<t<<" e="<<e<<" h="<<h<<" count="<<z<<endl;}
    else c.excluded++;
   }
   assert(ec==expectedE[ci]);
   if(i==lo||(i-lo+1)%10000==0||i+1==end){lock_guard<mutex> lk(out);cout<<"PROGRESS curve="<<ci+1<<" thread="<<s<<" i="<<i<<" range="<<lo<<":"<<end<<" eligible="<<c.eligible<<" excluded="<<c.excluded<<" holes="<<c.holes<<" visits="<<c.visits<<endl;}
  }
  assert(c.total==(uint64_t)(end-lo)*T.size()&&c.eligible==(uint64_t)(end-lo)*expectedE[ci]);
  lock_guard<mutex> lk(out);cout<<"SHARD curve="<<ci+1<<" thread="<<s<<" range="<<lo<<":"<<end<<" total="<<c.total<<" eligible="<<c.eligible<<" excluded="<<c.excluded<<" holes="<<c.holes<<" visits="<<c.visits<<endl;
 });
 for(auto&t:pool)t.join();
 Count z;for(auto c:counts){z.total+=c.total;z.eligible+=c.eligible;z.excluded+=c.excluded;z.holes+=c.holes;z.visits+=c.visits;}
 assert(z.total==(uint64_t)hi*T.size()&&z.eligible==(uint64_t)hi*expectedE[ci]);
 cout<<"TOTAL curve="<<ci+1<<" all="<<all.size()<<" skipped="<<skipped<<" points="<<pts.size()<<" tested="<<hi<<" T="<<T.size()<<" good="<<expectedE[ci]<<" threads="<<threads<<" total="<<z.total<<" eligible="<<z.eligible<<" excluded="<<z.excluded<<" holes="<<z.holes<<" visits="<<z.visits<<endl;
}
