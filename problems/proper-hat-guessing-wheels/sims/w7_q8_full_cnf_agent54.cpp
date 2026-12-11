// Exact unrestricted SAT encoding of the W7, q=8 hat-guessing problem.
// Usage: g++ -O3 -std=c++17 this.cpp -o gen && ./gen output.cnf
//
// A local rule variable y[h,i,a,b,x] means rim vertex i guesses x when
// the hub colour is h and its two rim neighbours have colours a,b.
// The one-hot constraints make each local rule deterministic and legal.
// This restriction is WLOG: a guess equal to h, a, or b can never be correct
// in a proper colouring, so replacing it by any legal colour cannot hurt.
// Each pair clause says that for every proper rim word avoiding h,k,
// at least one rim vertex guesses correctly in one of the two hub worlds.
// These pairwise clauses are equivalent to existence of a winning hub rule.
//
// Symmetry break: any winning rule can be made legal (never guess h,a,b).
// Choose a local view with distinct neighbour colours. A palette permutation
// sends (h,a,b,output) to (0,1,2,6), and a rim rotation sends the vertex to 0.
// The seed table has g[0,0](1,2)=6, so this normalization preserves its
// near-solution as the initial preferred assignment.
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=8,M=7;
const string seed[M]={
 "6666636666765455472526677233664723444472346646234",
 "6666742666364375257526665622634374453437436665652",
 "6656325644544166561557612121637333374777456666343",
 "6766632716771161166117117711611161177777356166642",
 "7455354645631174527116161111616111177277726366636",
 "4322333511531141124115115311411241153222224322333",
 "5555444511113141111413363331212223221233313422232"};
int seedGuess(int i,int a,int b,int h){int aa=a^h,bb=b^h;return (seed[i][7*(aa-1)+(bb-1)]-'0')^h;}
int varid[Q][M][Q][Q][Q]{};
vector<int> groups[Q][M][Q][Q];
ofstream out;
long long written=0;
void emit(const vector<int>& c){for(int x:c)out<<x<<' ';out<<"0\n";++written;}
void buildVars(){
 int n=0;
 for(int h=0;h<Q;h++)for(int i=0;i<M;i++)
  for(int a=0;a<Q;a++)if(a!=h)
   for(int b=0;b<Q;b++)if(b!=h){
    auto&g=groups[h][i][a][b];
    int s=seedGuess(i,a,b,h);
    varid[h][i][a][b][s]=++n;g.push_back(n);
    for(int x=0;x<Q;x++)if(x!=h&&x!=a&&x!=b&&x!=s){
     varid[h][i][a][b][x]=++n;g.push_back(n);
    }
   }
 assert(n==14112);
}
void addOneHot(){
 for(int h=0;h<Q;h++)for(int i=0;i<M;i++)
  for(int a=0;a<Q;a++)if(a!=h)
   for(int b=0;b<Q;b++)if(b!=h){
    const auto&g=groups[h][i][a][b];emit(g);
    for(size_t p=0;p<g.size();p++)
     for(size_t q=p+1;q<g.size();q++)emit({-g[p],-g[q]});
   }
}
void addPairClauses(){
 array<int,M>w{};
 for(int h=0;h<Q;h++)for(int k=h+1;k<Q;k++){
  vector<int>colors;for(int x=0;x<Q;x++)if(x!=h&&x!=k)colors.push_back(x);
  long long count=0;
  auto rec=[&](auto&&self,int i)->void{
   if(i==M){
    if(w[0]==w[M-1])return;
    vector<int>c;c.reserve(14);
    for(int j=0;j<M;j++){
     int a=w[(j+M-1)%M],b=w[(j+1)%M],x=w[j];
     c.push_back(varid[h][j][a][b][x]);
     c.push_back(varid[k][j][a][b][x]);
    }
    emit(c);++count;return;
   }
   for(int x:colors)if(!i||x!=w[i-1]){w[i]=x;self(self,i+1);}
  };
  rec(rec,0);assert(count==78120);
  cerr<<"pair "<<h<<","<<k<<": "<<count<<" rim words\n";
 }
}
int main(int argc,char**argv){
 const char*path=argc>1?argv[1]:"w7-q8-full.cnf";
 buildVars();
 const long long expected=2219505;
 out.open(path);if(!out)return 2;
 out<<"p cnf 14112 "<<expected<<"\n";
 addOneHot();
 // Valid global colour/dihedral symmetry break.
 emit({varid[0][0][1][2][6]});
 addPairClauses();
 out.close();assert(written==expected);
 cerr<<"variables=14112 clauses="<<written<<"\n";
}