// Exact rank <=2 perturbation test for the normalized quadratic map x -> x^16.
// Input: canonical forbidden masks emitted by rank7_quadratic_neighborhood22.cpp.
#define main additive3_main
#include "rank7_additive_rank3_glue22.cpp"
#undef main
int pw(int a,int e){int r=1;while(e){if(e&1)r=mul[r][a];a=mul[a][a];e>>=1;}return r;}
uint8_t iapp[256][256];Bits trmask[256];vector<int> hreps;
void prepare(){bool used[256]{};for(int x=1;x<256;x++)if(!used[x]){hreps.push_back(x);for(int y=1;y<256;y++)if(pw(y,16)==y)used[mul[x][y]]=true;}assert(hreps.size()==17);
 for(int s=0;s<256;s++)if(pw(s,17)!=1){int n=inv[1^pw(s,17)];for(int x=0;x<256;x++){iapp[s][x]=mul[n][pw(x,16)^mul[pw(s,16)][x]];assert((pw(iapp[s][x],16)^mul[s][iapp[s][x]])==x);}}
 for(int u=1;u<256;u++)for(int x=0;x<256;x++)if(tr[u][x])trmask[u].add(x);}
struct QCount{U64 masks=0,hs=0,ratio=0,checks=0,contain=0,systems=0,consistent=0,rank1=0,rank2=0;};
bool solve(const vector<int>&D,int h,int u,int v,int&k,QCount&n){n.systems++;int piv[8]{},rhs[8]{};for(int s:D){int x=iapp[s][u],y=iapp[s][v],a=tr[h][x],b=tr[h][y];int row=(a?0:y)^(b?x:0),r=a;while(row){int j=31-__builtin_clz(row);if(!piv[j]){piv[j]=row;rhs[j]=r;break;}row^=piv[j];r^=rhs[j];}if(!row&&r)return false;}
 n.consistent++;for(int q=1;q<256;q++)if(q!=h){bool ok=true;for(int i=0;i<8;i++)if(piv[i]&&tr[q][piv[i]]!=rhs[i]){ok=false;break;}if(ok){k=q;return true;}}return false;}
Mat perturb(int h,int u,int k,int v){Mat R=0;for(int i=0;i<8;i++)R|=Mat((tr[h][1<<i]?u:0)^(tr[k][1<<i]?v:0))<<(8*i);return R;}
Mat frob;
void verify(const vector<int>&D,Mat R,int rank){assert(matrank(R)==rank);for(int s:D)assert(matrank(frob^R^scalar[s])==8);}
void printwit(const Bits&mask,int h,int u,int k,int v){lock_guard<mutex>L(logmutex);printf("WITQ2 %016llx %016llx %016llx %016llx h %d u %d k %d v %d\n",(unsigned long long)mask.w[0],(unsigned long long)mask.w[1],(unsigned long long)mask.w[2],(unsigned long long)mask.w[3],h,u,k,v);fflush(stdout);}
void scan(const Bits&mask,QCount&n){n.masks++;vector<int>D;mask.each([&](int s){assert(pw(s,17)!=1);D.push_back(s);});for(int h:hreps){n.hs++;Bits S;for(int s:D)S.add(iapp[s][h]);assert(S.size()==mask.size());int w[256]{},mn=256,mx=0;for(int u=1;u<256;u++){w[u]=(S&trmask[u]).size();mn=min(mn,w[u]);mx=max(mx,w[u]);}
 if(mn==0){for(int u=1;u<256;u++)if(!w[u]){n.rank1++;verify(D,perturb(h,u,0,0),1);printwit(mask,h,u,0,0);}}
 if(2*mn>mx){n.ratio++;continue;}
 // If the first row of I+the 2x2 determinant matrix vanishes for
 // some s, the perturbation fails. Thus supp(u) must be contained
 // in supp(v), equivalent to w(u)+w(u+v)=w(v).
 for(int v=1;v<256;v++)if(w[v]>=2*mn)for(int u=1;u<256;u++)if(u!=v&&w[u]<=w[v]-mn){n.checks++;if(w[u]+w[u^v]!=w[v])continue;n.contain++;int k=0;if(!solve(D,h,u,v,k,n))continue;n.rank2++;verify(D,perturb(h,u,k,v),2);printwit(mask,h,u,k,v);}
 }}
int quadratic2_main(int argc,char**argv){if(argc!=5)return 2;init();prepare();for(int i=0;i<8;i++)frob|=Mat(pw(1<<i,16))<<(8*i);ifstream in(argv[1],ios::binary);assert(in);vector<Bits>m;Bits b;while(in.read((char*)b.w.data(),32))m.push_back(b);assert(in.eof()&&in.gcount()==0);sort(m.begin(),m.end(),[](auto&a,auto&b){if(a.size()!=b.size())return a.size()<b.size();return a.w<b.w;});int lo=atoi(argv[2]),hi=atoi(argv[3]),workers=atoi(argv[4]);assert(lo>=0&&hi<=(int)m.size()&&lo<hi&&workers>=1&&workers<=4);atomic<int>next{lo};vector<QCount>ns(workers);vector<thread>ts;for(int k=0;k<workers;k++)ts.emplace_back([&,k]{for(;;){int i=next.fetch_add(1);if(i>=hi)break;scan(m[i],ns[k]);if((i-lo)%10000==0){lock_guard<mutex>L(logmutex);fprintf(stderr,"Q2 at %d size %d local masks %llu rank2 %llu\n",i,m[i].size(),(unsigned long long)ns[k].masks,(unsigned long long)ns[k].rank2);fflush(stderr);}}});for(auto&t:ts)t.join();QCount n;for(auto&c:ns){n.masks+=c.masks;n.hs+=c.hs;n.ratio+=c.ratio;n.checks+=c.checks;n.contain+=c.contain;n.systems+=c.systems;n.consistent+=c.consistent;n.rank1+=c.rank1;n.rank2+=c.rank2;}printf("DONEQ2 %d %d masks %llu hs %llu ratio %llu checks %llu contain %llu systems %llu consistent %llu rank1 %llu rank2 %llu\n",lo,hi,(unsigned long long)n.masks,(unsigned long long)n.hs,(unsigned long long)n.ratio,(unsigned long long)n.checks,(unsigned long long)n.contain,(unsigned long long)n.systems,(unsigned long long)n.consistent,(unsigned long long)n.rank1,(unsigned long long)n.rank2);return 0;}
#ifndef QUADRATIC2_LIBRARY
int main(int argc,char**argv){return quadratic2_main(argc,argv);}
#endif
