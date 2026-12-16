// Exact two-color completion for a fixed scalar support and anchor packing.
#define main pack30_main
#include "pack30.cpp"
#undef main
#include <numeric>
#include <unordered_map>
using A=array<int,3>;using ull=unsigned long long;using M=uint16_t;
const U ALLV=(U(1)<<100)-1;
struct Q{int id,k,z,d,c,idx;A m;array<int,11>S,N;};vector<A>T;map<int,Q>queries;
struct State{U B,F;array<M,120>D;};
Q q;U pack,Aset,nonc;int b,f;array<int,120>hc;array<array<int,6>,100>star;M has[3];
ull nodes47,passes,failRange,failHall,failQuota,failView,forced47;
int bits(M x){return __builtin_popcount((unsigned)x);}int first(M x){return __builtin_ctz((unsigned)x);}
// Hall's theorem: six seatings in a star must admit distinct type labels.
bool hall(const array<M,6>&d){M un[64]={};for(int m=1;m<64;m++){int i=__builtin_ctz((unsigned)m);un[m]=un[m&(m-1)]|d[i];if(bits(un[m])<__builtin_popcount((unsigned)m))return false;}return true;}
bool hallprune(array<M,6>&d,bool&changed){M un[64]={};for(int m=1;m<64;m++){int i=__builtin_ctz((unsigned)m);un[m]=un[m&(m-1)]|d[i];int n=__builtin_popcount((unsigned)m);if(bits(un[m])<n)return false;if(bits(un[m])==n&&m!=63){for(int j=0;j<6;j++)if(!(m>>j&1)){M e=d[j]&~un[m];if(!e)return false;if(e!=d[j]){d[j]=e;changed=true;}}}}return true;}
M range(M d,int l,int h){M out=0;for(M x=d;x;x&=x-1){int i=first(x),v=T[q.S[i]][b];if(l<=v&&v<=h)out|=M(1)<<i;}return out;}
bool assign(State&s,int v,bool keep){U bit=U(1)<<v;if((keep?s.F:s.B)&bit)return false;if(keep)s.B|=bit;else s.F|=bit;return true;}
bool propagate(State&s){bool change=true;while(change){passes++;change=false;U unknown=nonc&~(s.B|s.F);int nb=pc(s.B),u=pc(unknown);if(nb>q.m[b]||nb+u<q.m[b]){failQuota++;return false;}if(unknown&&(nb==q.m[b]||nb+u==q.m[b])){if(nb==q.m[b])s.F|=unknown;else s.B|=unknown;forced47+=u;change=true;unknown=0;}
 for(int p=0;p<120;p++){int l=pc(view[p]&s.B),h=l+pc(view[p]&unknown);M d=range(s.D[p],l,h);if(!d){failRange++;return false;}if(d!=s.D[p]){s.D[p]=d;change=true;}int mi=6,ma=-1;for(M x=d;x;x&=x-1){int z=T[q.S[first(x)]][b];mi=min(mi,z);ma=max(ma,z);}U w=view[p]&unknown;if(w&&(mi==h||ma==l)){bool keep=mi==h;for(U x=w;x;x&=x-1)if(!assign(s,lo(x),keep)){failRange++;return false;}forced47+=pc(w);change=true;unknown=nonc&~(s.B|s.F);}}
 for(int v=0;v<100;v++){array<M,6>d;for(int j=0;j<6;j++)d[j]=s.D[star[v][j]];if(!hallprune(d,change)){failHall++;return false;}for(int j=0;j<6;j++)s.D[star[v][j]]&=d[j];}
 for(int t=0;t<11;t++){M bit=M(1)<<t;int n=0,single=0;for(int p=0;p<120;p++){n+=!!(s.D[p]&bit);single+=s.D[p]==bit;}if(n<q.N[t]||single>q.N[t]){failQuota++;return false;}if(n==q.N[t]||single==q.N[t])for(int p=0;p<120;p++)if((s.D[p]&bit)&&s.D[p]!=bit){M d=n==q.N[t]?bit:M(s.D[p]&~bit);if(d!=s.D[p]){s.D[p]=d;change=true;}}}
 for(int v=0;v<100;v++){U bit=U(1)<<v;if(Aset&bit)continue;bool isUnknown=!(bit&(s.B|s.F));int allowed=0;array<M,6>unionD{};for(int keep=0;keep<=1;keep++){if((keep?s.F:s.B)&bit)continue;array<M,6>d;for(int j=0;j<6;j++){int p=star[v][j],l=pc(view[p]&s.B),h=l+pc(view[p]&(nonc&~(s.B|s.F)));if(isUnknown){l+=keep;h-=!keep;}d[j]=range(s.D[p]&has[keep?b:f],l,h);}if(hall(d)){allowed|=1<<keep;for(int j=0;j<6;j++)unionD[j]|=d[j];}}
 if(!allowed){failView++;return false;}for(int j=0;j<6;j++){M&d=s.D[star[v][j]];M e=d&unionD[j];if(e!=d){d=e;change=true;}}if(isUnknown&&allowed!=3){assert(assign(s,v,allowed==2));forced47++;change=true;}}
 }
 return true;}
bool dfs47(State s){nodes47++;if(!propagate(s))return false;U un=nonc&~(s.B|s.F);if(!un){array<int,11>n{};array<int,120>typ{};for(int p=0;p<120;p++){A h{};h[q.c]=hc[p];h[b]=pc(view[p]&s.B);h[f]=5-h[q.c]-h[b];int i=0;while(i<11&&T[q.S[i]]!=h)i++;if(i==11||!(s.D[p]>>i&1))return false;typ[p]=i;n[i]++;}if(n!=q.N)return false;for(int p=0;p<120;p++)for(U x=bad[p]&~(U(1)<<p);x;x&=x-1)if(typ[p]==typ[lo(x)])return false;printf("WITNESS id=%d B=%llu:%llu\n",q.id,(ull)(s.B>>64),(ull)s.B);return true;}
 int best=-1,score=1000000;for(U x=un;x;x&=x-1){int v=lo(x),z=0;for(int p:star[v])z+=bits(s.D[p]);if(z<score){score=z;best=v;}}assert(best>=0);for(int keep=0;keep<=1;keep++){State t=s;assert(assign(t,best,keep));if(dfs47(t))return true;}return false;}
int main(int argc,char**argv){assert(argc==3);setup();for(int a=0;a<6;a++)for(int b=0;b<6-a;b++)T.push_back({a,b,5-a-b});for(int v=0;v<100;v++){int i=0;for(U x=rows[v];x;x&=x-1)star[v][i++]=lo(x);assert(i==6);}ifstream qf(argv[1]);assert(qf);Q t;while(qf>>t.id>>t.k>>t.z>>t.d>>t.c>>t.idx){for(int&i:t.m)qf>>i;for(int&i:t.S)qf>>i;for(int&i:t.N)qf>>i;assert(qf);queries[t.id]=t;}assert(qf.eof());ifstream sf(argv[2]);assert(sf);int id;ull ph,pl,ah,al,roots=0,witnesses=0;while(sf>>id>>ph>>pl>>ah>>al){q=queries.at(id);pack=(U(ph)<<64)|pl;Aset=(U(ah)<<64)|al;assert(pc(pack)==q.k&&pc(Aset)==q.m[q.c]);b=(q.c+1)%3;f=(q.c+2)%3;nonc=ALLV&~Aset;for(int c=0;c<3;c++){has[c]=0;for(int i=0;i<11;i++)if(T[q.S[i]][c])has[c]|=M(1)<<i;}
 State s{};for(int p=0;p<120;p++){hc[p]=pc(view[p]&Aset);for(int i=0;i<11;i++)if(T[q.S[i]][q.c]==hc[p]&&((i==q.idx)==bool(pack>>p&1)))s.D[p]|=M(1)<<i;}
 nodes47=passes=failRange=failHall=failQuota=failView=forced47=0;bool w=dfs47(s);witnesses+=w;roots++;printf("id=%d complete=%d witness=%d nodes=%llu passes=%llu forced=%llu range=%llu hall=%llu quota=%llu view=%llu\n",id,1,w,nodes47,passes,forced47,failRange,failHall,failQuota,failView);}
 assert(sf.eof());printf("roots=%llu witnesses=%llu\n",roots,witnesses);}
