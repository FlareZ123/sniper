// Exhaustive small-core boundary-gadget obstruction, Agent119.
// g++ -O3 -std=c++17 SmallCore119.cpp -o small
// ./small 6; ./small 7; ./small 8; ./small 8 10000 (optional Boost diagnostic)
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <random>
#include <cassert>
#include <boost/graph/adjacency_list.hpp>
#include <boost/graph/boyer_myrvold_planar_test.hpp>
using namespace std;
using E=array<int,2>;using T=array<int,3>;using M=uint32_t;
int bit(int a,int b){if(a>b)swap(a,b);return b*(b-1)/2+a;}
M edge(int a,int b){return 1u<<bit(a,b);}
struct Obj{int k;T v;M pairs;array<M,3> path;};
vector<Obj> obj;vector<int> selected;int deg[8]{};M used=0;int N=8;vector<uint16_t> cache;
M bad[8][15]{};int pos[8][6]{},ord[8][6]{};unsigned char faces[8][1<<15][64]{};bool starok[8][64][64]{};long long objects=0,connected=0,states=0;long long hist[256]{};
bool alternates(int s,int a,int b,int c,int d){if(a==c||a==d||b==c||b==d)return false;int n=6;int p=(pos[s][b]-pos[s][a]+n)%n;int q=(pos[s][c]-pos[s][a]+n)%n;int r=(pos[s][d]-pos[s][a]+n)%n;return (q<p)!=(r<p);}
void prep(){for(int s=0;s<8;s++){
 for(int i=0;i<3;i++){int b=(s>>i)&1;pos[s][2*i+b]=2*i;pos[s][2*i+(b^1)]=2*i+1;ord[s][2*i]=2*i+b;ord[s][2*i+1]=2*i+(b^1);}
 for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)for(int c=0;c<6;c++)for(int d=c+1;d<6;d++)if(alternates(s,a,b,c,d))bad[s][bit(a,b)]|=edge(c,d);
 for(int A=0;A<64;A++)for(int B=0;B<64;B++){
  if(__builtin_popcount(A)<2){starok[s][A][B]=true;continue;}
  for(int i=0;i<6;i++)if(A>>ord[s][i]&1){int k=i;int arc=1<<ord[s][i];do{k=(k+1)%6;arc|=1<<ord[s][k];}while(!(A>>ord[s][k]&1));if((B&arc)==B)starok[s][A][B]=true;}
 }
 for(M m=0;m<32768;m++){
  bool ok=true;M e=m;while(e){int i=__builtin_ctz(e);e&=e-1;if(bad[s][i]&m){ok=false;break;}}if(!ok)continue;
  vector<int>fs{63};for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)if(m&edge(a,b)){
   int arc=1<<a;int i=pos[s][a];while(i!=pos[s][b]){i=(i+1)%6;arc|=1<<ord[s][i];}int other=(63^arc)|(1<<a)|(1<<b);
   for(int f=0;f<(int)fs.size();f++)if((fs[f]&(1<<a))&&(fs[f]&(1<<b))){int l=fs[f]&arc,r=fs[f]&other;if(__builtin_popcount(l)>=3&&__builtin_popcount(r)>=3){fs[f]=l;fs.push_back(r);break;}}
  }
  assert(fs.size()<=4);for(int f=0;f<(int)fs.size();f++)for(int A=0;A<64;A++)if((A&fs[f])==A)faces[s][m][A]|=1<<f;
 }
}}
unsigned support(M m){if(cache[m])return cache[m]-1;unsigned mask=0;M chords=m&32767u;int A=(m>>15)&63,B=(m>>21)&63;bool link=(m>>27)&1;for(int s=0;s<8;s++){unsigned char a=faces[s][chords][A],b=faces[s][chords][B];if(!a||!b)continue;bool ok=link?((a&b)&&starok[s][A][B]):(__builtin_popcount(a|b)>=2||starok[s][A][B]);if(ok)mask|=1u<<s;}cache[m]=mask+1;++states;return mask;}
unsigned rel(int j,M m,unsigned got){if(j==(int)selected.size())return got|support(m);auto &o=obj[selected[j]];if(o.k==2)return rel(j+1,m|o.pairs,got);for(M p:o.path){got=rel(j+1,m|p,got);if(got==255)break;}return got;}
bool con(){int p[8];for(int i=0;i<8;i++)p[i]=i;auto root=[&](int a){while(a!=p[a])a=p[a];return a;};for(int j:selected){auto&o=obj[j];for(int a=1;a<o.k;a++)p[root(o.v[a])]=root(o.v[0]);}for(int i=1;i<N;i++)if(root(i)!=root(0))return false;return true;}
void test(){++objects;for(int i=6;i<N;i++)if(deg[i]<2)return;for(int i=0;i<6;i++)if(!deg[i])return;if(!con())return;++connected;unsigned mask=rel(0,0,0);++hist[mask];for(int s=0;s<8;s++)if(!(mask&(1u<<s))&&(mask&(1u<<(s^1)))&&(mask&(1u<<(s^2)))&&(mask&(1u<<(s^4)))){cout<<"FOUND mask="<<mask<<" missing="<<s<<"\n";for(int j:selected){auto&o=obj[j];for(int a=0;a<o.k;a++)cout<<o.v[a];cout<<" ";}cout<<endl;exit(1);}}
void dfs(int i){test();for(int j=i;j<(int)obj.size();j++){auto&o=obj[j];if(used&o.pairs)continue;bool ok=true;for(int a=0;a<o.k;a++){int v=o.v[a];if(deg[v]>=(v>=6?3:2))ok=false;}if(!ok)continue;for(int a=0;a<o.k;a++)deg[o.v[a]]++;used^=o.pairs;selected.push_back(j);dfs(j+1);selected.pop_back();used^=o.pairs;for(int a=0;a<o.k;a++)deg[o.v[a]]--;}}
void crosscheck(int n){mt19937 rng(119);using G=boost::adjacency_list<boost::vecS,boost::vecS,boost::undirectedS>;for(int i=0;i<n;i++){M m=rng()&((1u<<28)-1);unsigned got=support(m),want=0;for(int s=0;s<8;s++){G g(9);bool seen[9][9]{};auto add=[&](int a,int b){if(!seen[a][b]){seen[a][b]=seen[b][a]=true;add_edge(a,b,g);}};for(int a=0;a<8;a++)for(int b=a+1;b<8;b++)if(m&edge(a,b))add(a,b);for(int a=0;a<6;a++){add(ord[s][a],ord[s][(a+1)%6]);add(a,8);}if(boost::boyer_myrvold_planarity_test(g))want|=1u<<s;}if(got!=want){cerr<<"m="<<m<<" got="<<got<<" want="<<want<<endl;exit(2);}}cerr<<"crosscheck "<<n<<" PASS\n";}
int main(int argc,char**argv){if(argc>1)N=atoi(argv[1]);assert(N>=6&&N<=8);cache.resize(1u<<(N*(N-1)/2));prep();if(argc>2){assert(N==8);crosscheck(atoi(argv[2]));return 0;}for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)obj.push_back({3,{a,b,c},edge(a,b)|edge(a,c)|edge(b,c),{edge(a,b)|edge(a,c),edge(a,b)|edge(b,c),edge(a,c)|edge(b,c)}});for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)obj.push_back({2,{a,b,0},edge(a,b),{0,0,0}});dfs(0);cout<<"objects="<<objects<<" connected="<<connected<<" supports="<<states<<"\n";for(int i=0;i<256;i++)if(hist[i])cout<<i<<":"<<hist[i]<<" ";cout<<endl;}
