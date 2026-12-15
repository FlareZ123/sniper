#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
#include <sstream>
#include <map>
using namespace std;using U=uint32_t;constexpr int N=23,V=81;constexpr U ALL=(1u<<N)-1;
struct Row{U a=0,b=0;};Row add(Row x,Row y){U z=ALL^(x.a|x.b),w=ALL^(y.a|y.b);return {(x.a&w)|(z&y.a)|(x.b&y.b),(x.b&w)|(z&y.b)|(x.a&y.a)};}Row neg(Row x){return{x.b,x.a};}
struct Space{array<Row,N> rows{};int rank=0;int first=-1;unsigned count=0;void insert(Row r){while(r.a|r.b){int i=__builtin_ctz(r.a|r.b);if(r.b>>i&1)r=neg(r);if(!(rows[i].a|rows[i].b)){rows[i]=r;++rank;return;}r=add(r,neg(rows[i]));}}bool contains(Row r){while(r.a|r.b){int i=__builtin_ctz(r.a|r.b);if(r.b>>i&1)r=neg(r);if(!(rows[i].a|rows[i].b))return false;r=add(r,neg(rows[i]));}return true;}void push(U m){++count;if(first<0){first=m;return;}if(rank==N)return;insert({m&~U(first),U(first)&~m});}};
int a[V][V],n[V],bt[N]={3,5,7,8,10,12,14,16,17},c[N];
int main(int argc,char**argv){for(int x=0;x<V;x++)for(int y=0;y<V;y++){int z=0;for(int p=1;p<V;p*=3)z+=p*((x/p+y/p)%3);a[x][y]=z;if(!z)n[x]=y;}int k=0;map<pair<int,int>,int> counts;
 for(int f=1;f<argc;f++){ifstream in(argv[f]);string ln;while(getline(in,ln)){if(ln.rfind("LIFT ",0))continue;istringstream is(ln.substr(5));for(int i=0;i<9;i++)is>>c[i];for(int j=0;j<7;j++){is>>bt[9+2*j]>>c[9+2*j]>>c[10+2*j];bt[10+2*j]=bt[9+2*j];}assert(is);vector<Space> s(32*V);U prev=0;int g=0,z=0;for(U i=0;i<=ALL;i++){U m=i^(i>>1);if(i){int j=__builtin_ctz(m^prev);g^=bt[j];z=a[z][(m>>j&1)?c[j]:n[c[j]]];}s[g*V+z].push(m);prev=m;}assert(s[0].count==2);cout<<"ATOM "<<k++<<" file "<<argv[f];int el=0,emp=0;for(int g=1;g<32;g++)if(!(0xaa55u>>g&1))for(int z=0;z<V;z++){auto&f=s[g*V+z];if(!f.count)emp++;if(!f.contains({ALL,0})){cout<<" ("<<g<<","<<z<<","<<f.rank<<","<<f.count<<")";++el;}}cout<<" eligible "<<el<<" empty "<<emp<<endl;counts[{el,emp}]++;}}
 for(auto&[x,v]:counts)cout<<"COUNT "<<x.first<<' '<<x.second<<' '<<v<<'\n';}
