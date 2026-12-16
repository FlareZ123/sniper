#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
constexpr int P=17,F=32;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
using Vec=array<uint8_t,F>;using Mask=array<uint64_t,2>;
struct Rec{Vec v;Mask m;};
vector<int> axis;unsigned axiskey(const Vec&v){unsigned a=0;for(int f:axis)a=a*P+v[f];return a;}
Vec decode(unsigned a){Vec v{};for(int j=axis.size()-1;j>=0;j--){v[axis[j]]=a%P;a/=P;}assert(!a);return v;}
int main(int argc,char**argv){assert(argc>=3);int k=atoi(argv[1]);ifstream in(argv[2]);assert(in);vector<pair<int,int>> M;for(int e=1;e<=14;e++)for(int j=0;j<=e;j++){int i=e-j;if((i+k*j)%4==0){if(!i||!j)axis.push_back(M.size());M.push_back({i,j});}}assert(M.size()<=F&&axis.size()==6);int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;oid[0][0]=72;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){for(int h=0;h<4;h++){int a=mod(x*powm(13,h)),b=mod(y*powm(13,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==72);
 vector<Mask> rows;for(int d=0;d<=17;d++){Mask m{};for(int t=1;t<P;t++){int j=oid[d==17?0:t][d==17?t:mod(d*t)];m[j/64]|=1ull<<(j%64);}rows.push_back(m);}Vec val[72]{};for(int a=0;a<72;a++)for(int f=0;f<(int)M.size();f++)val[a][f]=mod(powm(reps[a][0],M[f].first)*powm(reps[a][1],M[f].second));
 map<unsigned,vector<Rec>> triples;set<unsigned> quadkeys;vector<Rec> quad;quad.reserve(1028790);for(int a=0;a<72;a++)for(int b=a+1;b<72;b++)for(int c=b+1;c<72;c++){Vec v{};Mask m{};for(int f=0;f<(int)M.size();f++)v[f]=(val[a][f]+val[b][f]+val[c][f])%P;for(int j:{a,b,c})m[j/64]|=1ull<<(j%64);triples[axiskey(v)].push_back({v,m});for(int d=c+1;d<72;d++){Vec w{};for(int f=0;f<(int)M.size();f++)w[f]=(v[f]+val[d][f])%P;Mask n=m;n[d/64]|=1ull<<(d%64);quadkeys.insert(axiskey(w));quad.push_back({w,n});}}assert(quad.size()==1028790);sort(quad.begin(),quad.end(),[](auto&a,auto&b){return a.v<b.v;});
 uint64_t nt=0,passed=0,tries=0,found=0;string line;while(getline(in,line)){if(line.rfind("target ",0)!=0)continue;Vec target{};string s=line.substr(7);size_t pos=0;for(int f=0;f<(int)M.size();f++){size_t p=s.find(',',pos);assert(p!=string::npos);target[f]=stoi(s.substr(pos,p-pos));pos=p+1;}nt++;bool good=false;for(auto &[key,rs]:triples){Vec u=decode(key),v{};for(int f:axis)v[f]=mod(target[f]-u[f]);if(!quadkeys.count(axiskey(v)))continue;for(auto &r:rs){tries++;Vec q{};for(int f=0;f<(int)M.size();f++)q[f]=mod(target[f]-r.v[f]);auto it=lower_bound(quad.begin(),quad.end(),q,[](auto&a,auto&b){return a.v<b;});for(;it!=quad.end()&&it->v==q;it++){passed++;if((it->m[0]&r.m[0])||(it->m[1]&r.m[1]))continue;Mask m{it->m[0]|r.m[0],it->m[1]|r.m[1]};bool ok=true;for(auto row:rows)if((m[0]&row[0])==row[0]&&(m[1]&row[1])==row[1]){ok=false;break;}if(!ok)continue;good=true;found++;cout<<"SURV k="<<k<<" target="<<nt<<" reps=";for(int j=0;j<72;j++)if(m[j/64]>>(j%64)&1)cout<<reps[j][0]<<":"<<reps[j][1]<<",";cout<<"\n";break;}if(good)break;}if(good)break;}}
 cout<<"HEAVY k="<<k<<" targets="<<nt<<" tripleGroups="<<triples.size()<<" quadKeys="<<quadkeys.size()<<" tries="<<tries<<" sumMatches="<<passed<<" survivors="<<found<<endl;
}
