#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <sstream>
#include <fstream>
#include <set>
using namespace std;using U=uint64_t;
int M[256][256],I[256],B[4]={1,2,4,8};vector<int> F4,V[5];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
struct Search{
 bool S[256]={};vector<int> values;int Y[256]={},slope[4]={};vector<int> shift;uint64_t test[4]={},pass[4]={},nonscalar=0;int witness[4]={};
 Search(vector<int>values,vector<int>shift):values(values),shift(shift){for(int v:values)S[v]=true;for(int x:values)for(int e:shift)assert(S[x^e]);}
 void dfs(int d){if(d==4){if(slope[0]!=slope[1]||slope[0]!=slope[2]||slope[0]!=slope[3]){nonscalar++;copy(slope,slope+4,witness);}return;}
 for(int x:values){if(!d){bool can=true;for(int e:shift)if((x^e)<x)can=false;if(!can)continue;}test[d]++;int y=M[x][B[d]];bool ok=true;for(int j=0;j<(int)V[d].size();j++)if(!S[M[y^Y[j]][I[B[d]^V[d][j]]]]){ok=false;break;}if(!ok)continue;pass[d]++;slope[d]=x;int n=V[d].size();for(int k=1;k<4;k++)for(int j=0;j<n;j++)Y[k*n+j]=Y[j]^M[F4[k]][y];dfs(d+1);}}
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=1;a<256;a++)assert(I[a]);for(int a=0;a<256;a++)if(M[M[a][a]][M[a][a]]==a)F4.push_back(a);assert(F4.size()==4&&F4[0]==0&&F4[1]==1);V[0]={0};for(int d=0;d<4;d++)for(int c:F4)for(int v:V[d])V[d+1].push_back(v^M[c][B[d]]);assert(set<int>(V[4].begin(),V[4].end()).size()==256);
 assert(argc>=3);int mode=atoi(argv[1]);ifstream file(argv[2]);string line;int n=0,w=0;uint64_t tests[4]={},passes[4]={},total=0;set<pair<int,vector<int>>> seen;while(getline(file,line)){if(line.rfind("LARGE ",0)!=0)continue;istringstream in(line);string k;in>>k;vector<int> S,E;int a,sz,idx=-1;U lo,hi;if(mode==0){int pi;in>>pi>>sz>>hi>>lo;E={0,1};for(int j=0;j<128;j++){bool b=(j<64)?((lo>>j)&1):((hi>>(j-64))&1);if(b){S.push_back(2*j);S.push_back(2*j+1);}}a=0;idx=pi;}else{int hi0,r,f,g;in>>a>>sz>>hi0>>r>>f>>g>>lo;E={0,1,a,a^1};bool used[256]={};int j=0;for(int x=0;x<256;x++)if(!used[x]){for(int e:E){used[x^e]=true;if((lo>>j)&1)S.push_back(x^e);}j++;}assert(j==64);idx=hi0;}assert((int)S.size()==sz);sort(S.begin(),S.end());n++;if(!seen.emplace(a,S).second)continue;Search s(S,E);s.dfs(0);for(int d=0;d<4;d++){tests[d]+=s.test[d];passes[d]+=s.pass[d];}if(s.nonscalar){w++;total+=s.nonscalar;cout<<"WITNESS "<<mode<<" "<<a<<" "<<idx<<" SIZE "<<sz<<" COUNT "<<s.nonscalar<<" SLOPES";for(int x:s.witness)cout<<" "<<x;cout<<" MASK "<<lo<<endl;}}
 cout<<"TOTAL "<<mode<<" INPUT "<<n<<" UNIQUE "<<seen.size()<<" WITNESS_MASKS "<<w<<" NONSCALAR "<<total<<" TEST";for(auto x:tests)cout<<" "<<x;cout<<" PASS";for(auto x:passes)cout<<" "<<x;cout<<endl;}
