#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using U=uint64_t;
const int MAX=63;
int n;U ALL;int mul[MAX][MAX],inv[MAX],tid[MAX][MAX][MAX];U lut[MAX][8][256];
std::vector<std::array<int,3>> reps;
std::vector<U> ip;
inline int bit(U s){return std::countr_zero(s);}
inline U tr(int a,U S){U out=0;for(int j=0;j<(n+7)/8;j++)out|=lut[a][j][(S>>(8*j))&255];return out;}
void prep(){ALL=(U(1)<<n)-1;ip.clear();reps.clear();for(int a=0;a<n;a++){for(int b=0;b<n;b++)if(mul[a][b]==0&&mul[b][a]==0){inv[a]=b;break;}if(a&&a<=inv[a])ip.push_back((U(1)<<a)|(U(1)<<inv[a]));for(int j=0;j<8;j++){for(int m=0;m<256;m++){U s=0;for(int k=0;k<8;k++)if((m>>k&1)&&j*8+k<n)s|=U(1)<<mul[a][j*8+k];lut[a][j][m]=s;}}}
 int ids[MAX][MAX];for(auto& row:ids)std::fill(row,row+MAX,-1);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){std::array<int,2> x{mul[inv[a]][b],mul[inv[a]][c]},y{mul[inv[b]][a],mul[inv[b]][c]},z{mul[inv[c]][a],mul[inv[c]][b]};std::sort(x.begin(),x.end());std::sort(y.begin(),y.end());std::sort(z.begin(),z.end());auto r=std::min({x,y,z});int&id=ids[r[0]][r[1]];if(id<0){id=reps.size();reps.push_back({0,r[0],r[1]});}tid[a][b][c]=tid[a][c][b]=tid[b][a][c]=tid[b][c][a]=tid[c][a][b]=tid[c][b][a]=id;}}
bool colour(const std::vector<U>&g,U rem,U c0,U c1,U c2){if(!rem)return true;int v=-1,bs=-1,bd=-1,mask=0;U T=rem;while(T){int w=bit(T);T&=T-1;U N=g[w];int m=(bool(N&c0))|(bool(N&c1)<<1)|(bool(N&c2)<<2);int s=std::popcount((unsigned)m),d=std::popcount(N&rem);if(s==3)return false;if(s>bs||(s==bs&&d>bd)){v=w;bs=s;bd=d;mask=m;}}U x=U(1)<<v;rem^=x;if(!(mask&1)&&colour(g,rem,c0|x,c1,c2))return true;if(!(mask&2)&&colour(g,rem,c0,c1|x,c2))return true;if(!(mask&4)&&colour(g,rem,c0,c1,c2|x))return true;return false;}
int game(const std::vector<U>&g,const U*F){std::vector<char> good(reps.size(),0),tri(reps.size(),0);int left=0;for(int i=0;i<(int)reps.size();i++){auto[a,b,c]=reps[i];bool t=((g[a]>>b)&1)&&((g[a]>>c)&1)&&((g[b]>>c)&1);tri[i]=t;if(g[a]&g[b]&g[c]){if(t)return 0;continue;}U B=(g[a]|tr(b,F[mul[inv[b]][c]]))&(g[b]|F[c])&(g[c]|F[b])&~((U(1)<<a)|(U(1)<<b)|(U(1)<<c));if(B){if(t)return 0;continue;}good[i]=1;left++;}
 bool ch=true;while(ch&&left){ch=false;for(int i=0;i<(int)reps.size();i++)if(good[i]){auto[a,b,c]=reps[i];U T=ALL^((U(1)<<a)|(U(1)<<b)|(U(1)<<c));bool fail=false;while(T){int x=bit(T);T&=T-1;if(!((g[a]>>x)&1)&&good[tid[x][b][c]])continue;if(!((g[b]>>x)&1)&&good[tid[a][x][c]])continue;if(!((g[c]>>x)&1)&&good[tid[a][b][x]])continue;fail=true;break;}if(fail){if(tri[i])return 0;good[i]=0;left--;ch=true;}}}return left;}
// Check one Cayley graph. Return 0..4 stage; 5 if non-3-colourable winning.
int eval(const std::vector<U>&g){U s=g[0];if(std::popcount(s)*std::popcount(s)<n-1)return 0;U P[MAX];for(int d=1;d<n;d++){P[d]=s&g[d];if(!P[d])return 0;}U T=s;while(T){int a=bit(T);T&=T-1;U B=T&g[a];while(B){int b=bit(B);B&=B-1;if(B&g[b])return 1;}}
 U F[MAX];for(int d=1;d<n;d++){U f=0,R=P[d];while(R){int z=bit(R);R&=R-1;f|=g[z];}F[d]=f;}T=s;while(T){int a=bit(T);T&=T-1;U B=T&g[a];while(B){int b=bit(B);B&=B-1;U bad=(s|tr(a,F[mul[inv[a]][b]]))&(g[a]|F[b])&(g[b]|F[a])&~(1|(U(1)<<a)|(U(1)<<b));if(bad)return 2;}}
 if(!game(g,F))return 3;if(colour(g,ALL^1,1,0,0))return 4;return 5;}
void semidirect(int m,int k,int r){n=m*k;std::vector<int> pw(k,1%m);for(int b=1;b<k;b++)pw[b]=(pw[b-1]*r)%m;if((pw.back()*r)%m!=1%m){fprintf(stderr,"invalid action\n");exit(2);}for(int a=0;a<m;a++)for(int b=0;b<k;b++)for(int c=0;c<m;c++)for(int d=0;d<k;d++)mul[a*k+b][c*k+d]=((a+pw[b]*c)%m)*k+(b+d)%k;}
void dicyclic(int m){n=4*m;for(int a=0;a<2*m;a++)for(int b=0;b<2;b++)for(int c=0;c<2*m;c++)for(int d=0;d<2;d++)mul[a*2+b][c*2+d]=((a+(b?-c:c)+m*b*d+2*m)%(2*m))*2+(b^d);}
void heisenberg(int p){n=p*p*p;for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)for(int x=0;x<p;x++)for(int y=0;y<p;y++)for(int z=0;z<p;z++)mul[(a*p+b)*p+c][(x*p+y)*p+z]=(((a+x)%p)*p+(b+y)%p)*p+(c+z+a*y)%p;}
void validate(){for(int a=0;a<n;a++){U row=0,col=0;for(int b=0;b<n;b++){row|=U(1)<<mul[a][b];col|=U(1)<<mul[b][a];if(mul[a][0]!=a||mul[0][a]!=a)exit(2);}if(row!=ALL||col!=ALL)exit(2);}for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int c=0;c<n;c++)if(mul[mul[a][b]][c]!=mul[a][mul[b][c]])exit(2);}
int main(int argc,char**argv){if(argc<3)return 2;std::string mode=argv[1];if(mode=="semi"){if(argc<5)return 2;semidirect(atoi(argv[2]),atoi(argv[3]),atoi(argv[4]));}else if(mode=="dic")dicyclic(atoi(argv[2]));else if(mode=="heis")heisenberg(atoi(argv[2]));else return 2;if(n<3||n>MAX)return 2;prep();validate();int m=ip.size();printf("GROUP %s n=%d inverse_pairs=%d orbits=%zu\n",mode.c_str(),n,m,reps.size());fflush(stdout);if(m>27){puts("SKIPPED >27 inverse pairs");return 0;}std::vector<std::vector<U>> delta(m,std::vector<U>(n));for(int i=0;i<m;i++)for(int a=0;a<n;a++)delta[i][a]=tr(a,ip[i]);std::vector<U>g(n,0);long long count[6]{};auto start=std::chrono::steady_clock::now();for(U k=1;k<(U(1)<<m);k++){int j=bit(k);for(int a=0;a<n;a++)g[a]^=delta[j][a];int v=eval(g);count[v]++;if(v==5){printf("FOUND S=%llu masks:",(unsigned long long)g[0]);for(U x:g)printf("%llu,",(unsigned long long)x);puts("");return 0;}}
 auto ms=std::chrono::duration_cast<std::chrono::milliseconds>(std::chrono::steady_clock::now()-start).count();printf("RESULT n=%d total=%llu stage=",n,(unsigned long long)((U(1)<<m)-1));for(auto v:count)printf("%lld,",v);printf(" ms=%lld\n",(long long)ms);}
