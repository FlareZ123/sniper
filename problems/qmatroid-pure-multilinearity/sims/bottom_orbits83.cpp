// Exact left-right orbit union of the distinguished-pencil bottom83 outputs.
#include <array>
#include <vector>
#include <unordered_set>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <string>
#include <map>
#include <chrono>
using namespace std; using M=uint16_t;using Key=array<M,5>;
const M I=33825;
uint8_t acts[65536][16];int rk[65536];M inv[65536];vector<M> GL;
M mm(M a,M b){return acts[a][b&15]|(acts[a][(b>>4)&15]<<4)|(acts[a][(b>>8)&15]<<8)|(acts[a][b>>12]<<12);}
void init(){for(int m=0;m<65536;m++){unsigned im=1;for(int p=1;p<16;p++){int j=__builtin_ctz(p);acts[m][p]=acts[m][p^(1<<j)]^((m>>(4*j))&15);im|=1u<<acts[m][p];}rk[m]=__builtin_ctz(__builtin_popcount(im));if(rk[m]==4){GL.push_back(m);for(int i=0;i<4;i++)for(int p=1;p<16;p++)if(acts[m][p]==(1<<i))inv[m]|=p<<(4*i);}}assert(GL.size()==20160);}
vector<M> span(const Key&b){vector<M>s{0};for(M a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
Key key5(Key s){M piv[16]={};for(M a:s)for(int j=15;j>=0&&a;j--)if(a>>j&1){if(piv[j])a^=piv[j];else{piv[j]=a;break;}}for(int i=0;i<16;i++)if(piv[i])for(int j=i+1;j<16;j++)if(piv[j]>>i&1)piv[j]^=piv[i];Key b{};int n=0;for(M a:piv)if(a){assert(n<5);b[n++]=a;}assert(n==5);return b;}
struct KH{size_t operator()(const Key&b)const{uint64_t x=0x9e3779b97f4a7c15ULL;for(M a:b)x=(x^a)*0xbf58476d1ce4e5b9ULL;return x^(x>>32);}};
struct G{M l,r; M operator()(M a)const{return mm(l,mm(a,r));}};
Key image(const Key&b,G g){Key k;for(int i=0;i<5;i++)k[i]=g(b[i]);return key5(k);}
array<M,3> AS{14402,22594,51250};vector<G> G2[3];int type[65536];G normal[65536];
void norms(){fill(type,type+65536,-1);for(int t=0;t<3;t++){M A=AS[t];assert(rk[A]==4&&rk[A^I]==4);array<M,3>w{I,A,M(I^A)};for(M m:w)for(M n:w)if(m!=n){M q=mm(n,inv[m]);for(M l:GL){M a=mm(inv[l],mm(q,l));assert(rk[a]==4&&rk[a^I]==4);G g{l,mm(inv[l],m)};assert(g(I)==m&&g(a)==n);if(type[a]<0){type[a]=t;normal[a]=g;}else assert(type[a]==t);if(a==A)G2[t].push_back(g);}}}long long counts[3]={};for(int a=0;a<65536;a++)if(rk[a]==4&&rk[a^I]==4){assert(type[a]>=0);counts[type[a]]++;}for(int t=0;t<3;t++)cout<<"normal type "<<t<<" A "<<AS[t]<<" matrices "<<counts[t]<<" stabilizer "<<G2[t].size()<<"\n";assert(counts[0]+counts[1]+counts[2]==5824);}
int main(int argc,char**argv){assert(argc>=4);init();norms();string outname=argv[1],mode=argv[2];assert(mode=="all"||mode=="no3");vector<pair<int,string>> files;for(int i=3;i<argc;i++){string a=argv[i];assert(a.size()>2&&a[1]==':');files.push_back({a[0]-'0',a.substr(2)});assert(0<=files.back().first&&files.back().first<3);}unordered_set<Key,KH> S[3];long long input[3]={},unique[3]={},erased[3]={};int totalfiles=0;for(auto [t,f]:files){ifstream in(f);assert(in);Key k;int n;while(in>>k[0]>>k[1]>>k[2]>>k[3]>>k[4]>>n){assert(n>=0&&n<=2);input[t]++;S[t].insert(k);}assert(in.eof());totalfiles++;cerr<<"loaded "<<f<<" rows "<<input[t]<<" distinct "<<S[t].size()<<"\n";}for(int t=0;t<3;t++)unique[t]=S[t].size();ofstream out(outname);assert(out);long long count[3]={},families[3][3]={},no3[3]={},ops=0;unsigned long long full[3]={};map<int,long long> auts;auto start=chrono::steady_clock::now();long long reps=0;for(auto [t,f]:files){ifstream in(f);assert(in);Key b;int k;while(in>>b[0]>>b[1]>>b[2]>>b[3]>>b[4]>>k){if(!S[t].count(b))continue;auto s=span(b);vector<M> u;for(M a:s)if(rk[a]==4)u.push_back(a);sort(u.begin(),u.end());assert(u.size()==16+2*k);int aut=0;bool three=false;vector<array<M,3>> lines;for(M m:u)for(M n:u)if(m<n&&n<(m^n)&&rk[m^n]==4)lines.push_back({m,n,M(m^n)});assert(!lines.empty());for(auto line:lines){M m=line[0],n=line[1];M a=mm(n,inv[m]);int typ=type[a];assert(typ>=0);G g=normal[a];g.r=mm(inv[m],g.r);assert(g(m)==I||g(m)==AS[typ]||g(m)==(I^AS[typ]));Key z;for(int i=0;i<5;i++)z[i]=g(b[i]);for(G h:G2[typ]){Key q=image(z,h);ops++;if(typ==t&&q==b)aut++;if(S[typ].erase(q))erased[typ]++;}if(!three){for(M c:u)if(c!=m&&c!=n&&c!=(m^n)&&rk[c^m]==4&&rk[c^n]==4&&rk[c^m^n]==4){three=true;break;}}}assert(aut>0);assert((20160ULL*20160)%aut==0);assert(!S[t].count(b));reps++;count[k]++;families[t][k]++;if(!three)no3[k]++;full[k]+=20160ULL*20160/aut;auts[aut]++;out<<t<<" "<<k<<" "<<aut<<" "<<three;for(M a:b)out<<" "<<a;out<<"\n";if(reps%10000==0){out.flush();double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();cerr<<"reps "<<reps<<" remain "<<S[0].size()<<" "<<S[1].size()<<" "<<S[2].size()<<" ops "<<ops<<" sec "<<sec<<"\n";}}}for(int t=0;t<3;t++){assert(S[t].empty()&&unique[t]==erased[t]);cout<<"type "<<t<<" input "<<input[t]<<" distinct "<<unique[t]<<" erased "<<erased[t]<<" assigned "<<families[t][0]<<" "<<families[t][1]<<" "<<families[t][2]<<"\n";}cout<<"orbits "<<count[0]<<" "<<count[1]<<" "<<count[2]<<" no3 "<<no3[0]<<" "<<no3[1]<<" "<<no3[2]<<" full spaces "<<full[0]<<" "<<full[1]<<" "<<full[2]<<" ops "<<ops<<"\n";for(auto [a,n]:auts)cout<<"aut "<<a<<" count "<<n<<"\n";}
