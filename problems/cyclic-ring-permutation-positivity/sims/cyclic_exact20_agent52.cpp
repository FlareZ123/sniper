#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;
constexpr int N=20, D=10, M=8, ALL=(1<<N)-1;
int p10[M+1], g[D], inv10[D],invN[N], F10;
vector<uint8_t> v[1<<M];
int mod(int x,int n){x%=n;return x<0?x+n:x;}
alignas(16) uint8_t rowtab[D][D][D][D][D][16];
void r10(int x,int code,int t){
    __m128i C=_mm_setzero_si128();
    for(int a=0;a<x;a++)for(int b=a+1;b<x;b++)C=_mm_add_epi8(C,_mm_load_si128((__m128i*)rowtab[a][b][x][g[a]][g[b]]));
    alignas(16) uint8_t c[16];_mm_store_si128((__m128i*)c,C);
    if(x==D-1){for(int y=0;y<D;y++)v[(1<<M)-1][code+y*p10[x-2]]=t+c[y];return;}
    for(int y=0;y<D;y++){g[x]=y;r10(x+1,code+y*p10[x-2],t+c[y]);}
}
void init10(){
    for(int a=0;a<D;a++)for(int b=a+1;b<D;b++)for(int x=b+1;x<D;x++)for(int y=0;y<D;y++)for(int z=0;z<D;z++)for(int w=0;w<D;w++)rowtab[a][b][x][y][z][w]=((b-a)*(w-y)-(x-a)*(z-y))%D==0;
    p10[0]=1;for(int k=1;k<=M;k++)p10[k]=D*p10[k-1];
    for(int m=0;m<(1<<M);m++)v[m].resize(p10[__builtin_popcount(m)],255);
    r10(2,0,0);
    for(int m=(1<<M)-2;m>=0;m--){int j=__builtin_ctz((~m)&((1<<M)-1)),s=__builtin_popcount(m&((1<<j)-1)),step=p10[s],mm=m|(1<<j);for(int k=0;k<(int)v[m].size();k++){int base=k%step+D*(k-k%step);int z=255;for(int y=0;y<D;y++)z=min(z,(int)v[mm][base+y*step]);v[m][k]=z;}}
    F10=v[0][0];cerr<<"F10 "<<F10<<"\n";
    for(int i=1;i<D;i++)for(int j=1;j<D;j++)if(i*j%D==1)inv10[i]=j;
    for(int i=1;i<N;i++)for(int j=1;j<N;j++)if(i*j%N==1)invN[i]=j;
}
int f[N],fi[N];
int rowmin(int parity,const int *fp){
    int a=-1,b=-1;
    for(int x=parity;x<N;x+=2)if(fp[x]>=0){int i=(x-parity)/2;if(a<0)a=i;else if(inv10[mod(i-a,D)]){b=i;break;}}
    // The first assigned input may have no unit-difference partner, even if another pair does. F10 remains a valid relaxation.
    if(b<0)return F10;
    int h=inv10[mod(b-a,D)],s=mod(fp[2*b+parity]-fp[2*a+parity],D),c=fp[2*a+parity];
    int vals[D];fill(vals,vals+D,-1);
    for(int x=parity;x<N;x+=2)if(fp[x]>=0){int k=mod(((x-parity)/2-a)*h,D);vals[k]=mod(fp[x]-c-s*k,D);}
    int m=0,code=0,p=1;for(int k=2;k<D;k++)if(vals[k]>=0){m|=1<<(k-2);code+=p*vals[k];p*=D;}return v[m][code];
}
uint16_t tab[N*N][N*N][N]; alignas(32) uint8_t maskv[1024][32]; int mid[1<<N],nm=0; __m256i parmask[2];
void initmask(){
    fill(mid,mid+(1<<N),-1);
    for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(a!=b)for(int y=0;y<N;y++)for(int z=0;z<N;z++)if(y!=z)for(int x=0;x<N;x++)if(x!=a&&x!=b){int m=0;for(int w=0;w<N;w++)if(((b-a)*(w-y)-(x-a)*(z-y))%N==0)m|=1<<w;if(mid[m]<0){if(nm>=1024)abort();mid[m]=nm;for(int w=0;w<N;w++)maskv[nm][w]=(m>>w)&1;nm++;}tab[a*N+y][b*N+z][x]=mid[m];}
    alignas(32) uint8_t vv[32];for(int p=0;p<2;p++){for(int y=0;y<32;y++)vv[y]=y%2==p;parmask[p]=_mm256_load_si256((__m256i*)vv);}cerr<<"masks "<<nm<<"\n";
}
struct alignas(32) State {uint8_t a[N][32],r[N][32],c[N][32];};State st[N+1];int asgn[N],budget=11;long long nodes=0,prunes[10],depcount[N+1],sol=0;int canonDepth=N;bool invsym=true;int root2=-1,root3=-1,root4=-1;long long nodeLimit=0;
struct Trans {uint8_t a,dx,y,h,ori;};Trans active[N+1][2000];int actn[N+1];int ap[N][3*N][3],aps[N];uint8_t aff[N][N][N],out[N][N][N];
void initcanon(){for(int a=0;a<N;a++)for(int d=0;d<N;d++)for(int k=0;k<N;k++){aff[a][d][k]=mod(a+d*k,N);out[a][d][k]=mod((k-a)*d,N);}for(int x=0;x<N;x++)for(int d=1;d<N;d++)if(invN[d])for(int j=0;j<3;j++){int a=mod(x-j*d,N);int k=aps[x]++;ap[x][k][0]=a;ap[x][k][1]=d;ap[x][k][2]=aff[a][d][2];if(k>=3*N)abort();}}
inline int compare(const Trans&t){const int* ff=t.ori?fi:f;for(int k=3;k<N;k++){int xx=aff[t.a][t.dx][k];if(f[k]<0||ff[xx]<0)return 0;int vv=out[t.y][t.h][ff[xx]];if(vv<f[k])return -1;if(vv>f[k])return 1;}return 0;}
inline bool canonical(int dep,int x,int y){
    actn[dep]=0;if(dep<3||f[2]<0||dep>canonDepth)return true;int f2=f[2];
    auto add=[&](Trans t){if(t.a==0&&t.dx==1&&t.y==0&&t.h==1&&!t.ori)return true;int c=compare(t);if(c<0)return false;if(c==0){if(actn[dep]>=2000)abort();active[dep][actn[dep]++]=t;}return true;};
    for(int i=0;i<actn[dep-1];i++)if(!add(active[dep-1][i]))return false;
    for(int ori=0;ori<=invsym;ori++){const int*ff=ori?fi:f;int X=ori?y:x;for(int i=0;i<aps[X];i++){int a=ap[X][i][0],dx=ap[X][i][1],b=aff[a][dx][1],c=ap[X][i][2];int Y=ff[a],Z=ff[b],W=ff[c];if(Y<0||Z<0||W<0)continue;int h=invN[mod(Z-Y,N)];if(!h)continue;int vv=out[Y][h][W];if(vv<f2)return false;if(vv==f2&&!add(Trans{(uint8_t)a,(uint8_t)dx,(uint8_t)Y,(uint8_t)h,(uint8_t)ori}))return false;}}
    return true;
}
void dfs(int dep,int xs,int ys,int t,int tr,int tc,int r0,int r1,int c0,int c1);
void child(int dep,int xs,int ys,int t,int tr,int tc,int r0,int r1,int c0,int c1,int x,int y){
    State &s=st[dep],&n=st[dep+1];f[x]=y;fi[y]=x;asgn[dep]=x;
    int nr=rowmin(x%2,f),nc=rowmin(y%2,fi);if(x%2)r1=nr;else r0=nr;if(y%2)c1=nc;else c0=nc;
    t+=s.a[x][y];tr+=s.r[x][y];tc+=s.c[x][y];if(t>budget||t-tr+r0+r1>budget||t-tc+c0+c1>budget){prunes[0]++;goto done;}
    if(!canonical(dep+1,x,y)){prunes[1]++;goto done;}xs^=1<<x;ys^=1<<y;
    for(int mx=xs;mx;mx&=mx-1){int w=__builtin_ctz(mx);__m256i A=_mm256_load_si256((__m256i*)s.a[w]),R=_mm256_load_si256((__m256i*)s.r[w]),C=_mm256_load_si256((__m256i*)s.c[w]);bool same=w%2==x%2;int xy=x*N+y;for(int i=0;i<dep;i++){int z=asgn[i],q=f[z];__m256i V=_mm256_load_si256((__m256i*)maskv[tab[xy][z*N+q][w]]);A=_mm256_add_epi8(A,V);if(same&&z%2==x%2)R=_mm256_add_epi8(R,V);if(q%2==y%2)C=_mm256_add_epi8(C,_mm256_and_si256(V,parmask[y%2]));}_mm256_store_si256((__m256i*)n.a[w],A);_mm256_store_si256((__m256i*)n.r[w],R);_mm256_store_si256((__m256i*)n.c[w],C);}
    dfs(dep+1,xs,ys,t,tr,tc,r0,r1,c0,c1);
    done:f[x]=fi[y]=-1;
}
void dfs(int dep,int xs,int ys,int t,int tr,int tc,int r0,int r1,int c0,int c1){
    nodes++;depcount[dep]++;if(nodeLimit&&nodes>=nodeLimit){cerr<<"limit "<<nodes<<" depthcounts ";for(int i=0;i<=N;i++)cerr<<depcount[i]<<",";cerr<<"\n";exit(2);}if(!xs){sol++;cout<<"FOUND "<<t<<":";for(int x:f)cout<<" "<<x;cout<<" nodes "<<nodes<<endl;exit(0);}
    State&s=st[dep];int sa=0,sr=0,sc=0,ma[N],mr[N],mc[N],ca[N],cr[N],cc[N];fill(ca,ca+N,255);fill(cr,cr+N,255);fill(cc,cc+N,255);int ba=budget-t,br=budget-(t-tr+r0+r1),bc=budget-(t-tc+c0+c1);int dom[N]{};int best=-1,bestcnt=100,bestcost=-1;
    for(int mx=xs;mx;mx&=mx-1){int x=__builtin_ctz(mx);int a=255,r=255,c=255;for(int my=ys;my;my&=my-1){int y=__builtin_ctz(my);int A=s.a[x][y],R=A-s.r[x][y],C=A-s.c[x][y];if(A>ba||R>br||C>bc)continue;dom[x]|=1<<y;a=min(a,A);r=min(r,R);c=min(c,C);ca[y]=min(ca[y],A);cr[y]=min(cr[y],R);cc[y]=min(cc[y],C);}if(!dom[x]){prunes[2]++;return;}ma[x]=a;mr[x]=r;mc[x]=c;sa+=a;sr+=r;sc+=c;if(sa>ba||sr>br||sc>bc){prunes[3]++;return;}}
    int ta=0,rr=0,tt=0;for(int my=ys;my;my&=my-1){int y=__builtin_ctz(my);ta+=ca[y];rr+=cr[y];tt+=cc[y];}if(ta>ba||rr>br||tt>bc){prunes[4]++;return;}
    int uniondom=0;for(int mx=xs;mx;mx&=mx-1){int x=__builtin_ctz(mx);int d=dom[x];for(int my=d;my;my&=my-1){int y=__builtin_ctz(my);int A=s.a[x][y],R=A-s.r[x][y],C=A-s.c[x][y];if(A-ma[x]>ba-sa||R-mr[x]>br-sr||C-mc[x]>bc-sc||A-ca[y]>ba-ta||R-cr[y]>br-rr||C-cc[y]>bc-tt)dom[x]^=1<<y;}int z=__builtin_popcount(dom[x]);if(z==0){prunes[5]++;return;}uniondom|=dom[x];if(z<bestcnt||(z==bestcnt&&ma[x]>bestcost)){best=x;bestcnt=z;bestcost=ma[x];}}
    if(uniondom!=ys){prunes[6]++;return;}int singles=0;for(int mx=xs;mx;mx&=mx-1){int x=__builtin_ctz(mx);if(__builtin_popcount(dom[x])==1){if(singles&dom[x]){prunes[7]++;return;}singles|=dom[x];}}
    if(dep<5)best=dep;
    int d=dom[best];if(dep==2&&root2>=0)d&=1<<root2;if(dep==3&&root3>=0)d&=1<<root3;if(dep==4&&root4>=0)d&=1<<root4;
    for(int my=d;my;my&=my-1){int y=__builtin_ctz(my);child(dep,xs,ys,t,tr,tc,r0,r1,c0,c1,best,y);}
}
int main(int argc,char**argv){if(argc>1)budget=atoi(argv[1]);if(argc>2)root2=atoi(argv[2]);if(argc>3)root3=atoi(argv[3]);if(argc>4)root4=atoi(argv[4]);if(argc>5)nodeLimit=atoll(argv[5]);if(argc>6)canonDepth=atoi(argv[6]);init10();initmask();initcanon();fill(f,f+N,-1);fill(fi,fi+N,-1);f[0]=0;f[1]=1;fi[0]=0;fi[1]=1;asgn[0]=0;asgn[1]=1;for(int x=2;x<N;x++){int id=tab[0][N+1][x];memcpy(st[2].a[x],maskv[id],32);}dfs(2,ALL^3,ALL^3,0,0,0,F10,F10,F10,F10);cout<<"UNSAT cap="<<budget<<" roots="<<root2<<","<<root3<<","<<root4<<" nodes="<<nodes<<" prunes=";for(auto i:prunes)cout<<i<<",";cout<<" dep=";for(auto i:depcount)cout<<i<<",";cout<<endl;}
