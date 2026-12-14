#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
const string seed[8]={"4367455366544164667553165125716774333272556665425","6627234664773126472546677635616323255472546663632","6666742666364375257526665622634374453437436665652","6656325644544166561557612121637333374777456666343","6766632716771161166117117711611161177777356166642","7455354645631174527116161111616111177277726366636","4322333511531141124115115311411241153222224322333","5455454511111141111113373336272221431132113353222"};
int fixedGuess(int i,int h,int a,int b){return (seed[i][7*((a^h)-1)+(b^h)-1]-'0')^h;}
struct F{
 int n=0,del,group;int G[2][8][8][8][8]={};vector<vector<int>>C;set<vector<int>>resid;long long words=0,miss=0;
 int norm(int h){int t=0;for(int u=0;u<8;u++)if((group>>u&1)&&((h^u)<(h^t)))t=u;return t;}
 int lit(int i,int h,int a,int b,int x){int t=norm(h);return G[i][h^t][a^t][b^t][x^t];}
 // New order: old del+1,del+2,...,del+7; editable first and last.
 int old(int i){return (del+1+i)%8;}
 F(int d,int gr):del(d),group(gr){for(int i=0;i<2;i++)for(int h=0;h<8;h++)if(!norm(h))for(int a=0;a<8;a++)if(a!=h)for(int b=0;b<8;b++)if(b!=h){vector<int>ls;int z=fixedGuess(old(i?6:0),h,a,b);for(int x=0;x<8;x++)if(x!=h&&x!=a&&x!=b){G[i][h][a][b][x]=x==z?++n:-(++n);ls.push_back(G[i][h][a][b][x]);}C.push_back(ls);for(int j=0;j<int(ls.size());j++)for(int k=j+1;k<int(ls.size());k++)C.push_back({-ls[j],-ls[k]});}
 int w[7];for(int h=0;h<8;h++)for(int k=h+1;k<8;k++){int Q=255&~((1<<h)|(1<<k));auto rec=[&](auto&&self,int i)->void{if(i==7){if(w[6]==w[0])return;words++;for(int j=1;j<=5;j++)if(fixedGuess(old(j),h,w[j-1],w[j+1])==w[j]||fixedGuess(old(j),k,w[j-1],w[j+1])==w[j])return;miss++;vector<int>ls={lit(0,h,w[6],w[1],w[0]),lit(0,k,w[6],w[1],w[0]),lit(1,h,w[5],w[0],w[6]),lit(1,k,w[5],w[0],w[6])};for(int l:ls)assert(l);sort(ls.begin(),ls.end());ls.erase(unique(ls.begin(),ls.end()),ls.end());if(resid.insert(ls).second)C.push_back(ls);return;}int z=Q;if(i)z&=~(1<<w[i-1]);while(z){w[i]=__builtin_ctz(z);z&=z-1;self(self,i+1);}};rec(rec,0);}assert(words==2187360);
 cerr<<"delete "<<del<<" group "<<group<<" words "<<words<<" fixed misses "<<miss<<" residual "<<resid.size()<<" vars "<<n<<" clauses "<<C.size()<<'\n';}
 void write(string p){ofstream f(p);f<<"p cnf "<<n<<' '<<C.size()<<'\n';for(auto&c:C){for(int x:c)f<<x<<' ';f<<"0\n";}}
 void decode(string model,string out){vector<int>v(1+n);ifstream f(model);string line;while(getline(f,line))if(line.size()&&line[0]=='v'){size_t p=1;while(p<line.size()){size_t q;int z=stoi(line.substr(p),&q);if(z)v[abs(z)]=z;p+=q;}}for(auto&c:C){bool ok=false;for(int z:c)ok|=v[abs(z)]==z;assert(ok);}int T[7][8][8][8]={};for(int i=0;i<7;i++)for(int h=0;h<8;h++)for(int a=0;a<8;a++)if(a!=h)for(int b=0;b<8;b++)if(b!=h){int x=-1;if(i>0&&i<6)x=fixedGuess(old(i),h,a,b);else for(int y=0;y<8;y++)if(y!=h&&y!=a&&y!=b){int z=lit(i==6,h,a,b,y);if(v[abs(z)]==z){assert(x<0);x=y;}}assert(x>=0&&x!=h&&x!=a&&x!=b);T[i][h][a][b]=x;}long long count=0;int w[7];for(int h=0;h<8;h++)for(int k=h+1;k<8;k++){int Q=255&~((1<<h)|(1<<k));auto rec=[&](auto&&self,int i)->void{if(i==7){if(w[6]==w[0])return;bool ok=false;for(int j=0;j<7;j++)for(int u:{h,k})ok|=T[j][u][w[(j+6)%7]][w[(j+1)%7]]==w[j];assert(ok);count++;return;}int z=Q;if(i)z&=~(1<<w[i-1]);while(z){w[i]=__builtin_ctz(z);z&=z-1;self(self,i+1);}};rec(rec,0);}assert(count==2187360);ofstream g(out);for(int i=0;i<7;i++)for(int h=0;h<8;h++){g<<i<<' '<<h<<' ';for(int a=0;a<8;a++)if(a!=h)for(int b=0;b<8;b++)if(b!=h)g<<T[i][h][a][b];g<<'\n';}cerr<<"LITERAL PASS "<<count<<'\n';}
};
int main(int argc,char**argv){int d=atoi(argv[1]),g=atoi(argv[2]);assert(d>=0&&d<8&&(g&1));for(int a=0;a<8;a++)if(g>>a&1)for(int b=0;b<8;b++)if(g>>b&1)assert(g>>(a^b)&1);F f(d,g);if(argc==4)f.write(argv[3]);else f.decode(argv[3],argv[4]);}
