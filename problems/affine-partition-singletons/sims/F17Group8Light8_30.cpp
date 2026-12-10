#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int P=17,F=20;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
int inv(int a){assert(mod(a));return powm(mod(a),15);}
using Vec=array<uint8_t,F>;using Key=__uint128_t;
struct Hash{size_t operator()(Key v)const{return (uint64_t)v ^ ((uint64_t)(v>>64)*0x9e3779b97f4a7c15ull);}};
struct Mon{int i,j,e,par,d;};
vector<Mon>M;vector<int> low;Vec val[72];vector<Vec> pairtab;vector<unsigned> lowkeys;vector<vector<int>> groups;unordered_map<unsigned,int> lookup;
int times[5],heavy[3],sq[8],center_type;Vec center;
// Interpolation of each positive-degree moment polynomial divided by t^par.
int coeff[F][8][6]; // target index 0..4 light, 5..7 heavy; source 0=center,1..5 light
int coeffLow[F][5][3]; // center, first two light times
int N;vector<array<Key,3>> targets;unordered_set<Key,Hash> need;
uint64_t lowProfiles,lightCombinations,consistent,skipZero,loops;
unsigned lowkey(const Vec&v){unsigned q=0;for(int f:low)q=q*P+v[f];return q;}
Key key(const Vec&v){Key q=0;for(int f=0;f<N;f++)q=q*P+v[f];return q;}
void prepare(){for(int f=0;f<N;f++){auto m=M[f];vector<int> src;if(!m.par)src.push_back(0);for(int a=1;a<=5;a++)src.push_back(a);int d=m.d+1;assert(d<=(int)src.size());for(int t=0;t<8;t++){int z=t<5?times[t]:heavy[t-5];for(int a=0;a<6;a++)coeff[f][t][a]=0;for(int a=0;a<d;a++){int u=src[a],tu=u?times[u-1]:0;int w=m.par?z*inv(tu):1;for(int b=0;b<d;b++)if(a!=b){int v=src[b],tv=v?times[v-1]:0;w=mod(w*mod(z*z-tv*tv)*inv(mod(tu*tu-tv*tv)));}coeff[f][t][u]=mod(w);}}
 if(m.e<=4){for(int t=0;t<5;t++)for(int a=0;a<3;a++)coeffLow[f][t][a]=coeff[f][t][a];}}
}
void complete(const array<int,5>& ids){lightCombinations++;Vec out[3]{};for(int f=0;f<N;f++){int v[6]={center[f],pairtab[ids[0]][f],pairtab[ids[1]][f],pairtab[ids[2]][f],pairtab[ids[3]][f],pairtab[ids[4]][f]};for(int t=0;t<8;t++){int s=0;for(int a=0;a<6;a++)s+=coeff[f][t][a]*v[a];int q=s%P;if(t<5){if(q!=v[t+1])return;}else out[t-5][f]=q;}}
 consistent++;array<Key,3> ks;for(int t=0;t<3;t++){ks[t]=key(out[t]);need.insert(ks[t]);}targets.push_back(ks);
}
void choices(const array<int,5>& group){array<int,5> ids;auto rec=[&](auto&&self,int t)->void{if(t==5){complete(ids);return;}for(int id:groups[group[t]]){ids[t]=id;self(self,t+1);}};rec(rec,0);}
int main(int argc,char**argv){int sel=argc>1?atoi(argv[1]):0;int csel=argc>2?atoi(argv[2]):-1;int msel=argc>3?atoi(argv[3]):-1;bool scan=argc<=4||atoi(argv[4])!=0;
 vector<unsigned> masks;for(unsigned m=0;m<256;m++)if(__builtin_popcount(m)==3){bool keep=true;for(int a=1;a<P;a++){unsigned v=0;for(int t=1;t<=8;t++)if(m>>(t-1)&1){int s=mod(a*t);s=min(s,P-s);v|=1u<<(s-1);}if(v<m)keep=false;}if(keep)masks.push_back(m);}assert(masks.size()==7);
 for(int k:{1,3}){if(sel&&k!=sel)continue;M.clear();low.clear();pairtab.clear();lowkeys.clear();groups.clear();lookup.clear();targets.clear();need.clear();for(int e=1;e<=10;e++)for(int j=0;j<=e;j++){int i=e-j,w=i+k*j;if(w%4)continue;Mon m{i,j,e,j%2,(e-j%2)/2};if(e<=4)low.push_back(M.size());M.push_back(m);}N=M.size();assert(N<=F);
 int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;oid[0][0]=72;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){for(int h=0;h<4;h++){int a=mod(x*powm(13,h)),b=mod(y*powm(13,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==72);
 for(int i=0;i<72;i++){val[i]={};for(int f=0;f<N;f++)val[i][f]=mod(powm(reps[i][0],M[f].i)*powm(reps[i][1],M[f].j));}
 for(int a=0;a<72;a++)for(int b=a+1;b<72;b++){Vec v{};for(int f=0;f<N;f++)v[f]=(val[a][f]+val[b][f])%P;unsigned q=lowkey(v);auto it=lookup.find(q);int g;if(it==lookup.end()){g=groups.size();lookup[q]=g;groups.push_back({});lowkeys.push_back(q);}else g=it->second;groups[g].push_back(pairtab.size());pairtab.push_back(v);}assert(pairtab.size()==2556);int mx=0;for(auto&g:groups)mx=max(mx,(int)g.size());cerr<<"k="<<k<<" features="<<N<<" low="<<low.size()<<" groups="<<groups.size()<<" max="<<mx<<endl;
 for(int ct=0;ct<=2;ct++){if(csel>=0&&ct!=csel)continue;center_type=ct;int a=ct<2?oid[0][1]:oid[1][1],b=ct==0?oid[0][3]:ct==1?oid[0][9]:oid[1][16];assert(a!=b);center={};for(int f=0;f<N;f++){center[f]=(val[a][f]+val[b][f])%P;if(M[f].par)assert(!center[f]);}
 for(int mi=0;mi<(int)masks.size();mi++){if(msel>=0&&mi!=msel)continue;int l=0,h=0;for(int t=1;t<=8;t++)if(masks[mi]>>(t-1)&1)heavy[h++]=t;else times[l++]=t;assert(l==5&&h==3);prepare();lowProfiles=lightCombinations=consistent=skipZero=loops=0;
 for(int A=0;A<(int)groups.size();A++)for(int B=0;B<(int)groups.size();B++){loops++;auto &v=pairtab[groups[A][0]],&w=pairtab[groups[B][0]];array<int,5> g{A,B,-1,-1,-1};bool ok=true,allzero=true;for(int t=0;t<5;t++){Vec z{};for(int f:low){int s=coeffLow[f][t][0]*center[f]+coeffLow[f][t][1]*v[f]+coeffLow[f][t][2]*w[f];z[f]=s%P;}unsigned q=lowkey(z);if(q)allzero=false;if(t<2){if(q!=lowkeys[g[t]]){ok=false;break;}}else{auto it=lookup.find(q);if(it==lookup.end()){ok=false;break;}g[t]=it->second;}}if(!ok)continue;lowProfiles++;if(k==1&&allzero&&lowkey(center)==0){skipZero++;continue;}choices(g);}
 cout<<"LIGHT k="<<k<<" center="<<ct<<" mask="<<masks[mi]<<" lowProfiles="<<lowProfiles<<" skipZero="<<skipZero<<" combinations="<<lightCombinations<<" consistent="<<consistent<<" targets="<<need.size()<<endl;
 }}
 cout<<"LIGHT TOTAL k="<<k<<" tuples="<<targets.size()<<" targets="<<need.size()<<endl;if(!scan)continue;
 // Exact heavy membership: 6 distinct order-four orbits, origin included, no full radial line.
 vector<array<uint64_t,2>> rows;for(int d=0;d<=17;d++){array<uint64_t,2> m{};for(int t=1;t<P;t++){int j=oid[d==17?0:t][d==17?t:mod(d*t)];m[j/64]|=1ull<<(j%64);}rows.push_back(m);}unordered_set<Key,Hash> found;unordered_set<unsigned> wantedLow;for(Key q:need){Vec v{};for(int f=N-1;f>=0;f--){v[f]=q%P;q/=P;}wantedLow.insert(lowkey(v));}
 uint64_t raw=0,passedlow=0,passedkey=0,lf=0;for(int a=0;a<72;a++)for(int b=a+1;b<72;b++)for(int c=b+1;c<72;c++)for(int d=c+1;d<72;d++)for(int e=d+1;e<72;e++)for(int f=e+1;f<72;f++){raw++;Vec v{};for(int j:low)v[j]=(val[a][j]+val[b][j]+val[c][j]+val[d][j]+val[e][j]+val[f][j])%P;if(!wantedLow.count(lowkey(v)))continue;passedlow++;for(int j=0;j<N;j++)v[j]=(val[a][j]+val[b][j]+val[c][j]+val[d][j]+val[e][j]+val[f][j])%P;Key q=key(v);if(!need.count(q))continue;passedkey++;array<uint64_t,2> m{};for(int j:{a,b,c,d,e,f})m[j/64]|=1ull<<(j%64);bool ok=true;for(auto row:rows)if((m[0]&row[0])==row[0]&&(m[1]&row[1])==row[1]){ok=false;break;}if(!ok)continue;lf++;found.insert(q);}
 uint64_t surv=0;for(auto&v:targets)if(found.count(v[0])&&found.count(v[1])&&found.count(v[2]))surv++;cout<<"HEAVY k="<<k<<" raw="<<raw<<" passedLow="<<passedlow<<" passedKey="<<passedkey<<" linefree="<<lf<<" foundTargets="<<found.size()<<" survivors="<<surv<<endl;
 }}
