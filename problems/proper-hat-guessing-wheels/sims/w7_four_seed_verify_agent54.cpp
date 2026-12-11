// Exhaustive verifier for a SAT model of the four-seed completion CSP.
// Usage: verify solver.log fixed-mask [strategy.txt]
#include <array>
#include <cassert>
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
int varid[Q][M][Q][Q][Q]{},rule[Q][M][Q][Q]{};
int seedGuess(int i,int a,int b,int h){int aa=a^h,bb=b^h;return (seed[i][7*(aa-1)+(bb-1)]-'0')^h;}
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage: verify solver.log fixed-mask [strategy.txt]\n";return 2;}
 int mask=stoi(argv[2]);vector<int>fixed,mut;
 for(int h=0;h<Q;h++)((mask>>h)&1?fixed:mut).push_back(h);
 if(fixed.size()!=4||mut.size()!=4)return 2;
 for(int h:fixed)if((mask>>(h^4))&1)return 2;
 int n=0;
 for(int h:mut)for(int i=0;i<M;i++)for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h){
  int s=seedGuess(i,a,b,h);varid[h][i][a][b][s]=++n;
  for(int x=0;x<Q;x++)if(x!=h&&x!=a&&x!=b&&x!=s)varid[h][i][a][b][x]=++n;
 }
 if(n!=7056)return 3;
 ifstream in(argv[1]);if(!in)return 2;vector<int8_t>val(7057,0);bool sat=false;string line;
 while(getline(in,line)){if(line.rfind("s SATISFIABLE",0)==0)sat=true;if(line.size()>=2&&line[0]=='v'&&line[1]==' '){istringstream ss(line.substr(2));int lit;while(ss>>lit){if(lit==0)break;int v=abs(lit);if(v<=7056)val[v]=(lit>0);}}}
 if(!sat){cerr<<"solver log does not report SATISFIABLE\n";return 4;}
 for(int h:fixed)for(int i=0;i<M;i++)for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h)rule[h][i][a][b]=seedGuess(i,a,b,h);
 for(int h:mut)for(int i=0;i<M;i++)for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h){
  int chosen=-1,count=0;for(int x=0;x<Q;x++)if(x!=h&&x!=a&&x!=b&&val[varid[h][i][a][b][x]]){chosen=x;++count;}
  if(count!=1){cerr<<"invalid one-hot h="<<h<<" i="<<i<<" a="<<a<<" b="<<b<<" count="<<count<<"\n";return 5;}
  rule[h][i][a][b]=chosen;
 }
 ofstream tab;if(argc>3)tab.open(argv[3]);if(tab)for(int h=0;h<Q;h++){tab<<"hub "<<h<<"\n";for(int i=0;i<M;i++)for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h)tab<<i<<' '<<a<<' '<<b<<' '<<rule[h][i][a][b]<<'\n';}
 array<int,M>w{};long long total=0;
 for(int h=0;h<Q;h++)for(int k=h+1;k<Q;k++){
  vector<int>colors;for(int x=0;x<Q;x++)if(x!=h&&x!=k)colors.push_back(x);long long count=0;bool failed=false;
  auto rec=[&](auto&&self,int i)->void{if(failed)return;if(i==M){if(w[0]==w[M-1])return;++count;bool hit=false;for(int j=0;j<M;j++){int a=w[(j+M-1)%M],b=w[(j+1)%M];if(rule[h][j][a][b]==w[j]||rule[k][j][a][b]==w[j]){hit=true;break;}}if(!hit){cerr<<"PAIR FAILURE h="<<h<<" k="<<k<<" word=";for(int x:w)cerr<<x;cerr<<"\n";failed=true;}return;}for(int x:colors)if(!i||x!=w[i-1]){w[i]=x;self(self,i+1);if(failed)return;}};
  rec(rec,0);if(failed)return 6;if(count!=78120)return 7;total+=count;cerr<<"verified pair "<<h<<","<<k<<"\n";
 }
 if(total!=2187360)return 8;
 cout<<"W7 q=8 strategy exhaustively verified from four-seed completion model.\n";return 0;
}