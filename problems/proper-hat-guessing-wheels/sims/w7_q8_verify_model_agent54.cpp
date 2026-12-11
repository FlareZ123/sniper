// Independent exhaustive verifier for a CaDiCaL model of w7_q8_full_cnf_agent54.cpp.
// Usage: verify solver.log [strategy.txt]
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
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
int varid[Q][M][Q][Q][Q]{};
int rule[Q][M][Q][Q]{};
int seedGuess(int i,int a,int b,int h){int aa=a^h,bb=b^h;return (seed[i][7*(aa-1)+(bb-1)]-'0')^h;}
void buildVars(){
 int n=0;
 for(int h=0;h<Q;h++)for(int i=0;i<M;i++)
  for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h){
   int s=seedGuess(i,a,b,h);varid[h][i][a][b][s]=++n;
   for(int x=0;x<Q;x++)if(x!=h&&x!=a&&x!=b&&x!=s)varid[h][i][a][b][x]=++n;
  }
 assert(n==14112);
}
int main(int argc,char**argv){
 if(argc<2){cerr<<"usage: verify solver.log [strategy.txt]\n";return 2;}
 ifstream in(argv[1]);if(!in){cerr<<"cannot open solver log\n";return 2;}
 vector<int8_t> val(14113,0);bool sat=false;string line;
 while(getline(in,line)){
  if(line.rfind("s SATISFIABLE",0)==0)sat=true;
  if(line.size()>=2&&line[0]=='v'&&line[1]==' '){
   istringstream ss(line.substr(2));int lit;
   while(ss>>lit){if(lit==0)break;int v=abs(lit);if(v<=14112)val[v]=(lit>0);}
  }
 }
 if(!sat){cerr<<"solver log does not report SATISFIABLE\n";return 3;}
 buildVars();
 for(int h=0;h<Q;h++)for(int i=0;i<M;i++)
  for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h){
   int chosen=-1,count=0;
   for(int x=0;x<Q;x++)if(x!=h&&x!=a&&x!=b&&val[varid[h][i][a][b][x]]){chosen=x;++count;}
   if(count!=1){cerr<<"invalid one-hot group h="<<h<<" i="<<i<<" a="<<a<<" b="<<b<<" count="<<count<<"\n";return 4;}
   rule[h][i][a][b]=chosen;
  }
 if(rule[0][0][1][2]!=6){cerr<<"symmetry-break unit not satisfied\n";return 4;}
 ofstream tab;if(argc>2)tab.open(argv[2]);
 if(tab)for(int h=0;h<Q;h++){tab<<"hub "<<h<<"\n";for(int i=0;i<M;i++)for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h)tab<<i<<' '<<a<<' '<<b<<' '<<rule[h][i][a][b]<<'\n';}
 array<int,M>w{};long long total=0;
 for(int h=0;h<Q;h++)for(int k=h+1;k<Q;k++){
  vector<int>colors;for(int x=0;x<Q;x++)if(x!=h&&x!=k)colors.push_back(x);
  long long count=0;bool failed=false;
  auto rec=[&](auto&&self,int i)->void{
   if(failed)return;
   if(i==M){
    if(w[0]==w[M-1])return;
    ++count;bool hit=false;
    for(int j=0;j<M;j++){
     int a=w[(j+M-1)%M],b=w[(j+1)%M];
     if(rule[h][j][a][b]==w[j]||rule[k][j][a][b]==w[j]){hit=true;break;}
    }
    if(!hit){cerr<<"PAIR FAILURE h="<<h<<" k="<<k<<" word=";for(int x:w)cerr<<x;cerr<<"\n";failed=true;}
    return;
   }
   for(int x:colors)if(!i||x!=w[i-1]){w[i]=x;self(self,i+1);if(failed)return;}
  };
  rec(rec,0);if(failed)return 5;
  if(count!=78120){cerr<<"word-count error pair "<<h<<","<<k<<" count="<<count<<"\n";return 6;}
  total+=count;cerr<<"verified pair "<<h<<","<<k<<" words="<<count<<"\n";
 }
 if(total!=2187360){cerr<<"total word count mismatch: "<<total<<"\n";return 7;}
 cerr<<"VERIFIED: all 28 hub pairs, "<<total<<" proper rim words.\n";
 cout<<"W7 q=8 strategy independently exhaustively verified.\n";
 return 0;
}