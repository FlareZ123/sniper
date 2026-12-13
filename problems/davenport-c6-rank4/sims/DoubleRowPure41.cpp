#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using A=array<int,12>;using Pol=array<uint8_t,625>;
const int N=625, top=624;
int v[N][4],deg[N],step[N][4],pw[4]={1,5,25,125};
vector<int> mons[17]; vector<array<int,3>> triples;
int goodmask[28],delta[28][2];
Pol AB[N],C[N];int ad[N],cd[N];
struct Prof{int a,c;};vector<Prof> profiles;
void init(){
 for(int x=0;x<N;++x)for(int j=0;j<4;++j){v[x][j]=x/pw[j]%5;deg[x]+=v[x][j];step[x][j]=v[x][j]<4?x+pw[j]:-1;}
 for(int x=0;x<N;++x)mons[deg[x]].push_back(x);
 for(int i=0;i<12;++i)for(int j=i+1;j<12;++j)for(int k=j+1;k<12;++k)
  if((i/4==j/4&&j/4==k/4)||((i+4)^(j+4)^(k+4))==0){
   int t=triples.size();triples.push_back({i,j,k});
   for(int g:{i,j,k}){goodmask[t]|=1<<g;delta[t][g>=8]+=pw[g>=8?g-8:g/2];}
  }
 assert(triples.size()==28);
 for(int a=0;a<N;++a){bool ok=true;for(int j=0;j<4;++j)ok&=v[a][j]<=2;if(!ok)continue;
  for(int c=0;c<N;++c){if(deg[a]+deg[c]!=13)continue;ok=true;for(int j=0;j<4;++j){ok&=v[c][j]<=3;}if(ok)profiles.push_back({a,c});}
 }
 cerr<<"group profiles "<<profiles.size()<<'\n';
}
void build(const array<int,4>& y,Pol* p,int* d){p[0].fill(0);p[0][0]=1;d[0]=0;
 for(int key=1;key<N;++key){int g=0;while(v[key][g]==0)++g;int prev=key-pw[g];d[key]=d[prev]+1;p[key].fill(0);
  for(int x:mons[d[prev]])if(p[prev][x])for(int j=0;j<4;++j)if(step[x][j]>=0&&v[y[g]][j]){int z=step[x][j];p[key][z]=(p[key][z]+p[prev][x]*v[y[g]][j])%5;}}
}
int coeff(int a,int c,int t){int x=a+delta[t][0],z=c+delta[t][1];assert(x<N&&z<N&&ad[x]+cd[z]==16);int s=0;for(int i:mons[ad[x]])s+=AB[x][i]*C[z][top-i];return s%5;}
int main(int argc,char**argv){assert(argc==2);init();assert(profiles.size()==1696);ifstream in(argv[1]);assert(in);string line;int n=0;long long passed=0;array<long long,3> pure{};while(getline(in,line)){
  size_t pos=0;assert(line.at(pos++)=='Y');A y;for(int&x:y){while(line.at(pos)==' ')++pos;x=0;while(pos<line.size()&&line[pos]>='0'&&line[pos]<='9')x=10*x+line[pos++]-'0';assert(x>0&&x<N);}for(int i=0;i<8;i+=2)assert(y[i]==y[i+1]);
  build({y[0],y[2],y[4],y[6]},AB,ad);build({y[8],y[9],y[10],y[11]},C,cd);
  int kind=n<31?0:n<165?1:2;for(auto p:profiles){bool all=true;for(int t=0;t<28;++t)if(coeff(p.a,p.c,t)!=3){all=false;break;}if(all){++passed;++pure[kind];cout<<"PURE "<<n<<" "<<p.a<<" "<<p.c<<'\n';}}++n;
 }
 assert(n==522);cerr<<"tested "<<(long long)n*profiles.size()<<" pure passes "<<passed<<'\n';for(int k=0;k<3;++k)cerr<<"stratum "<<k<<" pure "<<pure[k]<<'\n';return passed!=0;
}
