#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
int k,a[12],rowcounts[3][5],mult[5];
vector<array<int,32>> geom;
vector<array<int,3>> triples;
long long tested,bad;int minimum;
int pc(unsigned n){return __builtin_popcount(n);}
void eval(){
 int repeated=0;for(int j=0;j<k;j++)if(mult[j]>=2)repeated|=1<<j;
 uint32_t good=0;
 for(auto t:triples){int mask=(1<<a[t[0]])|(1<<a[t[1]])|(1<<a[t[2]]);good|=uint32_t(1)<<mask;}
 // Upward closure: which annihilation masks contain a good triple?
 uint32_t hitgood=good;for(int j=0;j<k;j++)for(int m=0;m<(1<<k);m++)
   if((m>>j&1)&&((hitgood>>(m^(1<<j)))&1))hitgood|=uint32_t(1)<<m;
 int best=10000;
 for(const auto &g:geom){int v=0;for(int m=1;m<(1<<k);m++)
   v+=g[m]*(1+((m&repeated)!=0||pc(m)>=2)+((hitgood>>m)&1));best=min(best,v);}
 tested++;minimum=min(minimum,best);if(best<=169)bad++;
}
void rec(int i,int used){
 if(i==12){if(used==k)eval();return;}
 if(used+12-i<k)return;
 for(int j=0;j<=min(used,k-1);j++)if(rowcounts[i/4][j]<2){
  a[i]=j;rowcounts[i/4][j]++;mult[j]++;rec(i+1,max(used,j+1));rowcounts[i/4][j]--;mult[j]--;
 }
}
int main(int argc,char**argv){
 assert(argc==2);string dir=argv[1];
 for(int r=0;r<3;r++)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int l=j+1;l<4;l++)triples.push_back({4*r+i,4*r+j,4*r+l});
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)triples.push_back({i,4+j,8+(i^j)});
 assert(triples.size()==28);
 const long long expectTest[]={26136,327546,971568},expectBad[]={1752,0,0};
 const int expectGeom[]={1,6,47},expectMin[]={163,173,188};
 for(k=3;k<=5;k++){
  geom.clear();ifstream in(dir+"/geom"+to_string(k)+".txt");assert(in);
  int n;while(in>>n){array<int,32> g{};g[0]=n;int total=n;for(int m=1;m<(1<<k);m++){assert(in>>g[m]);assert(g[m]>=0);total+=g[m];}assert(total==156);geom.push_back(g);}
  assert((int)geom.size()==expectGeom[k-3]);tested=bad=0;minimum=10000;rec(0,0);
  cout<<"k="<<k<<" tested="<<tested<<" min="<<minimum<<" <=169="<<bad<<"\n";
  assert(tested==expectTest[k-3]&&bad==expectBad[k-3]&&minimum==expectMin[k-3]);
 }
}
