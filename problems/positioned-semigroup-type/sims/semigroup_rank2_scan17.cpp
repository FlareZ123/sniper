// Exhaustive scan for primitive H with 3 generators <= (m-1)^2.
// This includes every possible positioned type>=5 case where two independent
// homogeneous relations occur among the W=F+m and C=F+2m factorization fibers.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int MAXM=128, INF=1000000000;
struct Cycles {vector<vector<int>> orbit;};
// Add the generator g to a residue distance array. Every shortest segment
// along a g-cycle has length < cycle length, so two sweeps suffice.
inline void addgen(int* w,const Cycles& cy,int g){
 for(auto& c:cy.orbit){int len=c.size();if(len==1)continue;
  int x=w[c.back()];for(int pass=0;pass<2;pass++)for(int j:c){x=min(w[j],x+g);w[j]=x;}
 }
}
struct Stats {uint64_t cases=0,positioned=0,types[129]{};};
Stats scan(int m,int alo,int ahi){
 const int B=(m-1)*(m-1);assert(m<MAXM&&B<100000000);
 vector<Cycles> cyc(m);for(int g=1;g<m;g++){vector<bool>used(m);for(int r=0;r<m;r++)if(!used[r]){vector<int>c;for(int x=r;!used[x];x=(x+g)%m){used[x]=true;c.push_back(x);}cyc[g].orbit.push_back(c);}}
 Stats stats;
 vector<int> res(B+1);for(int a=m+1;a<=B;a++)res[a]=a%m;
 #pragma omp parallel
 {
 Stats local; int va[MAXM],vb[MAXM],w[MAXM];
 #pragma omp for schedule(dynamic,4)
 for(int a=max(m+1,alo);a<=min(B-2,ahi);a++){
  const int ar=res[a];if(!ar)continue;
  fill(va,va+m,INF);va[0]=0;addgen(va,cyc[ar],a);
  for(int b=a+1;b<=B-1;b++){
   const int br=res[b];if(!br||br==ar||b>=va[br])continue;
   copy(va,va+m,vb);addgen(vb,cyc[br],b);
   const int g_ab=gcd(a,b);
   for(int c=b+1;c<=B;c++){
    const int cr=res[c];if(!cr||cr==ar||cr==br||c>=vb[cr]||(g_ab>1&&gcd(g_ab,c)!=1))continue;
    // gcd(a,b,c)=1 implies gcd(m,a,b,c)=1.
    ++local.cases;
    copy(vb,vb+m,w);addgen(w,cyc[cr],c);
    int R=max_element(w,w+m)-w,W=w[R];assert(W<INF);
    bool ok=true;for(int r=1;r<m;r++){int s=R-r;if(s<0)s+=m;if(w[r]+w[s]>W+m){ok=false;break;}}
    if(!ok)continue;
    ++local.positioned;int type=0;
    for(int r=1;r<m;r++){
     int ra=r+ar;if(ra>=m)ra-=m;if(w[ra]==w[r]+a)continue;
     int rb=r+br;if(rb>=m)rb-=m;if(w[rb]==w[r]+b)continue;
     int rc=r+cr;if(rc>=m)rc-=m;if(w[rc]==w[r]+c)continue;
     ++type;
    }
    ++local.types[type];
    if(type>=5){cerr<<"COUNTEREXAMPLE "<<m<<","<<a<<","<<b<<","<<c<<" type="<<type<<" W="<<W<<"\n";exit(2);}
   }
  }
 }
 #pragma omp critical
 {stats.cases+=local.cases;stats.positioned+=local.positioned;for(int k=0;k<129;k++)stats.types[k]+=local.types[k];}
 }
 return stats;
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):4,hi=argc>2?atoi(argv[2]):lo;for(int m=lo;m<=hi;m++){int alo=argc>3?atoi(argv[3]):m+1,ahi=argc>4?atoi(argv[4]):(m-1)*(m-1)-2;auto st=chrono::steady_clock::now();auto s=scan(m,alo,ahi);cout<<"m="<<m<<" B="<<(m-1)*(m-1)<<" a="<<alo<<":"<<ahi<<" cases="<<s.cases<<" positioned="<<s.positioned<<" types="<<s.types[1]<<","<<s.types[2]<<","<<s.types[3]<<","<<s.types[4]<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;}}
