// q=4,m=10: one nonfixed relative-Frobenius pair, one fixed external and one nonfixed class.
// Derived from Agent25 conjugate10_agent25.cpp; standalone exact replay.
#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;
constexpr int N=1<<20,M=N-1;
vector<int> ex(2*M),lg(N,-1),cid(N,-1),rep,frob,sig,minid;
vector<array<int,5>> slopes;
vector<int> sub,ext,mins,fixedext,pairmins; int quad,F[4],w;
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return ex[M-lg[a]];}
int sq(int a){return mul(a,a);}
int conj(int a){for(int i=0;i<10;i++)a=sq(a);return a;}
array<int,5> sl(int a){array<int,5> t;t[0]=a;for(int i=0;i<4;i++)t[i+1]=inv(a^F[i]);return t;}
void init(){
 int poly=0;for(int p=3;p<N;p+=2){int a=1,j=0;do{ex[j++]=a;a<<=1;if(a&N)a^=N|p;}while(a!=1&&a&&j<M);if(j==M&&a==1){poly=p;break;}}
 assert(poly);for(int i=0;i<M;i++){assert(lg[ex[i]]<0);lg[ex[i]]=i;ex[M+i]=ex[i];}
 F[0]=0;F[1]=1;F[2]=w=ex[M/3];F[3]=w^1;
 for(int x:F)cid[x]=-2;
 for(int a=2;a<N;a++)if(cid[a]==-1){int id=rep.size(),cnt=0;rep.push_back(a);auto ss=sl(a);for(int s:ss)for(int u=1;u<4;u++)for(int v:F){int z=mul(F[u],s)^v;assert(cid[z]==-1||cid[z]==id);if(cid[z]==-1)cnt++;cid[z]=id;}assert(cnt==60||cnt==12);}
 assert(rep.size()==17477);quad=-1;
 for(int i=0;i<(int)rep.size();i++){int a=rep[i];frob.push_back(cid[sq(a)]);sig.push_back(cid[conj(a)]);auto t=sl(a);for(int& s:t)s=lg[s];slopes.push_back(t);if(sq(sq(sq(sq(a))))==a){assert(quad<0);quad=i;}else if(conj(a)==a)sub.push_back(i);else ext.push_back(i);}
 assert(quad>=0&&sub.size()==17&&ext.size()==17459);
 for(int i=0;i<(int)rep.size();i++){int j=i,mi=i;for(int k=0;k<20;k++){j=frob[j];mi=min(mi,j);}assert(j==i);minid.push_back(mi);assert(sig[sig[i]]==i);}
 for(int i:ext){if(sig[i]==i)fixedext.push_back(i);else {if(minid[i]==i)mins.push_back(i);if(i<sig[i])pairmins.push_back(i);}}
 assert(fixedext.size()==255&&pairmins.size()==8602&&mins.size()==861);
 cerr<<"modulus "<<poly<<" quad "<<quad<<" internal "<<sub.size()<<" external "<<ext.size()<<" fixed external "<<fixedext.size()<<" nonfixed pair minima "<<pairmins.size()<<" orbit minima "<<mins.size()<<"\n";
}
struct Cut{
 int piv[20]={},freepos[20],d=0,tab[4][32];vector<int> wl; uint16_t canon[1<<14]={};
 int reduce(int x){for(int i=19;i>=0;i--)if((x>>i&1)&&piv[i])x^=piv[i];int y=0;for(int i=0;i<d;i++)if(x>>freepos[i]&1)y|=1<<i;return y;}
 int proj(int x)const{return tab[0][x&31]^tab[1][x>>5&31]^tab[2][x>>10&31]^tab[3][x>>15];}
 Cut(int a,int b){for(int x:{1,w,a,mul(w,a),b,mul(w,b)}){for(int j=19;j>=0;j--)if(x>>j&1){if(piv[j])x^=piv[j];else{piv[j]=x;x=0;break;}}assert(x==0);}for(int i=0;i<20;i++)if(!piv[i])freepos[d++]=i;assert(d==14);for(int i=0;i<4;i++)for(int j=0;j<32;j++)tab[i][j]=reduce(j<<(5*i));
 wl.push_back(lg[1]);for(int x:F)wl.push_back(lg[x^a]);for(int x:F)for(int y:F)wl.push_back(lg[x^mul(y,a)^b]);assert(wl.size()==21);for(int l:wl)assert(l>=0&&proj(ex[l])==0);
 int id=0;for(int y=1;y<(1<<14);y++)if(!canon[y]){int z=0;for(int j=0;j<14;j++)if(y>>j&1)z|=1<<freepos[j];int wy=proj(mul(w,z));assert(wy&&wy!=y&&!canon[wy]&&!canon[wy^y]);canon[y]=canon[wy]=canon[wy^y]=++id;}assert(id==5461);
 }
 bool labels(int i,vector<uint16_t>& out)const{out.clear();for(int sl:slopes[i])for(int l:wl){int y=proj(ex[sl+l]);if(!y)return false;out.push_back(canon[y]);}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return true;}
 bool pairtest(int a,int b)const{array<bool,5462> present{};for(int sl:slopes[a])for(int l:wl){int y=proj(ex[sl+l]);if(!y)return false;present[canon[y]]=true;}for(int sl:slopes[b])for(int l:wl){int y=proj(ex[sl+l]);if(!y||present[canon[y]])return false;}return true;}
};
bool survives(array<int,4> a){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){int k=-1,l=-1;for(int t=0;t<4;t++)if(t!=i&&t!=j){if(k<0)k=t;else l=t;}for(int x:slopes[a[i]])for(int y:slopes[a[j]]){Cut c(ex[x],ex[y]);if(!c.pairtest(a[k],a[l]))return false;}}return true;}
struct alignas(32) Bits{uint64_t w[4];};
Bits full(){return {{~0ULL,~0ULL,~0ULL,~0ULL>>1}};}
bool empty(const Bits& b){return !(b.w[0]|b.w[1]|b.w[2]|b.w[3]);}
uint64_t count(const Bits& b){uint64_t n=0;for(auto u:b.w)n+=__builtin_popcountll(u);return n;}
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):mins.size();assert(lo>=0&&lo<=hi&&hi<=(int)mins.size());uint64_t initial=0,after1=0,afterpair=0,final=0,cutcount=0;auto start=chrono::steady_clock::now();
 for(int ix=lo;ix<hi;ix++){int b=mins[ix],c=sig[b];assert(b!=c);vector<pair<int,Bits>> cand;for(int d:pairmins)if(d!=b&&d!=c)cand.emplace_back(d,full());assert(cand.size()==8601);initial+=cand.size()*fixedext.size();int no=0;
 for(int x:slopes[b])for(int y:slopes[c]){if(cand.empty())break;Cut cut(ex[x],ex[y]);cutcount++;array<Bits,5462> post{};Bits good=full();vector<uint16_t> labels;for(int k=0;k<255;k++){uint64_t bit=1ULL<<(k%64);if(!cut.labels(fixedext[k],labels)){good.w[k/64]&=~bit;continue;}for(int lab:labels)post[lab].w[k/64]|=bit;}
 size_t pos=0;uint64_t num=0;for(auto& [d,mask]:cand){Bits live;for(int k=0;k<4;k++)live.w[k]=mask.w[k]&good.w[k];if(empty(live))continue;bool ok=true;for(int sl:slopes[d]){for(int l:cut.wl){int z=cut.proj(ex[sl+l]);if(!z){ok=false;break;}const auto& p=post[cut.canon[z]];for(int k=0;k<4;k++)live.w[k]&=~p.w[k];if(empty(live)){ok=false;break;}}if(!ok)break;}if(ok){cand[pos++]={d,live};num+=count(live);}}
 cand.resize(pos);if(no++==0)after1+=num;
 }
 for(auto& [d,mask]:cand){afterpair+=count(mask);for(int j=0;j<4;j++)while(mask.w[j]){int k=j*64+__builtin_ctzll(mask.w[j]);mask.w[j]&=mask.w[j]-1;assert(k<255);if(survives({b,c,d,fixedext[k]})){cout<<"UNRESOLVED "<<b<<' '<<c<<' '<<d<<' '<<fixedext[k]<<" ratios "<<rep[b]<<' '<<rep[c]<<' '<<rep[d]<<' '<<rep[fixedext[k]]<<endl;final++;}}}
 if((ix-lo)%20==0)cerr<<"progress "<<ix<<" initial "<<initial<<" after1 "<<after1<<" afterpair "<<afterpair<<" final "<<final<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 }
 cout<<"DONE "<<lo<<' '<<hi<<" initial "<<initial<<" after1 "<<after1<<" afterpair "<<afterpair<<" final "<<final<<" cuts "<<cutcount<<endl;return final?2:0;
}
