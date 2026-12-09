// Exact fourth generalized support weight d_4(6)=19 for every nonzero real
// weighted Huang signed cube. Agent 30, 4 December 2026.
// This standalone C++17 certificate uses only exact finite arithmetic.
// The accompanying manuscript proves the reduction to the checked cases.
//
// Build: c++ -std=c++17 -O3 q6-fourth-weight-agent30.cpp -o q6-fourth-weight
// Run:   ./q6-fourth-weight
//
// Layer 1 first checks all parity sets of sizes 4 through 8, then
// enumerates EVERY 9-subset of the 32 even cube vertices, marking
// complete orbits under the 720 coordinate permutations and 32 even
// translations. A combinatorial-number-system rank indexes a bitset of
// exactly C(32,9) positions. No orbit/canonical-labeling software is used.
// Layer 2 enumerates all choices of 9 surviving opposite rows for the 25
// orbits with |N(E)|<=24. Incremental rank over F_101 only selects a minor.
// Every prune is then justified by expanding that 6x6 determinant as an
// integer polynomial in the six positive direction magnitudes. Nonzero
// coefficients must all have the same sign. Hence it never vanishes at
// ANY positive real weight vector. This is stronger than numerical rank.
//
// Monomials use base 7 digits because total determinant degree is 6.
// Polynomial coefficients are bounded by 6!=720; int arithmetic is exact.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <unordered_map>
#include <utility>
#include <vector>

namespace Orbit {
using namespace std;
uint64_t C[33][10];
uint32_t rank9(uint32_t s){uint32_t r=0;int k=1;while(s){int i=__builtin_ctz(s);r+=C[i][k++];s&=s-1;}return r;}
vector<pair<uint32_t,int>> enumerate(){
 for(int i=0;i<=32;i++){C[i][0]=1;for(int j=1;j<=9;j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 vector<uint64_t> seen((C[32][9]+63)/64); vector<array<int,32>> perms;
 array<int,6> p={0,1,2,3,4,5};
 do{array<int,32> a;for(int i=0;i<32;i++){int v=i|((__builtin_parity((unsigned)i))<<5),out=0;for(int j=0;j<6;j++)if(v&(1<<j))out|=1<<p[j];a[i]=out&31;}perms.push_back(a);}while(next_permutation(p.begin(),p.end()));
 uint32_t nb[32];for(int i=0;i<32;i++){int v=i|(__builtin_parity((unsigned)i)<<5);nb[i]=0;for(int j=0;j<6;j++)nb[i]|=1u<<((v^(1<<j))&31);}
 // The only smaller-parity sizes under a hypothetical support <=18 are
 // 4,...,9. Reproduce the five small neighborhood minima directly, so the
 // theorem need not import Harper's isoperimetric theorem.
 const int expectedMin[9]={0,0,0,0,15,16,16,19,21};
 for(int t=4;t<=8;t++){
  uint64_t mask=(1ull<<t)-1,count=0;int minimum=32;
  while(mask<(1ull<<32)){
   uint32_t ns=0,cp=mask;while(cp){int v=__builtin_ctz(cp);ns|=nb[v];cp&=cp-1;}
   minimum=min(minimum,__builtin_popcount(ns));count++;
   uint64_t low=mask&-mask,next=mask+low;mask=(((next^mask)>>2)/low)|next;
  }
  if(count!=C[32][t] || minimum!=expectedMin[t])throw runtime_error("Small-neighborhood coverage failure");
  cout<<"small parity size "<<t<<" sets "<<count<<" minimum neighborhood "<<minimum<<"\n";
 }
 vector<pair<uint32_t,int>> representatives;uint64_t orbits=0,eligible=0,covered=0;array<uint64_t,33> histogram={};
 uint64_t s=(1u<<9)-1;const uint64_t stop=1ull<<32;
 while(s<stop){uint32_t ss=s;uint32_t r=rank9(ss);if(!(seen[r>>6]>>(r&63)&1)){
  orbits++;uint32_t ns=0,cp=ss;array<int,9> verts;for(int k=0;k<9;k++){verts[k]=__builtin_ctz(cp);ns|=nb[verts[k]];cp&=cp-1;}int N=__builtin_popcount(ns);histogram[N]++;
  if(N<=24){representatives.emplace_back(ss,N);eligible++;}
  for(auto&a:perms){array<int,9> av;for(int k=0;k<9;k++)av[k]=a[verts[k]];for(int t=0;t<32;t++){uint32_t image=0;for(int k=0;k<9;k++)image|=1u<<(av[k]^t);uint32_t ir=rank9(image);uint64_t bit=1ull<<(ir&63);if(!(seen[ir>>6]&bit)){seen[ir>>6]|=bit;covered++;}}}
 }
 uint64_t c=s&-s,rr=s+c;s=(((rr^s)>>2)/c)|rr;
 }
 cout<<"orbits "<<orbits<<" eligible "<<eligible<<" covered "<<covered<<" expected "<<C[32][9]<<"\n";
 for(int i=0;i<=32;i++)if(histogram[i])cout<<i<<' '<<histogram[i]<<'\n';
 if(covered!=28048800 || orbits!=1793 || eligible!=25 || C[32][9]!=28048800)throw runtime_error("Orbit coverage failure");
 return representatives;
}

}

namespace Certificate {
using namespace std;
constexpr int P=101;
uint64_t C[33][10];int inv[P];
struct Basis { array<array<unsigned char,9>,9> row{};unsigned short piv=0;int rank=0;uint32_t rawmask=0;bool add(array<unsigned char,9> a,int rowidx){for(int i=0;i<9;i++)if(a[i]){if(piv&(1<<i)){int c=a[i];for(int j=i;j<9;j++){int z=a[j]-c*row[i][j];z%=P;if(z<0)z+=P;a[j]=z;}}else{int r=inv[a[i]];for(int j=i;j<9;j++)a[j]=a[j]*r%P;row[i]=a;piv|=1<<i;rank++;rawmask|=1u<<rowidx;return true;}}return false;}};
struct Row {array<unsigned char,9>a;int idx;int support;array<int,9> var;};
vector<Row> rows;uint64_t nodes=0,pruned=0,candidates=0;uint32_t eMask;uint64_t weighted_fails=0,poly_tests=0;unordered_map<uint32_t,int> polycache;

int pow7[]={1,7,49,343,2401,16807};
bool positivePoly(uint32_t rmask,int cmask){
 int rr[6],cc[6],k=0;while(rmask){rr[k++]=__builtin_ctz(rmask);rmask&=rmask-1;}k=0;while(cmask){cc[k++]=__builtin_ctz((unsigned)cmask);cmask&=cmask-1;}
 map<int,int> poly;
 auto go=[&](auto&&self,int i,int used,int exp,int sign)->void{
  if(i==6){poly[exp]+=sign;return;}
  for(int j=0;j<6;j++)if(!(used>>j&1)){int v=rows[rr[i]].var[cc[j]];if(!v)continue;int sg=(v<0?-1:1);if(__builtin_popcount((unsigned)(used>>(j+1)))%2)sg=-sg;self(self,i+1,used|(1<<j),exp+pow7[abs(v)-1],sign*sg);}
 };go(go,0,0,0,1);poly_tests++;
 int s=0;for(auto [e,c]:poly)if(c){if(s&&((c>0)!=(s>0)))return false;s=c;}return s!=0;
}
bool certified(uint32_t rmask,int piv){
 auto it=polycache.find(rmask);if(it!=polycache.end())return it->second;
 if(positivePoly(rmask,piv)){polycache[rmask]=1;return true;}
 for(int c=0;c<(1<<9);c++)if(__builtin_popcount((unsigned)c)==6&&c!=piv&&positivePoly(rmask,c)){polycache[rmask]=1;return true;}
 polycache[rmask]=0;return false;
}

void dfs(int i,int kept,uint32_t keepmask,const Basis&b){
 nodes++;int n=rows.size(),need=9-kept,rem=n-i;
 if(need<0||need>rem)return;
 if(b.rank>=6){if(!certified(b.rawmask,b.piv)){weighted_fails++;if(weighted_fails<=10)cout<<"WEIGHTED_UNCERTIFIED "<<eMask<<" rows "<<b.rawmask<<" piv "<<b.piv<<"\n";}pruned+=C[rem][need];return;}
 if(i==n){candidates++;cout<<"CANDIDATE "<<eMask<<' '<<keepmask<<" rank "<<b.rank<<'\n';return;}
 Basis next=b;next.add(rows[i].a,i);dfs(i+1,kept,keepmask,next);
 if(kept<9)dfs(i+1,kept+1,keepmask|(1u<<rows[i].idx),b);
}
void certify(const vector<pair<uint32_t,int>>& representatives){
 for(int i=0;i<=32;i++){C[i][0]=1;for(int j=1;j<=9;j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1){inv[i]=j;break;}
 int N;uint64_t cases=0,total=0,totalnodes=0,totalpoly=0;
 for(auto [mask,neighborhood]:representatives){eMask=mask;N=neighborhood;array<int,9> ev;uint32_t cp=eMask;for(int j=0;j<9;j++){int x=__builtin_ctz(cp);ev[j]=x|(__builtin_parity((unsigned)x)<<5);cp&=cp-1;}
 rows.clear();for(int idx=0;idx<32;idx++){int o=idx|((1-__builtin_parity((unsigned)idx))<<5);Row r{};r.idx=idx;r.support=0;for(int j=0;j<9;j++){int z=o^ev[j];if(__builtin_popcount((unsigned)z)==1){int k=__builtin_ctz(z);r.a[j]=__builtin_parity((unsigned)(o&((1<<k)-1)))?P-1:1;r.var[j]=(r.a[j]==1?1:-1)*(k+1);r.support++;}}if(r.support)rows.push_back(r);}
 if((int)rows.size()!=N){cerr<<"Neighborhood mismatch\n";throw runtime_error("Neighborhood mismatch");}
 sort(rows.begin(),rows.end(),[](const Row&a,const Row&b){return a.support!=b.support?a.support<b.support:a.idx<b.idx;});
 nodes=pruned=candidates=weighted_fails=poly_tests=0;polycache.clear();dfs(0,0,0,Basis{});cases++;total+=pruned+candidates;totalnodes+=nodes;
 cout<<"orbit "<<eMask<<" N "<<N<<" choices "<<C[N][9]<<" pruned "<<pruned<<" candidates "<<candidates<<" weighted_fails "<<weighted_fails<<" poly_tests "<<poly_tests<<" nodes "<<nodes<<'\n';
 if(pruned+candidates!=C[N][9]){cerr<<"Coverage mismatch\n";throw runtime_error("Support-choice coverage mismatch");}
 if(candidates||weighted_fails)throw runtime_error("Uncertified support");
 totalpoly+=poly_tests;
 }
 if(cases!=25 || total!=30086804 || totalnodes!=705059 || totalpoly!=125125)throw runtime_error("Unexpected certificate totals");
 cout<<"PASS "<<cases<<" orbit representatives, "<<total<<" opposite support choices, "<<totalnodes<<" recursive nodes, "<<totalpoly<<" exact determinant polynomials; pivot modulus "<<P<<'\n';
}

}

int main(){try{const auto reps=Orbit::enumerate();Certificate::certify(reps);return 0;}catch(const std::exception&e){std::cerr<<"FAIL: "<<e.what()<<"\n";return 1;}}
