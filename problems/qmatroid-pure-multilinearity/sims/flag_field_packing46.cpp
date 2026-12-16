#include <bits/stdc++.h>
using namespace std; using M=uint16_t; using U=uint64_t;
int ev(M a,int p){int z=0;for(int i=0;i<4;i++)if(p>>i&1)z^=(a>>(4*i))&15;return z;}
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=19;}return z;}
int tr(int a){int z=a,x=a;for(int j=0;j<3;j++){x=mul(x,x);z^=x;}assert(z<2);return z;}
int tf(int a){int z=0;for(int i=0;i<4;i++)z|=tr(mul(a,1<<i))<<i;return z;}
int pairbit(M a,M b){return __builtin_parity(unsigned(a&b));}
vector<M> span(const vector<M>& b){vector<M>s{0};for(M a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^a);}return s;}
int rk[65536],pl[65536]; vector<int> plane; int planeid[65536];
vector<array<uint8_t,15>> subspaces;
void sub(int dep,int prev,array<int,16>& t){if(dep==4){array<uint8_t,15> a{};for(int i=1;i<16;i++)a[i-1]=t[i];subspaces.push_back(a);return;}
 for(int p=prev+1;p<=4+dep;p++){bool ok=true;for(int i=0;i<(1<<dep);i++)if(t[i]>>p&1){ok=false;break;}if(!ok)continue;
 for(int tail=0;tail<(1<<(7-p));tail++){int v=(1<<p)|(tail<<(p+1));for(int i=0;i<(1<<dep);i++)t[i+(1<<dep)]=t[i]^v;sub(dep+1,p,t);}}
}
vector<pair<U,U>> profiles;int pid[65536];M inv[65536];array<array<U,16>,35> allow1{},allow3{};
M mmul(M a,M b){M z=0;for(int i=0;i<4;i++)z|=ev(a,(b>>(4*i))&15)<<(4*i);return z;}
vector<array<uint16_t,7>> tops;
struct Cand {array<uint8_t,15> pts; bitset<256> mask;};
bool fano(const array<int,7>& jj,const vector<Cand>& cand){array<int,16> U{},V{};auto basis=[](const array<uint8_t,15>& pts,array<int,16>& a){int n=1;for(int z:pts)if(find(a.begin(),a.begin()+n,z)==a.begin()+n){for(int i=0;i<n;i++)a[n+i]=a[i]^z;n*=2;}assert(n==16);};basis(cand[jj[0]].pts,U);basis(cand[jj[1]].pts,V);array<int,256> xy{};for(int u=0;u<16;u++)for(int v=0;v<16;v++)xy[U[u]^V[v]]=u+16*v;
 auto graph=[&](int j){M m=0;for(int z:cand[j].pts){int uv=xy[z],u=uv&15,v=uv>>4;if(u&&!(u&(u-1)))m|=v<<(4*__builtin_ctz(unsigned(u)));}assert(rk[m]==4);return m;};M g=inv[graph(jj[2])];M m4=mmul(g,graph(jj[3])),m5=mmul(g,graph(jj[4])),m6=mmul(g,graph(jj[5])),m7=mmul(g,graph(jj[6]));M ai=m4^m6;if(rk[ai]!=4)return false;M a=inv[ai],b=mmul(m4,a);if(rk[a^0x8421]!=4)return false;M ci=inv[a^0x8421];return m5==mmul(b,ci)&&m7==mmul(b^0x8421,ci);}
bool search_fano(const array<uint16_t,7>& u,const vector<vector<int>>& pc,const vector<Cand>& cand,long long& nodes,long long& leaves){array<int,7> order{},jj{};iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return pc[u[a]].size()<pc[u[b]].size();});if(pc[u[order[0]]].empty())return false;
 function<bool(int,bitset<256>)> go=[&](int d,bitset<256> used){nodes++;if(d==7){leaves++;return fano(jj,cand);}int i=order[d];for(int c:pc[u[i]]){if((used&cand[c].mask).any())continue;jj[i]=c;if(go(d+1,used|cand[c].mask))return true;}return false;};return go(0,{});}

void make_tops(){vector<M> good;for(int a=0;a<65536;a++)if(rk[a]==4&&rk[a^0x8421]==4)good.push_back(a);for(int a=0;a<65536;a++)if(rk[a]==4){for(int i=0;i<4;i++)for(int x=0;x<16;x++)if(ev(a,x)==1<<i)inv[a]|=x<<(4*i);assert(mmul(a,inv[a])==0x8421);}
 vector<pair<int,int>> pairs;for(int x=1;x<8;x++){int y=0,z=0;for(int t=1;t<8;t++)if(!__builtin_parity(unsigned(t&x))){if(!y)y=t;else if(!z)z=t;}pairs.push_back({y,z});}
 set<array<uint16_t,7>> unique;long long n=0;
 for(M a:good){if(a>(a^0x8421))continue;for(M b:good){if(b<=a||b>(b^0x8421)||b>(b^a)||b>(b^a^0x8421))continue;if(rk[b^a]!=4||rk[b^a^0x8421]!=4)continue;array<M,8> u{0,0x8421,a,M(a^0x8421),b,M(b^0x8421),M(b^a),M(b^a^0x8421)};array<uint16_t,7> out{};for(int i=0;i<7;i++){auto [y,z]=pairs[i];M m=mmul(u[z],inv[u[y]]);assert(pid[m]>=0);out[i]=pid[m];}n++;unique.insert(out);}}
 tops.assign(unique.begin(),unique.end());cerr<<"top normalized pencils "<<n<<" distinct ordered profile tuples "<<tops.size()<<"\n";
}
void init(){set<int> ps;for(int p=1;p<16;p++)for(int s=p+1;s<16;s++)ps.insert((1<<p)|(1<<s)|(1<<(p^s)));plane.assign(ps.begin(),ps.end());fill(planeid,planeid+65536,-1);for(int i=0;i<35;i++)planeid[plane[i]]=i;
 for(int a=0;a<65536;a++){int mask=0;for(int p=0;p<16;p++)mask|=1<<ev(a,p);rk[a]=__builtin_ctz(__builtin_popcount(unsigned(mask)));pl[a]=rk[a]==2?planeid[mask^1]:-1;}
 set<pair<U,U>> pf;vector<pair<int,pair<U,U>>> mp;fill(pid,pid+65536,-1);for(int m=0;m<65536;m++)if(rk[m]==4&&rk[m^0x8421]==4){array<int,35> c{};for(int z=1;z<16;z++){int y=ev(m,z);int e=planeid[(1<<z)|(1<<y)|(1<<(z^y))];assert(e>=0);c[e]++;}U a=0,b=0;for(int e=0;e<35;e++){assert(c[e]==0||c[e]==1||c[e]==3);if(c[e])a|=1ULL<<e;if(c[e]==3)b|=1ULL<<e;}pf.insert({a,b});mp.push_back({m,{a,b}});}profiles.assign(pf.begin(),pf.end());for(auto [m,v]:mp)pid[m]=lower_bound(profiles.begin(),profiles.end(),v)-profiles.begin();
 for(int i=0;i<(int)profiles.size();i++){auto [a,b]=profiles[i];for(int e=0;e<35;e++){if(a>>e&1)allow1[e][i/64]|=1ULL<<(i%64);if(b>>e&1)allow3[e][i/64]|=1ULL<<(i%64);}}array<int,16> t{};sub(0,-1,t);assert(subspaces.size()==200787);cout<<"profiles "<<profiles.size()<<" subspaces "<<subspaces.size()<<endl;
}
int main(int argc,char**argv){init();make_tops();vector<M> B0b,Rb;array<int,4> dual{};for(int i=0;i<4;i++){for(int d=1;d<16;d++)if(tf(d)==(1<<i))dual[i]=d;assert(dual[i]);}
 for(int i=0;i<4;i++){M a=0;for(int p=0;p<4;p++)a|=mul(1<<i,1<<p)<<(4*p);B0b.push_back(a);}
 for(int i=0;i<3;i++){M a=0;for(int p=0;p<4;p++)a|=tf(mul(1<<i,mul(dual[p],dual[p])))<<(4*p);Rb.push_back(a);}
 if(argc>5)for(int i=0;i<3;i++)Rb[i]=atoi(argv[3+i]);auto B0=span(B0b),R=span(Rb);for(M a:R)if(a)assert(rk[a]==4);for(M a:B0)for(M r:R)assert(!pairbit(a,r));
 vector<M> fs;for(int f=1;f<65536;f++){bool ok=true;for(M r:Rb)if(pairbit(f,r))ok=false;for(M b:B0)if((f^b)<f)ok=false;if(ok)fs.push_back(f);}assert(fs.size()==511);
 int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):fs.size();int noprofile=0,small=0;long long allJ=0;int minJ=200788,maxJ=0;map<int,int> hist;
 for(int fi=start;fi<end;fi++){M f=fs[fi];vector<M> b=B0b;b.push_back(f);vector<M> l=Rb;vector<M> S=R;vector<bool> in(65536);for(M z:S)in[z]=true;for(int a=1;a<65536&&l.size()<11;a++){if(in[a])continue;bool ok=true;for(M z:b)if(pairbit(a,z))ok=false;if(!ok)continue;l.push_back(a);int n=S.size();for(int j=0;j<n;j++){M z=S[j]^a;S.push_back(z);in[z]=true;}}
 assert(l.size()==11&&S.size()==2048);array<U,256> ms{};array<int,256>w{};int total=0;for(int j=8;j<2048;j++)if(rk[S[j]]==2){int z=j>>3;U bit=1ULL<<pl[S[j]];assert(!(ms[z]&bit));ms[z]|=bit;w[z]++;total++;}for(int j=1;j<256;j++)assert(w[j]<=5);
 int msum=0;array<int,6> wh{};for(int j=1;j<256;j++)wh[w[j]]++;int left=105;for(int i=0;i<6;i++){int n=min(left,wh[i]);left-=n;msum+=n*i;}
 int basic=0,cap=0,compat=0;bitset<256> covered;vector<int> pc(profiles.size());vector<vector<int>> pcc(profiles.size());vector<Cand> cand;array<array<U,16>,256> allow{};
 for(int z=0;z<256;z++){allow[z].fill(~0ULL);allow[z][15]=(1ULL<<(profiles.size()-15*64))-1;U m=ms[z];while(m){int e=__builtin_ctzll(m);m&=m-1;for(int j=0;j<16;j++)allow[z][j]&=allow1[e][j];}}
 for(auto& J:subspaces){int s=0;for(int z:J)s+=w[z];if(s>15)continue;basic++;array<U,16> good{};bool any=false;for(int j=0;j<16;j++){U g=~0ULL;for(int z:J){g&=allow[z][j];if(!g)break;}good[j]=g;any|=g!=0;}if(!any)continue;U one=0,two=0,three=0,four=0;for(int z:J){U m=ms[z];four|=three&m;three|=two&m;two|=one&m;one|=m;}if(four)continue;cap++;while(two){int e=__builtin_ctzll(two);two&=two-1;for(int j=0;j<16;j++)good[j]&=allow3[e][j];}any=false;for(int j=0;j<16;j++){U g=good[j];while(g){int i=64*j+__builtin_ctzll(g);g&=g-1;assert(i<(int)profiles.size());any=true;pc[i]++;pcc[i].push_back(cand.size());}}if(!any)continue;compat++;Cand cj; cj.pts=J;for(int z:J){covered[z]=true;cj.mask[z]=true;}cand.push_back(cj);}
 allJ+=compat;minJ=min(minJ,compat);maxJ=max(maxJ,compat);hist[compat]++;if(compat==0)noprofile++;if(covered.count()<105)small++;
 int goodtops=0;long long nodes=0,leaves=0;for(auto& u:tops){if(search_fano(u,pcc,cand,nodes,leaves))goodtops++;}cout<<"Fano "<<goodtops<<" nodes "<<nodes<<" leaves "<<leaves<<" ";cout<<fi<<" "<<f<<" "<<total<<" "<<msum<<" "<<basic<<" "<<cap<<" "<<compat<<" "<<covered.count()<<" weights";for(int h:wh)cout<<" "<<h;cout<<"\n";
 }
 cerr<<"N="<<end-start<<" noprofile="<<noprofile<<" cover<105="<<small<<" minJ="<<minJ<<" maxJ="<<maxJ<<" totalJ="<<allJ<<"\n";
}
