#define main censusmain
#include "one_double103.cpp"
#undef main
#include <set>
#include <fstream>
#include <sstream>
#include <bitset>
using Tuple=array<int,12>;
using Bits=array<uint64_t,10>;
uint16_t ad[625][625],mu[5][625],neg[625],prline[625];
array<array<uint8_t,46>,625> ev;
vector<int> bmask;
vector<vector<array<int,3>>> tclasses;
void setbit(Bits&b,int x){b[x/64]|=1ull<<(x%64);}
bool has(const Bits&b,int x){return (b[x/64]>>(x%64))&1;}
bool inter(const Bits&a,const Bits&b){for(int i=0;i<10;i++)if(a[i]&b[i])return true;return false;}
Bits shift(const Bits&a,int z){Bits b{};for(int i=0;i<10;i++){uint64_t w=a[i];while(w){int x=i*64+__builtin_ctzll(w);setbit(b,ad[x][z]);w&=w-1;}}return b;}
Bits bor(Bits a,const Bits&b){for(int i=0;i<10;i++)a[i]|=b[i];return a;}
void prep(){for(int a=0;a<625;a++){Vec x=decode(a);for(int k=0;k<5;k++)mu[k][a]=encode(scale(x,k));neg[a]=mu[4][a];if(a)for(int z:x)if(z){prline[a]=mu[inv[z]][a];break;}for(int b=0;b<625;b++)ad[a][b]=encode(sum(x,decode(b)));
 int k=0;ev[a][k++]=1;for(int i=0;i<4;i++)for(int j=i;j<4;j++)ev[a][k++]=mod(x[i]*x[j]);for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int l=j;l<4;l++)for(int m=l;m<4;m++)ev[a][k++]=mod(x[i]*x[j]*x[l]*x[m]);assert(k==46);}
 for(int m=0;m<4096;m++){int b=0;for(int i=0;i<12;i++)if(m>>i&1)b^=i+4;if(!b)bmask.push_back(m);}vector<int>dual;for(int w=0;w<16;w++){int d=0;for(int i=0;i<12;i++)if(__builtin_parity(w&(i+4)))d|=1<<i;dual.push_back(d);}vector<bool>seen(4096);
 for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int m=(1<<i)|(1<<j)|(1<<k);if(seen[m])continue;vector<array<int,3>>cl;for(int d:dual){int n=m^d;if(__builtin_popcount((unsigned)n)!=3)continue;array<int,3>z{};int h=0;for(int r=0;r<12;r++)if(n>>r&1)z[h++]=r;cl.push_back(z);seen[n]=true;}tclasses.push_back(cl);}assert(bmask.size()==256&&tclasses.size()==116);}
template<int N>struct Lin {using R=array<uint8_t,N+1>;array<R,N>b{};array<bool,N>used{};bool ok=true;int rank=0;
 bool insert(R r){if(!ok)return false;for(int i=0;i<N;i++)if(r[i]){int k=r[i];if(used[i]){for(int j=i;j<=N;j++)r[j]=(r[j]+25-k*b[i][j])%5;}else{int s=inv[k];for(int j=i;j<=N;j++)r[j]=s*r[j]%5;b[i]=r;used[i]=true;rank++;return true;}}if(r[N])ok=false;return ok;}
};
using Poly=Lin<46>;using Eq=Poly::R;
Eq valueeq(int v,int rhs){Eq r{};copy(ev[v].begin(),ev[v].end(),r.begin());r[46]=rhs;return r;}
struct Domain {Tuple y;array<vector<int>,12>endpoints;array<int,625> types{};vector<int>A;int S=0,mid=0;Bits forbidden{};vector<pair<int,int>>pts;array<Poly,12>extras;bool ok=true;uint64_t interp=0,typepass=0;int nt=0;
 Domain(Tuple y_,array<vector<int>,12> e):y(y_),endpoints(move(e)){for(int v:y)S=ad[S][neg[v]];mid=mu[3][neg[S]];for(int m:bmask){int v=0;for(int i=0;i<12;i++)if(m>>i&1)v=ad[v][neg[y[i]]];pts.push_back({v,m==0?1:0});if(m&&m!=4095)setbit(forbidden,v);}if(!S||has(forbidden,0)||has(forbidden,S)){ok=false;return;}
 // Top fourth differences, for each class with every triple avoiding g.
 for(int g=0;g<12;g++){int n=0;for(const auto&cl:tclasses){bool avoid=true;for(auto tri:cl)for(int k:tri)if(k==g)avoid=false;if(!avoid)continue;++n;array<int,46>v{};for(auto tri:cl){int r[4]={y[g],y[tri[0]],y[tri[1]],y[tri[2]]};for(int m=0;m<16;m++){int x=0;for(int i=0;i<4;i++)if(m>>i&1)x=ad[x][r[i]];int s=__builtin_parity((unsigned)m)?-1:1;for(int j=11;j<46;j++)v[j]+=s*ev[x][j];}}
 Eq r{};r[46]=3;for(int j=11;j<46;j++)r[j]=mod(v[j]);extras[g].insert(r);}assert(n==61);}
 }
 void run(bool punctured=true){if(!ok)return;array<int,625>possible{};for(int a=1;a<625;a++)possible[a]=punctured?15:4095; // A endpoints unrestricted; B,C punctured domains.
 if(punctured)for(int g=4;g<12;g++)for(int x:endpoints[g])for(int z:endpoints[g])if(ad[x][z])possible[ad[x][z]]|=1<<g;
 for(int a=1;a<625;a++){if(!possible[a]||a==S||has(forbidden,a)||has(forbidden,ad[S][neg[a]]))continue;
 int h=ad[mid][mu[3][a]];array<int8_t,625>val;val.fill(-1);bool good=true;for(auto[v,r]:pts){int w=ad[h][v],u=min(w,int(neg[w]));if(val[u]>=0&&val[u]!=r){good=false;break;}val[u]=r;}if(!good)continue;
 Poly L;for(int u=0;u<625;u++)if(val[u]>=0&&!L.insert(valueeq(u,val[u]))){good=false;break;}if(!good)continue;++interp;
 for(int g=0;g<12;g++)if((possible[a]>>g&1)&&extras[g].ok){++nt;Poly K=L;for(int j=0;j<46;j++)if(extras[g].used[j]&&!K.insert(extras[g].b[j]))break;if(K.ok){++typepass;types[a]|=1<<g;}}
 if(types[a])A.push_back(a);
 }
 }
};
struct Search{const Domain&D;vector<Bits>ban,early;vector<vector<int>>next;vector<array<Bits,14>>reach;array<int,625>cnt{};array<uint64_t,14>visit{};vector<int>chosen;uint64_t survivors=0;
 Search(const Domain&d):D(d){}
 void run(){int n=D.A.size();ban.resize(n);early.resize(n);next.resize(n);reach.resize(n+1);setbit(reach[n][0],0);for(int i=n-1;i>=0;i--){reach[i]=reach[i+1];for(int j=1;j<=13;j++)reach[i][j]=bor(reach[i][j],shift(reach[i][j-1],D.A[i]));}for(int i=0;i<n;i++){int a=D.A[i],na=neg[a];ban[i]=shift(D.forbidden,na);setbit(ban[i],na);early[i]=ban[i];setbit(early[i],ad[D.S][na]);for(int j=i;j<n;j++){int b=ad[a][D.A[j]];if(b&&b!=D.S&&!has(D.forbidden,b))next[i].push_back(j);}}vector<int>I(n);iota(I.begin(),I.end(),0);Bits b{};setbit(b,0);dfs(0,b,0,I);}
 void dfs(int depth,const Bits&b,int total,const vector<int>&I){visit[depth]++;int left=13-depth;if(!left){assert(total==D.S);++survivors;cout<<"PAIR_SURVIVOR";for(int x:D.y)cout<<" "<<x;cout<<" |";for(int a:chosen)cout<<" "<<a;cout<<endl;return;}if(I.empty()||!has(reach[I[0]][left],ad[D.S][neg[total]]))return;
 vector<int>good;array<bool,625>lines{};int cap=0;for(int i:I){int a=D.A[i],l=prline[a];if(cnt[l]==3||inter(b,left==1?ban[i]:early[i]))continue;good.push_back(i);if(!lines[l])lines[l]=true,cap+=3-cnt[l];}if(cap<left)return;
 if(left==1){int a=ad[D.S][neg[total]];auto it=lower_bound(D.A.begin(),D.A.end(),a);if(it==D.A.end()||*it!=a||!binary_search(good.begin(),good.end(),int(it-D.A.begin())))return;chosen.push_back(a);dfs(13,bor(b,shift(b,a)),D.S,{});chosen.pop_back();return;}
 for(int i:good){int a=D.A[i],l=prline[a];if(!has(reach[i][left],ad[D.S][neg[total]]))break;vector<int>rem;set_intersection(good.begin(),good.end(),next[i].begin(),next[i].end(),back_inserter(rem));cnt[l]++;chosen.push_back(a);dfs(depth+1,bor(b,shift(b,a)),ad[total][a],rem);chosen.pop_back();cnt[l]--;}
 }
};
int main(int argc,char**argv){assert(argc>=2);init(4);prep();ifstream in(argv[1]);assert(in);int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):1000000;bool punctured=argc<=4||string(argv[4])!="relaxed";Tuple y;int k=0;uint64_t tot=0,interp=0,typetests=0,typepass=0,surv=0;array<uint64_t,14>vis{};map<int,uint64_t>hist;while(in>>y[0]){for(int i=1;i<12;i++)in>>y[i];array<vector<int>,12>e;for(int g=4;g<12;g++){int n;in>>n;assert(n>0&&n<=625);for(int j=0;j<n;j++){int x;in>>x;e[g].push_back(x);}}assert(in);if(k>=end)break;if(k<start){k++;continue;}Domain D(y,e);D.run(punctured);tot+=D.A.size();interp+=D.interp;typetests+=D.nt;typepass+=D.typepass;hist[D.A.size()]++;Search S(D);if(D.ok)S.run();surv+=S.survivors;for(int i=0;i<14;i++)vis[i]+=S.visit[i];cout<<"case "<<k<<" dom="<<D.A.size()<<" interp="<<D.interp<<" types="<<D.typepass<<" visits="<<accumulate(S.visit.begin(),S.visit.end(),uint64_t(0))<<" survivors="<<S.survivors<<endl;k++;}cout<<"TOTAL cases="<<k-start<<" domains="<<tot<<" interp="<<interp<<" typetests="<<typetests<<" types="<<typepass<<" survivors="<<surv<<" visits";for(auto n:vis)cout<<" "<<n;cout<<" hist";for(auto[n,c]:hist)cout<<" "<<n<<":"<<c;cout<<endl;return 0;}
