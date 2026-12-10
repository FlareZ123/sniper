#include <array>
#include <vector>
#include <map>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cassert>
using namespace std;
using R=array<int,4>; using V=array<int,2>; using Q=array<int,4>;using U=array<int,12>;using Eq=array<int,13>;
const V rep[7]={{0,0},{1,0},{1,1},{1,2},{1,3},{1,4},{0,1}};
const Q forms[4]={{0,0,1,0},{0,1,0,1},{0,1,0,2},{1,0,1,1}};
const int ex[4]={1,2,4,3},lg[5]={-1,0,1,3,2},inv[5]={0,1,3,2,4};
vector<vector<array<int,3>>> cls;
int mod(int x){return (x%5+5)%5;}int polar(Q f,V a,V b,V c){return mod(f[0]*a[0]*b[0]*c[0]+2*f[1]*(a[0]*b[0]*c[1]+a[0]*b[1]*c[0]+a[1]*b[0]*c[0])+2*f[2]*(a[0]*b[1]*c[1]+a[1]*b[0]*c[1]+a[1]*b[1]*c[0])+f[3]*a[1]*b[1]*c[1]);}
int dot(V a,V b){return mod(a[0]*b[0]+a[1]*b[1]);}V scale(V a,int s){return {mod(a[0]*s),mod(a[1]*s)};}
void setup(){map<int,vector<array<int,3>>> C;int W[16]{};for(int w=0;w<16;w++)for(int i=0;i<12;i++)W[w]|=(__builtin_popcount(w&(i+4))&1)<<i;
for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int m=(1<<i)|(1<<j)|(1<<k),key=m;for(int w:W)key=min(key,m^w);C[key].push_back({i,j,k});}for(auto&c:C)cls.push_back(c.second);assert(cls.size()==116);}
struct P{int id;U m;int h2,h3,H;array<unsigned char,4096>w;};vector<P> ps;vector<vector<U>> profiles;long long rejected[4]{};bool passed[4][273]{};int npass[4]{};long long proj_count[4]{},feas_count[4]{},scalar_count[4]{},singleton_count[4]{},checks[4]{};
void input(const char*path){ifstream in(path);int id;string s;while(in>>id>>s){assert(id>=0&&id<273&&s.size()==12);P p{};p.id=id;int sum=0;for(int i=0;i<12;i++){int m=p.m[i]=s[i]-'0';sum+=m;assert(m>=0&&m<=3);if(m-(i==0)>=2)p.h2|=1<<i;if(m-(i==0)>=3)p.h3|=1<<i;if(2*m+1-(i==0)>=5)p.H|=1<<i;}assert(sum==13&&p.m[0]>=1);for(int j=1;j<4096;j++){int i=__builtin_ctz(j);p.w[j]=p.w[j&(j-1)]+p.m[i];}ps.push_back(p);}assert(ps.size()==9392);}
void input_profiles(){ifstream in("punctured_profiles77.txt");int n;while(in>>n){vector<U> o(n);for(U&d:o)for(int&i:d)in>>i;profiles.push_back(o);}assert(profiles.size()==322);}
bool profilecap(P&p,U u){for(auto&o:profiles){bool feas=true;for(int i=0;i<12;i++)if(o[0][i]+p.m[i]<0||o[0][i]>p.m[i]+1-(i==0)){feas=false;break;}if(!feas)continue;bool pass=false;for(U d:o){int counts[7]{};for(int i=0;i<12;i++)counts[u[i]]+=p.m[i]+d[i];if(counts[0]>8)continue;bool ok=true;for(int l=1;l<7;l++)if(counts[0]+counts[l]>12){ok=false;break;}if(ok){pass=true;break;}}if(!pass)return false;}return true;}
int dir(V a){if(!a[0])return a[1]?6:0;return 1+mod(a[1]*inv[a[0]]);}
// A projected-zero block packing in (F2^4/U) x F5^2. The removed
// five-copy blocks have zero actual odd sum and independent binary types.
int ga[400][400],gn[400];
void packinit(){for(int a=0;a<400;a++){int b=a/25,x=a%25/5,y=a%5;gn[a]=b*25+mod(-x)*5+mod(-y);for(int c=0;c<400;c++)ga[a][c]=(b^(c/25))*25+mod(x+c%25/5)*5+mod(y+c%5);}}
struct Pack{vector<int>keys,cnt;vector<array<unsigned char,13>>blocks;vector<int>lens;vector<vector<int>> inc;map<uint64_t,int> memo;int n,need,leave=0;long long calls=0;uint64_t code(){uint64_t k=0;for(int i=0;i<n;i++)k|=(uint64_t)cnt[i]<<(3*i);return k;}
 void generate(int i,int rem,int sum,array<unsigned char,13>&b,int len){if(!rem){if(!sum){blocks.push_back(b);lens.push_back(len);}return;}if(i==n)return;int v=sum;for(int r=0;r<=min(cnt[i],rem);r++){b[i]=r;generate(i+1,rem-r,v,b,len);v=ga[v][keys[i]];}b[i]=0;}
 bool dfs(int need,int tot){if(!need)return tot>=leave;if(tot<3*need+leave)return false;if(++calls>1000)return false;uint64_t key=code();auto it=memo.find(key);if(it!=memo.end()&&it->second<=need)return false; // failed to pack >= need
  int p=-1,minn=100000;vector<int>possible;for(int i=0;i<n;i++)if(cnt[i]){vector<int>tmp;for(int j:inc[i]){if(lens[j]>tot-3*(need-1)-leave)continue;bool ok=true;for(int h=0;h<n;h++)if(blocks[j][h]>cnt[h]){ok=false;break;}if(ok)tmp.push_back(j);}if((int)tmp.size()<minn){minn=tmp.size();p=i;possible=move(tmp);if(!minn)break;}}
  if(p<0)return false;for(int j:possible){for(int h=0;h<n;h++)cnt[h]-=blocks[j][h];if(dfs(need-1,tot-lens[j])){for(int h=0;h<n;h++)cnt[h]+=blocks[j][h];return true;}for(int h=0;h<n;h++)cnt[h]+=blocks[j][h];}
  int t=cnt[p];cnt[p]--;bool res=dfs(need,tot-1);cnt[p]=t;if(res)return true;memo[key]=need;return false;
 }
 bool test(int target,int total){need=target;n=keys.size();assert(n<=13);if(need<=0)return total>=leave;if(total<3*need+leave)return false;int maxlen=min(6,total-3*(need-1)-leave);array<unsigned char,13>b{};for(int len=3;len<=maxlen;len++)generate(0,len,0,b,len);inc.resize(n);for(int j=0;j<(int)blocks.size();j++)for(int i=0;i<n;i++)if(blocks[j][i])inc[i].push_back(j);return dfs(need,total);}
};
long long pack_reject[4]{},pack_calls[4]{},pack_hit[4][8]{},linehits[4]{};
bool packing_reject(P&p,array<V,12>&y,int f,V d){pack_calls[f]++;vector<int>high;for(int i=0;i<12;i++)if(p.H>>i&1)high.push_back(i);int q=high.size();
 for(int l=0;l<=6;l++){int target=l==0?9:13;auto enc=[&](V a){return l==0?a[0]*5+a[1]:dot(a,rep[l])*5;};V z{mod(y[0][0]+d[0]),mod(y[0][1]+d[1])};
 for(int mask=(1<<q)-1;mask>=0;mask--){int W[16]={0},wn=1,removed=0;for(int k=0;k<q;k++)if(mask>>k&1){int g=high[k]+4;removed|=1<<high[k];for(int i=0;i<wn;i++)W[wn+i]=W[i]^g;wn*=2;}int c[400]{};int bz=4;for(int j=0;j<wn;j++)bz=min(bz,4^W[j]);for(int i=0;i<12;i++){int g=i+4,b=g;for(int j=0;j<wn;j++)b=min(b,g^W[j]);int key=b*25+enc(y[i]);c[key]+=2*p.m[i]+1-(i==0)-5*((removed>>i)&1);}c[bz*25+enc(z)]++;
 int nb=c[0];c[0]=0;for(int a=1;a<400;a++)if(c[a]){int b=gn[a],k=(b==a)?c[a]/2:min(c[a],c[b]);nb+=k;c[a]-=k;c[b]-=k;}
 if(nb>target){pack_hit[f][mask]++;linehits[f]+=l!=0;return true;}int total=0;Pack s;s.leave=1;for(int a=1;a<400;a++)if(c[a]){s.keys.push_back(a);s.cnt.push_back(c[a]);total+=c[a];}if(s.test(target-nb,total)){pack_hit[f][mask]++;linehits[f]+=l!=0;return true;}
 } }return false;}

void solve(int f,U u){proj_count[f]++;Q F=forms[f];int mk[7]{},c1=0,c2=0,active=0;for(int i=0;i<12;i++){mk[u[i]]|=1<<i;if(u[i])active|=1<<i;if(polar(F,rep[u[i]],rep[u[i]],rep[u[i]]))c1|=1<<i;if(polar(F,rep[u[i]],rep[u[i]],rep[1])||polar(F,rep[u[i]],rep[u[i]],rep[6]))c2|=1<<i;}
 vector<int> candidates;for(int j=0;j<(int)ps.size();j++){P&p=ps[j];if(passed[f][p.id]||(p.h2&c1)||(p.h3&c2)||p.w[mk[0]]>6||(__builtin_popcount(p.H)==3&&(p.H&active)==0))continue;bool ok=true;for(int l=1;l<7;l++)if(p.w[mk[0]|mk[l]]>9){ok=false;break;}if(ok)candidates.push_back(j);}if(candidates.empty())return;feas_count[f]++;
 vector<Eq> E;Eq fixed{};fixed[0]=1;E.push_back(fixed);vector<vector<pair<array<int,3>,int>>> nonlinear;
 for(auto&cl:cls){vector<pair<array<int,3>,int>> nz;for(auto a:cl){int t=polar(F,rep[u[a[0]]],rep[u[a[1]]],rep[u[a[2]]]);if(t)nz.push_back({a,t});}assert(nz.size()!=1);if(nz.size()==2){Eq row{};for(int i:nz[0].first)row[i]=1;for(int i:nz[1].first)row[i]=3;row[12]=lg[mod(-nz[1].second*inv[nz[0].second])];E.push_back(row);}else if(nz.size()==3)nonlinear.push_back(nz);}
 int rank=0;vector<int> piv,free;for(int i=0;i<12;i++)if(active>>i&1){int k=rank;while(k<(int)E.size()&&!(E[k][i]&1))k++;if(k==(int)E.size()){free.push_back(i);continue;}swap(E[k],E[rank]);int a=E[rank][i];for(int j=0;j<13;j++)E[rank][j]=E[rank][j]*a%4;for(int k=0;k<(int)E.size();k++)if(k!=rank){int a=E[k][i];for(int j=0;j<13;j++)E[k][j]=(E[k][j]+4-a*E[rank][j]%4)%4;}piv.push_back(i);rank++;}
 int n=1<<(2*free.size());for(int k=0;k<n;k++){U log{},s{};for(int i=0;i<(int)free.size();i++)log[free[i]]=(k>>(2*i))&3;for(int i=0;i<rank;i++){int a=E[i][12];for(int j:free)a-=E[i][j]*log[j];log[piv[i]]=(a%4+4)%4;}bool ok=true;for(int i=rank;i<(int)E.size();i++){int a=0;for(int j:free)a+=E[i][j]*log[j];if(a%4!=E[i][12]){ok=false;break;}}if(!ok)continue;for(int i=0;i<12;i++)s[i]=u[i]?ex[log[i]]:0;for(auto&cl:nonlinear){int z=0;for(auto [a,t]:cl)z+=t*s[a[0]]*s[a[1]]*s[a[2]];if(z%5){ok=false;break;}}if(!ok)continue;scalar_count[f]++;
 array<V,12> y;for(int i=0;i<12;i++)y[i]=scale(rep[u[i]],s[i]); // signed labels, mark negated below
 int j=1;while(j<12&&(u[j]==0||u[j]==u[0]))j++;assert(j<12);int det=mod(y[0][0]*y[j][1]-y[0][1]*y[j][0]);assert(det);int a=mod(-polar(F,y[0],y[0],y[0])),b=mod(-polar(F,y[j],y[j],y[j]));V lin{mod(inv[det]*(a*y[j][1]-b*y[0][1])),mod(inv[det]*(y[0][0]*b-y[j][0]*a))};for(int i=0;i<12;i++)if(mod(polar(F,y[i],y[i],y[i])+dot(lin,y[i]))){ok=false;break;}if(!ok)continue;singleton_count[f]++;y[0]=scale(y[0],-1);array<V,12> sq;for(int i=0;i<12;i++)sq[i]={polar(F,y[i],y[i],rep[1]),polar(F,y[i],y[i],rep[6])};
 for(int j:candidates){P&p=ps[j];if(passed[f][p.id])continue;checks[f]++;V d{},B{};for(int i=0;i<12;i++)for(int k=0;k<2;k++){d[k]-=(2*p.m[i]+1)*y[i][k];B[k]+=(1+3*p.m[i]-3*(i==0))*sq[i][k];}for(int k=0;k<2;k++){d[k]=mod(d[k]);B[k]=mod(B[k]+2*polar(F,d,d,rep[k?6:1]));}if(B!=lin)continue;
 int dl=dir(d);bool cap=true;for(int l=1;l<7;l++)if(polar(F,rep[l],rep[l],rep[l])&&p.w[mk[0]|mk[l]]-(u[0]==l)+(dl==0||dl==l)>9){cap=false;break;}if(!cap)continue; if(!profilecap(p,u)){rejected[f]++;continue;} if(packing_reject(p,y,f,d)){pack_reject[f]++;continue;}
 // Independently check the full signed polynomial using the actual factor covariance.
 V cov{};for(int k=0;k<2;k++){for(int i=0;i<12;i++)cov[k]+=(p.m[i]-(i==0))*sq[i][k];cov[k]=mod(cov[k]+4*polar(F,d,d,rep[k?6:1]));}for(int mask=0;mask<4096;mask++){int xb=0;for(int i=0;i<12;i++)if(mask>>i&1)xb^=i+4;if(xb)continue;V v{};for(int i=0;i<12;i++){int s=((mask>>i&1)?-1:1)*(i==0?-1:1);for(int k=0;k<2;k++)v[k]+=3*s*y[i][k];}for(int k=0;k<2;k++)v[k]=mod(v[k]);assert(mod(polar(F,v,v,v)+dot(cov,v))==0);}
 passed[f][p.id]=true;npass[f]++;cout<<f<<' '<<p.id<<' ';for(int x:p.m)cout<<x;cout<<' ';for(V a:y)cout<<a[0]*5+a[1]<<',';cout<<" d="<<d[0]*5+d[1]<<'\n';
 }
 }
}
int main(int argc,char**argv){assert(argc==3);setup();packinit();input(argv[2]);input_profiles();ifstream in(argv[1]);int f;string s;while(in>>f>>s){U u;assert(s.size()==12);for(int i=0;i<12;i++)u[i]=s[i]-'0';solve(f,u);}for(int f=0;f<4;f++)cerr<<"form "<<f<<" projective "<<proj_count[f]<<" eligible "<<feas_count[f]<<" scalar "<<scalar_count[f]<<" singleton "<<singleton_count[f]<<" checks "<<checks[f]<<" profile_reject "<<rejected[f]<<" packing_reject "<<pack_reject[f]<<" packing_calls "<<pack_calls[f]<<" linehits "<<linehits[f]<<" survivors "<<npass[f]<<"\n";int total=0;for(int i=0;i<273;i++){bool b=false;for(int f=0;f<4;f++)b|=passed[f][i];total+=b;}cerr<<"union "<<total<<" excluded "<<273-total<<"\n";}
