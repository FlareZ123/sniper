#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <map>
using namespace std;using U=uint32_t;using L=long long;
constexpr int N=19;constexpr U VAR=(1u<<N)-1, RHS=1u<<N;
struct Row{U a=0,b=0;void set(int j,int x){assert(!(a>>j&1)&&!(b>>j&1));if(x==1)a|=1u<<j;if(x==2)b|=1u<<j;}int at(int j)const{return (a>>j&1)?1:(b>>j&1)?2:0;}void neg(){swap(a,b);}void add(Row r){U c=(a&~(r.a|r.b))|(~(a|b)&r.a)|(b&r.b),d=(b&~(r.a|r.b))|(~(a|b)&r.b)|(a&r.a);a=c;b=d;}void sub(Row r){r.neg();add(r);}};
struct Basis{array<Row,N> rows{};U used=0;int rank=0;Row reduce(Row r)const{U s=(r.a|r.b)&VAR;while(s){int j=__builtin_ctz(s);if(used>>j&1){if(r.a>>j&1)r.sub(rows[j]);else r.add(rows[j]);}s=(r.a|r.b)&VAR&~((1u<<(j+1))-1);}return r;}bool insert(Row r){r=reduce(r);U s=(r.a|r.b)&VAR;if(!s)return !(r.a|r.b);int j=__builtin_ctz(s);if(r.b>>j&1)r.neg();rows[j]=r;used|=1u<<j;rank++;return true;}};
int bp[4][2]={{0,1},{2,2},{0,2},{1,1}};int add[27][27],neg[27];int addcode(int x,int y){int z=0,m=1;for(int i=0;i<3;i++){z+=(x%3+y%3)%3*m;x/=3;y/=3;m*=3;}return z;}
struct Profile{array<int,15> g,b;};struct Fiber{int first=-1;Basis d;};using V=array<int,N>;
void expand(const Basis& b,int j,V a,vector<V>&out){if(j<0){out.push_back(a);return;}if(b.used>>j&1){Row r=b.rows[j];int v=r.at(N);for(int k=j+1;k<N;k++)v-=r.at(k)*a[k];a[j]=(v%3+3)%3;expand(b,j-1,a,out);}else for(int v=0;v<3;v++){a[j]=v;expand(b,j-1,a,out);}}
int main(int argc,char**argv){assert(argc==3);for(int x=0;x<27;x++){for(int y=0;y<27;y++)add[x][y]=addcode(x,y);neg[x]=add[x][x];}ifstream in(argv[1]);vector<Profile> profiles;int g,h,j,u,p,q,r;string dummy;while(in>>g>>h>>j>>u>>p>>q>>r){getline(in,dummy);profiles.push_back({{3,5,7,8,10,12,14,16,17,g,g,h,h,j,j},{1,1,1,1,1,1,1,u,(4-u)%3,bp[p][0],bp[p][1],bp[q][0],bp[q][1],bp[r][0],bp[r][1]}});}assert(profiles.size()==31);ifstream iq(argv[2]);int id,k,ag,ax,ay,bg,bx,by;string l,m,tag;int cases=0,live=0;while(iq>>tag){if(tag!="CASE"){getline(iq,dummy);continue;}iq>>id>>l>>m>>k>>ag>>ax>>ay>>bg>>bx>>by;if(k!=0)continue;cases++;const auto& pr=profiles[id-1];array<int,N> t{},v{};for(int i=0;i<15;i++){t[i]=pr.g[i];v[i]=9*pr.b[i]+3*(l[i]-'0')+(m[i]-'0');}t[15]=t[16]=ag;t[17]=t[18]=bg;v[15]=ax;v[16]=ay;v[17]=bx;v[18]=by;int total=0,xorall=0;for(int i=0;i<N;i++){total=add[total][v[i]];xorall^=t[i];}assert(total==0&&xorall==0);
vector<int> anchors;U span=1;for(int i=0;i<N;i++)if(!(span>>v[i]&1)){anchors.push_back(i);U old=span;for(int s=0;s<27;s++)if(old>>s&1)span|=(1u<<add[s][v[i]])|(1u<<add[s][neg[v[i]]]);}assert(anchors.size()==3);
array<array<Fiber,27>,32> fibers;int x=0,z=0;U prev=0;for(U n=0;n<(1u<<N);n++){U mask=n^(n>>1);if(n){int i=__builtin_ctz(mask^prev);x^=t[i];z=add[z][(mask>>i&1)?v[i]:neg[v[i]]];}prev=mask;if(x==0&&z==0&&mask&&mask!=VAR){cerr<<"unexpected proper zero quotient mask\n";return 1;}auto& f=fibers[x][z];if(f.first<0)f.first=mask;else if(f.d.rank<N-1){U a=f.first;assert(f.d.insert({mask&~a,a&~mask}));}}
map<V,vector<pair<int,int>>> eligible;int surviving_fibers=0;for(int g=1;g<32;g++)if((0xaa55u>>g&1)==0)for(int z=0;z<27;z++){if(z>neg[z])continue;auto d=fibers[g][z].d;for(int i:anchors){Row a;a.set(i,1);if(!d.insert(a))assert(false);}if(!d.insert({VAR|RHS,0}))continue;surviving_fibers++;vector<V> vv;expand(d,N-1,{},vv);for(auto a:vv)eligible[a].push_back({g,z});}
cout<<"case "<<cases<<" profile "<<id<<" eligible "<<eligible.size()<<" fibers "<<surviving_fibers<<'\n';live+=!eligible.empty();for(auto& [a,gs]:eligible){cout<<"ROW ";for(int d:a)cout<<d;cout<<" TYPES ";for(auto [g,z]:gs)cout<<g<<':'<<z<<' ';cout<<'\n';}}
cout<<"coloop split cases "<<cases<<" eligible nonempty "<<live<<'\n';assert(cases==28);}
